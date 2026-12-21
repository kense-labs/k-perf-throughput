namespace perf_throughput;

import std;
import .internal.perf_throughput_core;

struct ThroughputSample {
    ok:          bool = false,
    rc:          i64  = 0,
    ops_per_sec: i64  = 0,
    window_ms:   i64  = 0,
}

inline fn throughput_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "sampling window too short or negative operation count";
}

inline fn sample_rate(ops: i64, window_ms: i64, min_window_ms: i64) -> ThroughputSample {
    if min_window_ms <= 0 {
        return ThroughputSample { ok: false, rc: 1, .. };
    }
    if window_ms < min_window_ms || ops < 0 {
        return ThroughputSample { ok: false, rc: 1, .. };
    }
    let rate = perf_throughput_core::calc_ops_per_sec(ops, window_ms);
    return ThroughputSample { ok: true, rc: 0, ops_per_sec: rate, window_ms: window_ms };
}
