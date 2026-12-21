namespace visual_contour_core;

inline fn marching_code(v00: i64, v10: i64, v11: i64, v01: i64, level: i64) -> i64 {
    var c: i64 = 0;
    if v00 >= level { c += 1; }
    if v10 >= level { c += 2; }
    if v11 >= level { c += 4; }
    if v01 >= level { c += 8; }
    return c;
}

inline fn segment_count(code: i64) -> i64 {
    if code == 0 || code == 15 { return 0; }
    if code == 5 || code == 10 { return 2; } // saddle case
    return 1;
}
