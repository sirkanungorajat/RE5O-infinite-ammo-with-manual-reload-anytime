#!/bin/sh
# Builds dinput8.dll (32-bit) with MinGW-w64.
# Debian/Ubuntu: sudo apt install gcc-mingw-w64-i686
# Windows: use MSYS2 (pacman -S mingw-w64-i686-gcc) and run this from a MINGW32 shell.
set -e
CC=${CC:-i686-w64-mingw32-gcc}
mkdir -p build
$CC -O2 -Wall -shared -s -static-libgcc -o build/dinput8.dll src/main.c src/dinput8.def \
    -Wl,--enable-stdcall-fixup -Wl,--kill-at
echo "built build/dinput8.dll"
