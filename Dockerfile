ARG CADDY_VERSION=2.11.9
FROM caddy:${CADDY_VERSION}-builder AS builder

ARG CADDY_VERSION
RUN xcaddy build "v${CADDY_VERSION}" \
    --with github.com/lucaslorentz/caddy-docker-proxy/v2@v2.13.1 \
    --with github.com/caddy-dns/cloudflare@v0.2.4 \
    --with github.com/caddy-dns/alidns@v1.0.29

FROM caddy:${CADDY_VERSION}

ARG CADDY_VERSION
RUN apk add -U --no-cache curl

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

RUN set -eu; \
    test "$(caddy version | cut -d ' ' -f 1)" = "v${CADDY_VERSION}"; \
    caddy list-modules > /tmp/caddy-modules; \
    grep -Fx 'dns.providers.cloudflare' /tmp/caddy-modules; \
    grep -Fx 'dns.providers.alidns' /tmp/caddy-modules; \
    caddy docker-proxy --help > /dev/null; \
    rm /tmp/caddy-modules

CMD ["caddy", "docker-proxy"]
