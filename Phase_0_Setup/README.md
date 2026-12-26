# Phase 0: Setup (development infrastructure)

## Purpose
Local PostgreSQL/PostGIS and Mosquitto (MQTT 5) for development. Not a production deployment.

## Structure
| Path | Contents |
|---|---|
| docker-compose.yml | Services: postgres, mosquitto; profiles `tls` (mosquitto-tls), `certs` (certgen) |
| infra/ | Broker configuration, ACL start scripts, database role script |
| scripts/ | Development certificate generator |
| tests/ | Verification scripts, mounted in the containers at /etg-tests |
| config/.env.example | Template; copy to `.env` in this folder |
| docs/open_items.md | Unresolved issues and blockers |
| certs/, .env | Local only, ignored by Git |

## Setup (run inside Phase_0_Setup; same in PowerShell and Git Bash)
    cp config/.env.example .env      # skip if .env already exists; then set the four passwords
    docker compose config --quiet
    docker compose run --rm certgen
    docker compose --profile tls up -d --wait

## Tests
    docker compose exec -T postgres sh -c 'sh /etg/10-app-role.sh'
    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh'
    docker compose --profile tls exec -T mosquitto-tls sh -c 'sh /etg-tests/verify-mqtt-tls.sh'

Persistence across container re-creation:

    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh persist-write'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh persist-write'
    docker compose --profile tls down
    docker compose --profile tls up -d --wait
    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh persist-read'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh persist-read'

Stop: `docker compose --profile tls down` (add `-v` only to DELETE all data).

## Accounts and security
- POSTGRES_USER is for setup and migrations. The application uses APP_DB_USER (`etg_app`).
- Ports bind to 127.0.0.1. Certificates are development-only: no revocation, not a production PKI.

## Completion criteria
- [ ] All tests above pass on the development machine, including persistence
- [ ] Remaining items in docs/open_items.md are closed or explicitly marked BLOCKED
