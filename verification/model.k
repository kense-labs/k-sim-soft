import std;
import sim_soft from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let cls:  i64[4] = [0, 100, 120, 150];
    let lims: i64[2] = [200, 300];
    for ci in 0..4 {
        for li in 0..2 {
            let cl = cls[ci];
            let lm = lims[li];
            var s = sim_soft::SoftSpec { rest_len: 100, cur_len: cl, max_strain_milli: lm };
            let res = sim_soft::deform_mesh(s);
            let st = if cl > 0 { abs(cl - 100) * 10 } else { 0 };
            let exp = (cl > 0) && (st <= lm);
            let post = if exp {
                res.rc == 0 && res.strain_milli == st && res.transverse_scale_milli > 0
            } else {
                res.rc > 0 && res.transverse_scale_milli == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
