const std = @import("std");
const Io = std.Io;
const Allocator = std.mem.Allocator;
const Arena = std.heap.ArenaAllocator;

const testing = std.testing;

const print = std.debug.print;

const getInput = @import("../helper/helper.zig").getInput;

const Values = struct {
    key: []const u8 = "",
    value: u8 = 0,
};

pub fn part01(io: Io, allocator: Allocator, filepath: []const u8) !u32 {
    const file = try getInput(io, allocator, filepath);
    defer allocator.free(file);

    var map = std.StringHashMap(u8).init(allocator);
    defer map.deinit();

    var iter = std.mem.tokenizeAny(u8, file, "\r\n");

    while(iter.next()) |n| {
        const entry = try map.getOrPut(n);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var result_array: [3]Values = @splat(.{});

    var map_iter = map.iterator();
    while(map_iter.next()) |entry| {
        if (result_array[0].value <= entry.value_ptr.*) {
            result_array[2].value = result_array[1].value;
            result_array[2].key = result_array[1].key;
            result_array[1].key = result_array[0].key;
            result_array[1].value = result_array[0].value;
            result_array[0].key = entry.key_ptr.*;
            result_array[0].value = entry.value_ptr.*;
        } else if (result_array[1].value <= entry.value_ptr.*) {
            result_array[2].value = result_array[1].value;
            result_array[2].key = result_array[1].key;
            result_array[1].key = entry.key_ptr.*;
            result_array[1].value = entry.value_ptr.*;
        } else if (result_array[2].value <= entry.value_ptr.*) {
            result_array[2].key = entry.key_ptr.*;
            result_array[2].value = entry.value_ptr.*;
        }
    }

    var result: u32 = 1;

    for (result_array) |entry| {
        result *= try std.fmt.parseInt(u16, entry.key, 10);
    }

    return result;
}

pub fn part02(io: Io, allocator: Allocator, filepath: []const u8) !u32 {
    const file = try getInput(io, allocator, filepath);
    defer allocator.free(file);

    var map = std.StringHashMap(u8).init(allocator);
    defer map.deinit();

    var iter = std.mem.tokenizeAny(u8, file, "\r\n");

    while(iter.next()) |n| {
        const entry = try map.getOrPut(n);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
    }

    var result_array: [3]Values = @splat(.{.key = "", .value = std.math.maxInt(u8)});

    var map_iter = map.iterator();
    while(map_iter.next()) |entry| {
        if (result_array[0].value >= entry.value_ptr.*) {
            result_array[2].value = result_array[1].value;
            result_array[2].key = result_array[1].key;
            result_array[1].key = result_array[0].key;
            result_array[1].value = result_array[0].value;
            result_array[0].key = entry.key_ptr.*;
            result_array[0].value = entry.value_ptr.*;
        } else if (result_array[1].value >= entry.value_ptr.*) {
            result_array[2].value = result_array[1].value;
            result_array[2].key = result_array[1].key;
            result_array[1].key = entry.key_ptr.*;
            result_array[1].value = entry.value_ptr.*;
        } else if (result_array[2].value >= entry.value_ptr.*) {
            result_array[2].key = entry.key_ptr.*;
            result_array[2].value = entry.value_ptr.*;
        }
    }

    var result: u32 = 1;

    for (result_array) |entry| {
        result *= try std.fmt.parseInt(u16, entry.key, 10);
    }

    return result;
}

test "part01" {
    const io = testing.io;
    const allocator = testing.allocator;
    const filepath = "./input/day01/input.txt";

    const res = try part01(io, allocator, filepath);
    print("day 01 - part 01 | Result: {d}\n", .{res});
}

test "part02" {
    const io = testing.io;
    const allocator = testing.allocator;
    const filepath = "./input/day01/input.txt";

    const res = try part02(io, allocator, filepath);
    print("day 02 - part 02 | Result: {d}\n", .{res});
}
