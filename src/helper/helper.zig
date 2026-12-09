const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Arena = std.heap.ArenaAllocator;

const print = std.debug.print;

pub fn getInput(io: Io, allocator: Allocator, filepath: []const u8) ![]u8 {
    const file_size = (try Io.Dir.cwd().statFile(io, filepath, .{})).size;
    const buffer = try allocator.alloc(u8, file_size);
    return try Io.Dir.cwd().readFile(io, filepath, buffer);
}
