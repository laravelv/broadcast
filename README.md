# laravelv/broadcasting

Real-time primitives for Laravel V (`import laravelv.broadcasting`).
`WebSocketServer` wraps `net.websocket` with ping management; channel
authorization routes live in the skeleton (`routes/channels.v`).

## Install

```sh
mkdir -p .vmodules/laravelv
git clone https://github.com/laravelv/broadcasting .vmodules/laravelv/broadcasting
git -C .vmodules/laravelv/broadcasting checkout v0.1.0
```

## Use

```v
import laravelv.broadcasting

mut w := broadcasting.new_websocket_server(8099, '/ws')
w.set_ping_interval(10)
w.on_message(fn (mut c websocket.Client, msg &websocket.Message) ! {})
w.listen()!
```
