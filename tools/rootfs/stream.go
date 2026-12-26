package main

import (
	"archive/tar"
	"crypto/sha256"
	"encoding/binary"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"time"

	"github.com/deploymenttheory/go-apfs-v2/pkg/apfs"
)

type streamRecord struct {
	Path        string `json:"path"`
	UID         uint32 `json:"uid"`
	GID         uint32 `json:"gid"`
	Mode        uint16 `json:"mode"`
	Size        int64  `json:"size"`
	Link        string `json:"link,omitempty"`
	SHA256      string `json:"sha256,omitempty"`
	Compression uint32 `json:"compression,omitempty"`
	Stored      int64  `json:"stored,omitempty"`
}

type streamStats struct {
	PlainEntries      int64 `json:"plain_entries"`
	PlainBytes        int64 `json:"plain_bytes"`
	CompressedEntries int64 `json:"compressed_entries"`
	CompressedBytes   int64 `json:"compressed_bytes"`
}

type progressReporter struct {
	enabled bool
	entries int64
	bytes   int64
	last    time.Time
}

func (p *progressReporter) maybeReport(force bool) {
	if !p.enabled {
		return
	}
	now := time.Now()
	if !force && !p.last.IsZero() && now.Sub(p.last) < 200*time.Millisecond {
		return
	}
	p.last = now
	fmt.Fprintf(os.Stderr, "progress entries=%d bytes=%d\n", p.entries, p.bytes)
}

func (p *progressReporter) Write(b []byte) (int, error) {
	p.bytes += int64(len(b))
	p.maybeReport(false)
	return len(b), nil
}

func writeChunked(out io.Writer, data []byte, prog *progressReporter) error {
	const chunk = 64 * 1024
	for len(data) > 0 {
		n := len(data)
		if n > chunk {
			n = chunk
		}
		written, err := out.Write(data[:n])
		if written > 0 && prog != nil {
			prog.bytes += int64(written)
			prog.maybeReport(false)
		}
		if err != nil {
			return err
		}
		data = data[written:]
	}
	return nil
}

// Inspect Apple's decmpfs metadata without reading ResourceFork payload bytes.
// Device writer protocol origin: CelestialSayuki/n56-patcher (GPL-3.0).
func decmpfsInfo(entry *apfs.FileEntry) (uint32, *apfs.ExtendedAttribute, *apfs.ExtendedAttribute, int64, error) {
	if entry.Inode.FileMode&0170000 != 0100000 {
		return 0, nil, nil, 0, nil
	}
	present, err := entry.HasExtendedAttributeByName("com.apple.decmpfs")
	if err != nil || !present {
		return 0, nil, nil, 0, err
	}
	hdrAttr, err := entry.ExtendedAttributeByName("com.apple.decmpfs")
	if err != nil {
		return 0, nil, nil, 0, err
	}
	hdrSize := int64(hdrAttr.AttributeValues.ValueDataSize)
	if hdrSize < 8 {
		return 0, nil, nil, 0, nil
	}
	var head [8]byte
	if len(hdrAttr.AttributeValues.ValueData) >= 8 {
		copy(head[:], hdrAttr.AttributeValues.ValueData[:8])
	} else {
		n, err := hdrAttr.ReadAt(head[:], 0)
		if err != nil && err != io.EOF {
			return 0, nil, nil, 0, err
		}
		if n < 8 {
			return 0, nil, nil, 0, nil
		}
	}
	kind := binary.LittleEndian.Uint32(head[4:8])
	if kind != 4 && kind != 9 {
		return 0, nil, nil, 0, nil
	}
	var forkAttr *apfs.ExtendedAttribute
	var forkSize int64
	present, err = entry.HasExtendedAttributeByName("com.apple.ResourceFork")
	if err != nil {
		return 0, nil, nil, 0, err
	}
	if present {
		forkAttr, err = entry.ExtendedAttributeByName("com.apple.ResourceFork")
		if err != nil {
			return 0, nil, nil, 0, err
		}
		forkSize = int64(forkAttr.AttributeValues.ValueDataSize)
	}
	return kind, hdrAttr, forkAttr, hdrSize + forkSize, nil
}

func readAttrBytes(attr *apfs.ExtendedAttribute) ([]byte, error) {
	if attr == nil {
		return nil, nil
	}
	if (attr.AttributeValues.Flags&apfs.ExtendedAttributeFlagEmbedded) != 0 && attr.AttributeValues.ValueData != nil {
		return attr.AttributeValues.ValueData, nil
	}
	return io.ReadAll(attr)
}

func streamAPFS(volume *apfs.Volume, roots []string, excludes map[string]bool, mode, manifestPath string, skipCompressedHash bool, out io.Writer) error {
	var transfer *json.Encoder
	if manifestPath != "" {
		f, err := os.Create(manifestPath)
		if err != nil {
			return err
		}
		defer f.Close()
		transfer = json.NewEncoder(f)
	}
	if mode == "compressed" {
		if _, err := io.WriteString(out, "N56DECMP1\n"); err != nil {
			return err
		}
	}
	tw := tar.NewWriter(out)
	enc := json.NewEncoder(out)
	prog := progressReporter{enabled: mode == "plain" || mode == "compressed" || mode == "logical"}
	var stats streamStats
	err := walkAPFS(volume, roots, excludes, func(e *apfs.FileEntry, h *tar.Header, r streamRecord) error {
		name := h.Name
		kind, hdrAttr, forkAttr, stored, err := decmpfsInfo(e)
		if err != nil {
			return fmt.Errorf("%s: %w", name, err)
		}
		r.Compression = kind
		r.Stored = stored
		if mode == "logical" {
			kind = 0
		}
		switch mode {
		case "stats":
			if kind == 0 {
				stats.PlainEntries++
				if h.Typeflag == tar.TypeReg && h.Size > 0 {
					stats.PlainBytes += h.Size
				}
			} else {
				stats.CompressedEntries++
				if h.Typeflag != tar.TypeLink {
					stats.CompressedBytes += stored
				}
			}
		case "inventory":
			if err := enc.Encode(r); err != nil {
				return err
			}
		case "compressed":
			if kind != 0 {
				headerValues := []any{
					uint32(len(name)), []byte(name), uint32(r.Mode & 07777), r.UID, r.GID,
					h.ModTime.Unix(), int64(h.ModTime.Nanosecond()),
				}
				for _, value := range headerValues {
					if err := binary.Write(out, binary.LittleEndian, value); err != nil {
						return err
					}
				}
				if h.Typeflag == tar.TypeLink {
					r.Link, r.Stored = h.Linkname, 0
					for _, value := range []any{uint32(0), uint32(len(h.Linkname)), []byte(h.Linkname)} {
						if err := binary.Write(out, binary.LittleEndian, value); err != nil {
							return err
						}
					}
				} else {
					hdr, err := readAttrBytes(hdrAttr)
					if err != nil {
						return fmt.Errorf("%s: %w", name, err)
					}
					fork, err := readAttrBytes(forkAttr)
					if err != nil {
						return fmt.Errorf("%s: %w", name, err)
					}
					digest := sha256.New()
					if !skipCompressedHash {
						if _, err := io.CopyN(digest, e, r.Size); err != nil {
							return err
						}
						r.SHA256 = fmt.Sprintf("%x", digest.Sum(nil))
					}
					if err := binary.Write(out, binary.LittleEndian, uint32(len(hdr))); err != nil {
						return err
					}
					if err := writeChunked(out, hdr, &prog); err != nil {
						return err
					}
					if err := binary.Write(out, binary.LittleEndian, uint64(len(fork))); err != nil {
						return err
					}
					if err := writeChunked(out, fork, &prog); err != nil {
						return err
					}
					if _, err := out.Write(digest.Sum(nil)); err != nil {
						return err
					}
				}
				prog.entries++
				prog.maybeReport(false)
				if transfer != nil {
					if err := transfer.Encode(r); err != nil {
						return err
					}
				}
			}
		case "plain", "logical":
			if kind == 0 {
				if err := tw.WriteHeader(h); err != nil {
					return err
				}
				if h.Typeflag == tar.TypeReg && h.Size > 0 {
					digest := sha256.New()
					_, err := io.CopyN(io.MultiWriter(tw, digest, &prog), e, h.Size)
					r.SHA256 = fmt.Sprintf("%x", digest.Sum(nil))
					if err != nil {
						return fmt.Errorf("%s: %w", name, err)
					}
				}
				prog.entries++
				prog.maybeReport(false)
				if transfer != nil {
					if err := transfer.Encode(r); err != nil {
						return err
					}
				}
			}
		default:
			return fmt.Errorf("unsupported stream mode %q", mode)
		}
		return nil
	})
	if err != nil {
		return err
	}
	prog.maybeReport(true)
	if mode == "stats" {
		return enc.Encode(stats)
	}
	if mode == "compressed" {
		return binary.Write(out, binary.LittleEndian, uint32(0))
	}
	if mode == "plain" || mode == "logical" {
		return tw.Close()
	}
	return nil
}
