"""Locate native instruction windows inside selected kext segments."""
from functools import cache

from project.analysis.native_abi import match_instructions


class AnchorMismatch(ValueError):
    pass


def stock_regions(image):
    @cache
    def segments(bundle):
        return {record[2].rstrip(b'\0').decode(): record
                for record, _ in image.kext_segments(bundle)}

    @cache
    def read(bundle, segment):
        record = segments(bundle)[segment]
        return record[3], image.read(record[3], record[6])

    return read


def linked_regions(data, kernel, images):
    @cache
    def read(bundle, segment):
        record = next(s for s in images[bundle].segments if s['name'] == segment)
        address, size = record['vm'], record['size']
        offset = kernel.offset(address, size)
        return address, data[offset:offset + size]

    return read


def locate(records, read):
    addresses = []
    for index, record in enumerate(records):
        bundle, segment = record['bundle'], record['segment']
        try:
            region = read(bundle, segment)
        except (KeyError, StopIteration) as error:
            raise AnchorMismatch(f'{bundle}/{segment} is missing') from error
        matches = match_instructions([region], record['match'])
        if len(matches) != 1:
            raise AnchorMismatch(f'{bundle}/{segment} anchor {index} has {len(matches)} matches')
        addresses.append(matches[0])
    return addresses


def anchored_address(addresses, location):
    return addresses[location['anchor']] + location.get('offset', 0)
