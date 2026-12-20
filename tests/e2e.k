import std;
import industry_oee from "..";

fn main() {
    // avail=8000, perf=8000, qual=9000 -> oee=5760
    let r = industry_oee::compute_oee(1000, 800, 1, 640, 576);
    assert(r.ok && r.availability_bps == 8000 && r.performance_bps == 8000 && r.quality_bps == 9000 && r.oee_bps == 5760);

    let bad = industry_oee::compute_oee(1000, 1200, 1, 500, 500);
    assert(!bad.ok && bad.rc == 1);
    assert(industry_oee::oee_diagnostic(bad.rc) == "invalid_time_parameters");

    let b2 = industry_oee::compute_oee(1000, 800, 1, 100, 120);
    assert(!b2.ok && b2.rc == 2);
    assert(industry_oee::oee_diagnostic(0) == "ok");
    assert(industry_oee::oee_diagnostic(2) == "invalid_production_counts");
    print("E2E OK");
}
