import std;
import visual_contour from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cs in 0..2 {
        for m in 0..16 {
            let v00 = if (m % 2) == 1 { 20 } else { 0 };
            let v10 = if ((m / 2) % 2) == 1 { 20 } else { 0 };
            let v11 = if ((m / 4) % 2) == 1 { 20 } else { 0 };
            let v01 = if ((m / 8) % 2) == 1 { 20 } else { 0 };
            let exp = cs > 0;
            let r = visual_contour::trace_levels(cs * 8, v00, v10, v11, v01, 10);
            let es = if m == 0 || m == 15 { 0 } else if m == 5 || m == 10 { 2 } else { 1 };
            let post = if exp {
                r.rc == 0 && r.case_code == m && r.segments == es
            } else {
                r.rc == 1 && r.segments == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
