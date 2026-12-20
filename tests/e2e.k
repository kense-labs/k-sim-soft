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
    assert(sim_soft::soft_diagnostic(0) == "ok");
    assert(sim_soft::soft_diagnostic(1) == "invalid_mesh_lengths");
    assert(sim_soft::soft_diagnostic(2) == "elastic_strain_limit_exceeded");
    assert(sim_soft::soft_diagnostic(99) == "unknown_error");
    var cov_s_1 = sim_soft::SoftSpec { rest_len: 0, cur_len: 125, max_strain_milli: 300 };
    let cov_r_1 = sim_soft::deform_mesh(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
