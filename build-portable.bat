@echo off
setlocal
cd /d "%~dp0"
if not exist build mkdir build
windres PixelCraft.rc --output-format=coff --output=build\PixelCraft-resources.o
if errorlevel 1 exit /b 1
g++ -std=c++17 -O2 -Wall -Wextra -static -s -mwindows -DFREEGLUT_STATIC -DPIXELCRAFT_PORTABLE -isystem third_party PixelCraft.cpp third_party/freeglut_ucrt_compat.cpp build\PixelCraft-resources.o -o PixelCraft_Portable.exe -l:libfreeglut.a -lopengl32 -lglu32 -lcomdlg32 -lgdi32 -lwinmm
if errorlevel 1 exit /b 1
echo Built PixelCraft_Portable.exe for 64-bit Windows.
