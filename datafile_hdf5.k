namespace datafile_hdf5;

import std;
import .internal.datafile_hdf5_core;

struct Hdf5Superblock {
    ok:          bool = false,
    rc:          i64  = 0,
    version:     i64  = 0,
    offset_size: i64  = 0,
    rank:        i64  = 0,
    last_offset: i64  = 0,
}

inline fn hdf5_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "truncated_hdf5_superblock"; }
    if rc == 2 { return "invalid_hdf5_signature"; }
    if rc == 3 { return "unsupported_superblock_version"; }
    return "invalid_offset_size_or_rank";
}

inline fn read_dataset(buf: const u8[:]) -> Hdf5Superblock {
    // [0..8]=HDF5 sig, [8]=sb_ver (0..3), [9]=off_size (4 or 8), [10]=rank (1..8)
    if buf.len < 11 {
        return Hdf5Superblock { ok: false, rc: 1, last_offset: buf.len, .. };
    }
    if !datafile_hdf5_core::has_hdf5_sig(buf) {
        return Hdf5Superblock { ok: false, rc: 2, last_offset: 0, .. };
    }
    let ver = buf[8] as i64;
    if ver > 3 {
        return Hdf5Superblock { ok: false, rc: 3, last_offset: 8, .. };
    }
    let off_size = buf[9] as i64;
    let rank = buf[10] as i64;
    if off_size != 4 && off_size != 8 {
        return Hdf5Superblock { ok: false, rc: 4, last_offset: 9, .. };
    }
    if rank < 1 || rank > 8 {
        return Hdf5Superblock { ok: false, rc: 4, last_offset: 10, .. };
    }
    return Hdf5Superblock { ok: true, rc: 0, version: ver, offset_size: off_size, rank: rank, last_offset: 11 };
}
