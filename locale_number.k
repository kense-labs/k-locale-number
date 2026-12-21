namespace locale_number;

import std;
import .internal.locale_number_core;

struct NumberFormat {
    ok:         bool = false,
    rc:         i64  = 0,
    digits:     i64  = 0,
    separators: i64  = 0,
    total_len:  i64  = 0,
}

inline fn number_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_grouping_size"; }
    return "unknown_error";
}

// group_size: 3 (Western 1,000) or 4 (East Asian 1,0000)
inline fn format_number(value: i64, group_size: i64) -> NumberFormat {
    if group_size != 3 && group_size != 4 {
        return NumberFormat { ok: false, rc: 1, .. };
    }
    let neg = value < 0;
    let abs_v = if neg { -value } else { value };
    let d = locale_number_core::digit_len(abs_v);
    let seps = locale_number_core::group_count(d, group_size);
    let sign_len = if neg { 1 } else { 0 };
    return NumberFormat { ok: true, rc: 0, digits: d, separators: seps, total_len: sign_len + d + seps };
}
