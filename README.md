# laravelv/broadcast

[![CI](https://github.com/laravelv/broadcast/actions/workflows/ci.yml/badge.svg)](https://github.com/laravelv/broadcast/actions/workflows/ci.yml) [![Version](https://img.shields.io/github/v/tag/laravelv/broadcast)](https://github.com/laravelv/broadcast/releases)

Real-time primitives for Laravel V (`import laravelv.broadcast`).
`WebSocketServer` wraps `net.websocket` with ping management; channel
authorization routes live in the skeleton (`routes/channels.v`).

## Install

```sh
mkdir -p .vmodules/laravelv
git clone https://github.com/laravelv/broadcast .vmodules/laravelv/broadcast
git -C .vmodules/laravelv/broadcast checkout v0.7.1
```

## Use

```v
import laravelv.broadcast

mut w := broadcast.new_websocket_server(8099, '/ws')
w.set_ping_interval(10)
w.on_message(fn (mut c websocket.Client, msg &websocket.Message) ! {})
w.listen()!
```

## License

MIT — see [LICENSE](LICENSE).
