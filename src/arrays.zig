const data_types = @import("data_types.zig");
const helper = @import("helper.zig");

const Metadata = struct { data_type: data_types.DataType, length: i64, null_count: i64 };

const FixedSizedPrimitive = struct { metadata: Metadata, validity_bitmap: *helper.Bitmap, value_buffer: *[]u8 };
