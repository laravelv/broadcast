# laravel-v/broadcasting

Real-time primitives for Laravel V (`import broadcast`). `WebSocketServer`
wraps `net.websocket` with ping management; channel authorization routes live
in the skeleton (`routes/channels.v`).

## Install

```sh
mkdir -p .vmodules
git clone https://github.com/laravel-v/broadcasting .vmodules/broadcast
git -C .vmodules/broadcast checkout v0.1.0
```

Note: the module name is `broadcast` (directory `broadcasting` is the repo).
This avoids collisions with app-level channel code.

## Use

```v
import broadcast

mut w := broadcast.new_websocket_server(8099, '/ws')
w.set_ping_interval(10)
w.on_message(fn (mut c websocket.Client, msg &websocket.Message) ! {})
w.listen()!
```
