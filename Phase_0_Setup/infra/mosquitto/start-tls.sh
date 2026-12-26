#!/bin/sh
# mTLS test broker. The client certificate CN is the username.
set -eu
R="${RUN_DIR:-/run/etg}"
D="${DATA_DIR:-/mosquitto/data}"
C="${CERT_DIR:-/certs}"
mkdir -p "$R"
for f in ca.crt server.crt server.key; do
  [ -f "$C/$f" ] || { echo "missing $f: run 'docker compose run --rm certgen' first" >&2; exit 1; }
  cp "$C/$f" "$R/$f"
done
{
  echo "user etg-server"
  echo "topic read et/v1/n/+/#"
  for f in ack cmd cfg; do echo "topic write et/v1/n/+/$f"; done
  echo
  echo "user etg-health"
  echo "topic write et/health"
  echo
  echo "user N01"
  for f in rec/p0 state hist hb lwt; do echo "topic write et/v1/n/N01/$f"; done
  for f in ack cmd cfg; do echo "topic read et/v1/n/N01/$f"; done
} > "$R/acl"
chown -R mosquitto:mosquitto "$R" "$D"
chmod 0700 "$R/acl" "$R/server.key"
exec mosquitto -c "${CONF:-/etg/mosquitto-tls.conf}"
