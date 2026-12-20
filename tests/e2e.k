import std;
import locale_number from "..";

fn main() {
    let r = locale_number::format_number(-1234567, 3);
    assert(r.ok && r.digits == 7 && r.separators == 2 && r.total_len == 10);

    let bad = locale_number::format_number(1000, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(locale_number::number_diagnostic(bad.rc) == "invalid_grouping_size");

    let zh = locale_number::format_number(123456, 4);
    assert(zh.ok && zh.digits == 6 && zh.separators == 1 && zh.total_len == 7);
    assert(locale_number::number_diagnostic(0) == "ok");
    assert(locale_number::number_diagnostic(1) == "invalid_grouping_size");
    assert(locale_number::number_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
