import std;
import perf_throughput from "..";

fn main() {
    let r = perf_throughput::sample_rate(500, 250, 100);
    assert(r.ok && r.ops_per_sec == 2000 && r.window_ms == 250);

    let short = perf_throughput::sample_rate(500, 50, 100);
    assert(!short.ok && short.rc == 1);
    assert(perf_throughput::throughput_diagnostic(short.rc) == "sampling window too short or negative operation count");
    let e1 = perf_throughput::sample_rate(500, 250, 0);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
