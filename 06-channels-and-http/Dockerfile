FROM debian:bookworm-slim AS builder

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl tar \
    && rm -rf /var/lib/apt/lists/*

ENV PLEB_INSTALL_DIR=/usr/local/bin
RUN curl -fsSL https://raw.githubusercontent.com/pleblang/pleb/main/install.sh | sh

WORKDIR /src
COPY 06-channels-and-http/server.pleb ./server.pleb
RUN mkdir -p /out && pleb build -O2 server.pleb -o /out/server

FROM scratch
COPY --from=builder /out/server /server
EXPOSE 8080
ENTRYPOINT ["/server", "--port", "8080"]
