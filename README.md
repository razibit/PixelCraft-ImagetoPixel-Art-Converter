# PixelCraft

**An interactive PNG-to-pixel-art converter and block inspector**

CSE 402 · Computer Graphics & Image Processing Lab · Metropolitan University

Rajib Dab (231-115-103) and Md Monsur Alam (231-115-104)

PixelCraft displays the original image and its pixel-art result side by side. Select a block in either image to see which source pixels contribute, how their RGB values change, and where the final color is written.

![PixelCraft with the football PNG on the left, its pixel-art result on the right, and the selected source block explained below](docs/screenshots/overview.png)

## Run on Windows

On **64-bit Windows 10 or 11**, double-click `PixelCraft_Portable.exe` if you have the prebuilt file. The football sample opens automatically. The executable includes the sample, FreeGLUT, and the compiler runtime.

To build the portable executable from a clone, use **MinGW-w64 x64 (UCRT)** with `g++`, `windres`, and the FreeGLUT headers and static library available to the toolchain. Run these commands from the repository root in PowerShell.

```powershell
.\build-portable.bat
.\PixelCraft_Portable.exe
```

For the console build, run `build.bat` then `run.bat`. Keep the FreeGLUT DLL on PATH and press Enter at the prompt to open `sample.png`.

## Use the app

| Control | Keyboard | What it does |
|---|---|---|
| **Open** | `O` | Load a local PNG up to 4096 × 4096. An unsuccessful import keeps the current image. |
| **Block − / +** | `-` / `+` or `=` | Set the block size from 1 to 128 source pixels. |
| **Sample** | `A` | Switch between Average and Center sampling. |
| **Mode** | `C` | Cycle Full color, Grayscale, and Black-and-white. |
| **Palette** | `P` | Cycle Off, Retro 64, and the Game Boy-inspired four-shade palette. |
| **Grid** | `G` | Overlay the output block boundaries. |
| **Save** | `S` | Export an RGB PNG at the input dimensions. The portable build lets you choose the destination. |
| **Close** | `Esc` or `Q` | Exit. |

## Follow one block

The two gold outlines mark the same source region. Use **Back**, **Next**, or the stage tabs to follow the calculation. The football sample starts on a 16 × 16 block at **(416, 272)**.

| Stage | What the inspector shows |
|---|---|
| **1 · Source block** | The enlarged patch, its bounds, the pixel count, and one pixel’s PNG values. |
| **2 · Sample color** | The selected pixel’s contribution to the running RGB totals in Average mode, or the exact source coordinate in Center mode. |
| **3 · Color mode** | The sampled RGB, any brightness or threshold calculation, and the resulting RGB. |
| **4 · Palette** | The quantization bins or selected green shade and the final block color. |
| **5 · Fill block** | A side-by-side view of the source patch and solid fill, plus a 3 × 3 neighborhood from the result. |

![Average sampling inspector showing the running RGB additions and the finished average of 224, 136, 129](docs/screenshots/inspect-average.png)

In Average mode, click a pixel in the patch or use **Previous Pixel** and **Next Pixel** to step through the additions. Large blocks are divided into 16 × 16 inspection tiles, while the displayed average still uses the whole block.

<details>
<summary>More inspector screenshots</summary>

**Center sampling.** The pixel at (424, 280) supplies RGB (228, 123, 117).

![Center sampling inspector with the exact source coordinate and RGB swatch](docs/screenshots/inspect-center.png)

**Grayscale.** Weighted brightness 162 becomes (162, 162, 162).

![Color mode inspector showing the weighted brightness calculation](docs/screenshots/inspect-grayscale.png)

**Game Boy palette.** Brightness 162 falls in the 128–191 range and selects the third shade.

![Palette inspector with the four greens and the chosen shade outlined](docs/screenshots/inspect-palette.png)

**Fill block.** The chosen RGB fills all 256 positions in the selected block.

![Fill block inspector with the source patch, solid fill, and highlighted output neighborhood](docs/screenshots/inspect-fill.png)

**PNG transparency.** A separate test image shows how a source pixel with partial opacity is blended onto white before sampling.

![Source block inspector showing a translucent pixel’s RGBA values and the white-blend calculation](docs/screenshots/inspect-alpha.png)

</details>

## Compare the results

Each comparison uses the same football image and changes one control. The default settings are **16 px · Average · Full color · Palette Off · Grid Off**.

**Block size.** Larger blocks retain less detail. Partial blocks at the right and bottom use the pixels inside the image.

![Same football image rendered with 8, 16, and 32 pixel blocks](docs/screenshots/block-size.png)

**Sampling.** Average uses every pixel in the block. Center uses one pixel. On the selected block, the two methods give RGB **(224, 136, 129)** and **(228, 123, 117)** respectively.

![Average and Center outputs at the same 16 pixel block size](docs/screenshots/sampling-methods.png)

**Color mode.** Compare the sampled RGB, weighted grayscale, and the two-level threshold result.

![Full color, grayscale, and black-and-white outputs](docs/screenshots/color-modes.png)

**Palette.** Retro 64 maps each channel to one of four levels. The Game Boy-inspired palette maps brightness to one of four greens.

![The same output with the palette off, Retro 64 applied, and the Game Boy palette applied](docs/screenshots/palettes.png)

**Grid.** Turning it on reveals block boundaries. Both settings export the same PNG pixels.

![The pixel-art image with the grid off on the left and on on the right](docs/screenshots/grid-overlay.png)

## Implementation

```text
Read PNG → composite onto white → sample each block → apply color mode → apply palette → fill RGB output
```

| Operation | Rule |
|---|---|
| Block bounds | Snap the selected position down to a multiple of the block size on each axis. Clip the block to the image edges. |
| Average | Sum each channel across the block, then divide by its actual pixel count using integer division. |
| Center | Read the pixel at `(x + width / 2, y + height / 2)` using integer division. |
| Color mode | Full color preserves RGB. Grayscale sets all channels to `Y = floor((77R + 150G + 29B + 128) / 256)`. Black-and-white uses 255 for `Y ≥ 128` and 0 otherwise. |
| Palette | Off preserves the color-mode result. Retro 64 uses `85 × floor(channel / 64)`. Game Boy uses `floor(Y / 64)` to index four shades, using the RGB from the color-mode stage to calculate `Y`. |

[`BlockProcessing.h`](BlockProcessing.h) contains the image processing. The inspector and output generation call the same block-color function. [`PixelCraft.cpp`](PixelCraft.cpp) handles the FreeGLUT window, OpenGL rendering, interaction, and PNG file I/O. The preview draws from the same RGB buffer that **Save** writes, so selection outlines and grid lines stay on screen.

The football sample is an Adobe Stock preview supplied with the project. PNG I/O uses [stb](third_party), and the portable build includes the [FreeGLUT notice](third_party/freeglut-COPYING.txt).
