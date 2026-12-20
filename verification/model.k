import std;
import collab_notification from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hrs:  const i64[4]  = [-1, 10, 23, 24];
    let muts: const bool[2] = [false, true];
    let mens: const bool[2] = [false, true];
    for hi in 0..4 {
        for mi in 0..2 {
            for ni in 0..2 {
                let exp = hrs[hi] >= 0 && hrs[hi] <= 23;
                let r = collab_notification::should_notify(hrs[hi], 22, 7, muts[mi], mens[ni]);
                let inq = hrs[hi] >= 22 || hrs[hi] < 7;
                let wdel = !muts[mi] && (!inq || mens[ni]);
                let post = if exp { r.rc == 0 && r.deliver == wdel } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
