import std;
import error_exit from "..";
import os;
fn main() {
    var frames = [error_exit::Frame { code: 2, message: "missing", .. }, error_exit::Frame { code: 3, message: "load", file: "a", line: 8, cause: 0, .. }, error_exit::Frame { code: 4, message: "job", cause: 1, .. }];
    var rules = [error_exit::Rule { code: 2, status: 66 }, error_exit::Rule { code: 3, status: 65 }]; var out = error_exit::Exit { .. };
    assert(error_exit::map_exit(frames[..], 2, rules[..], out) == 0 && out.status == 66 && frames[out.root].message[..] == "missing" && frames[1].line == 8);
    rules[1].code = 2; assert(error_exit::exit_diagnostic(error_exit::map_exit(frames[..], 2, rules[..], out)) == "duplicate code" && out.status == 66);
    var other = error_exit::Exit { .. }; assert(error_exit::map_exit(frames[0..1], 0, rules[0..1], other) == 0 && other.status == out.status);
    assert(error_exit::is_user_exit_status(1) && error_exit::is_user_exit_status(125) && !error_exit::is_user_exit_status(0) && !error_exit::is_user_exit_status(126));
    assert(error_exit::signal_exit_status(9) == 137 && error_exit::signal_exit_status(0) == -1 && error_exit::exit_signal(137) == 9 && error_exit::exit_signal(66) == 0);
    assert(error_exit::sysexit_name(0) == "ok" && error_exit::sysexit_name(64) == "usage" && error_exit::sysexit_name(127) == "command_not_found" && error_exit::sysexit_name(99) == "unknown");
    var fb = error_exit::Exit { .. }; assert(error_exit::map_exit_default(frames[0..1], 0, rules[1..1], 70, fb) == 0 && fb.status == 70 && !fb.matched);
    assert(error_exit::map_exit_default(frames[0..1], 0, rules[1..1], 0, fb) == 4);
    var args = str("k\x00run\x00tests/child.k\x00\x00"); let id = proc_spawn_ex(args, "", "", true, "", false, false); assert(id > 0); let status = proc_wait(id); proc_close(id); assert(status == out.status);
    print("E2E OK");
}
