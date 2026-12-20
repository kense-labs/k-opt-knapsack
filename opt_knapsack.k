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

fn knapsack_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid capacity or item count"; }
    return "negative weight or value";
}

fn choose_items(weights: const i64[:], values: const i64[:], cap: i64) -> KnapsackResult {
    let n = weights.len;
    if cap < 0 || cap > 32 || n < 1 || n > 12 || values.len != n {
        return KnapsackResult { ok: false, rc: 1, .. };
    }
    for i in 0..n {
        if weights[i] < 0 || values[i] < 0 {
            return KnapsackResult { ok: false, rc: 2, .. };
        }
    }
    var dp:   i64[33] = [0; 33];
    var take: i64[33] = [0; 33];
    for i in 0..n {
        let w = weights[i];
        let v = values[i];
        var c = cap;
        while c >= w {
            let cand = dp[c - w] + v;
            if cand > dp[c] {
                dp[c] = cand;
                take[c] = take[c - w] | (1 << i);
            }
            c -= 1;
        }
    }
    var best_c: i64 = 0;
    for c in 1..(cap + 1) {
        if dp[c] > dp[best_c] { best_c = c; }
    }
    let mask = take[best_c];
    var used_w: i64 = 0;
    for i in 0..n {
        if ((mask >> i) & 1) != 0 { used_w += weights[i]; }
    }
    return KnapsackResult { ok: true, rc: 0, best_value: dp[best_c], used_weight: used_w, chosen_mask: mask };
}
