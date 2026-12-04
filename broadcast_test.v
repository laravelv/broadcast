module broadcasting

import net.websocket

fn test_server_config() {
	mut w := new_websocket_server(8099, '/ws')
	w.set_ping_interval(10)
	assert w.get_ping_interval() == 10
	w.on_message(fn (mut c websocket.Client, msg &websocket.Message) ! {})
	w.on_close(fn (mut c websocket.Client, code int, reason string) ! {})
}
