# 06 — Concurrency & Minimal HTTP Server

Two systems examples using bundled `std/sync` and `std/net/http`:

- `worker_pool.pleb` — typed message-passing worker pool over `sync::channel<T>` (zero shared mutable memory, zero data races).
- `server.pleb` — minimal zero-dependency HTTP/1.1 JSON server (`--port 8080`) with a multi-stage **`FROM scratch` `Dockerfile`**.

```sh
pleb run 06-channels-and-http/worker_pool.pleb
pleb build -O2 06-channels-and-http/server.pleb -o /tmp/hello-http
docker build -f 06-channels-and-http/Dockerfile -t pleb-hello-http .
```
