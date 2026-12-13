const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Arena = std.heap.ArenaAllocator;

const testing = std.testing;

const print = std.debug.print;

comptime {
    _ = @import("days/day_01.zig");
    _ = @import("days/day_02.zig");
}

test {
    testing.refAllDecls(@This());
}
