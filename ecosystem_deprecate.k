namespace ecosystem_deprecate;

import std;
import .internal.ecosystem_deprecate_core;

struct SunsetRecord {
    deprecated: bool = false,
    notice_day: i64  = 0,
    sunset_day: i64  = 0,
}

struct SunsetOutcome {
    ok:         bool = false,
    rc:         i64  = 0,
    grace_days: i64  = 0,
}

inline fn deprecate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "package_already_deprecated"; }
    if rc == 2 { return "negative_notice_day"; }
    return "sunset_grace_period_under_30_days";
}

inline fn record_sunset(rec: SunsetRecord&, notice_day: i64, sunset_day: i64) -> SunsetOutcome {
    if rec.deprecated {
        return SunsetOutcome { ok: false, rc: 1, grace_days: ecosystem_deprecate_core::grace_days(rec.notice_day, rec.sunset_day) };
    }
    if notice_day < 0 {
        return SunsetOutcome { ok: false, rc: 2, .. };
    }
    if sunset_day - notice_day < 30 {
        return SunsetOutcome { ok: false, rc: 3, .. };
    }
    rec.deprecated = true;
    rec.notice_day = notice_day;
    rec.sunset_day = sunset_day;
    return SunsetOutcome { ok: true, rc: 0, grace_days: ecosystem_deprecate_core::grace_days(notice_day, sunset_day) };
}
