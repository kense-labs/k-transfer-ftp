namespace transfer_ftp;
import std;
import .internal.transfer_ftp_core;

struct FtpResult {
    ok:                bool = false,
    rc:                i64  = 0,
    bytes_transferred: i64  = 0,
    completed:         bool = false,
}

inline fn ftp_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsafe_ftp_filename_or_pasv_port"; }
    if rc == 2 { return "resume_requires_binary_type_i"; }
    if rc == 3 { return "ftp_transfer_incomplete_or_bad_reply"; }
    return "unknown_ftp_error";
}

inline fn retrieve_file(
    filename:       const u8[:],
    pasv_port:      i64,
    binary_mode:    bool,
    rest_offset:    i64,
    expected_total: i64,
    received_bytes: i64,
    reply_code:     i64,
) -> FtpResult {
    if !transfer_ftp_core::safe_rel_name(filename) || pasv_port < 1024 || pasv_port > 65535 || rest_offset < 0 || expected_total < 0 {
        return FtpResult { ok: false, rc: 1, .. };
    }
    if rest_offset > 0 && !binary_mode {
        return FtpResult { ok: false, rc: 2, .. };
    }
    if reply_code != 226 || received_bytes < 0 || rest_offset + received_bytes != expected_total {
        return FtpResult { ok: false, rc: 3, bytes_transferred: received_bytes, completed: false };
    }
    return FtpResult { ok: true, rc: 0, bytes_transferred: received_bytes, completed: true };
}
