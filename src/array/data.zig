const datatypes = @import("../data_types.zig");
const buffer = @import("../buffer.zig");

// Represents the underlying data metadata to have a array
// Referenced from cpp implementation @arrow/cpp/src/arrow/array/data.h
const ArrayData = struct {
    type: datatypes.DataType,

    length: usize,
    offset: usize,
    null_count: usize,

    buffers: []const buffer.Buffer,
    child_data: []ArrayData,
};
