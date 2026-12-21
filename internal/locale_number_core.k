namespace locale_number_core;

inline fn group_count(digits: i64, grp: i64) -> i64 {
    if digits <= grp { return 0; }
    return (digits - 1) / grp;
}

inline fn digit_len(abs_v: i64) -> i64 {
    if abs_v < 10 { return 1; }
    var n: i64 = 0;
    var x = abs_v;
    while x > 0 {
        n += 1;
        x = x / 10;
    }
    return n;
}
