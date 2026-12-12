import std;
import os;
import error_exit from "..";
fn main() {
    let frames = [error_exit::Frame { code: 2, message: "missing", .. }]; let rules = [error_exit::Rule { code: 2, status: 66 }]; var out = error_exit::Exit { .. };
    assert(error_exit::map_exit(frames[..], 0, rules[..], out) == 0); exit(out.status as i32);
}
