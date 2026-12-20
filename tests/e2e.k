import std;
import visual_contour from "..";

fn main() {
    let saddle = visual_contour::trace_levels(10, 20, 0, 20, 0, 10);
    assert(saddle.ok && saddle.case_code == 5 && saddle.segments == 2);

    let bad = visual_contour::trace_levels(0, 10, 10, 10, 10, 5);
    assert(!bad.ok && bad.rc == 1);
    assert(visual_contour::contour_diagnostic(bad.rc) == "invalid_contour_grid");

    let empty = visual_contour::trace_levels(10, 0, 0, 0, 0, 10);
    assert(empty.ok && empty.case_code == 0 && empty.segments == 0);
    print("E2E OK");
}
