from enum import Enum
from typing import Optional

from unicode_ranges import UnicodeRanges


class Compression(Enum):
    P8 = 0x00
    RGBA7 = 0x01
    RGB16 = 0x02
    DXT1 = 0x03
    RGB8 = 0x04
    RGBA8 = 0x05
    NODATA = 0x06
    DXT3 = 0x07
    DXT5 = 0x08
    L8 = 0x09
    G16 = 0x0A
    RRRGGGBBB = 0x0B


class TrueTypeFont:
    def __init__(self, fontname: str, height: int, anti_alias: bool, drop_shadow_x: int, drop_shadow_y: int, u_size: int, v_size: int, x_pad: int, y_pad: int, extend_box_bottom: int, extend_box_top: int, extend_box_left: int, extend_box_right: int, kerning: int, style: int, italic: bool, compression: Compression, resolution: int | None = None, package: str | None = None, group: str | None = None):
        self.package = package
        self.group = group
        self.fontname = fontname
        self.height = height
        self.anti_alias = anti_alias
        self.drop_shadow_x = drop_shadow_x
        self.drop_shadow_y = drop_shadow_y
        self.u_size = u_size
        self.v_size = v_size
        self.x_pad = x_pad
        self.y_pad = y_pad
        self.extend_box_bottom = extend_box_bottom
        self.extend_box_top = extend_box_top
        self.extend_box_left = extend_box_left
        self.extend_box_right = extend_box_right
        self.kerning = kerning
        # This is called the style, but this is really more the "weight".
        self.style = style
        self.italic = italic
        self.resolution = resolution
        self.compression = compression
    
    @property
    def has_drop_shadow(self):
        return self.drop_shadow_x != 0 or self.drop_shadow_y != 0
    
    @property
    def name(self):
        return (f'{self.fontname.replace(" ", "")}'
                        f'{"A" if self.anti_alias else ""}'
                        f'{"D" if self.has_drop_shadow else ""}'
                        f'{"I" if self.italic else ""}'
                        f'{f"W{self.style}" if self.style is not None and self.style != 500 else ""}'
                        f'{self.height}')


class TrueTypeFactory:

    def __init__(self, font: TrueTypeFont, unicode_ranges: UnicodeRanges):
        self.font = font
        self.unicode_ranges = unicode_ranges
        # The name of the file in the package's `Chars` folder that holds the characters to draw.
        self.characters_file_name: str | None = None

    def get_characters_file_contents(self) -> bytes:
        # The engine's characters are 16 bits wide, so characters past the Basic Multilingual Plane are left out.
        contents = ''.join(chr(codepoint) for codepoint in self.unicode_ranges.iter_ordinals() if codepoint < 0x10000)
        return b'\xff\xfe' + contents.encode('utf-16-le')  # Byte-order-mark, then the characters.

    def get_exec_line(self) -> str:
        parts = [
            '#exec NEW TrueTypeFontFactory',
            f'Name={self.font.name}',
            f'FontName="{self.font.fontname}"',
            f'Compression={self.font.compression.value}',
            # usagi's own property: text is drawn at its size, so mipmaps are a third more data that's barely sampled.
            'Mipmaps=0',
        ]

        if self.characters_file_name is not None:
            parts += ['Path=Chars', f'Wildcard={self.characters_file_name}']

        # Only the properties that differ from the factory's defaults are written.
        optional_parts = [
            ('Style', self.font.style, 400),
            ('Height', self.font.height, 16),
            ('USize', self.font.u_size, 256),
            ('VSize', self.font.v_size, 256),
            ('ExtendBoxBottom', self.font.extend_box_bottom, 0),
            ('ExtendBoxTop', self.font.extend_box_top, 0),
            ('ExtendBoxLeft', self.font.extend_box_left, 0),
            ('ExtendBoxRight', self.font.extend_box_right, 0),
            ('Kerning', self.font.kerning, 0),
            ('DropShadowX', self.font.drop_shadow_x, 0),
            ('DropShadowY', self.font.drop_shadow_y, 0),
            ('AntiAlias', int(self.font.anti_alias), 0),
            ('Italic', int(self.font.italic), 0),
            ('XPad', self.font.x_pad, 1),
            ('YPad', self.font.y_pad, 1),
        ]

        parts += [f'{name}={value}' for name, value, default in optional_parts if value != default]

        if self.font.group is not None:
            parts.append(f'Group={self.font.group}')

        return ' '.join(parts)
