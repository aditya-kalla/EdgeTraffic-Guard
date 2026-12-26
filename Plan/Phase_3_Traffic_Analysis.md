# Phase 3 — Traffic Analysis and Incident Detection

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Monitoring unit is a directed road block/carriageway segment, not lane-level. States: NORMAL, LIGHT, DENSE, CONGESTED, SEVERELY_DEGRADED, CLOSED/UNAVAILABLE. Capacity preference: observed queue-discharge capacity; usable-width obstruction is secondary; conservative calibrated prior when unobserved. Never equate free-flow volume with capacity.

**Primary responsibility.** Lokesh (primary); Aditya supplies tracks; Sumith supports test fixtures.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Monitoring unit is a directed road block/carriageway segment, not lane-level. States: NORMAL, LIGHT, DENSE, CONGESTED, SEVERELY_DEGRADED, CLOSED/UNAVAILABLE. Capacity preference: observed queue-discharge capacity; usable-width obstruction is secondary; conservative calibrated prior when unobserved. Never equate free-flow volume with capacity.

- Preserve the research-paper workflow; the implementation master is authoritative where it expands or amends it.
- Distinguish frozen architecture from test parameters. A [T] value is not a measured result.
- Optional models or algorithms must be labelled OPTIONAL EXPERIMENT and cannot replace the baseline without approval.
- Source conflicts must be recorded in `Parameters_and_Decisions.md`; do not choose by intuition.

## C. Prerequisites and dependencies
- Use Ubuntu 22.04.5 LTS on the current Dell Precision 3680 workstation (i7-14700, 32 GB RAM, RTX 2000 Ada 16 GB, 1 TB SSD) for development/training.
- Keep the development workstation distinct from the Pi 5/Hailo roadside node.
- No Pi/Hailo hardware is currently owned; all physical deployment, Hailo compilation on target, thermal/power, radar and HIL gates are BLOCKED until hardware access.
- Do not assume raw college/CCTV footage exists. Obtain written site permission and record provenance before collection.
- Upstream contracts and exact dependencies are listed in the shared documents.

## D. Required data and acquisition
Monitoring unit is a directed road block/carriageway segment, not lane-level. States: NORMAL, LIGHT, DENSE, CONGESTED, SEVERELY_DEGRADED, CLOSED/UNAVAILABLE. Capacity preference: observed queue-discharge capacity; usable-width obstruction is secondary; conservative calibrated prior when unobserved. Never equate free-flow volume with capacity.

- Every dataset/video/config must have a manifest: source, URL or custodian, licence/permission, capture date, camera/session identity, labels, transformation history, checksum and allowed use.
- Do not mix sessions or adjacent frames across train/validation/test. Split by capture session/site/time, not random frame.
- Missing footage/hardware must be marked BLOCKED, not replaced with fabricated evidence. Use licensed datasets, approved recordings, synthetic fixtures and SUMO where appropriate.

## E. Technical architecture and data flow
```text
Upstream source -> phase input validation -> phase processing -> versioned output
                                      |-> structured logs/metrics
                                      |-> tests and reproducibility manifest
```
Detailed system-wide component relationships and canonical message contracts are in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`. Proposed module paths must be labelled PROPOSED; inspect the repository before adopting them.

## F. Algorithms and models
Monitoring unit is a directed road block/carriageway segment, not lane-level. States: NORMAL, LIGHT, DENSE, CONGESTED, SEVERELY_DEGRADED, CLOSED/UNAVAILABLE. Capacity preference: observed queue-discharge capacity; usable-width obstruction is secondary; conservative calibrated prior when unobserved. Never equate free-flow volume with capacity.

Implement algorithms with explicit units, input validation, deterministic configuration and testable intermediate outputs. The exact source chapter below is retained for phase-specific formulas, algorithms, parameter values, alternatives and experiment descriptions. Do not replace source formulas with a newly invented equivalent.

## G. Implementation workflow
1. Inspect the current repository and record the actual existing paths; do not assume paths from this handover.
2. Create a phase branch and pin runtime/library versions in a lockfile or environment manifest.
3. Implement the input contract and validation before the main algorithm.
4. Implement the baseline exactly as specified in the source chapter.
5. Add deterministic fixtures covering nominal, boundary, stale, malformed and failure inputs.
6. Emit structured outputs with units, timestamps, provenance and configuration version.
7. Add unit, integration and regression tests; capture command, environment, commit and test result.
8. Run baseline experiments before optional alternatives; preserve raw per-run outputs.
9. Document unresolved items and do not mark blocked hardware/site tests as passed.

## H. Experiments and comparisons
- Baseline: exact frozen method and parameter set.
- Required comparisons/ablations: only those specified in the source chapter and `Benchmark_and_Metrics.md`.
- Control dataset/session, seed, network, demand, hardware/runtime and configuration when comparing methods.
- Keep raw run records; do not report only a best run or aggregate.
- Optional experiments are labelled OPTIONAL EXPERIMENT and must not block baseline completion unless approved.

## I. Evaluation and numerical acceptance gates
- Use definitions and ground-truth sources in `Benchmark_and_Metrics.md`.
- A numerical threshold is a gate only if the master/paper specifies it or the team approves it in advance.
- PASS: all applicable specified tests/gates pass with reproducible evidence.
- FAIL: a required gate is tested and violated.
- BLOCKED: required physical hardware, permission, source data or external credential is unavailable.
- NOT RUN: no valid test evidence exists. Never convert NOT RUN/BLOCKED to PASS.

## J. Outputs and deliverables
- Implementation modules and versioned configuration.
- Tests and fixtures.
- Input/output schemas and example payloads.
- Dataset/model/calibration manifests where applicable.
- Structured logs, raw experiment outputs and metric summaries.
- A phase report listing commit, environment, commands, results, known defects and next handover.

## K. Failure cases and troubleshooting
- Stale or unsynchronised timestamps: quarantine from live-state updates; retain for history/backlog.
- Duplicate/replayed messages: idempotent handling; never double-count.
- Missing or low-quality evidence: preserve uncertainty; do not upgrade to verified.
- Schema/unit mismatch: reject at boundary and emit reason code.
- Offline/restart: durable queue, sequence continuity and reconnect tests.
- Capacity already reduced upstream: do not apply the same incident factor again downstream.
- Any source/hardware/licence uncertainty: mark BLOCKED or UNRESOLVED and name the verification owner.

## L. Security, privacy and safety
- No routine raw video/audio upload; process video at edge and transmit derived metadata.
- Audio/microphone disabled in baseline.
- Use least privilege, authenticated transport, secrets outside source control, bounded payloads and audit records.
- Never route on suspected/unverified incidents.
- Push notifications are best-effort and must not be described as guaranteed.
- Consent and expiry are mandatory for optional trip-scoped route sharing.

## M. Handover to next phase
Phases 6/7 receive block state, queue/speed/flow/occupancy, effective capacity with uncertainty, incident belief and freshness. Capacity reduction must occur exactly once.
- Include schema version, units, coordinate reference, timestamp semantics, quality flags, configuration version and checksum.
- Include sample valid and invalid fixtures plus integration test results.
- Explicitly list what the consumer must not assume.

## N. Definition of done
- [ ] Baseline implementation exists and is reproducible.
- [ ] Input validation and failure handling are tested.
- [ ] Required experiments are complete or explicitly BLOCKED with reason.
- [ ] Metrics have a defined ground-truth source.
- [ ] No fabricated or unlabelled results.
- [ ] Shared contract and version are frozen for handover.
- [ ] Known limitations and unresolved decisions are recorded.

## O. Work breakdown and ownership
**Primary / supporting:** Lokesh (primary); Aditya supplies tracks; Sumith supports test fixtures.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Phase 1 and Phase 2 documents of this specification

EdgeTraffic Guard: Phase 4, Edge software and offline operation

Nov 30, 2026 · @Aditya Kalla

1. Objective, scope, inputs and outputs

Objective. Phase 4 specifies the software that runs on one roadside node so that Phases 1 to 3 keep working unattended for weeks: how services are packaged and started, how they talk to each other, how the node keeps working and records data when the network is down, how it survives power cuts and hangs, how it is updated and rolled back, and how it is secured and monitored. The design target is a node that recovers by itself from every failure listed in Section 12, and loses no confirmed-incident record.

Legend. [P] published or vendor-documented, [E] my estimate, [T] starting value to test. Where I am relying on memory, or on forum reports I did not read in full, I say so.

Scope. In: operating system, containers, inter-process messaging, local storage, time, power and thermal behaviour, offline and degraded modes, configuration, model and software updates, health reporting, device identity and hardening. Out: detection and tracking (Phase 2), traffic analysis (Phase 3), message schema, topics and radio links (Phase 5), the server (Phase 6).

2. Role in the system and software architecture

This phase is the container that Phases 2 and 3 run in. It adds no new traffic intelligence; it makes the existing intelligence dependable. Three rules shape everything below:

One service, one job, one failure boundary. A crash in the audio classifier must not stop the radar, and a crash in analysis must not stop recording or the uplink.

Every record is written to disk before it is sent. The network is treated as unreliable by default, not as an exception.

The node only calls out. It never accepts inbound connections, matching the outbound-only cellular link chosen in Phase 1.

Sensors feed three services, analysis combines them, and every record goes to the local queue before the uplink sends it. A recorder keeps a short video ring buffer and writes a clip when analysis raises an incident. A supervisor watches everything. Section 4 lists the services and Section 5 defines the queue; the diagram below shows the final arrangement, including two clarifications made while completing this phase (the supervisor runs on the host, and the uplink owns the queue).

3. Platform: operating system, storage, containers and resources

Decision: Raspberry Pi OS 64-bit (Bookworm) on the Pi 5, Docker Engine with Compose for packaging, the Hailo driver on the host, and a USB 3 SSD for data. This stays close to what Hailo documents for the Pi 5 and to the Docker nodes in your abstract.

Version pinning matters. Forum and issue reports describe failures when the Hailo driver on the host and the HailoRT library inside a container are different versions (Hailo community, inference from within Docker; Frigate issue on a driver mismatch). I did not read these threads in full; treat them as a warning, and pin the host driver and the container's library to one tested version pair, recorded in the release manifest. One Hailo staff answer I did read (multiprocess inference in Docker) says the HailoRT service is reached over a Unix socket whose path changed between versions (about v4.17 to v4.18), so the socket location is part of the version pair too.

Decoding. The Pi 5 has a hardware decoder for HEVC but not for H.264 [P, third-party]: Jeff Geerling's test states that the H.264 decoder was dropped from the BCM2712 (source). I did not find this stated in Raspberry Pi's own documentation, so treat it as well supported but not vendor-confirmed. A 2 MP H.264 stream is therefore decoded in software, about half to one CPU core at 15 fps [E]. If CPU is tight, set the camera to H.265 so the hardware decoder is used, or use the camera's lower-resolution substream if Phase 1's range test allows it.

Resource budget on the Pi 5 (4 cores) [E], to be replaced by measurements in Section 11:

A 4 GB Pi 5 is enough on paper, and the 8 GB model adds comfortable headroom for the price difference. Keep at least 25% of CPU idle for bursts, thermal throttling and updates.

Filesystem. ext4 with noatime on the SSD, logs held in RAM by journald and flushed to disk only at warning level and above, and a size cap on every directory that grows (Section 6). A read-only root filesystem is attractive but conflicts with Docker's need to write its image store, so it is left as an option, not the default.

4. Process design: messaging, timing and startup

Decision: seven services that exchange small messages over local sockets, with no broker on the node: six containers (perception, radar, audio, analysis, uplink, recorder) and one host service (the supervisor, see Section 6). Streams use ZeroMQ publish-subscribe sockets with bounded queues, because a stale track update is worth nothing. Anything that must not be lost goes through the disk queue in Section 5, not through memory.

The recorder copies the compressed stream without re-encoding [E]. A 30 s clip at 4 Mbit/s is about 15 MB, so 200 clips fit in 3 GB [E].

Message format. Length-prefixed binary (MessagePack or Protocol Buffers) over local sockets, with a schema version in every message. Each message carries a monotonic timestamp, the wall-clock time and the clock-sync state, so Phase 3 can discard data from before a clock correction.

Backpressure. If analysis falls behind, perception keeps running and analysis processes the newest window only; a counter records how many windows were skipped. Perception must never block on a slow consumer, because a blocked inference loop drops frames silently. One detail needs care: ZeroMQ's PUB socket does not drop the oldest message when a subscriber's queue is full, it drops the new messages until the queue drains ("Action in mute state: Drop", zmq_socket(3)) [P]. So the two stream types are treated differently. Latest-value streams (window measures, block state) set ZMQ_CONFLATE, which keeps only the most recent single-part message (zmq_setsockopt(3)) [P]. The 15 fps track stream sets a queue depth of about 2 s of frames [T] and the analysis reader runs in its own thread, so overflow only happens in a real stall.

Start-up sequence

Power on, boot, read the real-time clock, start chrony.

Start Docker, then the supervisor, which runs a self-test: Hailo device and firmware answer, camera stream opens and delivers frames, radar frames arrive within 2 s, microphone present, disk above 20% free, config valid and signature good, clock state known.

Start the uplink and queue first, so any backlog begins to drain.

Start radar, audio and perception, then analysis, with the last saved baselines.

Enter a warm-up of one minute, with the record flag warming_up set, before the first normal record.

A failed self-test item does not stop the node; it selects a mode from the table in Section 5. A target of about 90 s from power-on to the first record is proposed [T], with the warming_up flag set until the minute of warm-up has passed.

Latency budget. Camera to record under 200 ms for the pipeline up to analysis (Phase 2's 150 ms P95 plus transport), a 10 s record tick, state changes out within 5 s and confirmed incidents within 60 s (Phase 3 targets). Phase 4 adds nothing material to these as long as the queue write completes in milliseconds.

Changes made to the earlier draft while completing this phase

The supervisor is a host systemd service, not a container, because it must restart containers and a container holding the Docker socket would have root on the node (Section 6).

The uplink owns the queue. Analysis hands each record over through an acknowledged local call, so exactly one process ever writes the database (Section 5).

The backpressure sentence now reflects how ZeroMQ actually behaves (above).

The H.264 decoder statement in Section 3 now cites a source.

5. Offline operation: store-and-forward, connectivity levels and node modes

Decision: the node keeps sensing, analysing and recording whatever the network does, writes every record to a disk queue before sending it, and labels each record with how far it has been verified. It never presents a locally detected incident as network-verified (your Q26 answer). Storage is not the limit during an outage; stale data is, so most of this section is about what to send first and what a late record must not trigger.

5.1 Three connectivity levels

C1 only exists if the broker and the server application can fail separately. If both run on one machine in the prototype, you reproduce C1 by stopping the server process alone. Peer contact between nodes also needs the broker, because every node is outbound-only behind carrier NAT, so in C2 a node cannot reach its neighbours at all. That limits Hasini's peer check to C1 and is stated again in Section 10.

The node never alerts drivers itself. Alerts and rerouting stay server functions so that one authority decides how traffic is shared across alternates (Phase 7). Whether a roadside beacon should warn approaching vehicles during C2 is a Phase 8 design question and is listed in Section 14.

5.2 The queue

The queue is a SQLite database on the SSD, owned by the uplink service, with journal_mode=WAL and synchronous=FULL. The reasons are specific:

With synchronous=NORMAL SQLite's own documentation says committed transactions "might rollback following a power failure"; FULL syncs the log on every commit (SQLite WAL) [P]. At under 1 KB per record and one record per 10 s the extra sync cost is irrelevant.

WAL needs all processes on one host and shares memory between them, and the same page describes a rare WAL-reset corruption bug when two connections write or checkpoint at the same instant, fixed in 3.51.3 and backported to 3.44.6 and 3.50.7 [P]. Raspberry Pi OS Bookworm ships an older SQLite, so the uplink image pins a fixed version, and the design has exactly one writing process, which also removes the trigger.

Analysis therefore does not open the database. It calls enqueue(record) on the uplink over a local socket, and the uplink replies only after the transaction commits. Analysis keeps unacknowledged records in a RAM spool of at most 500 records and retries if the uplink restarts.

Residual risk, stated plainly: a confirmed-incident record is lost only if the uplink is down at the moment it is produced and analysis then dies before the uplink returns. That needs two simultaneous failures; Section 11 measures it instead of claiming it cannot happen.

Record classes

Sizing. One tick a day is 8,640 records, and Phase 3 keeps each under 1 KB, so about 7 MB a day at 0.8 KB average [E]. A 2 GB cap holds roughly 290 days. A 7-day outage is about 50 MB. The cap exists to bound the worst case, not because storage is tight.
