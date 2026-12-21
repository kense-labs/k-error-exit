import std;
import error_exit from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let statuses = [-1, 0, 1, 64, 125, 126, 255]; var k = 0;
    for depth in 1..5 { for code in 1..4 { for status in statuses { for dup in 2 {
        var a: error_exit::Frame[>..] = []; for i in depth { a.push(error_exit::Frame { code: if i == 0 { code } else { 1 }, message: "x", cause: i - 1, .. }); }
        let rules = [error_exit::Rule { code: 1, status: status }, error_exit::Rule { code: 2 - dup, status: 65 }]; var out = error_exit::Exit { .. };
        let rc = error_exit::map_exit(a, depth - 1, rules[..], out);
        let valid = status == 1 || status == 64 || status == 125; let want = valid && dup == 0; var ok = out.status == 0 && out.root == -1 && rc == (if valid { 5 } else { 4 });
        if want { let table = [status, 65, 1]; ok = out.root == 0 && out.code == code && out.status == table[code - 1] && out.matched == (code != 3); }
        law(k, want, rc == 0, ok); k += 1;
    } } } }
    for sig in [0, 1, 9, 15, 127, 128] {
        let st = error_exit::signal_exit_status(sig);
        let want = sig >= 1 && sig <= 127;
        let ok = if want { st == 128 + sig && error_exit::exit_signal(st) == sig && !error_exit::is_user_exit_status(st) } else { st == -1 };
        law(k, want, st >= 0, ok); k += 1;
    }
    var fb = error_exit::Exit { .. };
    let one = [error_exit::Frame { code: 9, message: "m", .. }];
    let empty_rules: error_exit::Rule[0] = [];
    let rc_fb = error_exit::map_exit_default(one[..], 0, empty_rules[..], 70, fb);
    law(k, true, rc_fb == 0, fb.status == 70 && !fb.matched && error_exit::sysexit_name(fb.status) == "software"); k += 1;
}
