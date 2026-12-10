# 2048

Simple 2048 game written in C.

## Build & Run

```
make run
make format
```

### With Zig

```
nix-shell
zig build run
zig build format
zig build hello # for fun
```

### With Meson

```
meson setup builddir
meson compile -C builddir
./builddir/2048
```

Or

```
make clean && make run-meson
```

### With Nix flakes

```
nix run       # build and start the game
nix build     # build only; the game lands in ./result/bin/2048
nix develop   # dev shell, same tools as nix-shell
```

## References

- [Zig](https://ziglang.org/)
- [Meson](https://mesonbuild.com/index.html)
