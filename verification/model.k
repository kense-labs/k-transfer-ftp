import std;
import transfer_ftp from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs = [0, 20];
    let recvs = [100, 80, 70];
    let codes = [226, 426];
    for bin_i in 2 {
        for oi in 2 {
            for ri in 3 {
                for ci in 2 {
                    let r = transfer_ftp::retrieve_file("f.bin", 20000, bin_i == 1, offs[oi], 100, recvs[ri], codes[ci]);
                    let exp = (offs[oi] == 0 || bin_i == 1) && codes[ci] == 226 && (offs[oi] + recvs[ri] == 100);
                    let post = if exp {
                        r.rc == 0 && r.completed && r.bytes_transferred == recvs[ri]
                    } else {
                        r.rc != 0 && !r.completed
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
