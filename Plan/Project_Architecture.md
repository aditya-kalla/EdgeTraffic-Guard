# Project Architecture

## 1. System purpose and frozen architecture
EdgeTraffic Guard is a privacy-preserving edge-to-server traffic monitoring and advisory rerouting prototype for heterogeneous Indian urban roads. Edge nodes perform perception and derive compact traffic evidence. The central server performs authoritative neighbour verification, network-state snapshots, routing, traffic allocation and alert orchestration. The mobile client is accountless.

## 2. Component topology
```text
PoE IP Camera (+ optional validated LD2451 radar)
        |
        v
Pi 5 + Hailo-8L Edge Node
  capture -> YOLOv8s -> ByteTrack -> block metrics
  incident hypotheses -> durable queue -> MQTT 5/mTLS
        |
        v
Broker / authenticated ingestion
        |
        v
FastAPI modular monolith + PostgreSQL/PostGIS
  validation -> evidence store -> Phase 6 verification
  immutable network snapshot -> Phase 7 routing/allocation
  Phase 8 campaigns -> FCM/APNs best-effort
        |
        v
Flutter accountless client
  Path A coarse-region notification + on-device geofence
  Path B opt-in trip-scoped route sharing (revocable/expiring)

SUMO/TraCI + annotated-video evaluator are isolated from operational inputs.
```

## 3. Frozen choices
- Directed road block/carriageway segment is the monitoring unit; no lane-level tracker.
- Pi 5 8 GB + Hailo-8L + wired PoE IP camera is the physical reference node; radar is corroborating only and subject to validation.
- Microphone/audio disabled.
- YOLOv8s 640 INT8 baseline; YOLOv8n fallback; ByteTrack primary; BoT-SORT ablation.
- Eight road-user classes: car, two_wheeler, auto_rickshaw, bus, truck, bicycle, person, animal.
- Core events: congestion, stalled vehicle, road obstruction/works. Waterlogging is stretch. Collision/accident remains suspected-only without independent corroboration/operator review.
- MQTT 5 over mTLS; FastAPI; PostgreSQL/PostGIS; Flutter accountless.
- Only `confirmed_verified` events affect routing.
- SUMO ground truth is evaluator-only.

## 4. Runtime boundaries
Physical Pi/Hailo, laptop-hosted virtual node, annotated-video replay and SUMO are four different evidence environments. Their results must be reported separately. No Pi/Hailo FPS, thermal, power, radar or HIL claim is permitted before actual hardware testing.

## 5. Cross-phase invariants
1. Calibration version, crop transform, timestamp source and camera geometry remain identical across Phase 1→2.
2. Phase 2→3 preserves track-ID scope, class map, speed units, count-line direction and quality flags.
3. Phase 3 capacity semantics are consistent; a capacity reduction is applied once only.
4. Phase 5→6 validates schema, signature, sequence, event time, expiry and replay status.
5. Phase 6→7 only `confirmed_verified` incidents trigger routing; every routing decision pins `snapshot_revision`.
6. Phase 7→8 includes route edge IDs, release stage, shares, residual margins, exit guard, validity and reason codes.
7. Phase 8→9 includes campaign ID, revision, expiry, affected/feeder blocks and detail endpoint.
8. Phase 9→8 route sharing is explicit opt-in, trip-scoped, revocable and time-limited.
9. Phase 10 keeps evaluator truth outside the system under test.
