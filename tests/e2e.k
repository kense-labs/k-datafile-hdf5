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
    print("E2E OK");
}
