import std;
import datafile_hdf5 from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let vers:  const u8[2] = [2, 5];
    let offs:  const u8[4] = [2, 4, 6, 8];
    let ranks: const u8[2] = [0, 3];
    for vi in 0..2 {
        for oi in 0..4 {
            for ri in 0..2 {
                let b: const u8[11] = [137, 72, 68, 70, 13, 10, 26, 10, vers[vi], offs[oi], ranks[ri]];
                let exp = vers[vi] <= 3 && (offs[oi] == 4 || offs[oi] == 8) && ranks[ri] >= 1;
                let r = datafile_hdf5::read_dataset(b[..]);
                let post = if exp { r.rc == 0 && r.last_offset == 11 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
