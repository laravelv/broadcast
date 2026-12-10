# Agent Guide — laravelv/broadcasting

Standalone WebSocket package (`module broadcasting`, `import laravelv.broadcasting`). Never block tests with
`listen()` — assert configuration only. No Reverb-style server yet; channel
auth stays in the skeleton until the server lands.

Verify: `v vet . && v test .` (plus stock 0.5.3 loop before push).
