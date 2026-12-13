const std = @import("std");

pub const Pair = struct { value: i64, count: i64 };

pub fn parse(allocator: std.mem.Allocator, input: []const u8) ![]Pair {
    // Parses a file that is divided by lines, where each line contains a
    // single number 'n'. After gathering every number, counts the frequencies
    // of each number in that file, obtaining a list of Pairs {n, frequency}.

    var counts = std.AutoHashMap(i64, i64).init(allocator);
    defer counts.deinit();
    var lines = std.mem.splitScalar(u8, input, '\n');

    while (lines.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (trimmed.len == 0) continue;

        const value = try std.fmt.parseInt(i64, trimmed, 10);
        const gop = try counts.getOrPut(value);
        if (gop.found_existing) gop.value_ptr.* += 1 else gop.value_ptr.* = 1;
    }

    const pairs = try allocator.alloc(Pair, counts.count());
    var it = counts.iterator();
    var i: usize = 0;

    while (it.next()) |entry| : (i += 1)
        pairs[i] = .{ .value = entry.key_ptr.*, .count = entry.value_ptr.* };
    return pairs;
}

fn sortPair(asc: bool, a: Pair, b: Pair) bool {
    // Sorting order for Pairs (ascendant or descendant by count)
    return if (asc) a.count < b.count else a.count > b.count;
}

pub fn part1(allocator: std.mem.Allocator, input: []const Pair) !i64 {
    // Obtains the top 3 most frequent numbers, then calculates the
    // product of those 3 numbers
    const copy = try allocator.dupe(Pair, input);
    defer allocator.free(copy);
    std.mem.sort(Pair, copy, false, sortPair);

    var p: i64 = 1;
    for (copy[0..@min(copy.len, 3)]) |pair| p *= pair.value;
    return p;
}

pub fn part2(allocator: std.mem.Allocator, input: []const Pair) !i64 {
    // Obtains the top 3 least frequent numbers, then calculates the
    // product of those 3 numbers
    const copy = try allocator.dupe(Pair, input);
    defer allocator.free(copy);
    std.mem.sort(Pair, copy, true, sortPair);

    var p: i64 = 1;
    for (copy[0..@min(copy.len, 3)]) |pair| p *= pair.value;
    return p;
}

test "day01 matches examples" {
    const allocator = std.testing.allocator;
    const example = "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76\n";
    const parsed = try parse(allocator, example);
    defer allocator.free(parsed);

    const got = try allocator.dupe(Pair, parsed);
    defer allocator.free(got);
    var expected = [_]Pair{
        .{ .value = 43, .count = 5 },
        .{ .value = 45, .count = 2 },
        .{ .value = 55, .count = 1 },
        .{ .value = 57, .count = 6 },
        .{ .value = 76, .count = 4 },
        .{ .value = 78, .count = 3 },
    };

    std.mem.sort(Pair, got, false, sortPair);
    std.mem.sort(Pair, &expected, false, sortPair);

    try std.testing.expectEqualSlices(Pair, &expected, got);
    try std.testing.expectEqual(@as(i64, 186276), try part1(allocator, parsed));
    try std.testing.expectEqual(@as(i64, 193050), try part2(allocator, parsed));
}
