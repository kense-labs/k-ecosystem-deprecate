import std;
import ecosystem_deprecate from "..";

fn main() {
    var rec = ecosystem_deprecate::SunsetRecord { .. };
    let r = ecosystem_deprecate::record_sunset(rec, 100, 145);
    assert(r.ok && r.grace_days == 45 && rec.deprecated);

    let dup = ecosystem_deprecate::record_sunset(rec, 110, 200);
    assert(!dup.ok && dup.rc == 1 && rec.sunset_day == 145);
    assert(ecosystem_deprecate::deprecate_diagnostic(dup.rc) == "package_already_deprecated");

    var rec2 = ecosystem_deprecate::SunsetRecord { .. };
    let e2 = ecosystem_deprecate::record_sunset(rec2, -1, 50);
    assert(!e2.ok && e2.rc == 2);
    let e3 = ecosystem_deprecate::record_sunset(rec2, 100, 110);
    assert(!e3.ok && e3.rc == 3);
    assert(ecosystem_deprecate::deprecate_diagnostic(0) == "ok");
    assert(ecosystem_deprecate::deprecate_diagnostic(2) == "negative_notice_day");
    assert(ecosystem_deprecate::deprecate_diagnostic(3) == "sunset_grace_period_under_30_days");
    print("E2E OK");
}
