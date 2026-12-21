namespace transfer_ftp_core;
import std;

inline fn safe_rel_name(name: const u8[:]) -> bool {
    if name.len == 0 || name.len > 128 { return false; }
    for i in name.len {
        if name[i] == 13 || name[i] == 10 || name[i] == 0 { return false; }
        if i + 1 < name.len && name[i] == 46 && name[i + 1] == 46 { return false; }
    }
    return true;
}
