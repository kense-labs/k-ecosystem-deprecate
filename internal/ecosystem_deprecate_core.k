namespace ecosystem_deprecate_core;

import std;

fn grace_days(notice: i64, sunset: i64) -> i64 {
    return sunset - notice;
}
