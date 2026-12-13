const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Arena = std.heap.ArenaAllocator;

const testing = std.testing;

const print = std.debug.print;

const getInput = @import("../helper/helper.zig").getInput;

const FILEPATH = "./input/day02.txt";

const DISTANCE_TRAVELED = std.StaticStringMap(usize).initComptime(.{
    .{ "r", 0 },
    .{ "o", 1 },
    .{ "y", 2 },
    .{ "g", 3 },
    .{ "b", 4 },
    .{ "v", 5 },
});

pub fn part01(io: Io, allocator: Allocator, filepath: []const u8) !usize {
    const content = try getInput(io, allocator, filepath);
    defer allocator.free(content);

    var distance: usize = 0;

    for (content) |char| {
        const distance_to_travel = DISTANCE_TRAVELED.get(&[_]u8{char}) orelse break;
        const diff = @as(isize, @intCast(distance_to_travel)) - @as(isize, @intCast(distance)) - 1;
        distance += @as(usize, @intCast(@mod(diff, 6) + 1));
    }

    return distance;
}

test "day02-part01" {
    const io = testing.io;
    const allocator = testing.allocator;

    const res = try part01(io, allocator, FILEPATH);
    print("day 02 - part 01 | Result: {d}\n", .{res});
}

pub fn part02(io: Io, allocator: Allocator, filepath: []const u8) !usize {
    const content = try getInput(io, allocator, filepath);
    defer allocator.free(content);

    const input = std.mem.trim(u8, content, "\r\n");

    var totals: [6]usize = @splat(0);

    for (input) |char| {
        const pos = DISTANCE_TRAVELED.get(&[_]u8{char}).?;
        totals[pos] += 1;
    }

    var total: usize = 0;

    for (totals) |t| {
        total += t*6;
    }

    total -= totals.len - 1;

    return total;
}

test "day 02 - part 02" {
    const io = testing.io;
    const allocator = testing.allocator;

    const res = try part02(io, allocator, FILEPATH);
    print("day 02 - part 02 | Result: {d}\n", .{res});
}
