namespace collab_notification;

import std;
import .internal.collab_notification_core;

struct NotifyDecision {
    ok:      bool = false,
    rc:      i64  = 0,
    deliver: bool = false,
}

inline fn notification_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid_clock_hour";
}

inline fn should_notify(hour: i64, quiet_start: i64, quiet_end: i64, muted: bool, is_mention: bool) -> NotifyDecision {
    if !collab_notification_core::valid_hour(hour) || !collab_notification_core::valid_hour(quiet_start) || !collab_notification_core::valid_hour(quiet_end) {
        return NotifyDecision { ok: false, rc: 1, .. };
    }
    let in_quiet = if quiet_start <= quiet_end {
        hour >= quiet_start && hour < quiet_end
    } else {
        hour >= quiet_start || hour < quiet_end
    };
    let deliver = !muted && (!in_quiet || is_mention);
    return NotifyDecision { ok: true, rc: 0, deliver: deliver };
}
