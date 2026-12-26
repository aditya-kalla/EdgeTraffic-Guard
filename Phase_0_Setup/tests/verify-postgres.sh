#!/bin/sh
# Usage: verify-postgres.sh [all|persist-write|persist-read|persist-cleanup]
# Uses the container network name so SCRAM is exercised (the image trusts 127.0.0.1).
H="${DB_HOST:-postgres}"
base() { psql -X -q -v ON_ERROR_STOP=1 -h "$H" -d "$POSTGRES_DB" -tA "$@"; }
admin() { PGPASSWORD="$POSTGRES_PASSWORD" base -U "$POSTGRES_USER" "$@"; }
app() { PGPASSWORD="$APP_DB_PASSWORD" base -U "$APP_DB_USER" "$@"; }
fail=0
ok() { l="$1"; shift; if "$@" >/dev/null 2>&1; then echo "PASS $l"; else echo "FAIL $l"; fail=1; fi; }
no() { l="$1"; shift; if "$@" >/dev/null 2>&1; then echo "FAIL $l"; fail=1; else echo "PASS $l"; fi; }
# Persistence marker: table etg.persist_check(v integer), every row = 1.
# persist-read is read-only. Only persist-cleanup removes it, and only if it verifies.
result() { if [ "$1" -eq 0 ]; then echo "PASS $2"; else echo "FAIL $2"; fi; }
verify_marker() {
  got=$(admin -c "SELECT to_regclass('etg.persist_check') IS NOT NULL") || { echo "FAIL cannot query database"; return 1; }
  [ "$got" = t ] || { echo "FAIL table etg.persist_check does not exist"; return 1; }
  got=$(admin -c "SELECT data_type FROM information_schema.columns WHERE table_schema='etg' AND table_name='persist_check' AND column_name='v'") || { echo "FAIL cannot read column definition"; return 1; }
  [ "$got" = integer ] || { echo "FAIL column v: expected integer, got '$got'"; return 1; }
  got=$(admin -c "SELECT coalesce(string_agg(DISTINCT coalesce(v::text,'NULL'), ','), 'no rows') FROM etg.persist_check") || { echo "FAIL cannot read marker"; return 1; }
  [ "$got" = 1 ] || { echo "FAIL marker: expected '1', got '$got'"; return 1; }
  echo "PASS etg.persist_check holds marker 1"
}
case "${1:-all}" in
  persist-write)
    admin -c "CREATE TABLE IF NOT EXISTS etg.persist_check(v integer)" &&
      admin -c "INSERT INTO etg.persist_check SELECT 1 WHERE NOT EXISTS (SELECT 1 FROM etg.persist_check WHERE v = 1)"
    rc=$?; result $rc "marker write"
    [ $rc -eq 0 ] || exit 1
    verify_marker || exit 1 ;;
  persist-read)
    verify_marker || { echo "evidence left untouched"; exit 1; } ;;
  persist-cleanup)
    verify_marker || { echo "FAIL cleanup refused; evidence left untouched"; exit 1; }
    admin -c "DROP TABLE etg.persist_check"
    rc=$?; result $rc "marker table removed"
    [ $rc -eq 0 ] || exit 1 ;;
  all)
    ok "admin connects" admin -c "SELECT 1"
    ok "app role connects" app -c "SELECT 1"
    ok "PostGIS installed" app -c "SELECT postgis_version()"
    d=$(app -c "SELECT round(ST_Distance('SRID=4326;POINT(83.30 17.70)'::geography,'SRID=4326;POINT(83.30 17.71)'::geography))")
    ok "geography query (${d} m)" test "${d:-0}" -gt 1000
    no "wrong admin password rejected" env PGPASSWORD=wrong psql -X -h "$H" -U "$POSTGRES_USER" -d "$POSTGRES_DB" -c "SELECT 1"
    no "wrong app password rejected" env PGPASSWORD=wrong psql -X -h "$H" -U "$APP_DB_USER" -d "$POSTGRES_DB" -c "SELECT 1"
    ok "app role is not superuser/createdb/createrole" sh -c "[ \"\$(PGPASSWORD=\$APP_DB_PASSWORD psql -X -h $H -U \$APP_DB_USER -d \$POSTGRES_DB -tAc 'SELECT rolsuper OR rolcreatedb OR rolcreaterole FROM pg_roles WHERE rolname=current_user')\" = f ]"
    no "app cannot create table in etg" app -c "CREATE TABLE etg.x(v int)"
    no "app cannot create table in public" app -c "CREATE TABLE public.x(v int)"
    no "app cannot create role" app -c "CREATE ROLE x"
    admin -c "DROP TABLE IF EXISTS etg.dml_check" -c "CREATE TABLE etg.dml_check(v int)"
    ok "app can insert/update/delete in etg" app -c "INSERT INTO etg.dml_check VALUES (1)" -c "UPDATE etg.dml_check SET v=2" -c "DELETE FROM etg.dml_check"
    admin -c "DROP TABLE etg.dml_check" ;;
  *) echo "usage: $0 [all|persist-write|persist-read|persist-cleanup]" >&2; exit 2 ;;
esac
exit $fail
