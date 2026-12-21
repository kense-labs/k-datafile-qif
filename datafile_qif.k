namespace datafile_qif;

import std;
import .internal.datafile_qif_core;

struct QifLedger {
    ok:               bool = false,
    rc:               i64  = 0,
    tx_count:         i64  = 0,
    net_amount:       i64  = 0,
    last_good_offset: i64  = 0,
}

inline fn qif_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_qif_type_header"; }
    if rc == 2 { return "malformed_qif_amount"; }
    if rc == 3 { return "truncated_qif_record_missing_caret"; }
    return "no_qif_transactions";
}

inline fn parse_transactions(doc: const u8[:]) -> QifLedger {
    if doc.len < 6 || doc[0] != 33 || doc[1] != 84 || doc[2] != 121 || doc[3] != 112 || doc[4] != 101 || doc[5] != 58 {
        return QifLedger { ok: false, rc: 1, last_good_offset: 0, .. };
    }
    var pos: i64 = 0;
    while pos >= 0 && pos < doc.len && doc[pos] != 10 { pos += 1; }
    if pos < doc.len { pos += 1; }
    var last_good = pos;
    var tx:  i64 = 0;
    var net: i64 = 0;
    var in_rec = false;
    while pos >= 0 && pos < doc.len {
        var eol = pos;
        while eol >= 0 && eol < doc.len && doc[eol] != 10 { eol += 1; }
        if eol > pos {
            let tag = doc[pos];
            if tag == 94 { // '^'
                if in_rec { tx += 1; in_rec = false; }
                last_good = if eol < doc.len { eol + 1 } else { eol };
            } else if tag == 84 { // 'T'
                let amt, ok = datafile_qif_core::parse_signed(doc, pos + 1, eol);
                if !ok { return QifLedger { ok: false, rc: 2, tx_count: tx, net_amount: net, last_good_offset: last_good }; }
                net += amt;
                in_rec = true;
            } else {
                in_rec = true;
            }
        }
        pos = if eol < doc.len { eol + 1 } else { eol };
    }
    if in_rec {
        return QifLedger { ok: false, rc: 3, tx_count: tx, net_amount: net, last_good_offset: last_good };
    }
    if tx == 0 {
        return QifLedger { ok: false, rc: 4, last_good_offset: last_good, .. };
    }
    return QifLedger { ok: true, rc: 0, tx_count: tx, net_amount: net, last_good_offset: last_good };
}
