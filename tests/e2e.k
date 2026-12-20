import std;
import transfer_ftp from "..";

fn main() {
    // 01: binary resume and full ASCII download
    let r1 = transfer_ftp::retrieve_file("archive.tar", 50000, true, 40, 100, 60, 226);
    assert(r1.ok && r1.completed && r1.bytes_transferred == 60);
    let r2 = transfer_ftp::retrieve_file("notes.txt", 50001, false, 0, 50, 50, 226);
    assert(r2.ok && r2.completed);

    // 02: diagnostics for ASCII resume, bad reply 426, CRLF injection
    let e1 = transfer_ftp::retrieve_file("notes.txt", 50001, false, 10, 50, 40, 226);
    assert(!e1.ok && e1.rc == 2 && transfer_ftp::ftp_diagnostic(e1.rc) == "resume_requires_binary_type_i");
    let e2 = transfer_ftp::retrieve_file("a.bin", 50001, true, 0, 100, 90, 426);
    assert(!e2.ok && !e2.completed && e2.rc == 3 && transfer_ftp::ftp_diagnostic(e2.rc) == "ftp_transfer_incomplete_or_bad_reply");
    let e3 = transfer_ftp::retrieve_file("a\r\nDELE x", 50001, true, 0, 10, 10, 226);
    assert(!e3.ok && e3.rc == 1 && transfer_ftp::ftp_diagnostic(e3.rc) == "unsafe_ftp_filename_or_pasv_port");

    // 03: zero-byte file complete
    let r0 = transfer_ftp::retrieve_file("empty.bin", 1024, true, 0, 0, 0, 226);
    assert(r0.ok && r0.completed);
    // diagnostic coverage
    assert(transfer_ftp::ftp_diagnostic(0) == "ok");
    assert(transfer_ftp::ftp_diagnostic(1) == "unsafe_ftp_filename_or_pasv_port");
    assert(transfer_ftp::ftp_diagnostic(2) == "resume_requires_binary_type_i");
    assert(transfer_ftp::ftp_diagnostic(3) == "ftp_transfer_incomplete_or_bad_reply");
    assert(transfer_ftp::ftp_diagnostic(99) == "unknown_ftp_error");
    assert(transfer_ftp::ftp_diagnostic(-1) == "unknown_ftp_error");
    print("E2E OK");
}
