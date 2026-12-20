import std;
import collab_notification from "..";

fn main() {
    // Quiet 22..7: hour 23 suppressed normally, delivered on @mention
    let n1 = collab_notification::should_notify(23, 22, 7, false, false);
    assert(n1.ok && !n1.deliver);
    let n2 = collab_notification::should_notify(23, 22, 7, false, true);
    assert(n2.ok && n2.deliver);

    let bad = collab_notification::should_notify(25, 22, 7, false, false);
    assert(!bad.ok && bad.rc == 1);
    assert(collab_notification::notification_diagnostic(bad.rc) == "invalid_clock_hour");
    print("E2E OK");
}
