namespace sim_soft;

import std;
import .internal.sim_soft_core;

struct SoftSpec {
    rest_len:         i64 = 100,
    cur_len:          i64 = 120,
    max_strain_milli: i64 = 300,
}

struct SoftResult {
    ok:                     bool = false,
    rc:                     i64  = 0,
    strain_milli:           i64  = 0,
    transverse_scale_milli: i64  = 0,
}

inline fn soft_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_mesh_lengths"; }
    if rc == 2 { return "elastic_strain_limit_exceeded"; }
    return "unknown_error";
}

inline fn deform_mesh(req: SoftSpec&) -> SoftResult {
    if req.rest_len <= 0 || req.cur_len <= 0 || req.max_strain_milli < 0 {
        return SoftResult { ok: false, rc: 1, .. };
    }
    let strain_milli = sim_soft_core::strain_ratio_milli(req.rest_len, req.cur_len);
    if strain_milli > req.max_strain_milli {
        return SoftResult { ok: false, rc: 2, .. };
    }
    let trans = (req.rest_len * 1000) / req.cur_len;
    return SoftResult { ok: true, rc: 0, strain_milli: strain_milli, transverse_scale_milli: trans };
}
