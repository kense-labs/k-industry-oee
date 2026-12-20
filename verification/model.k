import std;
import industry_oee from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let runs:  const i64[4] = [0, 500, 1000, 1200];
    let goods: const i64[4] = [-1, 50, 100, 120];
    for ri in 0..4 {
        for gi in 0..4 {
            let exp = runs[ri] > 0 && runs[ri] <= 1000 && goods[gi] >= 0 && goods[gi] <= 100;
            let r = industry_oee::compute_oee(1000, runs[ri], 5, 100, goods[gi]);
            var post = false;
            if exp {
                let ab = (runs[ri] * 10000) / 1000;
                var pb = (500 * 10000) / runs[ri];
                if pb > 10000 { pb = 10000; }
                let qb = (goods[gi] * 10000) / 100;
                let wo = (((ab * pb) / 10000) * qb) / 10000;
                post = r.rc == 0 && r.oee_bps == wo && r.oee_bps <= 10000;
            } else {
                post = r.rc > 0;
            }
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
