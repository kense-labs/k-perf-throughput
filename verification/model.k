import std;
import perf_throughput from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ops_a = [-1, 0, 250, 1000];
    let wins = [0, 50, 100, 500];
    for oi in 0..4 {
        for wi in 0..4 {
            let op = ops_a[oi];
            let w = wins[wi];
            let exp = op >= 0 && w >= 100;
            let r = perf_throughput::sample_rate(op, w, 100);
            let post = if exp { r.rc == 0 && r.ops_per_sec == (op * 1000) / w } else { r.rc == 1 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
