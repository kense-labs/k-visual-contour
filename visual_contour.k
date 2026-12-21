namespace visual_contour;

import std;
import .internal.visual_contour_core;

struct ContourCell {
    ok:        bool = false,
    rc:        i64  = 0,
    case_code: i64  = 0,
    segments:  i64  = 0,
}

inline fn contour_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_contour_grid"; }
    return "unknown_error";
}

inline fn trace_levels(cell_size: i64, v00: i64, v10: i64, v11: i64, v01: i64, level: i64) -> ContourCell {
    if cell_size <= 0 {
        return ContourCell { ok: false, rc: 1, .. };
    }
    let code = visual_contour_core::marching_code(v00, v10, v11, v01, level);
    let segs = visual_contour_core::segment_count(code);
    return ContourCell { ok: true, rc: 0, case_code: code, segments: segs };
}
