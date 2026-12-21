namespace datafile_qif_core;

import std;

inline fn parse_signed(s: const u8[:], start: i64, end: i64) -> i64, bool {
    var p = start;
    if p >= end { return 0, false; }
    var neg = false;
    if s[p] == 45 { neg = true; p += 1; }
    if p >= end || s[p] < 48 || s[p] > 57 { return 0, false; }
    var v: i64 = 0;
    while p < end && s[p] >= 48 && s[p] <= 57 {
        v = v * 10 + (s[p] as i64 - 48);
        p += 1;
    }
    return if neg { -v } else { v }, p == end;
}
