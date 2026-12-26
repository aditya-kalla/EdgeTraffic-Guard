#!/bin/sh
T="${TESTCERTS:-/testcerts}"
H="-V mqttv5 -h localhost -p ${TLS_PORT:-8883} -q 1"
id() { echo "--cafile $T/ca.crt --cert $T/$1.crt --key $T/$1.key"; }
fail=0
check() { if [ "$1" = "$2" ]; then echo "PASS $3"; else echo "FAIL $3"; fail=1; fi; }
roundtrip() { # sub_id sub_topic pub_id pub_topic
  out=$(mktemp)
  mosquitto_sub $H $(id $1) -t "$2" -C 1 -W 4 >"$out" 2>/dev/null &
  sleep 1
  mosquitto_pub $H $(id $3) -t "$4" -m ping >/dev/null 2>&1
  wait
  cat "$out"; rm -f "$out"
}
rejected() { # label, client args...
  label="$1"; shift
  if timeout 8 mosquitto_pub $H "$@" -t et/v1/n/N01/rec/p0 -m x >/dev/null 2>&1; then r=accepted; else r=rejected; fi
  check $r rejected "$label"
}
check "$(roundtrip app et/v1/n/N01/rec/p0 n01 et/v1/n/N01/rec/p0)" ping "mTLS node -> server on rec/p0"
check "$(roundtrip n01 et/v1/n/N01/cmd app et/v1/n/N01/cmd)" ping "mTLS server -> node"
check "$(roundtrip app et/v1/n/N02/rec/p0 n01 et/v1/n/N02/rec/p0)" "" "N01 certificate cannot publish N02 rec/p0"
# A rejection only means something if valid certificates connect.
[ $fail -eq 0 ] || { echo "FAIL positive checks failed; rejection checks skipped"; exit 1; }
rejected "no client certificate (anonymous)" --cafile $T/ca.crt
rejected "password only" --cafile $T/ca.crt -u N01 -P anything
rejected "client certificate from untrusted CA" --cafile $T/ca.crt --cert $T/rogue.crt --key $T/rogue.key
rejected "expired client certificate" $(id expired)
rejected "client refuses broker when CA does not match" --cafile $T/rogue-ca.crt --cert $T/n01.crt --key $T/n01.key
rejected "plaintext connection to TLS port"
exit $fail
