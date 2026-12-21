namespace net_tcp;

import std;
import net;

struct Peer { id: i64 = -1, writing: bool = false }
inline fn allowed(p: Peer&, host: const u8[:], port: i64, ms: i64) -> bool {
    if p.id > 0 || host.len == 0 || contains(host, 0) || port <= 0 || port > 65535 || ms < 1 || ms > 2147483647 { return false; } return true;
}
inline fn connect_peer(p: Peer&, host: const u8[:], port: i64, ms: i64) -> bool {
    if !allowed(p, host, port, ms) { return false; }
    let id = net::connect_tcp(host, port as i32, ms as i32); if id <= 0 { return false; }
    if !net::set_timeout(id, ms as i32, ms as i32) { net::close(id); return false; }
    p = Peer { id, true }; return true;
}
inline fn half_close(p: Peer&) -> bool {
    if !p.writing || !net::shutdown_write(p.id) { return false; } p.writing = false; return true;
}
inline fn close(p: Peer&) { if p.id > 0 { net::close(p.id); p = Peer { .. }; } }
