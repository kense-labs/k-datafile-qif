import std;
import datafile_qif from "..";

fn main() {
    let qif = "!Type:Bank\nT100\n^\nT-40\n^\n";
    let r = datafile_qif::parse_transactions(qif);
    assert(r.ok && r.tx_count == 2 && r.net_amount == 60);

    let trunc = "!Type:Bank\nT100\n^\nT-40\n";
    let rt = datafile_qif::parse_transactions(trunc);
    assert(!rt.ok && rt.rc == 3 && rt.tx_count == 1);
    assert(datafile_qif::qif_diagnostic(rt.rc) == "truncated_qif_record_missing_caret");

    let b1 = datafile_qif::parse_transactions("T100\n^\n");
    assert(!b1.ok && b1.rc == 1);
    let b4 = datafile_qif::parse_transactions("!Type:Bank\n");
    assert(!b4.ok && b4.rc == 4);
    assert(datafile_qif::qif_diagnostic(0) == "ok");
    assert(datafile_qif::qif_diagnostic(1) == "missing_qif_type_header");
    assert(datafile_qif::qif_diagnostic(4) == "no_qif_transactions");
    print("E2E OK");
}
