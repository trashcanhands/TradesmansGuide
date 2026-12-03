"""
Decode mip 0 (the full-resolution image) of a BLP2/DXT1 file back to PNG,
for visually checking a map conversion before committing it.

Only handles BLP2 + DXT1 (colorFormat=2, pixelFormat=0), since that's the
only format this addon's blp_encode.py produces, and the only format
every existing Maps/*/*.blp file in this repo uses.

Usage:
    python3 blp_decode.py source.blp out.png
"""
import struct
import sys

from PIL import Image


def _unpack565(v):
    r = (v >> 11) & 0x1F
    g = (v >> 5) & 0x3F
    b = v & 0x1F
    r = (r << 3) | (r >> 2)
    g = (g << 2) | (g >> 4)
    b = (b << 3) | (b >> 2)
    return r, g, b


def decode_blp2_mip0(path, out_png):
    with open(path, "rb") as f:
        data = f.read()
    assert data[:4] == b"BLP2", f"not a BLP2 file: {path}"
    w, h = struct.unpack("<II", data[12:20])
    offsets = struct.unpack("<16I", data[20:84])
    sizes = struct.unpack("<16I", data[84:148])
    off0 = offsets[0]
    size0 = sizes[0]
    block_data = data[off0:off0 + size0]

    bw = (w + 3) // 4
    bh = (h + 3) // 4

    img = Image.new("RGB", (bw * 4, bh * 4))
    pos = 0
    for by in range(bh):
        for bx in range(bw):
            c0, c1, idx = struct.unpack("<HHI", block_data[pos:pos + 8])
            pos += 8
            r0, g0, b0 = _unpack565(c0)
            r1, g1, b1 = _unpack565(c1)
            if c0 > c1:
                colors = [
                    (r0, g0, b0),
                    (r1, g1, b1),
                    ((2 * r0 + r1) // 3, (2 * g0 + g1) // 3, (2 * b0 + b1) // 3),
                    ((r0 + 2 * r1) // 3, (g0 + 2 * g1) // 3, (b0 + 2 * b1) // 3),
                ]
            else:
                colors = [
                    (r0, g0, b0),
                    (r1, g1, b1),
                    ((r0 + r1) // 2, (g0 + g1) // 2, (b0 + b1) // 2),
                    (0, 0, 0),
                ]
            for i in range(16):
                ci = (idx >> (i * 2)) & 0x3
                px = bx * 4 + (i % 4)
                py = by * 4 + (i // 4)
                img.putpixel((px, py), colors[ci])

    img = img.crop((0, 0, w, h))
    img.save(out_png)
    print(f"decoded {w}x{h} -> {out_png}")
    return img


if __name__ == "__main__":
    decode_blp2_mip0(sys.argv[1], sys.argv[2])
