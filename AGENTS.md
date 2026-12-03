# Agent Guide — laravel-v/broadcasting

Standalone WebSocket package (`module broadcast`). Never block tests with
`listen()` — assert configuration only. No Reverb-style server yet; channel
auth stays in the skeleton until the server lands.

Verify: `v vet . && v test .` (plus stock 0.5.2 loop before push).
