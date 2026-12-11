const std = @import("std");

fn count_words(text: []const u8) usize {
    var words = std.mem.tokenizeAny(u8, text, " ");
    var count: usize = 0;
    while (words.next()) |_| {
        count += 1;
    }
    return count;
}

pub fn main(init: std.process.Init) !void {
    const arena: std.mem.Allocator = init.arena.allocator();

    const args = try init.minimal.args.toSlice(arena);
    if (args.len <= 1) {
        std.debug.print("please add a value\n", .{});
        std.process.exit(1);
    }

    const word: []const u8 = args[1];

    std.debug.print("total words = {d}", .{count_words(word)});
}

test "count words returns right value" {
    try std.testing.expectEqual(2, count_words("test zig"));
}

test "empty count words returns zero" {
    try std.testing.expectEqual(0, count_words(""));
}

test "multiple spaces will still count words correctly" {
    try std.testing.expectEqual(2, count_words("   a    word"));
}
