# PixelCraft

**CSE 402 · Computer Graphics & Image Processing Lab**  
Department of Computer Science & Engineering, Metropolitan University  
Rajib Dab (231-115-103) and Md Monsur Alam (231-115-104)

PixelCraft is a C++ and OpenGL application that converts PNG images into pixel art and shows the result beside the original. Click a block in either image to see how its source pixels become one output color through sampling, color conversion, and palette mapping.

## Run the project

1. Double-click `PixelCraft_Portable.exe` on 64-bit Windows 10 or 11. The built-in football sample opens automatically. No installation is required.
2. Use **+/−** to change block size, **Sample** to compare Average and Center, **Mode** or **Palette** to change colors, and **Grid** to show the block boundaries.
3. Use **Open** to select another PNG and **Save** to export the result as a PNG.

## Submitted files

| File | Purpose |
|---|---|
| `PixelCraft.cpp` | Main C++ source for code review |
| `PixelCraft_Portable.exe` | Standalone Windows application |
| `PixelCraft_CSE402_Presentation.pptx` | Project slides with screenshots and formulas |
| Simulation video (`.mp4`) | Recorded demonstration of the app and its processing steps |

The portable executable runs the project directly. Rebuilding the source also requires the project headers and the C++/FreeGLUT toolchain.
