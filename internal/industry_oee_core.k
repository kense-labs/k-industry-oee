namespace industry_oee_core;

import std;

inline fn ratio_bps(num: i64, den: i64) -> i64 {
    var bps = (num * 10000) / den;
    if bps > 10000 { bps = 10000; }
    return bps;
}
