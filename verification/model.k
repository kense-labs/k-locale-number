import std;
import locale_number from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for g in 2..6 {
        for v_i in 0..6 {
            let v = if v_i == 0 { -10000 } else if v_i == 1 { -5 } else if v_i == 2 { 0 } else if v_i == 3 { 999 } else if v_i == 4 { 1000 } else { 1234567 };
            let exp = g == 3 || g == 4;
            let r = locale_number::format_number(v, g);
            let ed = if v_i == 0 { 5 } else if v_i == 1 || v_i == 2 { 1 } else if v_i == 3 { 3 } else if v_i == 4 { 4 } else { 7 };
            let es = if !exp || ed <= g { 0 } else { (ed - 1) / g };
            let sg = if v < 0 { 1 } else { 0 };
            let post = if exp {
                r.rc == 0 && r.digits == ed && r.separators == es && r.total_len == sg + ed + es
            } else {
                r.rc == 1 && r.total_len == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
