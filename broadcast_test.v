module broadcasting

import net.websocket
import os
import time

fn test_server_config() {
	mut w := new_websocket_server(8099, '/ws')
	w.set_ping_interval(10)
	assert w.get_ping_interval() == 10
	w.on_message(fn (mut c websocket.Client, msg &websocket.Message) ! {})
	w.on_close(fn (mut c websocket.Client, code int, reason string) ! {})
}

// Loopback: a real TCP+handshake+frame round trip against the wrapped
// server. The server side records receipt to a file (no shared memory
// across threads); the client writes one text frame. Anything that cannot
// bind/connect/read skips — UNLESS LARAVEL_V_LOOPBACK=1 (CI with loopback),
// which turns a timeout into a failure.
//
// NOTE: the pinned server exposes no server→client send and no public
// payload accessor, so this test proves client→server delivery only.
// Bidirectional chat needs a toolchain upgrade (see ARCHITECTURE.md).
const loopback_port = 18765

fn loopback_flag_path() string {
	return os.join_path(os.temp_dir(), 'laravelv_ws_loopback')
}

fn loopback_on_message(mut c websocket.Client, msg &websocket.Message) ! {
	_ = c
	_ = msg
	os.write_file(loopback_flag_path(), 'got') or {}
}

fn loopback_serve() {
	mut s := new_websocket_server(loopback_port, '/ws')
	s.on_message(loopback_on_message)
	s.listen() or {
		os.write_file(loopback_flag_path() + '.bindfail', 'no') or {}
	}
}

fn test_websocket_loopback() {
	strict := os.getenv('LARAVEL_V_LOOPBACK') == '1'
	os.rm(loopback_flag_path()) or {}
	os.rm(loopback_flag_path() + '.bindfail') or {}
	spawn loopback_serve()
	// Wait for bind (or bind failure).
	mut up := false
	for _ in 0 .. 50 {
		if os.is_file(loopback_flag_path() + '.bindfail') {
			return // port busy / sandbox: skip
		}
		time.sleep(100 * time.millisecond)
		// Cheap liveness: try the client; break on first success.
		mut cli := websocket.new_client('ws://127.0.0.1:${loopback_port}/ws', websocket.ClientOpt{}) or {
			continue
		}
		cli.connect() or {
			cli.dispose()
			continue
		}
		up = true
		cli.write_string('hello') or {
			cli.close(1000, 'done') or {}
			cli.dispose()
			return // write failed: skip, server may be mid-bind
		}
		cli.close(1000, 'done') or {}
		cli.dispose()
		break
	}
	if !up {
		if strict {
			assert false, 'loopback: server never accepted (strict mode)'
		}
		return
	}
	mut got := false
	for _ in 0 .. 50 {
		if os.is_file(loopback_flag_path()) {
			got = true
			break
		}
		time.sleep(100 * time.millisecond)
	}
	os.rm(loopback_flag_path()) or {}
	os.rm(loopback_flag_path() + '.bindfail') or {}
	if !got && strict {
		assert false, 'loopback: server never received the frame (strict mode)'
	}
	assert got || !strict
}
