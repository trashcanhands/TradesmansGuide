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
projected onto that axis. Same DXT1 format and file size.

Mean per-channel error against the site's original WebP files barely
moves (3.74 to 3.72 on Leather Farming, 3.71 to 3.68 on Wool
Farming), but don't judge the fix by that number: this image set is
mostly smooth sepia/green gradient, which dominates a mean-error
figure and barely differs between the old and new endpoint choice
either way. The actual visible gain is in the text labels and other
sharp detail - blocky and muddy under the old per-channel min/max
endpoints, clean under PCA - confirmed by decoding both versions and
looking at them, not by diffing pixel values. If you're checking a
future re-encode, decode and view it (or diff it against the
previous `.blp`, not against the WebP source) rather than trusting
a mean-error number.

## Source images

Convert from the original `.webp` files on wow-professions.com
(`https://www.wow-professions.com/images/forever/`), not from
screenshots or PNG copies. The shell can't reach the site, so fetch
them through the browser. Leather and Wool Farming are both current
with their WebP originals as of 2026-12-03.

**Resize to 1024px wide before encoding.** Every existing single-tile
map in this addon (Mining, Herbalism, Skinning - check with the
one-liner below) is exactly 1024px or 512px wide; nothing else
appears anywhere in the repo. The site's WebP files are not - they
come down at whatever size wow-professions.com happens to serve
(750x450, 1022x668, 1002x668, ...). Encoding at that native size
produces a `.blp` that decodes to a perfectly clean image in
`blp_decode.py` (so this is easy to miss by checking the decode
alone) but renders with severe diagonal tearing in the actual WoW
client - almost certainly a row-pitch assumption in the client's
texture loader that only holds for power-of-two widths. This is what
the 2026-12-03 Leather/Wool re-encode shipped with, and what
Matthew reported as "still warped" after it. Fixed by resizing every
source image to width=1024 (height scaled to match, `Image.LANCZOS`)
before calling `encode_blp2`, and updating the corresponding `aspect`
value in the `.lua` file to the new exact `width/height` (resizing
preserves the ratio almost exactly, but recompute and round to 4
decimals rather than assuming it's unchanged).

Check the existing width convention yourself before trusting this
paragraph on a future map set:

```bash
python3 -c "
import struct, glob
from collections import Counter
w = Counter()
for f in glob.glob('Maps/*/*.blp'):
    w[struct.unpack('<II', open(f,'rb').read()[12:20])[0]] += 1
print(w)"
```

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
