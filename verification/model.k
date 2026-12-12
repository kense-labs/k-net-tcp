import std;
import net_tcp from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let ports = [-1, 0, 1, 80, 65535, 65536]; let times = [-1, 0, 1, 100, 2147483647, 2147483648];
    for i in 36 { var p = net_tcp::Peer { .. }; let a = i / 6; let b = i % 6;
        law(i, a >= 2 && a <= 4 && b >= 2 && b <= 4, net_tcp::allowed(p, "localhost", ports[a], times[b]), p.id == -1 && !p.writing); }
}
