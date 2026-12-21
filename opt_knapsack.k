namespace opt_knapsack;

import std;
import .internal.opt_knapsack_core;

struct KnapsackResult {
    ok:          bool = false,
    rc:          i64  = 0,
    best_value:  i64  = 0,
    used_weight: i64  = 0,
    chosen_mask: i64  = 0,
}

inline fn knapsack_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid capacity or item count"; }
    return "negative weight or value";
}

inline fn choose_items(weights: const i64[:], values: const i64[:], cap: i64) -> KnapsackResult {
    let n = weights.len;
    if cap < 0 || cap > 32 || n < 1 || n > 12 || values.len != n {
        return KnapsackResult { ok: false, rc: 1, .. };
    }
    var ws: i64[16] = [0; 16];
    var vs: i64[16] = [0; 16];
    for i in 0..n {
        let wi = weights[i];
        let vi = values[i];
        if wi < 0 || vi < 0 {
            return KnapsackResult { ok: false, rc: 2, .. };
        }
        ws[i & 15] = wi;
        vs[i & 15] = vi;
    }
    var dp:   i64[64] = [0; 64];
    var take: i64[64] = [0; 64];
    for i in 0..n {
        let w = ws[i & 15];
        let v = vs[i & 15];
        let bit: i64 = 1 << i;
        var c = cap;
        while c >= w {
            let prev = (c - w) & 63;
            let ci = c & 63;
            let cur = dp[ci];
            let cand = dp[prev] + v;
            let better = cand > cur;
            dp[ci] = if better { cand } else { cur };
            take[ci] = if better { take[prev] | bit } else { take[ci] };
            c -= 1;
        }
    }
    var best_c: i64 = 0;
    var best_v: i64 = dp[0];
    for c in 1..(cap + 1) {
        let v = dp[c & 63];
        if v > best_v { best_v = v; best_c = c; }
    }
    let mask = take[best_c & 63];
    var used_w: i64 = 0;
    for i in 0..n {
        if ((mask >> i) & 1) != 0 { used_w += ws[i & 15]; }
    }
    return KnapsackResult { ok: true, rc: 0, best_value: best_v, used_weight: used_w, chosen_mask: mask };
}
