namespace sim_soft_core;

import std;

inline fn strain_ratio_milli(rest_len: i64, cur_len: i64) -> i64 {
    return (abs(cur_len - rest_len) * 1000) / rest_len;
}
