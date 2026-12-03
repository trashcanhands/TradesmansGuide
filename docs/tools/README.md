# Map image conversion tooling

TradeGuide's zone maps are BLP2/DXT1 textures (`Maps/<Profession>/<Zone>.blp`),
the format WoW itself uses for UI textures. There's no good off-the-shelf
Python or Node library that can *write* a compressed BLP2 file (a couple
can read one), so this addon's map conversions use two small scripts in
this folder instead of any third-party package:

- **`blp_encode.py`** - PNG (or any Pillow-readable image) -> BLP2/DXT1,
  with a full mip chain. This is the one and only tool that should be
  used to add or replace a zone map image in `Maps/`.
- **`blp_decode.py`** - BLP2/DXT1 -> PNG (mip 0 only), for visually
  checking a conversion's output before committing it.

This folder is excluded from the packaged addon zip (see `.pkgmeta`'s
`ignore: docs`), so it never ships to players - dev tooling only.

## Why a custom encoder

Dependencies are just Pillow + NumPy:

```bash
pip install --break-system-packages pillow numpy
```

An earlier version of `blp_encode.py` (built 2026-12-01/02, since
replaced) picked each DXT1 block's two endpoint colors by independent
per-channel min/max - effectively an axis-aligned box around the
block's actual colors. That's a known-weak approach: on detailed,
low-contrast images (this addon's parchment-style map screenshots,
lots of subtle sepia/green gradients plus small text labels) it
produces visibly blocky, muddy output. Matthew reported this as the
Wool/Leather Farming maps looking "super warped" (2026-12-02/03
session) - decoding and diffing the shipped files against his
original screenshots confirmed there was no actual stretching or
wrong-zone mixup, just bad compression.

The current `blp_encode.py` instead finds each block's principal
color axis via PCA (power iteration on the 3x3 color covariance
matrix) and places the two endpoints at the block's min/max color
projected onto *that* axis, instead of a per-channel box. Same DXT1
bitstream format, same file size (DXT1 is always a fixed 8
bytes/block, regardless of how the two endpoint colors are chosen),
dramatically better fit to each block's actual color variation. All
13 Wool Farming maps were re-encoded with this version on 2026-12-03
with no file-size change (5,844,748 bytes total, before and after).

**Every other map in `Maps/*/` (Mining, Skinning, etc.) was built
with the older, weaker per-channel-box encoder**, and most likely has
the same blockiness under close inspection - it just hadn't been
flagged yet as of 2026-12-03. Leather Farming also still needs
fresh source PNGs from Matthew before it can get the same re-encode
(its maps currently have *two* problems: the aspect-ratio bug fixed
in commit `a009ad5`, which is independent of this, plus likely this
same compression-quality issue, not yet addressed since no clean
source images were available for it at the time).

## Usage

Single file:

```bash
python3 docs/tools/blp_encode.py source.png Maps/WoolFarming/Ashenvale.blp
```

Batch (several zones at once):

```bash
python3 docs/tools/blp_encode.py --batch \
    zone1.png=Maps/WoolFarming/Zone1.blp \
    zone2.png=Maps/WoolFarming/Zone2.blp
```

Source image dimensions are used as-is (not resized) - crop/pad the
source to the dimensions you want *before* encoding, then set that
zone's `aspect` value in the corresponding `.lua` file to match
(width / height), the same way every other zone entry in that file
does. Do not leave a blanket `aspect = <value>` applied to every zone
regardless of its actual image size - that was the root cause of the
Leather Farming aspect bug fixed in `a009ad5`.

Verify before committing:

```bash
python3 docs/tools/blp_decode.py Maps/WoolFarming/Ashenvale.blp /tmp/check.png
```

Then look at `/tmp/check.png` (or diff it against the source PNG) to
confirm the conversion looks right before committing the `.blp`.

## BLP2/DXT1 format notes (for anyone extending these scripts)

- Magic `BLP2`, version `1` (uint32).
- Byte 8 = colorFormat (`2` = DXT), byte 9 = alphaBits (`0`, no alpha
  channel), byte 10 = pixelFormat (`0` = DXT1), byte 11 = hasMips.
- uint32 width, height.
- 16 uint32 mip offsets, then 16 uint32 mip sizes (unused mip slots
  are left zero).
- 1024-byte palette block (unused for DXT, present but ignored -
  still required to be there for the header layout to be valid).
- Mip 0 data starts right after that fixed header; each subsequent
  mip is a 2x box-downsample of the previous one, encoded the same
  way, down to 1x1.
- Each DXT1 block is 8 bytes: two RGB565 colors (`c0`, `c1`, little
  endian uint16 each) then a uint32 of 16x 2-bit indices (bits
  `i*2..i*2+1` select pixel `i`'s color, raster order within the
  4x4 block). If `c0 > c1` (as a raw uint16), the block uses the
  4-color (opaque) interpolation mode this addon always uses; the
  3-color + transparent mode (`c0 <= c1`) is never produced by
  `blp_encode.py` since these textures have no alpha.
