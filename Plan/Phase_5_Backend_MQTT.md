# Phase 5 — Backend and MQTT Communication

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** MQTT 5 over TLS/mTLS with node identity and broker ACLs; FastAPI modular monolith; PostgreSQL/PostGIS. Validate schemas, signatures/certificates, sequence/epoch, event time, expiry, units, bounds and idempotency. Backlog must not overwrite newer live state.

**Primary responsibility.** Aditya (primary); Lokesh validates consumer contracts; Sumith JSON tests.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
MQTT 5 over TLS/mTLS with node identity and broker ACLs; FastAPI modular monolith; PostgreSQL/PostGIS. Validate schemas, signatures/certificates, sequence/epoch, event time, expiry, units, bounds and idempotency. Backlog must not overwrite newer live state.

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
MQTT 5 over TLS/mTLS with node identity and broker ACLs; FastAPI modular monolith; PostgreSQL/PostGIS. Validate schemas, signatures/certificates, sequence/epoch, event time, expiry, units, bounds and idempotency. Backlog must not overwrite newer live state.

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
MQTT 5 over TLS/mTLS with node identity and broker ACLs; FastAPI modular monolith; PostgreSQL/PostGIS. Validate schemas, signatures/certificates, sequence/epoch, event time, expiry, units, bounds and idempotency. Backlog must not overwrite newer live state.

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
Phase 6 receives schema-validated, authenticated, idempotent evidence with signature/certificate, sequence number, event time, expiry and replay status.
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
**Primary / supporting:** Aditya (primary); Lokesh validates consumer contracts; Sumith JSON tests.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Phase 3's thresholds change often during calibration, so they have a lighter path. The file is signed like any manifest, then validated: schema, a range for every parameter, and cross-parameter invariants (cleared threshold below suspected below confirmed, positive dwell times, weights in 0 to 1). It takes effect at the next 10 s boundary, never mid-window. A P0 config_applied record carries the old and new ids and the file hash. An alert-rate circuit breaker reverts automatically if the number of suspected incidents in the following 30 min [T] exceeds 5 times the 7-day median, which catches a threshold typo before it floods the server. Defaults compiled into the image apply when no valid configuration exists. During the prototype every change goes to the physical node first and then to the virtual nodes; production rollout waves belong to Phase 6.

7.7 Calibration files and provisioning

The node holds the authoritative calibration, versioned, and the server keeps a copy (not secret) so a replacement Pi does not lose it. A replacement must pass the Phase 1 marker check against the stored reference frame before it is trusted; until then calib_stale is set. First boot of a new node: flash the golden image, generate the keypair on the device, enrol with the server (Section 9), pull the release and configuration, install the calibration, run the self-test, warm up, and carry baseline_young for 14 days (Phase 3).

The laptop-hosted virtual nodes run the same analysis and uplink images from the same release, with a simulator in place of perception, radar and audio. They therefore exercise the same update, queue and configuration code, but not the Hailo path or the thermal and power behaviour; those results come only from the physical node.

8. Observability and health reporting

Decision: the node pushes a small heartbeat and keeps its own local time series; the server decides what is wrong. The node exposes no port for a monitoring system to scrape (it is outbound-only), and runs no Prometheus or log shipper, because those would take CPU and RAM that the perception service needs (Section 3 budget).

8.1 The heartbeat

Priority P3 (latest only, Section 5.2), sent every 60 s [T], and as a P0 record immediately on any state change. The MQTT last-will message marks an ungraceful disconnect; the MQTT specification delivers it after the keep-alive timeout, about 1.5 times the keep-alive interval [P, from memory], so the server cannot rely on it alone.

Size is about 0.5 to 0.8 KB per heartbeat [E], so 1,440 a day is about 1 MB a day before compression. Measure it in Section 11.

8.2 What the server does with it

8.3 Logs and local metrics

•  Logs are JSON lines through journald, held in RAM, with warnings and above persisted to /data/logs under a 500 MB cap [T] with rotation. No image, audio sample, plate or face ever appears in a log.

•  Every log line carries boot_id and, where relevant, the record sequence number, so a server-side incident can be traced to node events.

•  The node also writes one row a minute of the heartbeat metrics to a local SQLite file, kept for 30 days [T]. This is the raw material for Sections 11 and 12 and for the thesis charts, and it survives a long outage that a pushed heartbeat would not.

•  Remote logs are fetched only by a signed command (Section 9), never streamed.

Alternatives considered: Prometheus with node_exporter and remote write, Telegraf, and a hosted device-management service. They work, but each adds a resident process on a CPU already budgeted tightly, and they assume a scrape or a persistent connection. A server-side Grafana over the heartbeat stream is a free addition and needs nothing on the node.

9. Security, identity and privacy

Decision: the largest risk to this system is not data theft but a forged or replayed incident record that diverts traffic, so the design protects authenticity first, then availability, then confidentiality. Every node has its own keys, nothing listens inbound, and every command is signed, expiring and logged.

9.1 Threats and countermeasures

9.2 Identity and enrolment

1.  The node generates two keys on the device: an Ed25519 identity and signing key, and an ECDSA P-256 key for its TLS client certificate. Private keys never leave the node and are not in any container image; they live in /data/keys (mode 0600, owned by the uplink service).

2.  The operator creates a single-use enrolment token on the server, valid 24 h [T]. The node presents the token with its public keys and a certificate request; the server registers the identity key and returns a certificate from a small private CA.

3.  Certificates last 180 days [T], comfortably over the 90-day offline allowance in Section 5.6. Renewal starts 60 days before expiry over the normal link. A node that was offline past expiry may renew once, within 30 days of expiry [T], by proving possession of its registered identity key.

4.  Revocation: if the broker rejects the certificate as unauthorised on three attempts across 15 min [T], the node enters quarantined (Section 5.4): it keeps sensing and queuing, stops reconnecting faster than hourly, and waits for an operator.

5.  A hardware secure element (an ATECC608-class chip on the I2C bus) would keep keys out of the SSD. I have not evaluated one for the Pi 5; it is listed as an option in Section 14.

9.3 Commands and remote access

The only inbound-like actions are signed commands received over the existing broker session: pull configuration now, upload a named clip, upload recent logs, enter or leave collect mode, open a maintenance tunnel, reboot. Each is executed by the supervisor, answered by a P0 command_executed record, and written to a local audit log. The maintenance tunnel is an outbound WireGuard or SSH reverse connection that closes by itself after 30 min [T]; SSH is otherwise disabled.

9.4 Host and container hardening

•  Firewall with default-deny inbound; outbound only to the broker (port 8883), the release host and the time sources [E].

•  Containers run as non-root with a read-only root filesystem, all capabilities dropped, no-new-privileges, only the devices they need, and memory and CPU limits so a leak in one service cannot starve the rest.

•  Default passwords on the camera and the 4G modem are changed before installation, and the modem’s management page is not reachable from the Pi network.

•  Automatic mounting of USB storage is disabled. Host OS patching follows the release process in Section 7.5.

9.5 Privacy

•  Video never leaves the node automatically. Evidence clips stay local for at most 14 days (Section 5.5) and are uploaded only by a signed operator command, logged.

•  Audio is processed in RAM into class scores and is never recorded.

•  In collect mode (raw dataset recording for Phase 2 training) clips go to /data/dataset, the server sees the collect flag, and any data shared outside the team should first have faces and number plates blurred [E].

•  Records carry no vehicle identities. The tracker’s integer ids never leave the node.

•  India’s Digital Personal Data Protection Act 2023 may apply to video of identifiable people; I did not verify its current rules or how they treat public-road surveillance. Confirm with your college and the road authority, and note that I am not a lawyer.

10. Alternatives, Hasini’s ideas and research comparison

10.1 Hasini’s peer validation on the node

Her design lets the neighbouring nodes validate a detection (E = e_up + e_down, Phase 3, Section 8). Your decision moved verification to the server. Phase 4 keeps her idea alive in exactly one place: connectivity level C1, where the broker is reachable but the server application is not. There the node subscribes, read-only, to its upstream and downstream neighbours’ latest state records on the broker, computes her E locally, attaches the result as peer evidence and tags the record peer. In C0 the server verifies; in C2 nothing can be verified, because every node is outbound-only behind carrier NAT and cannot reach a neighbour without the broker.

This costs a neighbour list in the site configuration and a read-only subscription permission per node. It is cheap to build and easy to test with virtual nodes on a laptop (stop the server process, leave the broker running), which fits her stated preference for simple, testable pieces. Whether it earns a place in the thesis is Section 14, decision 5.

10.2 Research comparison

I did not re-read these papers for this phase, so these are pointers, not validated claims.

•  Thomsen et al. 2023 (neighbour validation): the origin of the E multipliers in Hasini’s notes; relevant to 10.1.

•  Ahmad et al. 2025 (multi-sensor edge deployment; Sources 21 and 24 in your knowledge base): the nearest published match to this node; compare its deployment and failure handling with Sections 5 to 7.

•  Edge-AI Perception Node 2026 (low-power edge perception): relevant for the power and thermal behaviour in Section 6.

•  Engineering sources cited inline in Sections 3 to 7 (Hailo community, ZeroMQ, SQLite WAL, Mosquitto, chrony, systemd, Docker, Bootlin on RAUC for the Pi 5) are practical references, not research results; the list in Section 14 shows which are vendor documentation and which are forum reports.

Gap this phase fills: the cited edge-traffic papers describe deployment, but none of the ones reviewed specifies offline behaviour (queue, priorities, clock and credential limits) with a test plan. Section 11 turns those claims into measurements.

11. Testing and validation

Decision: every promise in Sections 4 to 9 gets a test with a pass criterion, run first on laptop-hosted virtual nodes (same analysis and uplink images, a simulator in place of perception, radar and audio), then on the physical node for anything involving the Hailo device, heat or power.

Statistics. Report counts, not just percentages: 20 clean boots and 100 clean power cuts support a modest reliability claim, not a guarantee. Results from the virtual nodes validate the software logic; only the physical node supports claims about heat, power and the Hailo path.

12. Metrics

13. Final configuration

14. Unresolved decisions, unverified claims and references

14.1 Decisions for you

1.  Evidence clips on by default in the field, or off until a privacy policy exists (the prototype has them on).

2.  Whether a roadside beacon should warn approaching vehicles while a node is in C2 (a Phase 8 question; the node itself never alerts drivers).

3.  Bulk downloads on a metered SIM: allow them under the 30% bandwidth cap or use the maintenance link at the site.

4.  Whether to use a hardware secure element for keys and whether to encrypt the data partition (unattended boot makes the latter awkward).

5.  Whether Hasini’s peer check in C1 is built and tested, or only described.

6.  Where the broker and the server run in the prototype (separate processes are needed to reproduce C1).

7.  How many physical nodes the demonstration needs, in addition to the laptop-hosted virtual nodes.

8.  Carried over from Phase 1: the install site, the mounting height and the mains power source.

14.2 Unverified or from memory

The MQTT last-will timing (about 1.5 times the keep-alive), the Pi 5 hardware watchdog limits and RTC behaviour beyond the sources cited inline, authenticated time (NTS), the status of India’s Digital Personal Data Protection rules, the secure-element option, and all resource and size estimates tagged [E]. The Hailo forum and issue threads describe other people’s setups; I read them only as far as the cited excerpts. Every number tagged [T] is a starting value for your tests.

14.3 References

•  Hailo community, inference from within Docker (forum report)

•  Frigate issue on a Hailo driver mismatch (issue report)

•  Hailo community, multiprocess inference in Docker (forum report)

•  Jeff Geerling, Can the Raspberry Pi 5 handle 4K (decoder behaviour)

•  zmq_socket(3) and zmq_setsockopt(3) (ZeroMQ manual pages)

•  SQLite write-ahead logging

•  RFC 4838, section 3.10

•  HiveMQ on session and message expiry in MQTT 5

•  mosquitto.conf manual

•  chrony.conf

•  Core Electronics, Raspberry Pi 5 RTC battery

•  Docker, start containers automatically and local logging driver

•  systemd.service manual

•  bcm2835 watchdog driver source

•  Bootlin, RAUC on the Raspberry Pi 5

•  Hasini, EdgeTraffic Guard literature summary (Source 25); Thomsen et al. 2023; Ahmad et al. 2025 (Sources 21 and 24); Edge-AI Perception Node 2026, as numbered in your knowledge base

•  Phase 1, Phase 2 and Phase 3 documents of this specification

EdgeTraffic Guard: Phase 5, Communication

Team Terminal FOUR, GVP College of Engineering. Nov 30, 2026. Builds on Phases 1 to 4; legend: [P] published or vendor-documented, [E] my estimate, [T] starting value to test.

1. Objective, scope and role in the system

Objective. Phase 5 specifies how information moves between the parts of EdgeTraffic Guard: node to server (records, state, health), server to node (acknowledgements, commands, configuration, releases), node to node (peer evidence when the server is unreachable), and server to phones (the interface only; Phase 8 designs the alerts). It turns the promises of Phase 4 (disk queue first, outbound-only, signed records, three connectivity levels, no loss of P0 records) into a wire protocol with exact topics, message fields, delivery rules and a data budget.

Scope. In: transport choice, broker, topic tree and access rules, envelope and signing, delivery semantics, batching and compression, acknowledgement and retransmission, reconnect and drain protocol, command and update distribution, peer evidence, data-plan budget, and the phone-channel interface. Out: what the records mean (Phase 3), the server logic (Phase 6), route computation (Phase 7), alert content and timing (Phase 8), app screens (Phase 9).

2. Channels and why MQTT

Every node is outbound-only behind carrier NAT (Phase 1), so every channel that involves a node is a connection the node opens. That single fact rules out server-initiated connections to nodes and makes the broker the meeting point.

3. Broker and topic design

Broker. Eclipse Mosquitto for the prototype (single process, simple configuration, adequate for tens of nodes). A clustered broker such as EMQX is the scaling path (Phase 6, Section 10). Mosquitto facts used below were checked against its configuration manual [P]: it can use the client certificate CN as the username (use_identity_as_username with require_certificate), its ACL file supports %u and %c substitutions, max_queued_messages defaults to 1000, max_inflight_messages to 20, max_packet_size to 2,000,000 bytes, and persistent clients never expire unless persistent_client_expiration is set (mosquitto.conf manual).

Identity. The node certificate CN is the node id (for example N07); the broker takes it as the username, and the client id equals the node id so a second connection with the same id displaces the first (client takeover), which mutual TLS and the ACL make hard for an attacker.

Access rules (Mosquitto ACL, generated from the node registry in Phase 6). A node may write only its own rec, state, hist, hb, lwt topics and read only its own ack, cmd, cfg, plus the state topic of each registered neighbour (read-only). Per-node entries are needed for the neighbour reads because a single pattern line cannot name another node. The server account may read et/v1/n/+/# and write ack, cmd, cfg. Phones never connect to this broker with node credentials; the phone feed is a separate listener or broker (Phase 8).

4. Message format and signing

Decision: the payload is the JSON record from Phase 3 (readable, easy to debug, under 1 KB), carried as raw bytes. Authenticity fields travel as MQTT 5 user properties, so no base64 wrapping of the payload is needed. The signature covers the exact bytes sent, so the server verifies the received bytes and never re-serialises first.

Batches. A hist message holds a compressed list of entries, each with its own seq, prio, t, payload bytes and signature, so a record is verifiable whether it travels alone or in a batch. Batches are capped at 64 KB uncompressed [T], far below Mosquitto's default packet limit. JSON compresses well in batches because field names repeat; I assume 6 to 8 times [E] and Section 9 measures it.

Alternatives. Protocol Buffers or CBOR would be 40 to 60% smaller per record [E] and are the upgrade path if the data plan becomes a problem; JSON is chosen because the prototype's costs are dominated by engineering time, not bytes.

5. Delivery semantics and workflow

At-least-once plus dedup. Records use MQTT QoS 1 (the broker confirms receipt with PUBACK). Duplicates are harmless because the server stores a record once per (node, epoch, seq). QoS 2 is not used: it adds a second round trip on a mobile link to solve a problem the dedup key already solves. Heartbeats use QoS 0 because only the latest matters.

Two confirmations, as in Phase 4. PUBACK means the broker has the message; it does not mean the server stored it. The server therefore sends an application-level range acknowledgement.

ack = { epoch, ranges: [[from_seq, to_seq], ...], server_time }   (at most 32 ranges, one per batch or burst)

A single cumulative number would not work, because the drain order of Phase 4 sends P0 first and out of sequence order; ranges handle that. The node marks every sequence inside the ranges as acked.

Retransmission. A record that is sent but not acked within 120 s [T] is resent with the same envelope, with exponential backoff up to 15 min, at most the in-flight limit of 10 per node [T] (Mosquitto defaults to 20). Because the server stores before it acknowledges, a broker that drops queued messages (its default per-client queue is 1000 [P]) causes a resend, never a loss.

Server pulse. Phase 4 defines connectivity level C0 as a server acknowledgement seen within 30 s, but state records arrive only every 60 s. The server therefore publishes a small pulse on ack every 20 s [T] for each connected node, so C0 and C1 can be told apart. Cost: about 100 bytes every 20 s, 0.4 MB a day [E].

5.1 Connect, sync and drain

Open TLS with the client certificate; MQTT 5 connect with clean start false, keep-alive 60 s [T], session expiry 7 days [T], and a last-will of offline (retained, QoS 1) on lwt.

Publish lwt = online with boot_id, epoch, next_seq and release_seq.

The server answers on ack with a sync message: highest sequences it holds and whether it wants a live snapshot.

The node sends a live snapshot (latest P1 state plus every active incident restated), then the P0 backlog oldest first, then P1 and P2 history in compressed batches, at no more than 20 records a second and within the share of the uplink set in Phase 4 Section 5.3 [T]. Live records always go ahead of backlog.

When the queue is empty the node returns to the steady schedule in Section 8.

Keep-alive. Mobile networks may drop idle NAT bindings after a short idle time that varies by operator, and community reports of cellular MQTT devices losing connections exist (AWS re:Post, Hologram and Nordic forums; I saw the titles but did not read the threads). Set 60 s [T], enable TCP keep-alive on the socket [E], and measure the idle drop time of your SIM in Section 9; shorten the keep-alive if the measured binding lifetime is under 90 s.

6. Commands, configuration and releases

Commands (reboot, upload a clip, upload logs, collect mode, maintenance tunnel, configuration pull) travel on cmd with MQTT message expiry of 600 s and an application expiry in the signed body, so an old command cannot run after a long outage. The body carries the node id, command id, issue time, expiry and arguments, and is signed with the server command key (Phase 4 Section 9.3). The node answers on rec/p0 with command_executed.

Configuration and releases. The server publishes a retained pointer on cfg: release_seq, manifest URL and digest. A node that was offline receives the latest pointer when it reconnects and ignores one it has already applied. The node fetches the manifest and files over HTTPS (channel C), verifies the signature, and follows the update pipeline of Phase 4 Section 7.4.

Bulk transfer is resumable by range requests, throttled to the share of the uplink set in Phase 4, and deferred when the node is in C1 or load-shedding.

7. Peer evidence (connectivity level C1)

In C1 the broker is reachable but the server application is not. The node reads the retained state of its upstream and downstream neighbours (names come from the site configuration), checks each neighbour record's signature with the neighbour public key from the registry, discards records older than 120 s [T], and computes the neighbour evidence terms of Hasini's rule (Phase 3, Section 8; Phase 6, Section 5). The result is attached to the node's own records as peer evidence and the verification tag is peer. In C0 the server verifies; in C2 nothing can be verified, because a neighbour is reachable only through the broker. The node never alerts drivers on peer evidence alone; alerts remain a server function.

8. Data budget and cost

A 1 GB a month plan per node leaves ample room for updates and clip retrievals; confirm with a 7-day measurement (Section 9). Dropping history batches to every hour, or to 1-minute aggregates, is the first saving if the plan is tight.

9. Testing and metrics

Metrics [T]. P0 record from node write to stored on the server: P95 at most 3 s on 4G. Reconnect after link return: at most 60 s. Records lost: 0. Duplicates stored: 0. Ack coverage: 100% of delivered records acked within 5 min. Daily data: at most 8 MB per node.

10. Failure cases and security

Security additions beyond Phase 4: TLS 1.2 or higher with the project CA pinned on the node; broker limits on connections, packet size and message rate per node; one connection per node id; no personal data in any topic or payload; the phone feed is separate and anonymous.

11. Server to phones: interface only
