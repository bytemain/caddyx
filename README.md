# caddyx

[![Build Docker Image](https://github.com/bytemain/caddyx/actions/workflows/build-and-push.yml/badge.svg?branch=main)](https://github.com/bytemain/caddyx/actions/workflows/build-and-push.yml)

Caddy 2.11.9 with caddy-docker-proxy 2.13.1, Cloudflare DNS 0.2.4 and AliDNS 1.0.29.

- https://github.com/lucaslorentz/caddy-docker-proxy

## Quick Start

More info you can see: <https://github.com/bytemain/caddyx/pkgs/container/caddyx>

Install from the command line:

```sh
docker pull ghcr.io/bytemain/caddyx:main
```

The image starts in Docker proxy mode. Each build checks the Caddy version, both DNS provider modules and the Docker proxy command. For a production deployment, pin the digest of the published image.

## Behind Scene

<https://caddyserver.com/>

Building your own Caddy-based image By [Caddy Docker Builder](https://hub.docker.com/_/caddy)

## Examples

For examples please see `examples/`.
