const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.createModule(.{
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });

    const exe = b.addExecutable(.{
        .name = "2048",
        .root_module = mod,
    });

    mod.addCSourceFiles(.{
        .files = &.{
            "src/main.c",
            "src/io.c",
            "src/board.c",
        },
        .flags = &.{
            "-std=gnu17",
            "-Wall",
            "-Wextra",
            "-Wpedantic",
        },
    });

    b.installArtifact(exe);

    const runCmd = b.addRunArtifact(exe);

    runCmd.step.dependOn(b.getInstallStep());

    if (b.args) |args| {
        runCmd.addArgs(args);
    }

    const runStep = b.step("run", "Run the app");
    runStep.dependOn(&runCmd.step);

    const hello = b.addSystemCommand(&.{ "echo", "hello", "world" });
    const helloStep = b.step("hello", "Print hello world");
    helloStep.dependOn(&hello.step);

    const zigFiles = [_][]const u8{"build.zig"};
    const cFiles = [_][]const u8{ "src/main.c", "src/io.c", "src/board.c", "src/io.h", "src/board.h" };

    const formatZig = b.addFmt(.{
        .paths = &zigFiles,
        .check = false, // we want inplace format
    });

    const formatC = b.addSystemCommand(&.{ "clang-format", "-i" });
    formatC.addArgs(&cFiles);
    const formatStep = b.step("format", "Format the source code");
    formatStep.dependOn(&formatZig.step);
    formatStep.dependOn(&formatC.step);

    const formatZigCheck = b.addFmt(.{
        .paths = &zigFiles,
        .check = true, // we want to check format
    });

    const formatCCheck = b.addSystemCommand(&.{ "clang-format", "--dry-run", "--Werror" });
    formatCCheck.addArgs(&cFiles);
    const formatCheckStep = b.step("format-check", "Check the source code format");
    formatCheckStep.dependOn(&formatZigCheck.step);
    formatCheckStep.dependOn(&formatCCheck.step);

    // std.debug.print("build complete\n", .{});
}
