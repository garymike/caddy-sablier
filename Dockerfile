# Caddy with the Sablier plugin (https://github.com/sablierapp/sablier-caddy-plugin).
# Built and published by .github/workflows/build.yml. Both FROM tags must match (the workflow checks).
# Dependabot updates the FROM tags; bump SABLIER_PLUGIN_VERSION by hand.

FROM docker.io/library/caddy:2.11.9-builder AS builder
ARG SABLIER_PLUGIN_VERSION=v1.0.2
# xcaddy resolves modules through the Go checksum database (GOSUMDB), so a tampered module fails the build.
RUN xcaddy build --with github.com/sablierapp/sablier-caddy-plugin@${SABLIER_PLUGIN_VERSION}

FROM docker.io/library/caddy:2.11.9
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
# Same as the official image: the binary may bind 80/443 as a non-root user (run it with only NET_BIND_SERVICE added).
RUN setcap cap_net_bind_service=+ep /usr/bin/caddy && caddy list-modules | grep -q '^http.handlers.sablier$'
LABEL org.opencontainers.image.source="https://github.com/garymike/caddy-sablier" \
      org.opencontainers.image.description="Caddy with the Sablier plugin"
