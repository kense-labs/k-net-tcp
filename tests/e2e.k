import std;
import net_tcp from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let port = net::local_port(l);

    var p = net_tcp::Peer { .. }; assert(net_tcp::connect_peer(p, "127.0.0.1", port, 1000)); let peer = net::accept(l, 1000); assert(peer > 0); defer net::close(peer);
    assert(net::poll_read(p.id, 1) == 0 && net_tcp::half_close(p) && !net_tcp::half_close(p));
    assert(net::write(peer, "ok") == 2); var b: u8[>..] = []; assert(net::read(p.id, b, 2) == 2 && b[..] == "ok");
    net_tcp::close(p); net_tcp::close(p); assert(p.id < 0);
    print("E2E OK");
}
