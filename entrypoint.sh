#!/bin/sh
set -e

: "${UUID:?UUID env var is required}"
PORT="${PORT:-8080}"
WS_PATH="${WS_PATH:-/ray}"

cat > /tmp/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "listen": "0.0.0.0",
      "port": $PORT,
      "protocol": "vless",
      "settings": { "clients": [ { "id": "$UUID" } ], "decryption": "none" },
      "streamSettings": { "network": "ws", "wsSettings": { "path": "$WS_PATH" } }
    }
  ],
  "outbounds": [ { "protocol": "freedom", "tag": "direct" } ]
}
EOF

if [ -n "$TUNNEL_TOKEN" ]; then
  echo "[entrypoint] starting cloudflared tunnel (http2)"
  cloudflared tunnel --no-autoupdate --protocol http2 --loglevel info run --token "$TUNNEL_TOKEN" &
fi

echo "[entrypoint] starting xray on :$PORT path=$WS_PATH"
exec xray run -c /tmp/config.json