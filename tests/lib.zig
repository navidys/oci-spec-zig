test {
    _ = @import("image/digest.zig");
    _ = @import("image/oci_layout.zig");
    _ = @import("image/manifest.zig");
    _ = @import("image/index.zig");
    _ = @import("image/config.zig");
    _ = @import("image/define_os.zig");
    _ = @import("image/define_arch.zig");
    _ = @import("image/define_media_type.zig");
    _ = @import("runtime/config.zig");
    _ = @import("runtime/zos.zig");
    _ = @import("runtime/scheduler_policy.zig");
    _ = @import("runtime/scheduler_flag.zig");
    _ = @import("runtime/io_priority.zig");
}

test "public declarations compile" {
    const std = @import("std");
    const ocispec = @import("ocispec");

    inline for (.{ ocispec.image, ocispec.runtime, ocispec.distribution }) |namespace| {
        std.testing.refAllDecls(namespace);
        inline for (comptime std.meta.declarations(namespace)) |name| {
            const T = @field(namespace, name);
            if (@TypeOf(T) == type) switch (@typeInfo(T)) {
                .@"struct", .@"enum", .@"union" => std.testing.refAllDecls(T),
                else => {},
            };
        }
    }
}
