namespace perf_throughput_core;

import std;

inline fn calc_ops_per_sec(ops: i64, window_ms: i64) -> i64 {
    return (ops * 1000) / window_ms;
}
