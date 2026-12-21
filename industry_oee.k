namespace industry_oee;

import std;
import .internal.industry_oee_core;

struct OeeReport {
    ok:               bool = false,
    rc:               i64  = 0,
    availability_bps: i64  = 0,
    performance_bps:  i64  = 0,
    quality_bps:      i64  = 0,
    oee_bps:          i64  = 0,
}

inline fn oee_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_time_parameters"; }
    return "invalid_production_counts";
}

inline fn compute_oee(planned_sec: i64, run_sec: i64, ideal_cycle_sec: i64, total_parts: i64, good_parts: i64) -> OeeReport {
    if planned_sec <= 0 || run_sec <= 0 || run_sec > planned_sec || ideal_cycle_sec <= 0 {
        return OeeReport { ok: false, rc: 1, .. };
    }
    if total_parts <= 0 || good_parts < 0 || good_parts > total_parts {
        return OeeReport { ok: false, rc: 2, .. };
    }
    let avail_bps = industry_oee_core::ratio_bps(run_sec, planned_sec);
    let perf_bps = industry_oee_core::ratio_bps(ideal_cycle_sec * total_parts, run_sec);
    let qual_bps = industry_oee_core::ratio_bps(good_parts, total_parts);
    let oee_bps = (((avail_bps * perf_bps) / 10000) * qual_bps) / 10000;
    return OeeReport {
        ok:               true,
        rc:               0,
        availability_bps: avail_bps,
        performance_bps:  perf_bps,
        quality_bps:      qual_bps,
        oee_bps:          oee_bps,
    };
}
