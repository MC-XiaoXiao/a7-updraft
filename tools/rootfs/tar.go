package main

import (
	"archive/tar"
	"fmt"
	"io"
	"path"
	"strings"
	"time"

	"github.com/deploymenttheory/go-apfs-v2/pkg/apfs"
)

func tarAPFS(volume *apfs.Volume, names []string, stream io.Writer) error {
	output := tar.NewWriter(stream)
	for i, name := range names {
		names[i] = path.Clean(strings.TrimPrefix(name, "/"))
	}
	err := walkAPFS(volume, names, nil, func(entry *apfs.FileEntry, header *tar.Header, _ streamRecord) error {
		if err := output.WriteHeader(header); err != nil {
			return err
		}
		if header.Size > 0 {
			_, err := io.CopyN(output, entry, header.Size)
			return err
		}
		return nil
	})
	if err != nil {
		return err
	}
	return output.Close()
}

func walkAPFS(volume *apfs.Volume, roots []string, excludes map[string]bool, visit func(*apfs.FileEntry, *tar.Header, streamRecord) error) error {
	root, err := volume.RootDirectory()
	if err != nil {
		return err
	}
	links := map[uint64]string{}

	var walk func(*apfs.FileEntry, string) error
	walk = func(e *apfs.FileEntry, name string) error {
		if excludes[strings.TrimPrefix(name, "/")] {
			return nil
		}
		inode := e.Inode
		r := streamRecord{
			Path: name,
			UID:  inode.OwnerIdentifier,
			GID:  inode.GroupIdentifier,
			Mode: inode.FileMode,
		}
		h := &tar.Header{
			Name:    name,
			Uid:     int(r.UID),
			Gid:     int(r.GID),
			Mode:    int64(r.Mode & 07777),
			ModTime: time.Unix(0, int64(inode.ModificationTime)),
			Format:  tar.FormatPAX,
		}
		switch inode.FileMode & 0170000 {
		case 0040000:
			h.Typeflag = tar.TypeDir
		case 0120000:
			h.Typeflag = tar.TypeSymlink
			r.Link, err = e.SymbolicLinkTarget()
			if err != nil {
				return fmt.Errorf("%s: %w", name, err)
			}
			h.Linkname = r.Link
		case 0100000:
			h.Typeflag = tar.TypeReg
			size, err := e.Size()
			if err != nil {
				return fmt.Errorf("%s: %w", name, err)
			}
			h.Size = int64(size)
			r.Size = h.Size
			if previous, ok := links[inode.Identifier]; ok {
				h.Typeflag = tar.TypeLink
				h.Linkname = previous
				h.Size = 0
			} else {
				links[inode.Identifier] = name
			}
		case 0020000:
			h.Typeflag = tar.TypeChar
			h.Devmajor = int64(inode.DeviceIdentifier >> 24)
			h.Devminor = int64(inode.DeviceIdentifier & 0xffffff)
		case 0060000:
			h.Typeflag = tar.TypeBlock
			h.Devmajor = int64(inode.DeviceIdentifier >> 24)
			h.Devminor = int64(inode.DeviceIdentifier & 0xffffff)
		case 0010000:
			h.Typeflag = tar.TypeFifo
		default:
			return fmt.Errorf("%s: unsupported mode %o", name, inode.FileMode)
		}
		if err := visit(e, h, r); err != nil {
			return err
		}
		if h.Typeflag == tar.TypeDir {
			n, err := e.NumberOfSubFileEntries()
			if err != nil {
				return err
			}
			for i := 0; i < n; i++ {
				item, err := e.SubFileEntryByIndex(i)
				if err != nil {
					return err
				}
				s, err := item.UTF8Name()
				if err != nil {
					return err
				}
				if err := walk(item, path.Join(name, s)); err != nil {
					return err
				}
			}
		}
		return nil
	}

	resolved := map[string]*apfs.FileEntry{".": root}
	for _, name := range roots {
		name = strings.TrimPrefix(name, "/")
		if name == "" {
			name = "."
		}
		entry := root
		if name != "." {
			prefix := ""
			for _, part := range strings.Split(name, "/") {
				prefix = path.Join(prefix, part)
				if cached, ok := resolved[prefix]; ok {
					entry = cached
					continue
				}
				entry = apfsChild(entry, part)
				resolved[prefix] = entry
			}
		}
		if err := walk(entry, name); err != nil {
			return err
		}
	}
	return nil
}
