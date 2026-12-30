// Read selected files from raw or UDIF-wrapped IPSW filesystems without mounting.
package main

import (
	"archive/zip"
	"crypto/sha256"
	"encoding/binary"
	"encoding/json"
	"flag"
	"fmt"
	"io"
	"io/fs"
	"net/http"
	"os"
	"path/filepath"
	"strconv"
	"strings"

	"github.com/deploymenttheory/go-apfs-v2/pkg/apfs"
	"github.com/deploymenttheory/go-apfs-v2/pkg/disk"
	"github.com/deploymenttheory/go-apfs-v2/pkg/hfsplus"
	"howett.net/plist"
)

type remote struct {
	url, cache string
	bytes      int64
	requests   int
}

func (r *remote) ReadAt(p []byte, off int64) (int, error) {
	key := fmt.Sprintf("%x", sha256.Sum256([]byte(fmt.Sprintf("%s:%d:%d", r.url, off, len(p)))))
	cached := filepath.Join(r.cache, key)
	if data, err := os.ReadFile(cached); err == nil {
		return copy(p, data), nil
	}
	req, err := http.NewRequest("GET", r.url, nil)
	if err != nil {
		return 0, err
	}
	req.Header.Set("Range", fmt.Sprintf("bytes=%d-%d", off, off+int64(len(p))-1))
	res, err := http.DefaultClient.Do(req)
	if err != nil {
		return 0, err
	}
	defer res.Body.Close()
	if res.StatusCode != 206 {
		return 0, fmt.Errorf("range response %d", res.StatusCode)
	}
	n, err := io.ReadFull(res.Body, p)
	if err != nil {
		return n, err
	}
	r.bytes += int64(n)
	r.requests++
	if err = os.WriteFile(cached, p[:n], 0644); err != nil {
		return n, err
	}
	return n, nil
}
func check(err error) {
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
}
func cachedImage(image *zip.File, cache string) (*os.File, error) {
	name := filepath.Join(cache, fmt.Sprintf("%s-%08x.raw", filepath.Base(image.Name), image.CRC32))
	if file, err := os.Open(name); !os.IsNotExist(err) {
		return file, err
	}
	if err := os.MkdirAll(cache, 0755); err != nil {
		return nil, err
	}
	input, err := image.Open()
	if err != nil {
		return nil, err
	}
	defer input.Close()
	tmp, err := os.CreateTemp(cache, ".inflate-*")
	if err != nil {
		return nil, err
	}
	defer os.Remove(tmp.Name())
	_, err = io.Copy(tmp, input)
	closeErr := tmp.Close()
	if err != nil {
		return nil, err
	}
	if closeErr != nil {
		return nil, closeErr
	}
	if err := os.Rename(tmp.Name(), name); err != nil {
		return nil, err
	}
	return os.Open(name)
}

// The bundled reader expects ordinary catalog records. Keep a read-only view
// of the sealed catalog for it, leaving file data and the raw image untouched.
type sealedCatalog struct {
	io.ReaderAt
	nodes map[int64][]byte
}

func (c *sealedCatalog) ReadAt(p []byte, off int64) (int, error) {
	if node := c.nodes[off]; node != nil && len(p) == len(node) {
		return copy(p, node), nil
	}
	return c.ReaderAt.ReadAt(p, off)
}

func openSealedCatalog(container *apfs.Container, v *apfs.Volume) {
	le := binary.LittleEndian
	size := int64(v.IOHandle.BlockSize)
	catalog := &sealedCatalog{v.Reader, make(map[int64][]byte)}
	super, err := container.ObjectMapBTree.PhysicalAddressForOID(container.Reader, v.Superblock.OID, container.Superblock.XID)
	check(err)
	var fext [8]byte
	_, err = v.Reader.ReadAt(fext[:], int64(super)*size+1032) // apfs_fext_tree_oid
	check(err)

	// The physical FEXT tree has fixed 16-byte keys and values. Its leaves
	// enumerate each data stream's extents in logical offset order.
	type extent struct{ offset, length, block uint64 }
	extents := make(map[uint64][]extent)
	var walk func(uint64, bool)
	walk = func(block uint64, physical bool) {
		data := make([]byte, size)
		off := int64(block) * size
		_, err := v.Reader.ReadAt(data, off)
		check(err)
		h := apfs.NewBTreeNodeHeader()
		check(h.ReadData(data[apfs.ObjectHeaderSize:]))
		toc := apfs.ObjectHeaderSize + apfs.BTreeNodeHeaderSize + int(h.EntriesDataOffset)
		keys := toc + int(h.EntriesDataSize)
		end := len(data)
		if h.IsRoot() {
			end -= apfs.BTreeInfoSize
		}
		for range h.NumberOfKeys {
			key := data[keys+int(le.Uint16(data[toc:])):]
			if physical {
				value := data[end-int(le.Uint16(data[toc+2:])):]
				toc += 4
				if h.IsLeaf() {
					id := le.Uint64(key)
					extents[id] = append(extents[id], extent{le.Uint64(key[8:]), le.Uint64(value), le.Uint64(value[8:])})
				} else {
					walk(le.Uint64(value), true)
				}
				continue
			}
			value := data[end-int(le.Uint16(data[toc+4:])):]
			length := data[toc+6 : toc+8]
			toc += 8
			if !h.IsLeaf() {
				// Hashed child links contain a root-relative OID followed by the digest.
				oid := v.Superblock.RootTreeOID + le.Uint64(value)
				le.PutUint64(value, oid)
				le.PutUint16(length, 8)
				child, err := v.ObjectMapBTree.PhysicalAddressForOID(v.Reader, oid, v.Superblock.XID)
				check(err)
				walk(child, false)
				continue
			}
			// Cryptex file-info records have a 16-byte key and 35-byte value.
			// Use their space to expose the same stream's FEXT records to go-apfs.
			id := le.Uint64(key) & ((1 << 60) - 1)
			if key[7]>>4 == apfs.FileSystemRecordTypeFileInfo && len(extents[id]) != 0 {
				e := extents[id][0]
				extents[id] = extents[id][1:]
				le.PutUint64(key, id|uint64(apfs.FileSystemRecordTypeFileExtent)<<60)
				le.PutUint64(key[8:], e.offset)
				le.PutUint16(length, 24)
				le.PutUint64(value, e.length)
				le.PutUint64(value[8:], e.block)
				le.PutUint64(value[16:], 0)
			}
		}
		if !physical {
			catalog.nodes[off] = data
		}
	}
	walk(le.Uint64(fext[:]), true)
	root, err := v.ObjectMapBTree.PhysicalAddressForOID(v.Reader, v.Superblock.RootTreeOID, v.Superblock.XID)
	check(err)
	walk(root, false)
	v.Reader = catalog
}

func main() {
	source := flag.String("ipsw", "", "local IPSW or HTTPS URL")
	dmgName := flag.String("dmg", "", "explicit DMG member")
	board := flag.String("board", "", "device class for DMG lookup")
	component := flag.String("component", "OS", "BuildManifest filesystem component")
	excludeFile := flag.String("exclude-file", "", "relative paths to skip, one per line")
	out := flag.String("out", "build/rootfs/files", "destination")
	cache := flag.String("cache", "build/rootfs/range-cache", "HTTP range and inflated image cache")
	list := flag.Bool("list", false, "list requested directories")
	tarOutput := flag.Bool("tar", false, "stream selected APFS files with metadata")
	streamMode := flag.String("stream-mode", "", "stream full APFS rootfs: plain, compressed, logical, inventory, or stats")
	manifestPath := flag.String("manifest", "", "write transferred source metadata JSONL during -stream-mode")
	skipCompressedHash := flag.Bool("skip-compressed-hash", false, "omit per-file logical hashes for compressed stream")
	flag.Parse()
	var reader io.ReaderAt
	var size int64
	var rr *remote
	if strings.HasPrefix(*source, "https://") {
		check(os.MkdirAll(*cache, 0755))
		rr = &remote{url: *source, cache: *cache}
		req, err := http.NewRequest("GET", *source, nil)
		check(err)
		req.Header.Set("Range", "bytes=0-0")
		res, err := http.DefaultClient.Do(req)
		check(err)
		if res.StatusCode != 206 {
			check(fmt.Errorf("range response %d", res.StatusCode))
		}
		size, err = strconv.ParseInt(strings.Split(res.Header.Get("Content-Range"), "/")[1], 10, 64)
		check(err)
		res.Body.Close()
		reader = rr
	} else {
		f, err := os.Open(*source)
		check(err)
		defer f.Close()
		st, err := f.Stat()
		check(err)
		size = st.Size()
		reader = f
	}
	archive, err := zip.NewReader(reader, size)
	check(err)
	if *dmgName == "" && *board != "" {
		data, err := fs.ReadFile(archive, "BuildManifest.plist")
		check(err)
		var manifest struct {
			BuildIdentities []struct {
				Info     struct{ DeviceClass string }
				Manifest map[string]struct{ Info struct{ Path string } }
			}
		}
		_, err = plist.Unmarshal(data, &manifest)
		check(err)
		for _, identity := range manifest.BuildIdentities {
			if identity.Info.DeviceClass == *board {
				*dmgName = identity.Manifest[*component].Info.Path
				break
			}
		}
	}
	var image *zip.File
	for _, f := range archive.File {
		if f.Name == *dmgName {
			image = f
			break
		}
	}
	if image == nil {
		check(fmt.Errorf("DMG %s absent", *dmgName))
	}
	var section io.ReaderAt
	length := int64(image.UncompressedSize64)
	if image.Method == zip.Store {
		start, err := image.DataOffset()
		check(err)
		section = io.NewSectionReader(reader, start, length)
	} else {
		file, err := cachedImage(image, *cache)
		check(err)
		defer file.Close()
		section = file
	}
	const nxsb = 0x4253584e
	sig := make([]byte, 4)
	_, err = section.ReadAt(sig, 32)
	check(err)
	if binary.LittleEndian.Uint32(sig) != nxsb {
		dmg, err := disk.NewDMGReader(section, length, disk.DMGLimits{})
		check(err)
		defer dmg.Close()
		section = dmg
		_, err = section.ReadAt(sig, 32)
		check(err)
	}
	var volume fs.FS
	var apfsVolume *apfs.Volume
	if binary.LittleEndian.Uint32(sig) == nxsb {
		container, err := apfs.Open(section, nil)
		check(err)
		defer container.Close()
		v, err := container.VolumeBySelector("0")
		check(err)
		if v.Superblock.IncompatibleFeaturesFlags&apfs.VolumeIncompatSealedVolume != 0 {
			openSealedCatalog(container, v)
		}
		apfsVolume = v
	} else {
		v, err := hfsplus.New(section)
		check(err)
		volume = v
	}
	if *streamMode != "" {
		if apfsVolume == nil {
			check(fmt.Errorf("stream output requires an APFS image"))
		}
		excludes := make(map[string]bool)
		if *excludeFile != "" {
			data, err := os.ReadFile(*excludeFile)
			check(err)
			for _, line := range strings.Split(string(data), "\n") {
				if name := strings.TrimLeft(strings.TrimSuffix(line, "\r"), "/"); name != "" {
					excludes[name] = true
				}
			}
		}
		roots := flag.Args()
		if len(roots) == 0 {
			roots = []string{"."}
		}
		check(streamAPFS(apfsVolume, roots, excludes, *streamMode, *manifestPath, *skipCompressedHash, os.Stdout))
		return
	}
	if *tarOutput {
		if apfsVolume == nil {
			check(fmt.Errorf("tar output requires an APFS image"))
		}
		check(tarAPFS(apfsVolume, flag.Args(), os.Stdout))
		return
	}
	for _, path := range flag.Args() {
		path = strings.TrimPrefix(path, "/")
		if apfsVolume != nil {
			entry, err := apfsVolume.RootDirectory()
			check(err)
			if path != "." {
				for _, part := range strings.Split(path, "/") {
					entry = apfsChild(entry, part)
				}
			}
			if *list {
				for _, child := range apfsChildren(entry) {
					name, err := child.UTF8Name()
					check(err)
					fmt.Println(filepath.Join(path, name), child.Inode.FileMode&0xf000 == 0x4000)
				}
			} else {
				dumpAPFS(entry, path, *out)
			}
			continue
		}
		if *list {
			entries, err := fs.ReadDir(volume, path)
			check(err)
			for _, e := range entries {
				fmt.Println(filepath.Join(path, e.Name()), e.IsDir())
			}
			continue
		}
		err := fs.WalkDir(volume, path, func(path string, d fs.DirEntry, err error) error {
			if err != nil {
				return err
			}
			target := filepath.Join(*out, path)
			if d.IsDir() {
				return os.MkdirAll(target, 0755)
			}
			check(os.MkdirAll(filepath.Dir(target), 0755))
			input, err := volume.Open(path)
			if err != nil {
				return err
			}
			defer input.Close()
			output, err := os.Create(target)
			if err != nil {
				return err
			}
			n, err := io.Copy(output, input)
			output.Close()
			fmt.Printf("%s %d\n", path, n)
			return err
		})
		check(err)
	}
	if rr != nil {
		record := map[string]any{"url": *source, "bytes_received_this_run": rr.bytes, "requests_this_run": rr.requests}
		data, err := json.MarshalIndent(record, "", "  ")
		check(err)
		check(os.MkdirAll(*out, 0755))
		check(os.WriteFile(filepath.Join(*out, "range-receipt.json"), data, 0644))
		fmt.Println(string(data))
	}
}

// Enumerate names: the upstream indexed name lookup does not resolve these
// iOS 12/13 directory keys, while enumeration returns their actual inodes.
func apfsChildren(entry *apfs.FileEntry) []*apfs.FileEntry {
	count, err := entry.NumberOfSubFileEntries()
	check(err)
	children := make([]*apfs.FileEntry, 0, count)
	for i := 0; i < count; i++ {
		child, err := entry.SubFileEntryByIndex(i)
		check(err)
		children = append(children, child)
	}
	return children
}
func apfsChild(entry *apfs.FileEntry, name string) *apfs.FileEntry {
	for _, child := range apfsChildren(entry) {
		n, err := child.UTF8Name()
		check(err)
		if n == name {
			return child
		}
	}
	check(fmt.Errorf("path component %s absent", name))
	return nil
}
func dumpAPFS(entry *apfs.FileEntry, path, out string) {
	target := filepath.Join(out, path)
	if entry.Inode.FileMode&0xf000 == 0x4000 {
		check(os.MkdirAll(target, 0755))
		for _, child := range apfsChildren(entry) {
			name, err := child.UTF8Name()
			check(err)
			dumpAPFS(child, filepath.Join(path, name), out)
		}
		return
	}
	check(os.MkdirAll(filepath.Dir(target), 0755))
	file, err := os.Create(target)
	check(err)
	size, err := entry.Size()
	check(err)
	n, err := io.CopyN(file, entry, int64(size))
	file.Close()
	check(err)
	fmt.Printf("%s %d\n", path, n)
}
