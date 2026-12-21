namespace datafile_hdf5_core;

import std;

inline fn has_hdf5_sig(b: const u8[:]) -> bool {
    if b.len < 8 { return false; }
    return b[0] == 137 && b[1] == 72 && b[2] == 68 && b[3] == 70 && b[4] == 13 && b[5] == 10 && b[6] == 26 && b[7] == 10;
}
