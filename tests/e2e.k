import std;
import opt_knapsack from "..";

fn main() {
    let w = [2, 3, 4, 5];
    let v = [3, 4, 5, 6];
    let r = opt_knapsack::choose_items(w[..], v[..], 5);
    assert(r.ok && r.best_value == 7 && r.used_weight == 5);

    let bad = opt_knapsack::choose_items(w[..], v[..], -1);
    assert(!bad.ok && bad.rc == 1);
    assert(opt_knapsack::knapsack_diagnostic(bad.rc) == "invalid capacity or item count");

    let r32 = opt_knapsack::choose_items(w[..], v[..], 32);
    assert(r32.ok && r32.best_value == 18 && r32.used_weight == 14);

    let neg_w = [-1];
    let v1 = [5];
    let b2 = opt_knapsack::choose_items(neg_w[..], v1[..], 5);
    assert(!b2.ok && b2.rc == 2);
    assert(opt_knapsack::knapsack_diagnostic(0) == "ok");
    assert(opt_knapsack::knapsack_diagnostic(2) == "negative weight or value");
    print("E2E OK");
}
