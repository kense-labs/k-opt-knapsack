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
    print("E2E OK");
}
