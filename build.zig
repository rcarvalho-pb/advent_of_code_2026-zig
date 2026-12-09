const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const test_module = b.createModule(.{
        .root_source_file = b.path("src/root.zig"),
        .target = target,
        .optimize = optimize,
    });

    const tests = b.addTest(.{
        .root_module = test_module,
    });

    const run_tests = b.addRunArtifact(tests);

    run_tests.has_side_effects = true;

    const test_step = b.step("test", "Run all tests");
    test_step.dependOn(&run_tests.step);

    // Executa os testes também no zig build padrão.
    b.default_step.dependOn(test_step);
}
