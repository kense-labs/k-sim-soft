import std;
import sim_soft from "..";

fn main() {
    var s = sim_soft::SoftSpec { rest_len: 100, cur_len: 125, max_strain_milli: 300 };
    let r = sim_soft::deform_mesh(s);
    assert(r.ok && r.strain_milli == 250 && r.transverse_scale_milli == 800);

    var tear = sim_soft::SoftSpec { rest_len: 100, cur_len: 150, max_strain_milli: 300 };
    let e = sim_soft::deform_mesh(tear);
    assert(!e.ok && e.rc == 2);
    assert(sim_soft::soft_diagnostic(e.rc) == "elastic_strain_limit_exceeded");
    print("E2E OK");
}
