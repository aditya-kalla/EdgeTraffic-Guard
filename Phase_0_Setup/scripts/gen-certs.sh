#!/bin/sh
# DEVELOPMENT certificates only. Not a production PKI (no revocation, CA key kept on this machine).
# Usage: gen-certs.sh <certs-dir> [--regenerate]
# Works with OpenSSL 1.1.1 and 3.x. Never takes extensions from the system openssl.cnf, and
# uses only relative paths and config files, so Git Bash does not rewrite arguments.
# This script deletes no files. Scratch files stay in <certs-dir>/.work.* (ignored by Git).
set -eu
umask 077
OUT="${1:?usage: gen-certs.sh <certs-dir> [--regenerate]}"
MODE="${2:-}"
case "$MODE" in ""|--regenerate) ;; *) echo "unknown option: $MODE" >&2; exit 2 ;; esac

mkdir -p "$OUT"
OUT=$(cd "$OUT" && pwd)
existing=""
for d in ca broker test; do
  if [ -d "$OUT/$d" ] && [ -n "$(ls -A "$OUT/$d")" ]; then existing="$existing $d"; fi
done
if [ -n "$existing" ] && [ "$MODE" != "--regenerate" ]; then
  echo "Certificates already exist in:$existing. Nothing changed." >&2
  echo "To back them up and create a new PKI, pass --regenerate." >&2
  exit 1
fi

S="$OUT/.work.$(date +%Y%m%d-%H%M%S).$$"
mkdir "$S"
cd "$S"
mkdir ca broker test work

key() { openssl genpkey -algorithm EC -pkeyopt ec_paramgen_curve:P-256 -out "$1" 2>/dev/null; }
serial() { echo "0x01$(openssl rand -hex 15)"; }
reqcnf() { printf '[req]\ndistinguished_name=dn\nprompt=no\n[dn]\nCN=%s\n' "$1" > work/req.cnf; }

make_ca() { # key cert cn
  key "$1"
  reqcnf "$3"
  printf '[v3_ca]\nbasicConstraints=critical,CA:TRUE,pathlen:0\nkeyUsage=critical,keyCertSign,cRLSign\nsubjectKeyIdentifier=hash\nauthorityKeyIdentifier=keyid:always\n' >> work/req.cnf
  openssl req -x509 -new -config work/req.cnf -extensions v3_ca -key "$1" -sha256 \
    -days 365 -set_serial "$(serial)" -out "$2"
}

csr() { # cn keyfile eku [san]
  key "$2"
  reqcnf "$1"
  openssl req -new -config work/req.cnf -key "$2" -out work/csr
  {
    echo "[v3]"
    echo "basicConstraints=critical,CA:FALSE"
    echo "keyUsage=critical,digitalSignature"
    echo "extendedKeyUsage=$3"
    echo "subjectKeyIdentifier=hash"
    echo "authorityKeyIdentifier=keyid:always"
    if [ -n "${4:-}" ]; then echo "subjectAltName=$4"; fi
  } > work/ext.cnf
}

sign() { # outcert cacert cakey
  openssl x509 -req -in work/csr -CA "$2" -CAkey "$3" -set_serial "$(serial)" -sha256 \
    -days 90 -extfile work/ext.cnf -extensions v3 -out "$1" 2>/dev/null
}

sign_expired() { # outcert ; fixed past validity, via "openssl ca" (portable)
  : > work/index.txt
  printf '[ca]\ndefault_ca=d\n[d]\ndatabase=work/index.txt\nnew_certs_dir=work\nrand_serial=yes\ndefault_md=sha256\npolicy=p\nunique_subject=no\n[p]\ncommonName=supplied\n' > work/ca.cnf
  openssl ca -batch -notext -config work/ca.cnf -cert ca/ca.crt -keyfile ca/ca.key \
    -startdate 20200101000000Z -enddate 20200102000000Z \
    -extfile work/ext.cnf -extensions v3 -in work/csr -out "$1" 2>/dev/null
}

make_ca ca/ca.key ca/ca.crt "ETG development CA"
cp ca/ca.crt broker/ca.crt
cp ca/ca.crt test/ca.crt

csr localhost broker/server.key serverAuth "DNS:localhost,DNS:mosquitto-tls,IP:127.0.0.1"
sign broker/server.crt ca/ca.crt ca/ca.key
for pair in N01:n01 etg-server:app etg-health:health; do
  csr "${pair%:*}" "test/${pair#*:}.key" clientAuth
  sign "test/${pair#*:}.crt" ca/ca.crt ca/ca.key
done

# Negative fixtures
csr N01 test/expired.key clientAuth
sign_expired test/expired.crt
make_ca work/rogue-ca.key test/rogue-ca.crt "Untrusted CA"
csr N01 test/rogue.key clientAuth
sign test/rogue.crt test/rogue-ca.crt work/rogue-ca.key

# ---- validation: nothing is installed unless every check passes ----
die() { echo "VALIDATION FAILED: $1 (existing certificates untouched)" >&2; exit 1; }
v() { openssl verify -x509_strict "$@" 2>&1; }

for c in ca/ca.crt broker/server.crt test/*.crt; do
  dup=$(openssl x509 -in "$c" -noout -text | sed -n 's/^ *\(X509v3 [^:]*\):.*/\1/p' | sort | uniq -d)
  [ -z "$dup" ] || die "$c has duplicate extension: $dup"
done
v -CAfile ca/ca.crt ca/ca.crt >/dev/null || die "CA certificate"
for n in localhost mosquitto-tls; do
  v -CAfile ca/ca.crt -purpose sslserver -verify_hostname "$n" broker/server.crt >/dev/null || die "server SAN $n"
done
v -CAfile ca/ca.crt -purpose sslserver -verify_ip 127.0.0.1 broker/server.crt >/dev/null || die "server SAN 127.0.0.1"
if v -CAfile ca/ca.crt -verify_hostname wrong.invalid broker/server.crt >/dev/null; then die "server accepted a wrong name"; fi
if v -CAfile ca/ca.crt -purpose sslclient broker/server.crt >/dev/null; then die "server cert usable as client"; fi
for pair in N01:n01 etg-server:app etg-health:health; do
  c="test/${pair#*:}.crt"
  v -CAfile ca/ca.crt -purpose sslclient "$c" >/dev/null || die "$c chain or client purpose"
  if v -CAfile ca/ca.crt -purpose sslserver "$c" >/dev/null; then die "$c usable as server"; fi
  cn=$(openssl x509 -in "$c" -noout -subject -nameopt multiline | sed -n 's/^ *commonName *= //p')
  [ "$cn" = "${pair%:*}" ] || die "$c identity is '$cn'"
done
if out=$(v -CAfile ca/ca.crt -purpose sslclient test/expired.crt); then die "expired cert accepted"; fi
case "$out" in *"certificate has expired"*) ;; *) die "expired cert failed for another reason: $out" ;; esac
v -CAfile ca/ca.crt -purpose sslclient -no_check_time test/expired.crt >/dev/null || die "expired fixture is broken beyond expiry"
if v -CAfile ca/ca.crt -purpose sslclient test/rogue.crt >/dev/null; then die "rogue cert accepted by our CA"; fi
v -CAfile test/rogue-ca.crt -purpose sslclient test/rogue.crt >/dev/null || die "rogue fixture invalid under its own CA"

chmod 600 ca/*.key broker/*.key test/*.key
chmod 644 ca/*.crt broker/*.crt test/*.crt
chmod 755 broker test

# ---- install ----
if [ -n "$existing" ]; then
  B="$OUT/backup-$(date +%Y%m%d-%H%M%S)"
  mkdir "$B"
  for d in $existing; do mv "$OUT/$d" "$B/$d"; done
  echo "previous certificates moved to certs/$(basename "$B")"
fi
for d in ca broker test; do
  if [ -d "$OUT/$d" ]; then rmdir "$OUT/$d"; fi   # only ever an empty directory
  mv "$S/$d" "$OUT/$d"
done
echo "all certificate checks passed; written to $OUT ($(openssl version))"
