const std = @import("std");

pub fn parse(allocator: std.mem.Allocator, input: []const u8) ![][]const u8 {
    var lines = std.ArrayList([]const u8).empty;
    errdefer lines.deinit(allocator);
    var it = std.mem.splitScalar(u8, input, '\n');

    while (it.next()) |line| {
        const trimmed = std.mem.trim(u8, line, " \t\r");
        if (trimmed.len == 0) continue;
        try lines.append(allocator, trimmed);
    }
    return lines.toOwnedSlice(allocator);
}

pub fn part1(_: std.mem.Allocator, input: [][]const u8) !usize {
    // Calculates the amount of squares in a map (matrix of characters).
    // Squares are constructed by four '#'. Maps of 1, 2 & 5 squares:
    // #...#    #..#    #.#.#
    // .....    .##.    .....
    // .....    .##.    #.#.#
    // .....    #..#    .....
    // #...#            #.#.#

    var square_count: usize = 0;
    const rows = input.len;
    const cols = input[0].len;

    for (0..rows - 1) |i| {
        for (0..cols - 1) |j| {
            if (input[i][j] != '#')
                continue;

            for (1..@min(rows - i, cols - j)) |off| {
                if (input[i + off][j] == '#' and input[i][j + off] == '#' and
                    input[i + off][j + off] == '#')
                    square_count += 1;
            }
        }
    }
    return square_count;
}

pub fn part2(_: std.mem.Allocator, input: [][]const u8) !usize {
    // Same as part1, but this time we have to detect rotated squares too.
    // Squares can be rotated by a vector (u,v). In order to detect a rotated
    // square we have to add to each (i,j) '#' character the vectors (u,v),
    // (v,-u) and (-u,-v) incrementaly in order to get each vertex. Some
    // maps with 1, 5 & 6 squares:
    //
    // .#...    #.###    ..#....
    // ....#    .##.#    ....#..
    // .....    ##.##    .#....#
    // #....    .#.#.    ...#...
    // ...#.    .##.#    #....#.
    //                   ..#....
    //                   ....#..

    var square_count: usize = 0;
    const rows = input.len;
    const cols = input[0].len;

    for (0..rows - 1) |i| {
        for (0..cols - 1) |j| {
            if (input[i][j] != '#')
                continue;

            for (0..@min(j, rows - 2 - i) + 1) |u| {
                for (1..@min(cols - 1 - j, rows - 1 - i - u) + 1) |v| {
                    var vec = .{ i + u, j + v };
                    if (input[vec.@"0"][vec.@"1"] != '#')
                        continue;

                    vec = .{ vec.@"0" + v, vec.@"1" - u };
                    if (input[vec.@"0"][vec.@"1"] != '#')
                        continue;

                    vec = .{ vec.@"0" - u, vec.@"1" - v };
                    if (input[vec.@"0"][vec.@"1"] != '#')
                        continue;
                    square_count += 1;
                }
            }
        }
    }
    return square_count;
}

test "day03 part1 counts squares" {
    const Case = struct { map: []const u8, squares: usize };
    const cases = [_]Case{
        .{ .map = "#...#\n.....\n.....\n.....\n#...#", .squares = 1 },
        .{ .map = ".#..#\n.....\n.....\n.#..#\n.....", .squares = 1 },
        .{ .map = ".....\n.....\n.##..\n.##..\n.....", .squares = 1 },
        .{ .map = "#.###\n.##.#\n##.##\n.#.#.\n.##.#", .squares = 1 },
        .{ .map = "#..#\n.##.\n.##.\n#..#", .squares = 2 },
        .{ .map = "#...#\n.....\n..#.#\n.....\n#.#.#", .squares = 2 },
        .{ .map = "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#", .squares = 2 },
        .{ .map = ".##..\n.##.#\n.....\n#.##.\n..##.", .squares = 2 },
        .{ .map = "#.#.#\n.....\n#.#.#\n.....\n#.#.#", .squares = 5 },
        .{ .map = "#####\n#####\n#####\n#####\n#####", .squares = 30 },
    };

    const allocator = std.testing.allocator;
    for (cases) |case| {
        const grid = try parse(allocator, case.map);
        defer allocator.free(grid);
        try std.testing.expectEqual(case.squares, try part1(allocator, grid));
    }
}

test "day03 part2 counts squares" {
    const Case = struct { map: []const u8, squares: usize };
    const cases = [_]Case{
        .{ .map = "#...#\n.....\n.....\n.....\n#...#", .squares = 1 },
        .{ .map = ".#...\n....#\n.....\n#....\n...#.", .squares = 1 },
        .{ .map = "..#..\n.....\n#...#\n.....\n..#..", .squares = 1 },
        //.{ .map = "....#..\n.......\n#......\n.......\n......#\n.......\n..#....", .squares = 1 },
        //.{ .map = "#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#", .squares = 6 },
        //.{ .map = "..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#..", .squares = 6 },
        //.{ .map = "#.###\n.##.#\n##.##\n.#.#.\n.##.#", .squares = 5 },
        //.{ .map = "#######\n#######\n#######\n#######\n#######\n#######\n#######", .squares = 196 },
    };

    const allocator = std.testing.allocator;
    for (cases) |case| {
        const grid = try parse(allocator, case.map);
        defer allocator.free(grid);
        try std.testing.expectEqual(case.squares, try part2(allocator, grid));
    }
}
