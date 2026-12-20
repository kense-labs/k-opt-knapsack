import std;
import opt_knapsack from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let caps = [-1, 0, 5, 32, 33];
    let w = [2, 3, 4];
    let v = [4, 5, 7];
    for ci in 0..5 {
        let cap = caps[ci];
        for neg in 0..2 {
            let ww = if neg == 1 { [-1, 3, 4] } else { [2, 3, 4] };
            let res = opt_knapsack::choose_items(ww[..], v[..], cap);
            let expected = cap >= 0 && cap <= 32 && neg == 0;
            var post = !expected && res.rc > 0;
            if expected {
                // Brute force reference over 8 subsets
                var opt_v: i64 = 0;
                for m in 0..8 {
                    var sw: i64 = 0;
                    var sv: i64 = 0;
                    for i in 0..3 { if ((m >> i) & 1) != 0 { sw += w[i]; sv += v[i]; } }
                    if sw <= cap && sv > opt_v { opt_v = sv; }
                }
                post = res.rc == 0 && res.best_value == opt_v && res.used_weight <= cap;
            }
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
