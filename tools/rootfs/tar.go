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
	root, err := volume.RootDirectory()
	if err != nil {
		return err
	}
	output := tar.NewWriter(stream)
	links := make(map[uint64]string)
	resolved := map[string]*apfs.FileEntry{".": root}
	for _, name := range names {
		name = path.Clean(strings.TrimPrefix(name, "/"))
		entry, prefix := root, "."
		for _, part := range strings.Split(name, "/") {
			prefix = path.Join(prefix, part)
			if item, exists := resolved[prefix]; exists {
				entry = item
				continue
			}
			entry = apfsChild(entry, part)
			resolved[prefix] = entry
		}
		if err := writeEntry(output, entry, name, links); err != nil {
			return fmt.Errorf("%s: %w", name, err)
		}
	}
	return output.Close()
}

func writeEntry(output *tar.Writer, entry *apfs.FileEntry, name string, links map[uint64]string) error {
	inode := entry.Inode
	header := &tar.Header{Name: name, Uid: int(inode.OwnerIdentifier), Gid: int(inode.GroupIdentifier),
		Mode: int64(inode.FileMode & 07777), ModTime: time.Unix(0, int64(inode.ModificationTime)), Format: tar.FormatPAX}
	var err error
	switch inode.FileMode & 0170000 {
	case 0040000:
		header.Typeflag = tar.TypeDir
	case 0120000:
		header.Typeflag = tar.TypeSymlink
		header.Linkname, err = entry.SymbolicLinkTarget()
	case 0100000:
		header.Typeflag = tar.TypeReg
		if previous, exists := links[inode.Identifier]; exists {
			header.Typeflag, header.Linkname = tar.TypeLink, previous
		} else {
			var size uint64
			size, err = entry.Size()
			header.Size = int64(size)
			links[inode.Identifier] = name
		}
	default:
		return fmt.Errorf("%s: unsupported mode %o", name, inode.FileMode)
	}
	if err != nil {
		return err
	}
	if err := output.WriteHeader(header); err != nil {
		return err
	}
	if header.Size > 0 {
		_, err = io.CopyN(output, entry, header.Size)
		return err
	}
	if header.Typeflag == tar.TypeDir {
		for _, child := range apfsChildren(entry) {
			label, err := child.UTF8Name()
			if err != nil {
				return err
			}
			if err := writeEntry(output, child, path.Join(name, label), links); err != nil {
				return err
			}
		}
	}
	return nil
}
