import std;
import ecosystem_deprecate from "..";

fn main() {
    var rec = ecosystem_deprecate::SunsetRecord { .. };
    let r = ecosystem_deprecate::record_sunset(rec, 100, 145);
    assert(r.ok && r.grace_days == 45 && rec.deprecated);

    let dup = ecosystem_deprecate::record_sunset(rec, 110, 200);
    assert(!dup.ok && dup.rc == 1 && rec.sunset_day == 145);
    assert(ecosystem_deprecate::deprecate_diagnostic(dup.rc) == "package_already_deprecated");
    print("E2E OK");
}
