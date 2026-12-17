from collections.abc import Iterable


class UnicodeRanges:
    def __init__(self, ranges: list[int | tuple[int, int]] | None = None):
        # The ranges are sorted, inclusive, and neither overlap nor touch.
        self._ranges: list[tuple[int, int]] = []
        if ranges is not None:
            self.add_ranges((r, r) if isinstance(r, int) else r for r in ranges)

    def add_ranges(self, ranges: Iterable[tuple[int, int]]):
        """Add ranges (start, end), merging any that overlap or touch."""
        merged: list[tuple[int, int]] = []
        for start, end in sorted([*self._ranges, *((min(s, e), max(s, e)) for s, e in ranges)]):
            if merged and start <= merged[-1][1] + 1:
                if end > merged[-1][1]:
                    merged[-1] = (merged[-1][0], end)
            else:
                merged.append((start, end))
        self._ranges = merged

    def add_ordinals(self, ordinals: Iterable[int]):
        self.add_ranges((ordinal, ordinal) for ordinal in ordinals)

    def get_ranges(self) -> list[tuple[int, int]]:
        return self._ranges

    def merge(self, other):
        self.add_ranges(other.get_ranges())
        return self

    def iter_ordinals(self) -> Iterable[int]:
        for start, end in self._ranges:
            yield from range(start, end + 1)

    def intersect(self, other: 'UnicodeRanges') -> 'UnicodeRanges':
        """Get a new UnicodeRanges that holds the ordinals that are in both ranges."""
        a, b = self._ranges, other._ranges
        result = []
        i = j = 0
        while i < len(a) and j < len(b):
            start = max(a[i][0], b[j][0])
            end = min(a[i][1], b[j][1])
            if start <= end:
                result.append((start, end))
            # Step past whichever range ends first.
            if a[i][1] < b[j][1]:
                i += 1
            else:
                j += 1
        return UnicodeRanges(result)
