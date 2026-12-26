# Data Schemas and APIs

## Contract rules
Every message must carry schema version, source/node identity, event time, server receive time (server-side), sequence/epoch, units, quality flags, provenance and configuration/calibration version where applicable. Reject NaN/Inf, invalid ranges, unknown enums, oversized payloads, expired messages and unauthorized publishers. Duplicate identical messages are idempotent; duplicate altered payloads are security/integrity events.

## MQTT 5
Use per-node authenticated identity and broker ACLs. Topic hierarchy must encode environment, node and message family; exact topic strings must be centralized in configuration and validated against ACLs. Do not publish personal data or raw video/audio. Use TLS 1.2+ with project CA pinned on node; rotate/revoke credentials. One connection per node identity; broker limits connections, packet size and message rate.

## Time and ordering
Store node event time separately from server receive time. If time quality is unsynced, do not trust node ordering. Master starting rule: a live record must be within 120 s [T] of receive time and newer than current state; otherwise it is backlog/history only. Reconnecting node sends current live snapshot first, then P0 backlog oldest-first. Old backlog must never overwrite newer live state.

## Idempotency and replay
Persist node epoch and sequence number. Epoch changes when database identity is recreated; sequence persists across reboots. Reject replayed/out-of-order live state, but retain valid backlog for history. Idempotency key includes node ID, epoch and sequence.

## Backend
FastAPI modular monolith; PostgreSQL/PostGIS. Keep raw high-rate telemetry retention short (master specifies 14 days for 10-second records as a design policy); minute aggregates are longer-lived under approved thesis/institution retention. Do not add Redis/TimescaleDB without measured need.

## API boundaries
- Phase 6 publishes immutable network snapshots and active incident views.
- Phase 7 consumes snapshot and incident interfaces; each route calculation pins a single revision.
- Phase 8 receives route/release decisions and creates versioned campaigns.
- Phase 9 fetches latest campaign details; pushes only wake the app and are not authoritative content.
- Phase 9 route sharing endpoint accepts only active consented trip-scoped data, with expiry/revocation.

## Canonical semantic constraints
- `confirmed_verified` is the only route-authoritative incident state.
- Capacity fields must specify units and whether incident/width reduction is already incorporated.
- All geographic geometry declares coordinate reference system.
- Every decision carries config version and reason codes.
- See each phase's source chapter for detailed fields and implementation-specific endpoint descriptions; do not invent fields when integrating—freeze the contract jointly.
