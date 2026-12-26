# Phase 6 — Incident Verification

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Central server verification is authoritative. Only confirmed_verified incidents may affect routing. Preserve Hasini's exact baseline rule from the master; log-odds is optional ablation. Edge-of-network cases without neighbours need independent modality or operator confirmation; otherwise remain suspected.

**Primary responsibility.** Lokesh (primary); Aditya supplies validated evidence envelope; Sumith test cases.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Central server verification is authoritative. Only confirmed_verified incidents may affect routing. Preserve Hasini's exact baseline rule from the master; log-odds is optional ablation. Edge-of-network cases without neighbours need independent modality or operator confirmation; otherwise remain suspected.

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
Central server verification is authoritative. Only confirmed_verified incidents may affect routing. Preserve Hasini's exact baseline rule from the master; log-odds is optional ablation. Edge-of-network cases without neighbours need independent modality or operator confirmation; otherwise remain suspected.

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
Central server verification is authoritative. Only confirmed_verified incidents may affect routing. Preserve Hasini's exact baseline rule from the master; log-odds is optional ablation. Edge-of-network cases without neighbours need independent modality or operator confirmation; otherwise remain suspected.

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
Phase 7 receives only confirmed_verified incidents and immutable snapshot_revision; include evidence references, lifecycle state and reason codes.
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
**Primary / supporting:** Lokesh (primary); Aditya supplies validated evidence envelope; Sumith test cases.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Phase 8 designs delivery; Phase 5 fixes what the server must expose and what is known about the channels.

12. Final configuration

13. Unresolved decisions, unverified claims and references

Mosquitto for the prototype, or a managed or clustered broker from the start.

Which phone channel carries urgent alerts (decide in Phase 8, after measuring push latency).

JSON now, or Protocol Buffers from the start, to save data.

Whether to implement the port 443 WebSocket fallback.

Whether to add SMS as a last-resort alarm.

Carried over: the install site and mains power (Phase 1); where the broker and server run (Phase 4).

Unverified: MQTT 5 session-expiry maximums and last-will delay (from memory); topic messaging latency and limits for Firebase; cellular NAT idle timeouts for your carrier; compression ratios; every number tagged [E] or [T]. Search results for cellular MQTT drop reports were not read.

References: mosquitto.conf manual; FCM message types; HiveMQ on session and message expiry (cited in Phase 4, not re-read); Phase 1 to 4 documents of this specification; Hasini, literature summary (Source 25) for the peer-validation rule.

EdgeTraffic Guard: Phase 6, Central server

Team Terminal FOUR, GVP College of Engineering. Nov 30, 2026. Builds on Phases 1 to 5; legend: [P] published or vendor-documented, [E] my estimate, [T] starting value to test.

1. Objective, scope and role

Objective. The server is the single authority that turns node records into trusted road knowledge. It receives and authenticates records (Phase 5), verifies incidents against neighbouring nodes, keeps the current state and capacity of every monitored block, maps them onto the road graph, manages the fleet (enrolment, keys, releases, commands, monitoring), stores history, and serves read APIs to routing (Phase 7), alerts (Phase 8) and the app (Phase 9). It never controls a node's sensing, and it never alerts or reroutes by itself: it publishes verified facts and a capacity snapshot.

Scope. In: ingestion, verification, incident lifecycle, capacity and road-state service, fleet management, storage, APIs, scaling, reliability, security, testing. Out: the routing algorithm (Phase 7), alert dispatch and timing (Phase 8), app behaviour (Phase 9), the simulation (Phase 10). This follows your decisions that verification happens on the server, monitoring is block-wise, and one authority decides how traffic is shared across alternates.

2. Inputs, outputs and components

Deployment (prototype). One virtual machine or college server with 4 vCPU and 8 GB RAM [E], Docker Compose with the broker, database, cache, the services above and Grafana; nightly database backup to a second location. A laptop is enough for development with virtual nodes.

3. Workflow

A record arrives on the broker. Ingest looks up the key id in the registry, rejects unknown or revoked keys, checks the schema version and verifies the Ed25519 signature on the received bytes.

Dedup: insert with a unique constraint on (node, epoch, seq); a conflict means a duplicate, which is acknowledged and dropped. (PostgreSQL supports INSERT ... ON CONFLICT DO NOTHING [P, from memory].)

Store the raw record, then publish the range acknowledgement. Nothing is acknowledged before it is stored, which is what makes node resends safe.

Live path (record newer than the current state and fresh, see 4.2): update the block state and hand the record to the verifier and capacity service. Backlog path: store for history only.

The verifier updates the incident belief; the incident manager advances the stage; the capacity service publishes a new snapshot revision.

APIs and event streams expose the new revision to Phases 7 and 8.

4. Data model and storage

4.1 Tables

4.2 Time and lateness

Each record keeps the node time and the server receive time. If the time-quality flag is unsynced, the server trusts neither the node time nor the order, and bounds the true time by the receive time minus the queue age. A record is live only if the node time is within 120 s [T] of the receive time and newer than the current state; everything else is backlog. Backlog updates history, never the live state. This matters because a reconnecting node sends its live snapshot first, then P0 backlog oldest first (Phase 4), and an old confirmed incident must not trigger an alert if a later record shows it already cleared.

4.3 Storage sizing [E]

Basis: about 1.5 KB per stored record, 8,640 records a day per node, and about 0.3 KB per aggregate row. Time-series compression would cut this further; I have not measured the ratio on your data. At 100 nodes the raw table is the cost driver, so keep full-rate data for 14 days only.

5. Verification engine

5.1 Baseline: Hasini's rule

Each node reports a calibrated belief b for an incident (Phase 3). For the node's block, the upstream neighbour contributes e_up and the downstream neighbour e_down, each from its reported state: upstream +1 if its queue is growing, +0.5 if only slowing, -1 if it flows freely; downstream +1 if its flow is thinning, +0.5 if slightly lower, -1 if normal; 0 if a neighbour has no data. With E = e_up + e_down: if E is 0 or less the event is rejected; if E is between 0 and 1 the confidence becomes min(1, 1.25 c); above 1 it becomes min(1, 1.5 c); with no neighbour data the event stays suspected and unvalidated. The multipliers are her starting values from her reference [1] and are tuned in simulation. This is implemented first, exactly as written, because it is simple, testable and the thesis comparison point.

5.2 Proposed extension: log-odds neighbour evidence

Phase 3 reports belief as a calibrated probability, so multiplying it by 1.25 or 1.5 mixes two scales. The extension works in log-odds, where evidence adds:

l_ver = l_node + w_n * ( g(e_up) + g(e_down) ),    b_ver = 1 / (1 + exp(-l_ver))

g(+1) = +1.2,  g(+0.5) = +0.5,  g(0) = 0,  g(-1) = -1.5     (starting values [T], tuned in Phase 10)

Here l_node is the log-odds of the node belief and w_n a weight (0.6 to 1.0 [T]). The rejection rule is kept as a guard: if both neighbours have data and E is 0 or less, the incident is marked contradicted regardless of l_ver. The two variants are compared on the same SUMO runs (Section 9).

5.3 Physical consistency of the neighbour evidence

A neighbour reading counts as evidence only if its timing fits traffic physics. A blockage creates a queue that grows backward at the speed of a jam wave, commonly cited at about 15 to 20 km/h, roughly 4 to 6 m/s [E, from traffic-flow theory, not checked here]. For an upstream neighbour a distance d_up away, queue growth should start about d_up / w after onset, where w is the wave speed. Evidence outside that window, widened by 60 s [T], is discounted. This stops an unrelated slowdown near the neighbour from "confirming" a faraway incident. A neighbour that is silent, degraded or calib_stale contributes 0 (no data), never -1, so a faulty neighbour cannot veto a real incident.

5.4 Incident lifecycle on the server

Incidents reported by two adjacent nodes (the queue seen upstream) are merged by location and time into one incident with a primary node. An operator can confirm or dismiss an incident from the console; both actions are logged and visible in the record, which is also useful for live demonstrations.

5.5 Cross-source trust (optional)

"Digital Eyes on the Road" (2026, in your knowledge base) concerns trusting traffic data across sources. The server can accept two optional extra sources as weak evidence: phone-user reports (rate-limited, location-plausible, counted only when several agree) and an external traffic feed if one is available free. They never confirm an incident alone. Whether they are built is a Section 12 decision. I did not re-read the paper, so I take only the general idea from it.

5.6 Robustness

One compromised or faulty node cannot cause a reroute: at most it produces a suspected incident, which has no effect, unless neighbours agree. A node at the edge of the network with no neighbours cannot be verified that way, which is why the rule above demands a second sensor type and persistence for it. Per-node rate limits and the signature check stop forged or flooded input.

6. Capacity and road-state service

6.1 Block to graph edge

Each monitored block is mapped, once at installation and checked by hand, to one or more directed edges of the road graph built from OpenStreetMap (for example with OSMnx [from memory]). Unmonitored edges keep a static default capacity by road class and a free-flow speed from the map; Phase 7 owns those defaults.

6.2 Capacity table with smoothing and staleness

C_eff and its band come from the node (Phase 3). The server smooths with an exponential average (alpha about 0.3 [T]) except when the node reports a state change, which passes through immediately.

Every edge value carries an age. If the last live record is older than three windows (30 s [T]) the value decays toward C_ref over 5 min [T] and its band widens; after 15 min with no node data [T] the edge reports unobserved.

The server publishes a snapshot revision every 10 s, containing every edge that changed, with a monotonically increasing rev, so Phase 7 always reads a consistent view.

6.3 Calibrating the travel-time function

The standard Bureau of Public Roads function is t = t0 [1 + 0.15 (V/C)^4] [P]. Indian urban roads may need other parameters; a study calibrating volume-delay functions for Delhi exists (TRB record; not read in full, so no values quoted). The server therefore fits alpha and beta per edge from stored data in a nightly job: nonlinear least squares of t/t0 against V/C_eff, with beta limited to 2 to 6 [T], accepted only if the fit improves on the default and enough data exist across the range of V/C; otherwise the default is kept. The fitted values go in edge_capacity for Phase 7.

7. Fleet management

8. APIs

Privacy for app users. The public API needs no account and no device id; the server keeps no per-user data, and request logs with network addresses are kept for 24 h [T] only, for abuse control. The anonymous feed design is Phase 8.

9. Scaling, reliability and testing

9.1 Load and scaling [E]

Estimates assume one record per node every 10 to 60 s plus history batches; the broker and database limits are not measured here. The test below finds the real ceiling on your machine.

9.2 Reliability

If the database is down, ingest stops acknowledging; nodes keep queuing and resend (Phase 5), so nothing is lost.

If the server is down, nodes enter C1 or C2 and continue locally; peer evidence in C1 (Phase 5 Section 7).

Nightly backups, with a restore test before the review; a health endpoint per service and automatic restarts.

Single VM is a single point of failure by design in the prototype; the thesis states this and describes the HA path (replicated database, clustered broker).

9.3 Testing and metrics

Metrics [T]: ingest latency P95 at most 500 ms; incident verified within 60 s of node confirmation in the typical case; snapshot staleness at most 15 s; API P95 at most 100 ms; false verification rate to be reported against the unverified baseline in Phase 10; availability at least 99% in the prototype.

10. Alternatives and research comparison

Research pointers (not re-read for this phase): Thomsen et al. 2023 (neighbour validation, the source of the multipliers); "Digital Eyes on the Road" 2026 (cross-source trust); Sadeghi et al. 2025 (penetration-based evaluation, relevant to Phase 10); Zhang et al. 2024 (alternative-path routing, Phase 7).

11. Final configuration

12. Unresolved decisions, unverified claims and references

Whether the optional cross-source inputs (user reports, an external feed) are built.

Whether the log-odds variant is a thesis contribution or only an ablation next to Hasini's rule.

Where the server runs (college machine, a cloud VM, or a laptop for the demonstration) and who pays.

Operator login method and who holds the release-signing key.

Which monitored blocks in the demo have neighbours, since an edge node needs the second-sensor rule.

Carried over: the install site and mains power (Phase 1).

Unverified: jam-wave speed range and PostgreSQL syntax (from memory); throughput and storage figures (estimates, not measured); the Delhi volume-delay study (not read); the research pointers (not re-read). The neighbour rule and multipliers are Hasini's as written in Source 25; the log-odds mapping and the timing window are my proposals and need Phase 10 evidence.

References: mosquitto.conf manual; Calibrating Volume Delay Functions for Urban Roads in Delhi, India (TRB record); US Bureau of Public Roads (1964), Traffic Assignment Manual; Hasini, literature summary (Source 25); Thomsen et al. 2023; "Digital Eyes on the Road" 2026; Sadeghi et al. 2025; Zhang et al. 2024, as numbered in your knowledge base; Phase 1 to 5 documents of this specification.

EdgeTraffic Guard: Phase 7, Road network, capacity-aware routing and traffic allocation

Nov 30, 2026 · @Aditya Kalla

1. Objective, scope and decisions
