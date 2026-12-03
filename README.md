# 2048

Simple 2048 game written in C.

## Build & Run

```
clang-format -i main.c
mkcd build
cmake ..
cmake --build .
./2048
```

### With Zig

```
nix-shell
zig build run
zig fmt --check build.zig
zig build hello # for fun
```
