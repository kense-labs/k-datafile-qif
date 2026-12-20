import std;
import datafile_qif from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "!Type:Bank\nT100\n^\n",
        "!Type:Bank\nT100\n^\nT-40\n^\n",
        "!Type:Cash\nT0\n^\n",
        "!Type:CCard\nT-25\n^\nT50\n^\n",
        "!Type:Bank\nT100\n",
        "!Type:Bank\nT100\n^\nT50\n",
        "!Type:Bank\nTabc\n^\n",
        "!Type:Bank\n",
        "Bank\nT100\n^\n",
        "",
        "!Type:Bank\nD01/01\nT20\n^\n",
        "!Type:Bank\nT10\n^\nT20\n^\nT30\n^\n",
        "!Type:Invst\nT-100\n^\n",
        "!Type:Bank\nD01/01\n",
        "!Type:Bank\nT5\n^",
        "!Type:Bank\nT\n^\n",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false, false,
        true, true, true, false, true, false,
    ];
    for i in 0..16 {
        let r = datafile_qif::parse_transactions(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.tx_count >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
