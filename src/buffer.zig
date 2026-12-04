// Arbitrary buffer with an underlying structure to manage and allocate/deallocate memory arrays without knowing the underlying size of the data.
const std = @import("std");

const Buffer = struct {
    size: usize,
    data: []align(64) const u8 = &.{},

    pub fn init(allocator: std.mem.Allocator, cap: usize) !Buffer {
        const mem = try allocator.alignedAlloc(u8, 64, cap);
        return .{
            .size = 0,
            .data = mem,
        };
    }

    pub fn deinit(self: *Buffer, allocator: std.mem.Allocator) void {
        if (self.data.len > 0) {
            allocator.free(self.data);
        }
        self.* = undefined;
    }

    pub fn bytes(self: Buffer) []align(64) u8 {
        return self.data[0..self.size];
    }

    pub fn capacity(self: Buffer) usize {
        return self.data.len;
    }
};
