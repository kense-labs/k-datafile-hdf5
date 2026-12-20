import std;
import datafile_hdf5 from "..";

fn main() {
    let b: const u8[11] = [137, 72, 68, 70, 13, 10, 26, 10, 2, 8, 3];
    let r = datafile_hdf5::read_dataset(b[..]);
    assert(r.ok && r.version == 2 && r.offset_size == 8 && r.rank == 3);

    let bad: const u8[11] = [137, 72, 68, 70, 13, 10, 26, 10, 2, 6, 3];
    let rb = datafile_hdf5::read_dataset(bad[..]);
    assert(!rb.ok && rb.rc == 4 && rb.last_offset == 9);
    assert(datafile_hdf5::hdf5_diagnostic(rb.rc) == "invalid_offset_size_or_rank");

    let short_h: const u8[4] = [137, 72, 68, 70];
    let b1 = datafile_hdf5::read_dataset(short_h[..]);
    assert(!b1.ok && b1.rc == 1);
    let bad_s: const u8[11] = [0, 72, 68, 70, 13, 10, 26, 10, 2, 8, 3];
    let b2 = datafile_hdf5::read_dataset(bad_s[..]);
    assert(!b2.ok && b2.rc == 2);
    let bad_v: const u8[11] = [137, 72, 68, 70, 13, 10, 26, 10, 9, 8, 3];
    let b3 = datafile_hdf5::read_dataset(bad_v[..]);
    assert(!b3.ok && b3.rc == 3);
    let bad_rk: const u8[11] = [137, 72, 68, 70, 13, 10, 26, 10, 2, 8, 0];
    let b4 = datafile_hdf5::read_dataset(bad_rk[..]);
    assert(!b4.ok && b4.rc == 4);
    assert(datafile_hdf5::hdf5_diagnostic(0) == "ok");
    assert(datafile_hdf5::hdf5_diagnostic(1) == "truncated_hdf5_superblock");
    assert(datafile_hdf5::hdf5_diagnostic(2) == "invalid_hdf5_signature");
    assert(datafile_hdf5::hdf5_diagnostic(3) == "unsupported_superblock_version");
    print("E2E OK");
}
