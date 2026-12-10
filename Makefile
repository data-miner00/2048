# basically a command runner
.PHONY: build run format format-check clean build-meson run-meson

build: build/Makefile
	cmake --build build

build/Makefile:
	cmake -S . -B build

run: build
	./build/2048

clean:
	@rm -rf build builddir

format:
	find . \( -path ./build -o -path ./builddir \) -prune -o \( -name '*.c' -o -name '*.h' \) -print | xargs clang-format -i

format-check:
	find . \( -path ./build -o -path ./builddir \) -prune -o \( -name '*.c' -o -name '*.h' \) -print | xargs clang-format --dry-run --Werror

builddir/build.ninja:
	meson setup builddir

build-meson: builddir/build.ninja
	meson compile -C builddir

run-meson: build-meson
	./builddir/2048
