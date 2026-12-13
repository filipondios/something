const std = @import("std");

const Waypoint = struct {
    const Dist = enum(i64) {
        r = 0,
        o = 1,
        y = 2,
        g = 3,
        b = 4,
        v = 5,
    };

    pub fn idx(c: u8) i64 {
        return switch (c) {
            'r' => @bitCast(Dist.r),
            'o' => @bitCast(Dist.o),
            'y' => @bitCast(Dist.y),
            'g' => @bitCast(Dist.g),
            'b' => @bitCast(Dist.b),
            'v' => @bitCast(Dist.v),
            else => @panic("unknown color"),
        };
    }

    pub fn distance(u: u8, v: u8) i64 {
        // Calculates the distance between two waypoits (u,v)
        const modulo = @typeInfo(Dist).@"enum".field_values.len;
        const d = @mod(idx(v) - idx(u), modulo);
        return if (d == 0) modulo else d;
    }
};

pub fn parse(_: std.mem.Allocator, input: []const u8) ![]const u8 {
    // The input is expected to be one single line
    return std.mem.trim(u8, input, " \t\r\n");
}

pub fn part1(_: std.mem.Allocator, input: []const u8) !i64 {
    // Just iterates over a string's chars and calculates the
    // total distance between the Waypoints that represent
    // those chars in the string.
    var actual: u8 = 'r';
    var acc: i64 = 0;

    for (input) |value| {
        acc += Waypoint.distance(actual, value);
        actual = value;
    }
    return acc;
}

const Key = struct { p: u8, d: i64 };
fn sortKeys(_: void, a: u8, b: u8) bool {
    // In order to sort waypoints by distance in the order: r,o,y,g,b,v we make
    // tuples (priority, distance) and sort by priority and then distance.
    const ka: Key = if (a == 'r') .{ .p = 0, .d = 0 } else .{ .p = 1, .d = -Waypoint.idx(a) };
    const kb: Key = if (b == 'r') .{ .p = 0, .d = 0 } else .{ .p = 1, .d = -Waypoint.idx(b) };
    if (ka.p != kb.p) return ka.p < kb.p;
    return ka.d < kb.d;
}

pub fn part2(allocator: std.mem.Allocator, input: []const u8) !i64 {
    // Sorts a string's chars in order to get the string with the biggest
    // distance between waypoints (each char). Then calculates the distance.
    const copy = try allocator.dupe(u8, input);
    defer allocator.free(copy);
    std.mem.sort(u8, copy, {}, sortKeys);
    return part1(allocator, copy);
}

test "day02 matches examples" {
    const allocator = std.testing.allocator;
    try std.testing.expectEqualStrings("roygbv", try parse(allocator, "roygbv"));

    const cases1 = [_]struct { s: []const u8, e: i64 }{
        .{ .s = "obbvb", .e = 16 },
        .{ .s = "roygbv", .e = 11 },
        .{ .s = "vbgyor", .e = 30 },
        .{ .s = "vvvvvv", .e = 35 },
    };

    for (cases1) |c| {
        try std.testing.expectEqual(c.e, try part1(allocator, try parse(allocator, c.s)));
    }

    const cases2 = [_]struct { s: []const u8, e: i64 }{
        .{ .s = "rybryb", .e = 32 },
        .{ .s = "vrvbvg", .e = 33 },
        .{ .s = "groovyyoyo", .e = 55 },
        .{ .s = "roygbvroygbvroygbv", .e = 103 },
    };
    for (cases2) |c| {
        try std.testing.expectEqual(c.e, try part2(allocator, try parse(allocator, c.s)));
    }
}
