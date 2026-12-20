import std;
import ecosystem_deprecate from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let deps: const bool[2] = [false, true];
    let nds:  const i64[2]  = [-1, 100];
    let sds:  const i64[4]  = [100, 115, 130, 160];
    for di in 0..2 {
        for ni in 0..2 {
            for si in 0..4 {
                var rec = ecosystem_deprecate::SunsetRecord { deprecated: deps[di], notice_day: 10, sunset_day: 60 };
                let exp = !deps[di] && nds[ni] >= 0 && (sds[si] - nds[ni] >= 30);
                let r = ecosystem_deprecate::record_sunset(rec, nds[ni], sds[si]);
                let post = if exp {
                    r.rc == 0 && rec.deprecated && r.grace_days == sds[si] - nds[ni]
                } else {
                    r.rc > 0 && rec.sunset_day == 60
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
