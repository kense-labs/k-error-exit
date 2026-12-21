namespace error_exit;
import std;
// A chain is stored root first. Cause points to an earlier frame or -1.
// Zero line and column mean that the source position is unavailable.
struct Frame { code: i64, message: u8[..255], file: u8[..127] = "", line: i64 = 0, column: i64 = 0, cause: i64 = -1 }
inline fn validate(frames: const Frame[:]) -> i64 {
    for i in frames.len { let f = frames[i];
        if f.code == 0 || f.message.len == 0 || f.line < 0 || f.column < 0 || (f.line == 0 && f.column != 0) { return 1; }
        if f.cause < -1 || f.cause >= i { return 2; }
    }
    return 0;
}
inline fn root_index(frames: const Frame[:], at: i64) -> i64 {
    var pos = at; if pos < 0 || pos >= frames.len { return -1; }
    while frames[pos].cause != -1 { let next = frames[pos].cause; if next < 0 || next >= pos { return -1; } pos = next; }
    return pos;
}
struct Rule { code: i64, status: i64 }
struct Exit { root: i64 = -1, code: i64 = 0, status: i64 = 0, matched: bool = false }
inline fn exit_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 3 { return "unknown frame"; } if rc == 4 { return "invalid rule"; } if rc == 5 { return "duplicate code"; } return "invalid chain"; }
// Reserve 0 for success and 126 and above for shell and signal statuses.
inline fn is_user_exit_status(status: i64) -> bool { return status >= 1 && status <= 125; }
inline fn signal_exit_status(sig: i64) -> i64 { if sig < 1 || sig > 127 { return -1; } return 128 + sig; }
inline fn exit_signal(status: i64) -> i64 { if status < 129 || status > 255 { return 0; } return status - 128; }
inline fn sysexit_name(status: i64) -> const u8[:] {
    if status == 0 { return "ok"; }
    if status == 1 { return "general"; }
    if status == 64 { return "usage"; }
    if status == 65 { return "dataerr"; }
    if status == 66 { return "noinput"; }
    if status == 69 { return "unavailable"; }
    if status == 70 { return "software"; }
    if status == 71 { return "oserr"; }
    if status == 73 { return "cantcreat"; }
    if status == 74 { return "ioerr"; }
    if status == 75 { return "tempfail"; }
    if status == 77 { return "noperm"; }
    if status == 78 { return "config"; }
    if status == 126 { return "cannot_execute"; }
    if status == 127 { return "command_not_found"; }
    return "unknown";
}
inline fn map_exit_default(frames: const Frame[:], at: i64, rules: const Rule[:], fallback: i64, out: Exit&) -> i64 {
    if fallback < 1 || fallback > 125 { return 4; }
    let rc = validate(frames); if rc != 0 { return rc; }
    let root = root_index(frames, at); if root < 0 { return 3; } let code = frames[root].code;
    var status = fallback; var matched = false;
    for i in rules.len {
        let rule = rules[i]; if rule.status < 1 || rule.status > 125 || rule.code == 0 { return 4; }
        for j in i { if rules[j].code == rule.code { return 5; } }
        if rule.code == code { matched = true; status = rule.status; }
    }
    out.root = root; out.code = code; out.status = status; out.matched = matched; return 0;
}
inline fn map_exit(frames: const Frame[:], at: i64, rules: const Rule[:], out: Exit&) -> i64 {
    return map_exit_default(frames, at, rules, 1, out);
}
