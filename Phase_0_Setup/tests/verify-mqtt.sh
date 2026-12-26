#!/bin/sh
# Usage: verify-mqtt.sh [all|persist-write|persist-read|persist-cleanup]
H="-V mqttv5 -h 127.0.0.1 -p ${BROKER_PORT:-1883} -q 1"
S="-u $MQTT_SERVER_USER -P $MQTT_SERVER_PASSWORD"
N="-u $MQTT_NODE_USER -P $MQTT_NODE_PASSWORD"
T="et/v1/n/$MQTT_NODE_USER"
fail=0
check() { if [ "$1" = "$2" ]; then echo "PASS $3"; else echo "FAIL $3"; fail=1; fi; }
# roundtrip SUB_AUTH SUB_TOPIC PUB_AUTH PUB_TOPIC -> prints what the subscriber got
roundtrip() {
  out=$(mktemp)
  mosquitto_sub $H $1 -t "$2" -C 1 -W 4 >"$out" 2>/dev/null &
  sleep 1
  mosquitto_pub $H $3 -t "$4" -m ping >/dev/null 2>&1
  wait
  cat "$out"; rm -f "$out"
}
# Persistence marker: retained message on $T/state with payload exactly "persisted".
# persist-read is read-only. Only persist-cleanup removes it, and only if it verifies.
MARKER_HEX=706572736973746564   # "persisted"
verify_marker() {
  want="1|$T/state|$MARKER_HEX"   # retain flag | topic | payload in hex
  got=$(mosquitto_sub $H $S -t "$T/state" -C 1 -W 4 -F '%r|%t|%x'); rc=$?
  if [ $rc -eq 0 ] && [ "$got" = "$want" ]; then echo "PASS retained 'persisted' on $T/state"; return 0; fi
  echo "FAIL retained marker on $T/state (exit $rc, expected '$want', got '$got')"
  return 1
}
case "${1:-all}" in
  persist-write)
    mosquitto_pub $H $N -t "$T/state" -m persisted -r || { echo "FAIL publish"; exit 1; }
    # An MQTT 5 broker can refuse a publish while mosquitto_pub still exits 0: read it back.
    verify_marker || exit 1 ;;
  persist-read)
    verify_marker || { echo "evidence left untouched"; exit 1; } ;;
  persist-cleanup)
    verify_marker || { echo "FAIL cleanup refused; evidence left untouched"; exit 1; }
    mosquitto_pub $H $N -t "$T/state" -r -n || { echo "FAIL clear publish"; exit 1; }
    got=$(mosquitto_sub $H $S -t "$T/state" -C 1 -W 3 -F '%r|%t|%x' 2>/dev/null); rc=$?
    if [ $rc -eq 27 ] && [ -z "$got" ]; then echo "PASS retained marker removed"
    else echo "FAIL retained marker removal not confirmed (exit $rc)"; exit 1; fi ;;
  all)
    mosquitto_pub $H -t et/health -n >/dev/null 2>&1; check $([ $? -ne 0 ] && echo y) y "anonymous rejected"
    mosquitto_pub $H -u "$MQTT_NODE_USER" -P wrong -t "$T/hb" -n >/dev/null 2>&1; check $([ $? -ne 0 ] && echo y) y "wrong password rejected"
    check "$(roundtrip "$S" "$T/rec/p0" "$N" "$T/rec/p0")" ping "node -> server on rec/p0 (MQTT 5, QoS 1)"
    check "$(roundtrip "$N" "$T/cmd" "$S" "$T/cmd")" ping "server -> node"
    check "$(roundtrip "$S" "$T/rec" "$N" "$T/rec")" "" "parent topic rec is not writable"
    for f in rec/p0 state hist hb lwt; do
      check "$(roundtrip "$S" "et/v1/n/N02/$f" "$N" "et/v1/n/N02/$f")" "" "N01 cannot publish N02 $f"
    done
    check "$(roundtrip "$N" "et/v1/n/N02/cmd" "$S" "et/v1/n/N02/cmd")" "" "N01 cannot read N02 cmd" ;;
  *) echo "usage: $0 [all|persist-write|persist-read|persist-cleanup]" >&2; exit 2 ;;
esac
exit $fail
