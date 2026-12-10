# chaoxi-core

Minimal container for a VLESS-over-WebSocket origin behind a Cloudflare named tunnel.

- `xray` listens on `PORT` (default 8080), path `WS_PATH` (default `/ray`).
- `cloudflared` runs only when `TUNNEL_TOKEN` is set.

## Env

| var | required | meaning |
| --- | --- | --- |
| `UUID` | yes | VLESS client UUID |
| `PORT` | no | listen port, default 8080 |
| `WS_PATH` | no | websocket path, default `/ray` |
| `TUNNEL_TOKEN` | no | Cloudflare tunnel token; enables cloudflared |

No secrets are stored in the repository.