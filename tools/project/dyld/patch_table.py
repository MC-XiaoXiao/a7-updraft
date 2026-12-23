"""iOS 13 dyld3 cache patch exports and their uses."""

from dataclasses import dataclass
import struct

from project.dyld.cache import string

# Apple Inc., dyld-750.6 (APSL-2.0), SharedCacheBuilder.cpp:
# _s_neverStubEliminateSymbols, used by addImageArray() for interposable exports.
# https://github.com/apple-oss-distributions/dyld/blob/dyld-750.6/dyld3/shared-cache/SharedCacheBuilder.cpp
ALWAYS_PATCH_SYMBOLS = frozenset({
    '___bzero', '___cxa_atexit', '___cxa_throw', '__longjmp',
    '__objc_autoreleasePoolPop', '_accept', '_access', '_asctime',
    '_asctime_r', '_asprintf', '_atoi', '_atol',
    '_atoll', '_calloc', '_chmod', '_chown',
    '_close', '_confstr', '_ctime', '_ctime_r',
    '_dispatch_after', '_dispatch_after_f', '_dispatch_async', '_dispatch_async_f',
    '_dispatch_barrier_async_f', '_dispatch_group_async', '_dispatch_group_async_f', '_dispatch_source_set_cancel_handler',
    '_dispatch_source_set_event_handler', '_dispatch_sync_f', '_dlclose', '_dlopen',
    '_dup', '_dup2', '_endgrent', '_endpwent',
    '_ether_aton', '_ether_hostton', '_ether_line', '_ether_ntoa',
    '_ether_ntohost', '_fchmod', '_fchown', '_fclose',
    '_fdopen', '_fflush', '_fopen', '_fork',
    '_fprintf', '_free', '_freopen', '_frexp',
    '_frexpf', '_frexpl', '_fscanf', '_fstat',
    '_fstatfs', '_fstatfs64', '_fsync', '_ftime',
    '_getaddrinfo', '_getattrlist', '_getcwd', '_getgrent',
    '_getgrgid', '_getgrgid_r', '_getgrnam', '_getgrnam_r',
    '_getgroups', '_gethostbyaddr', '_gethostbyname', '_gethostbyname2',
    '_gethostent', '_getifaddrs', '_getitimer', '_getnameinfo',
    '_getpass', '_getpeername', '_getpwent', '_getpwnam',
    '_getpwnam_r', '_getpwuid', '_getpwuid_r', '_getsockname',
    '_getsockopt', '_gmtime', '_gmtime_r', '_if_indextoname',
    '_if_nametoindex', '_index', '_inet_aton', '_inet_ntop',
    '_inet_pton', '_initgroups', '_ioctl', '_lchown',
    '_lgamma', '_lgammaf', '_lgammal', '_link',
    '_listxattr', '_localtime', '_localtime_r', '_longjmp',
    '_lseek', '_lstat', '_malloc', '_malloc_create_zone',
    '_malloc_default_purgeable_zone', '_malloc_default_zone', '_malloc_good_size', '_malloc_make_nonpurgeable',
    '_malloc_make_purgeable', '_malloc_set_zone_name', '_mbsnrtowcs', '_mbsrtowcs',
    '_mbstowcs', '_memchr', '_memcmp', '_memcpy',
    '_memmove', '_memset', '_mktime', '_mlock',
    '_mlockall', '_modf', '_modff', '_modfl',
    '_munlock', '_munlockall', '_objc_autoreleasePoolPop', '_objc_setProperty',
    '_objc_setProperty_atomic', '_objc_setProperty_atomic_copy', '_objc_setProperty_nonatomic', '_objc_setProperty_nonatomic_copy',
    '_objc_storeStrong', '_open', '_opendir', '_poll',
    '_posix_memalign', '_pread', '_printf', '_pthread_attr_getdetachstate',
    '_pthread_attr_getguardsize', '_pthread_attr_getinheritsched', '_pthread_attr_getschedparam', '_pthread_attr_getschedpolicy',
    '_pthread_attr_getscope', '_pthread_attr_getstack', '_pthread_attr_getstacksize', '_pthread_condattr_getpshared',
    '_pthread_create', '_pthread_getschedparam', '_pthread_join', '_pthread_mutex_lock',
    '_pthread_mutex_unlock', '_pthread_mutexattr_getprioceiling', '_pthread_mutexattr_getprotocol', '_pthread_mutexattr_getpshared',
    '_pthread_mutexattr_gettype', '_pthread_rwlockattr_getpshared', '_pwrite', '_rand_r',
    '_read', '_readdir', '_readdir_r', '_readv',
    '_readv$UNIX2003', '_realloc', '_realpath', '_recv',
    '_recvfrom', '_recvmsg', '_remquo', '_remquof',
    '_remquol', '_scanf', '_send', '_sendmsg',
    '_sendto', '_setattrlist', '_setgrent', '_setitimer',
    '_setlocale', '_setpwent', '_shm_open', '_shm_unlink',
    '_sigaction', '_sigemptyset', '_sigfillset', '_siglongjmp',
    '_signal', '_sigpending', '_sigprocmask', '_sigwait',
    '_snprintf', '_sprintf', '_sscanf', '_stat',
    '_statfs', '_statfs64', '_strcasecmp', '_strcat',
    '_strchr', '_strcmp', '_strcpy', '_strdup',
    '_strerror', '_strerror_r', '_strlen', '_strncasecmp',
    '_strncat', '_strncmp', '_strncpy', '_strptime',
    '_strtoimax', '_strtol', '_strtoll', '_strtoumax',
    '_tempnam', '_time', '_times', '_tmpnam',
    '_tsearch', '_unlink', '_valloc', '_vasprintf',
    '_vfprintf', '_vfscanf', '_vprintf', '_vscanf',
    '_vsnprintf', '_vsprintf', '_vsscanf', '_wait',
    '_wait$UNIX2003', '_wait3', '_wait4', '_waitid',
    '_waitid$UNIX2003', '_waitpid', '_waitpid$UNIX2003', '_wcslen',
    '_wcsnrtombs', '_wcsrtombs', '_wcstombs', '_wordexp',
    '_write', '_writev', '_writev$UNIX2003', '__ZdaPv',
    '__ZdlPv', '__Znam', '__Znwm',
})


_PAIR = struct.Struct('<II')
_EXPORT = struct.Struct('<4I')
_LOCATION = struct.Struct('<Q')
_HEADER = struct.Struct('<8Q')


@dataclass
class PatchExport:
    offset: int
    name: str
    locations: list[int]


class PatchTable:
    def __init__(self, images):
        self.images = images

    @classmethod
    def read(cls, cache, address_to_offset):
        header, = struct.unpack_from('<Q', cache, 152)
        images, image_count, exports, export_count, locations, location_count, names, names_size = (
            _HEADER.unpack_from(cache, address_to_offset(header)))
        images_at = address_to_offset(images)
        exports_at = address_to_offset(exports)
        locations_at = address_to_offset(locations)
        names_at = address_to_offset(names)
        groups = []
        for i in range(image_count):
            first_export, num_exports = _PAIR.unpack_from(cache, images_at+i*_PAIR.size)
            if first_export+num_exports > export_count:
                raise ValueError('patch export range outside table')
            group = []
            for row in range(first_export, first_export+num_exports):
                target, first_use, count, name = _EXPORT.unpack_from(cache, exports_at+row*_EXPORT.size)
                if first_use+count > location_count:
                    raise ValueError('patch location range outside table')
                symbol = string(cache, names_at+name, names_at+names_size)
                uses = list(struct.unpack_from(f'<{count}Q', cache, locations_at+first_use*_LOCATION.size))
                group.append(PatchExport(target, symbol, uses))
            groups.append(group)
        return cls(groups)

    def find(self, image_index, target_offset):
        return next((entry for entry in self.images[image_index] if entry.offset == target_offset), None)

    def add_use(self, image_index, target_offset, location_offset, addend, symbol):
        if not 0 <= location_offset < 1 << 32 or not -2048 <= addend <= 2047:
            raise ValueError('patch location or addend cannot be encoded')
        entry = self.find(image_index, target_offset)
        if entry is None:
            entry = PatchExport(target_offset, symbol, [])
            self.images[image_index].append(entry)
        location = location_offset | (addend & 0xfff) << 32
        if location not in entry.locations:
            entry.locations.append(location)

    def pack(self, emit):
        """Emit the four arrays, using a callback that returns each unslid VM address."""
        images = bytearray()
        exports = bytearray()
        locations = bytearray()
        names = bytearray()
        name_offsets = {}
        for group in self.images:
            images.extend(_PAIR.pack(len(exports)//_EXPORT.size, len(group)))
            for entry in group:
                if entry.name not in name_offsets:
                    name_offsets[entry.name] = len(names)
                    names.extend(entry.name.encode()+b'\0')
                exports.extend(_EXPORT.pack(entry.offset, len(locations)//_LOCATION.size,
                                            len(entry.locations), name_offsets[entry.name]))
                locations.extend(struct.pack(f'<{len(entry.locations)}Q', *entry.locations))
        names.extend(bytes(-len(names)%4))
        return _HEADER.pack(emit(images), len(images)//_PAIR.size,
                            emit(exports), len(exports)//_EXPORT.size,
                            emit(locations), len(locations)//_LOCATION.size,
                            emit(names), len(names))
