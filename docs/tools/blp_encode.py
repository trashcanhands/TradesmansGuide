"""
Encode a PNG (or any Pillow-readable image) into a BLP2 / DXT1 texture
for use as a TradeGuide map image.

Why this exists: BLP is Blizzard's proprietary WoW texture format, and
there's no maintained off-the-shelf Python or Node library that can
*write* a compressed BLP2 (only a couple that can read one). This is a
small, dependency-light (Pillow + NumPy only) encoder built specifically
for this addon's map screenshots.

Format produced: BLP2, colorFormat=2 (DXT), pixelFormat=0 (DXT1, no
alpha), with a full mip chain (box-filter downsampled) down to 1x1.
This matches the format every other map in Maps/*/ already uses, so
output files are drop-in compatible - same loader path in TradeGuide.lua,
same typical file size for a given resolution.

Quality note: DXT1 compresses each 4x4 pixel block down to two 16-bit
endpoint colors plus 2 bits/pixel to interpolate between them. The
*choice* of those two endpoint colors is what determines quality, and a
naive encoder (independent per-channel min/max - i.e. an axis-aligned
box around the block's colors) produces visibly blocky, muddy output on
detailed, low-contrast images like parchment-style map screenshots -
reported as maps looking "warped" (2026-12-02/03 session). This encoder
instead finds each block's principal color axis via PCA (power
iteration on the 3x3 covariance matrix) and places the endpoints at the
block's min/max projection along *that* axis. Same DXT1 bitstream
format, same file size, much better fit to the actual color variation
in each block. See docs/tools/README.md for a before/after comparison
and how this was diagnosed.

Usage:
    python3 blp_encode.py source.png dest.blp
    python3 blp_encode.py --batch map1.png=dest1.blp map2.png=dest2.blp

Dependencies: Pillow, NumPy (pip install --break-system-packages pillow numpy)
"""
import argparse
import struct
import sys

import numpy as np
from PIL import Image


def _rgb565(r, g, b):
    r = np.clip(r, 0, 255).astype(np.int64)
    g = np.clip(g, 0, 255).astype(np.int64)
    b = np.clip(b, 0, 255).astype(np.int64)
    return ((r >> 3) << 11) | ((g >> 2) << 5) | (b >> 3)


def _unpack565_scalar(v):
    r = (v >> 11) & 0x1F
    g = (v >> 5) & 0x3F
    b = v & 0x1F
    r = (r << 3) | (r >> 2)
    g = (g << 2) | (g >> 4)
    b = (b << 3) | (b >> 2)
    return r, g, b


def _box_downsample(img):
    w, h = img.size
    nw = max(1, w // 2)
    nh = max(1, h // 2)
    return img.resize((nw, nh), Image.BOX)


def _encode_mip_dxt1(img):
    w, h = img.size
    pw = ((w + 3) // 4) * 4
    ph = ((h + 3) // 4) * 4
    if (pw, ph) != (w, h):
        arr_src = np.array(img.convert("RGBA"))
        arr_dst = np.zeros((ph, pw, 4), dtype=np.uint8)
        arr_dst[:h, :w] = arr_src
        if ph > h:
            arr_dst[h:, :w] = arr_src[-1:, :]
        if pw > w:
            arr_dst[:, w:] = arr_dst[:, w - 1:w]
        img = Image.fromarray(arr_dst, "RGBA")

    arr = np.array(img.convert("RGB"), dtype=np.float64)
    bh, bw = ph // 4, pw // 4

    blocks = arr.reshape(bh, 4, bw, 4, 3).transpose(0, 2, 1, 3, 4).reshape(bh, bw, 16, 3)

    mean = blocks.mean(axis=2, keepdims=True)
    centered = blocks - mean

    cov = np.einsum("...ni,...nj->...ij", centered, centered)

    nblocks = bh * bw
    cov_flat = cov.reshape(nblocks, 3, 3)
    vec = np.ones((nblocks, 3), dtype=np.float64)
    for _ in range(8):
        vec = np.einsum("nij,nj->ni", cov_flat, vec)
        norm = np.linalg.norm(vec, axis=1, keepdims=True)
        norm[norm == 0] = 1.0
        vec = vec / norm

    centered_flat = centered.reshape(nblocks, 16, 3)
    proj = np.einsum("nki,ni->nk", centered_flat, vec)

    imax = proj.argmax(axis=1)
    imin = proj.argmin(axis=1)
    blocks_flat = blocks.reshape(nblocks, 16, 3)
    cmax = blocks_flat[np.arange(nblocks), imax]
    cmin = blocks_flat[np.arange(nblocks), imin]

    flat_mask = (proj.max(axis=1) - proj.min(axis=1)) < 1e-6
    if flat_mask.any():
        cmax[flat_mask] = blocks_flat[flat_mask].max(axis=1)
        cmin[flat_mask] = blocks_flat[flat_mask].min(axis=1)

    c0 = _rgb565(cmax[:, 0], cmax[:, 1], cmax[:, 2])
    c1 = _rgb565(cmin[:, 0], cmin[:, 1], cmin[:, 2])

    out = bytearray(nblocks * 8)
    for n in range(nblocks):
        v0, v1 = int(c0[n]), int(c1[n])
        if v0 == v1:
            out[n * 8:n * 8 + 8] = struct.pack("<HHI", v0, v1, 0)
            continue
        if v0 < v1:
            v0, v1 = v1, v0
        r0, g0, b0 = _unpack565_scalar(v0)
        r1, g1, b1 = _unpack565_scalar(v1)
        colors = np.array([
            [r0, g0, b0],
            [r1, g1, b1],
            [(2 * r0 + r1) // 3, (2 * g0 + g1) // 3, (2 * b0 + b1) // 3],
            [(r0 + 2 * r1) // 3, (g0 + 2 * g1) // 3, (b0 + 2 * b1) // 3],
        ], dtype=np.float64)
        px = blocks_flat[n]
        d = ((px[:, None, :] - colors[None, :, :]) ** 2).sum(axis=2)
        idxs = d.argmin(axis=1)
        idx_bits = 0
        for i, ci in enumerate(idxs):
            idx_bits |= int(ci) << (i * 2)
        out[n * 8:n * 8 + 8] = struct.pack("<HHI", v0, v1, idx_bits)

    return bytes(out)


def encode_blp2(src_path, dst_path, max_mips=True):
    """Encode src_path (any Pillow-readable image) to a BLP2/DXT1 file at dst_path.

    Returns (width, height, mip_count, file_size_bytes).
    """
    img = Image.open(src_path).convert("RGBA")
    w, h = img.size

    if w not in (512, 1024):
        print(
            f"warning: {src_path} is {w}px wide. Every existing single-tile "
            f"map in this addon is 512 or 1024px wide; other widths have "
            f"rendered with diagonal tearing in the real WoW client even "
            f"though they decode cleanly here. Resize the source to 1024 "
            f"wide (height scaled to match) before encoding unless you've "
            f"confirmed this client handles other widths fine. "
            f"See docs/tools/README.md.",
            file=sys.stderr,
        )

    mips = [img]
    if max_mips:
        cur = img
        while (cur.size[0] > 1 or cur.size[1] > 1) and len(mips) < 16:
            cur = _box_downsample(cur)
            mips.append(cur)
    mips = mips[:16]

    mip_data = [_encode_mip_dxt1(m) for m in mips]

    header_size = 20 + 16 * 4 + 16 * 4 + 1024
    offsets = [0] * 16
    sizes = [0] * 16
    cursor = header_size
    for i, data in enumerate(mip_data):
        offsets[i] = cursor
        sizes[i] = len(data)
        cursor += len(data)

    out = bytearray()
    out += b"BLP2"
    out += struct.pack("<I", 1)
    out += bytes([2, 0, 0, 1 if len(mips) > 1 else 0])
    out += struct.pack("<II", w, h)
    out += struct.pack("<16I", *offsets)
    out += struct.pack("<16I", *sizes)
    out += bytes(1024)
    for data in mip_data:
        out += data

    with open(dst_path, "wb") as f:
        f.write(out)

    return w, h, len(mips), len(out)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", nargs="?", help="Source image path")
    parser.add_argument("dest", nargs="?", help="Destination .blp path")
    parser.add_argument(
        "--batch", nargs="+", metavar="SRC=DST",
        help="Batch mode: one or more src.png=dest.blp pairs",
    )
    args = parser.parse_args()

    pairs = []
    if args.batch:
        for item in args.batch:
            src, dst = item.split("=", 1)
            pairs.append((src, dst))
    elif args.source and args.dest:
        pairs.append((args.source, args.dest))
    else:
        parser.error("Provide source+dest, or --batch src=dst ...")

    for src, dst in pairs:
        w, h, nmips, size = encode_blp2(src, dst)
        print(f"{dst}: {w}x{h}, {nmips} mips, {size} bytes")


if __name__ == "__main__":
    main()
