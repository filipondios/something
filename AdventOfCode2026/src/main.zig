const std = @import("std");
const Io = std.Io;

const Day01 = @import("day01.zig");
const Day02 = @import("day02.zig");
const Day03 = @import("day03.zig");

fn run(
    comptime day: type,
    allocator: std.mem.Allocator,
    io: Io,
    out: *Io.Writer,
    name: []const u8,
    path: []const u8,
) !void {
    const input = try Io.Dir.cwd().readFileAlloc(io, path, allocator, .unlimited);
    const parsed = try day.parse(allocator, input);
    try out.print("[{s}@Part1] {d}\n", .{ name, try day.part1(allocator, parsed) });
    try out.print("[{s}@Part2] {d}\n", .{ name, try day.part2(allocator, parsed) });
}

pub fn main(init: std.process.Init) !void {
    const arena = init.arena.allocator();
    const io = init.io;
    var stdout_buffer: [4096]u8 = undefined;
    var stdout_file_writer: Io.File.Writer = .init(.stdout(), io, &stdout_buffer);
    const out = &stdout_file_writer.interface;

    try run(Day01, arena, io, out, "Day01", "inputs/day01.txt");
    try run(Day02, arena, io, out, "Day02", "inputs/day02.txt");
    try run(Day03, arena, io, out, "Day03", "inputs/day03.txt");
    try out.flush();
}
