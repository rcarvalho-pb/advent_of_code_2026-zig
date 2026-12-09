const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Arena = std.heap.ArenaAllocator;

const print = std.debug.print;

const part02 = @import("days/day_01.zig").part02;

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;

    const result = try part02(io, gpa, "./input/day01/input.txt");
    print("result: {d}\n", .{result});
}
