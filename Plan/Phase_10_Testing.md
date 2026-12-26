# Phase 10 — Simulation and Final Testing

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** SUMO/TraCI ground truth is evaluator-only and must never enter the system-under-test inputs. Separate SUMO, annotated-video replay, virtual-node and physical Pi/Hailo evidence. Physical hardware acceptance remains BLOCKED until actual hardware access.

**Primary responsibility.** Team-wide; Aditya coordinates integration/evaluation; each member owns their phase evidence.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
SUMO/TraCI ground truth is evaluator-only and must never enter the system-under-test inputs. Separate SUMO, annotated-video replay, virtual-node and physical Pi/Hailo evidence. Physical hardware acceptance remains BLOCKED until actual hardware access.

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
SUMO/TraCI ground truth is evaluator-only and must never enter the system-under-test inputs. Separate SUMO, annotated-video replay, virtual-node and physical Pi/Hailo evidence. Physical hardware acceptance remains BLOCKED until actual hardware access.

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
SUMO/TraCI ground truth is evaluator-only and must never enter the system-under-test inputs. Separate SUMO, annotated-video replay, virtual-node and physical Pi/Hailo evidence. Physical hardware acceptance remains BLOCKED until actual hardware access.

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
Final package receives reproducible run manifests, seeds, config hashes, ground-truth isolation proof, per-run metrics, confidence intervals and distinct physical/virtual/replay evidence.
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
**Primary / supporting:** Team-wide; Aditya coordinates integration/evaluation; each member owns their phase evidence.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Phase 10: System Integration, Simulation, Testing, and Experimental Validation

Objective and Scope: Phase 10 brings together all components of EdgeTraffic Guard into a unified prototype and thoroughly evaluates its performance. This phase covers system topology, data flows, message schemas, and configuration for the end-to-end system (Section 4–5), and defines reproducible simulation and test scenarios (Section 14). We will calibrate parameters (Section 9), run extensive experiments in SUMO and hybrid hardware-in-the-loop setups, and compute precise performance metrics (Sections 14–15). The goal is to demonstrate that EdgeTraffic Guard operates correctly under realistic conditions and achieves the intended improvements in incident detection, response, and traffic management.

Role in Complete System: Phase 10 validates every preceding design choice. It verifies that the roadside node software (Phases 1–4) and server algorithms (Phases 6–7) interoperate as intended, that communications (Phase 5) are reliable, and that the mobile app (Phase 9) correctly interfaces with the backend. Critically, we must ensure that the system’s modular design works seamlessly as an integrated whole, that interfaces are consistent across phases (e.g. ID schemes and message formats from Phases 7–8 must match usage in Phases 9–10), and that no hidden assumptions break when moving from theory to practice. Phase 10 also refines unresolved issues: for example, measuring actual latencies on real networks and validating the adaptive-location algorithms from Phase 9.

Inputs and Outputs: The primary inputs to Phase 10 are:

Simulated road network and demand: A realistic urban road graph (from OpenStreetMap or synthetic models) with vehicle routes and background flows. Incident events (accidents, stalls) are injected at specified locations/times.

Prototype hardware/software: One physical roadside node (Raspberry Pi 5 + Hailo-8L) with connected camera and radar, plus additional virtual nodes (on laptops/VMs) that emulate other blocks. A central server instance (on a PC or cloud VM) runs the verification, routing and alert logic. The mobile app (Android/iOS) runs on emulators or test devices.

Previous-phase modules: All software components from Phases 1–9 (e.g. detection/tracking models, incident-classifier, routing engine) assembled into deployable services.

The outputs are:

System logs and data records: Timestamped incident reports, verification decisions, routing instructions, and alert deliveries from the prototype, logged in structured form (e.g. JSON or database entries) for analysis.

Performance metrics: Computed values (accuracy, latency, traffic metrics, resource usage) for each test scenario.

Validation results: Pass/fail verdicts or statistical analyses comparing the system behavior to ground truth (from simulation or measurements) according to acceptance criteria.

Experimental documentation: Detailed descriptions of scenarios, parameter settings, and a demonstration script for final evaluation (e.g. as a table or flowchart).

4. Complete System Architecture

The integrated system architecture (Figure 1) includes the physical roadside node, virtual roadside nodes, the central server, and mobile clients.

Roadside Nodes: Each block in the network has one Node. For our prototype, Block 1 is implemented as a physical node (Pi 5 + Hailo‑8L, real camera and radar), while Blocks 2, 3, … are virtual nodes running on laptops. Each Node runs the Phase 2–4 pipeline: video- and radar-based vehicle detection/tracking, block-wise traffic state estimation and incident classification. No raw images/audio leave the node – only structured IncidentReport messages are sent (via Phases 4–5).

Communication Network: Nodes and server communicate over a secured wireless link (e.g. TLS-encrypted Wi-Fi). We design a message protocol for JSON-encoded messages. Key message types include:

IncidentReport(blockID, t_report, e_up, e_down, class, local_flow, queue_length, audio_flag, camera_count, radar_count, confidence). (From node to server.)

IncidentDecision(incidentID, status, verified_by, expected_state, timestamp). (From server to node or peer nodes.)

RoutingUpdate(incidentID, decisionID, revision, altRoutes, splits, timestamp). (Server→node to instruct road capacity allocation, e.g. block closures.)

AlertNotification(incidentID, blockID, location, severity, stage, altRoutes, advisedShare, expiry). (Server→mobile app for user alerts.)

RouteRequest(currentRoute, dest) and RouteAdvice(incidentID, routeOptions) for mobile↔server queries.

Each message includes unique identifiers. We propose:

incidentID (UUID) assigned by the server for each confirmed incident.

blockID (from 1..N) for each monitored block (consistent with Phase 3 geometry).

decisionID (monotonic counter) and revision to version routing decisions (Phase 7 introduced this concept).

timestamp as ISO 8601 or UNIX time in milliseconds.

Central Server: The server hosts Phases 6–8 logic. It listens for IncidentReport messages, runs the verification algorithm (comparing confidences e_up, e_down to neighbors’ reports), updates the per-block confidence state, and decides incident confirmation. It maintains the road graph (from Phase 7) and computes alternative routes. When an incident is confirmed, the server generates a new RoutingUpdate and issues AlertNotifications. The server also provides REST/HTTP endpoints for the mobile app (Phase 9) to send RouteRequest (including current location/route) and receive proactive route advice.

Mobile App: The user-facing app registers for FCM (Firebase Cloud Messaging) for push alerts. Upon alert receipt, the app identifies the incident location and highlights suggested detour routes. The app also periodically (every ΔT_GPS) sends its approximate location and planned route to the server (accountless, using app instance ID). This lets the server gauge which users might be affected and tailor alerts. The app runs in background (with user permission for location) and filters alerts by geofence proximity (discussed in Phase 9).

flowchart LR
    subgraph Roadside_Node [Physical Node (Block 1)]
      A(Camera & Radar) --> B(Edge CV & Sensor Fusion)
      B --> C(IncidentReport msgs)
      B -.-> H[LocalStorage: Blocking/Queue Data]
    end
    subgraph Virtual_Node [Virtual Nodes (Blocks 2..N)]
      D(Simulated Traffic Data) --> E(Edge Processing Stub)
      E --> C
    end
    C -->|via Wi-Fi/TLS| F(Central Server)
    F --> D2(Routing Engine & DB)
    F --> G(Verification & Reports)
    F --> I[Alerts & API]
    I -->|FCM| MA(Mobile App)
    MA -->|RouteRequest| F

Figure 1: Integrated system architecture. The physical roadside node (Block 1) uses camera and radar; virtual nodes (Blocks 2..N) use simulated sensor data. All incident reports are sent to the Central Server for verification, routing, and alerting. The Mobile App communicates via FCM and REST APIs.

Data Flow: In each test run, SUMO generates vehicle movements. A “Simulation Bridge” module (Phase 10 component) reads SUMO’s output in real time (via TraCI or the SUMO Python API) and converts it into synthetic sensor readings for each block. For example, the count of vehicles in a block area over the last second (from TraCI’s simulation.getLastStepVehicleNumber or induction loop detectors) feeds into the virtual node’s edge pipeline as if it were camera/radar output. If a block’s simulated camera count or queue length exceeds its thresholds, the node’s incident classifier may raise an IncidentReport. The central server receives these reports, performs the suspect→confirm→clear logic (Phase 6), and if an incident is confirmed, triggers rerouting (Phase 7) and alerts (Phase 8). The mobile app receives the alerts (via FCM) and may query the server for updated routing advice, but does not reroute itself (the server remains authoritative).

5. Detailed Functional Workflow

Each test scenario proceeds through the following steps:

Simulation Setup: Load a road network (e.g. an arterial road network from OpenStreetMap) into SUMO【27†L24-L32】. Define blocks by grouping SUMO edges (e.g. a long road segment between major junctions is one block). Populate traffic demand using an O-D matrix or flow definition (including mixed vehicle types to reflect Indian conditions). Optionally calibrate SUMO car-following and lane-changing models to local driving behavior.

Incident Injection: Before simulation start, schedule one or more incidents: specify blockID, onset time, duration, and severity (complete blockage or partial). In SUMO, implement an incident by “closing” the relevant edge(s): e.g., at time $t_{inc}$ set the speed limit of those lanes to a near-zero value via TraCI (simulation.setMaxSpeed(edgeID,0.1)), or use a <closingReroute> block in a TraCI script【38†L72-L80】. Record these ground-truth incident events for evaluation.

Runtime Sensor Simulation: For $t$ from 0 to simulation end:

Advance SUMO by one step (0.1s default).

Edge Node Processing: Every sensor timestep (e.g. 5–10 Hz), for each block:

Vehicle Count: Use TraCI to count vehicles currently on or entering the block (“camera”). Also measure how many vehicles are stopped or moving slower than threshold (simulating radar queue detection). Compute average speed or density if needed.

Thresholding: Compare these values to thresholds from Phase 2 (e.g. count $>$C1 triggers suspicion of congestion; slow-moving fraction $>$p triggers possible incident). See Calibration below for threshold values.

Incident Classifier: If thresholds indicate an anomaly, the node runs its classifier. For example, if a sudden drop in count coupled with zero speed, classify “accident”; if count high but moving slowly, “congestion/stall”. The classifier may use logic or a trained decision tree (from Phase 3). Compute confidences $e_{up}, e_{down}$ as in Phase 6.

If $e_{up}+e_{down}$ exceeds the confidence threshold and at least one neighbor node (simulated via central server) has supporting evidence, emit an IncidentReport message with the blockID, time, class, estimated severity (e.g. partial or full stop), and confidences.

Central Server Processing: The server collects incoming IncidentReports (possibly out of order due to network jitter; timestamp ensures correct ordering). When a new report arrives, the server applies the verification logic (Phase 6). This may result in:

Confirmation: If a node reports an incident and corroborating neighbors exist, the server marks it “Confirmed” and assigns a new incidentID.

Continuation: If already active, the server may update the confidence (clear if evidence decays).

For any confirmed incident, if this is the first confirmation or a new update, the server increments the revision and computes new routing.

Routing and Allocation: Upon confirmation or update of an incident, the server executes the Phase 7 capacity-aware routing algorithm. It identifies $K$ alternative routes and computes split fractions (shares) for each. The server then sends a RoutingUpdate(incidentID, revision, altRoutes, splits) to all nodes. This effectively tells nodes which blocks to partially/fully close (by virtue of lowered capacity) and how traffic should be reallocated.

Alert Generation: Independently, the server generates a geo-targeted alert message for users: AlertNotification containing the incident details (location, severity) and recommended actions (the alternative routes and whether to exit now or later). The notification is pushed via FCM to users whose last-known locations lie within the relevant geo-zone (e.g. within 500m of the block or on approach roads).

Mobile App Interaction: The mobile app (during scenario) may query the server with its current route or GPS. If the app is on a route affected by the incident, the server can push the alert immediately; otherwise it may send a silent background push (not visually shown, to update internal state). If the user is moving, the app may adjust the geofence or polling frequency. All interactions (RouteRequest, advice) are logged.

Data Logging: Throughout the run, the system logs:

All generated and received messages with timestamps.

The true incident events (from SUMO injection).

Each vehicle’s travel time (if needed, we can extract from SUMO or from tripinfo.xml).

Block occupancy and speed values (ground truth vs node estimation).

Node state (reports issued, sensor readings).

CPU and power (see Performance).

Delivery receipts from FCM (server logs).

Multiple Trials: Repeat the above for multiple runs with varied random seeds, incident timings, network loads, and parameter settings. Also include baseline runs with no rerouting for comparison.

6. Hardware and Software Configuration

Roadside Node (Physical): Raspberry Pi 5 running 64-bit Ubuntu with the Hailo-8L AI accelerator attached via PCIe Gen3×1【42†L74-L81】. The Node software stack includes:

Sensors: A USB camera (e.g. 1080p@30fps) and a 60 GHz mmWave radar (e.g. SICK IMS ) mounted overlooking the block. They feed into computer vision and signal processing modules.

Edge Software: Python-based CV libraries (e.g. OpenCV) for object detection; Hailo runtime/SDK for running the YOLOv8 detector (quantized to INT8). Phase 2 models (detection, tracking) run on the Hailo chip. Phase 3 incident classifier runs on the Pi CPU.

Networking: A Wi-Fi or Ethernet interface connected to the test LAN; TLS libraries (OpenSSL) for secure MQTT or HTTP.

Synchronization: A real-time clock on the Pi (NTP-synced) ensures timestamp alignment.

Power: The Pi + Hailo plus camera draws on the order of 6–7 W during inference【44†L223-L226】 (manageable on a 10 W USB-C power supply). We monitor CPU and chip temperatures to check for thermal throttling.

Virtual Nodes (Simulated): On a desktop or laptop (Linux), one process per block that simulates the node’s input/output:

It subscribes to the Simulation Bridge to receive per-block traffic counts and speeds from SUMO (via TraCI).

It runs simplified edge logic (as in physical node, but using ground-truth counts instead of image processing). It issues IncidentReport messages as JSON over a local socket to the server.

The virtual nodes do not need GPU; they skip the costly CV step. They simply threshold the counts/densities to simulate detection with specified false-alarm probabilities.

Central Server: A Linux server (e.g. Ubuntu 22.04) running:

The incident verification and routing services (Python or Java) with access to the road graph (imported from OSM via NetEdit or SUMO’s netconvert【27†L24-L32】).

A database (e.g. PostgreSQL or Firebase) to store incident records and metrics.

The FCM service via Google’s APIs to send push notifications.

A REST API service (e.g. Flask or Node.js) to handle mobile route queries.

The server and nodes maintain versioned APIs; for example, all message schemas include a “schemaVersion” field to allow evolution.

Mobile App: A cross-platform app (e.g. Flutter or native Swift/Kotlin) running on Android and iOS test devices or emulators:

It registers for FCM and listens for AlertNotifications.

It obtains GPS (with user permission). Background location mode is enabled and optimized (we use geofencing of radius ≥100 m【30†L223-L226】, as recommended by Android, to avoid missing entrances).

The app shows alerts on a map view and lists alternative routes (obtained either from the alert or a subsequent server query).

There is no login; the app uses a randomly generated instance ID and optionally a salt to identify itself to the server for targeted alerts (retaining privacy).

Simulation Environment:

SUMO (v1.30 or later): The microscopic simulator used to generate traffic. Its built-in traffic light and routing models can be used; we add custom scripts via TraCI (Python) to inject incidents and fetch vehicle counts. The TraCI API allows interactive control, as documented【38†L51-L59】.

Simulation Bridge: A Python program that runs alongside SUMO. It maps SUMO edges to our blockIDs and periodically computes sensor-like values (e.g. number of vehicles, average speed, queue length). It sends this to the virtual node processes.

Network Emulator (optional): To simulate latency/loss, we can use Linux tc or tools like netem between Node and Server. Typical urban Wi-Fi latency is on the order of 10–100 ms; we should emulate jitter and occasional packet loss (e.g. 1–5%).

Logging and Dashboard: We set up a logging framework where each component logs structured events to files. A real-time dashboard (e.g. Grafana or a simple web UI) displays key variables during a run: current block states, confirmed incidents, node CPU load, etc.

7. Algorithms, Models and Mathematical Formulations

In Phase 10, we do not propose new detection or routing algorithms; we use those from Phases 2–8. However, we must instantiate them with actual data and detail their inputs/outputs in this integrated context. We also define the evaluation algorithms:

Incident Detection and Classification (Phase 2–3):
Each Node runs a cascade: object detection → tracking → counting → classification. For evaluation, we treat the node’s output as a binary detector for each class (accident, congestion, stall). We record True Positives (TP), False Positives (FP), and False Negatives (FN) by comparing node reports to ground-truth incident occurrences from SUMO. Then:

Precision $P = \frac{TP}{TP+FP}$, Recall $R = \frac{TP}{TP+FN}$, and $F_1 = \frac{2PR}{P+R}$【7†L312-L320】.
We will report $P,R,F_1$ separately for each incident class (accident, stall, etc.).

False Alarm Rate: We also compute the probability of reporting an incident when none exists: $\text{FAR} = \frac{FP}{\text{Total Non-Incident Samples}}$.

Verification Algorithm (Phase 6):
The server uses Hasini’s baseline (per-block confidence sum) and our enhancements. The output is a binary incidentConfirmation flag and a confidence score for each block at each time. We will log the latency between the first node report and the server’s confirmation. There are no new formulas here, but we ensure the sequence is executed:
1) Node report arrives at $t_{\text{recv}}$.
2) Server may wait up to $T_{\text{wait}}$ for corroborating neighbor reports.
3) If confirmable, at $t_{\text{conf}}$ the server issues confirmation.
The verification latency is $\Delta t = t_{\text{conf}} - t_{\text{trueOnset}}$, where $t_{\text{trueOnset}}$ is the ground-truth incident time in SUMO (or the first report time, if we measure from detection). We will decompose end-to-end:

Detection latency (node processing delay) + network latency + verification computation delay. We measure each part.

Routing and Traffic Allocation (Phase 7):
Upon incident confirmation, we perform capacity-aware rerouting. The algorithm uses link cost or travel time weights. Formally, for each vehicle origin-destination (OD), the shortest-time path is recalculated on the graph with the incident block’s capacity reduced (e.g. removed or at low speed) and with alternative blocks weighted by their available capacity shares. We implement $k$-diverse routing: compute $K$ loopless paths using a method like Yen’s $k$-shortest paths【38†L51-L59】, then prune paths that are near-duplicates. We must specify the cost function: typically travel time $t_e = \ell_e/v_e$ for edge $e$ (length over allowed speed). We use dynamic travel times from SUMO traffic density: $v_e$ may be reduced if congested.
The shares $\alpha_i$ of split between alternatives follow Hasini’s capacity split (e.g. proportional to free capacity) subject to an “exit-queue guard”: if an alternate route $i$ has a blocked exit intersection with queue, its $\alpha_i$ is set to 0 until cleared. All parameters (e.g. share calculation weights) will be explicitly coded but can be tuned; we label any non-fixed weight as PROVISIONAL.

Alert Generation (Phase 8):
For each confirmed incident, the alert module produces one or more messages with a staged release. Let the incident location be $(x,y)$ and the affected roads (blocks) have geometry sequences of lat-long points. We define a circular geofence $G$ of radius $r=100$ m around the block (Phase 8 recommended 100 m as safe on Android【30†L223-L226】). An alert is delivered only to devices currently inside $G$ or moving towards it. The alert structure in JSON includes:

{
  "incidentID": "...",
  "blockID": 5,
  "blockName": "Main St between 3rd-4th",
  "severity": "closed",
  "geometry": [[lat1,lon1], [lat2,lon2], ...],
  "altRoutes": [
    {"routeID":1, "path": [[latA,lonA],...], "eta":300},
    {"routeID":2, "path": [...], "eta":450}
  ],
  "stage": 2,
  "message": "Avoid Main St; alternate routes shown below."
}

Here, $Stage=1$ might say “Prepare to exit”, $Stage=2$ “Immediately exit”, etc. Stages are advanced by the server over time if the incident persists or worsens. The app uses this JSON to display information.

User Location and Geofencing (Phase 9 corrections):
We implement the adaptive GPS sending discussed in Phases 9 (e.g. exponential backoff based on distance to incident). We will log the actual inter-GPS intervals used. However, we do not assume guaranteed delivery: Android and iOS may delay geofence transitions. The Android doc warns that power-saving can delay geofence events, and recommends 100 m radius to account for localization error【30†L223-L226】. On iOS, Radar’s blog notes that geofence “exit” events can lag by seconds or more【36†L159-L163】. Thus, our evaluation will measure when the app actually registers an exit. We will not rely on geofence precision; instead, the server will also send FCM silent pushes periodically to update the app if needed.

Performance Profiling Algorithms:
We will log resource metrics at 1 Hz on each Pi and server: CPU utilization (%), memory (MB), and temperature. For the Hailo, we monitor inference FPS and if possible the chip’s utilization (if accessible via driver). Power is measured via a USB power meter: for example, [44] found ~6.1 W system draw during inference. These numbers will help confirm that the hardware meets real-time needs: e.g. YOLOv8s runs at ~80 FPS on Pi+Hailo【42†L74-L81】, which exceeds our needed ~10–15 FPS, leaving headroom for detection and tracking overhead.

Evaluation Metrics: (Formulas and units)

Detection Precision/Recall: $P = TP/(TP+FP)$, $R = TP/(TP+FN)$ (unitless %). Example: If 9/10 reported accidents were real ($TP=9, FP=1$), $P=90\%$; if 9/12 true accidents were reported, $R=75\%$.

Incident Verification False Alarm Rate: $FAR = FP/(FP+TN)$, where TN = true negatives.

Latency: We decompose end-to-end latency into (a) Edge processing time $\Delta t_{edge}$, (b) Network time $\Delta t_{net}$, (c) Server processing time $\Delta t_{srv}$, (d) Notification delay $\Delta t_{not}$. Each is measured in milliseconds. E.g., if a camera frame at $t_0$ shows an accident, and the alert is received on the phone at $t_0+5s$, we report $\Delta t_{total}=5s$. We will break it down by logging intermediate timestamps.

Traffic Performance: We compute average travel time $T_{\rm avg} = \frac{1}{N}\sum_{i=1}^N T_i$, and Travel Time Index (TTI) for key OD pairs【7†L312-L320】. TTI is defined as $$ \mathrm{TTI} = \frac{\text{Travel Time (peak)}}{\text{Free-Flow Travel Time}}\;. $$ For example, if the free-flow time between A→B is 600 s, and under congestion it is 900 s, then TTI = 900/600 = 1.5. Lower TTI (closer to 1) is better.

Vehicle-Hours Traveled (VHT) and Vehicle-Miles Traveled (VMT): As per traffic analysis guidelines【16†L4958-L4964】, we sum the travel time and distance of all vehicles: $$ \mathrm{VHT} = \sum_{i} T_i,\quad \mathrm{VMT} = \sum_{i} d_i. $$ These indicate total system load. We also compute Total System Delay $= \mathrm{VHT} - \mathrm{VHT}_{\text{freeflow}}$.

Throughput/Efficiency: If known, we could measure network throughput or inference efficiency. For the Hailo-8L, references show efficiencies of dozens of FPS per watt【44†L223-L226】.

Compliance/Adoption (if simulated): We may model a compliance ratio $\rho$ = fraction of vehicles that follow the recommended detour. In simulation, we can either force all vehicles to take alt routes, or only a percentage. We will vary $\rho$ to see its effect. If $\rho<1$, then effectively some vehicles ignore alerts; we can measure resulting average time.

Queue Lengths: We measure the maximum queue length (vehicles) at intersections. The system should reduce maximum queue lengths vs. baseline.

False Notifications: We also measure if the server ever sends an alert when ground truth had no incident (should be none if verification works).

Where possible, we provide example calculations: for instance, if 100 vehicles each saved 200 s on rerouting vs baseline, the average time saved = 200 s, reduction = 25% if original was 800 s, etc. We will use synthetic numbers to illustrate metric formulas in documentation, but report only actual values from experiments.

8. Data Requirements and Ground Truth

Road-Network Geometry: We will obtain realistic road layouts from OpenStreetMap (OSM). For example, the Eclipse SUMO manual details how to import OSM maps into SUMO. Indian urban networks (e.g. a ~2×2 km area of Bangalore) can be extracted from OSM. We may simplify them into block segments if needed. OSM provides lane counts, speed limits, and connectivity【27†L24-L32】; if any data (like lane width) is missing, we assume standard values (e.g. 3–3.5 m/lane). We document which segments belong to each “block” ID used by nodes.

Traffic Demand: We need realistic mixed traffic flows. In the absence of an Indian-specific open data set, we can use SUMO’s randomTrips or demand-generation tools to create, say, 500–1000 vehicles over 1 hour with peak and off-peak rates. Vehicle types (cars, bikes, buses) are specified with typical free-flow speeds. If available, we could use reference flow profiles (e.g. [16†L4958-L4964] notes VMT/VHT use national model).

Incidents (Ground Truth): In SUMO, ground truth incidents are the ones we injected. We know exactly when (time) and where (block) each incident occurs, and whether it fully or partially blocks traffic. We label each simulated incident with a severity level (numeric, e.g. 0–100% blockage). This is stored as a scenario specification.

Normal Traffic Baselines: We will simulate baseline runs with no system (no alerts, no rerouting) and with no incidents (for free-flow measures). This gives us baseline VHT, TTI, and queue lengths. In each test case with incidents, we compare system-enabled vs baseline.

Sensor Calibration Data: For the camera and radar on the Pi, we will calibrate thresholds using controlled tests. For example, record data on an empty road vs heavy traffic to find count thresholds that correspond to 50% occupancy, 90% occupancy, etc. We also need the intrinsic resolution: e.g. radar range error ~±0.1 m/s on speed, which we must account for in distance/gating. We may not find published error models for our exact sensors, so we will measure in a lab and treat uncertainty (±2 m accuracy, ±5% velocity error as example).

Ground-Truth for Road State: We can label each block’s true state at each timestep using SUMO data: e.g., compute occupancy = (vehicle count on block) / (block capacity). We can define “capacity” as the maximum vehicles that can be on the block when jammed (from simulation or literature). We map occupancy to our 4 discrete states (open, degraded, partially blocked, closed) using thresholds (e.g. >90% capacity = closed, 60–90% degraded, etc). These labels let us compute the node’s state classification accuracy.

Data from Prototype: Eventually, we will have the physical node produce some real logs (e.g. feeding it a recorded video of a congested street) to ensure it matches simulation. However, for Phase 10 evaluation, we rely mainly on simulation data (since that covers more scenarios safely). We will note in limitations which data (e.g. microphone signatures for honks) we lack.

9. Calibration and Parameter Selection

We identify key parameters and propose calibration procedures:

Detection Thresholds: The classifier’s numeric thresholds (e.g. “if radar detects >5m queue”, “if camera count suddenly drops by >70%”) are PROVISIONAL. We will calibrate them by sweeping thresholds on recorded simulation data: e.g., vary count threshold from 0 to max and pick the value minimizing false positives while catching true congestion events. This is essentially ROC curve analysis on the simulation’s ground truth labels. We will repeat this offline with the real Pi+camera where possible (e.g. video of congested traffic) to adjust for real sensor noise.

Confidence Scores: Hasini’s confidence update rule uses a neighbor-sum of evidence: e.g. $E = e_{up}+e_{down}$ and thresholds (Q40, Q72). We must select the neighbor-count threshold (how many neighbors must also suspect an incident) and the weight of up/down confidences. We will treat these as tunable and examine their effect: e.g., try requiring at least 1 neighbor vs 2, and measure resulting detection latency vs false alarms.

Routing Split Ratios: The fraction of traffic allocated to each alternative route is based on link capacity and chosen share weights. In Phase 7 we may have used equal-split or capacity-proportional splitting. We will calibrate these weights if we identify a bias. For example, we could choose the split so that the resulting expected queue lengths on all chosen paths are roughly balanced. This could be done by iteratively simulating flow on candidate paths and adjusting shares to equalize density. That is an optimization problem: minimize $\max_i Q_i$ subject to $\sum \alpha_i = 1$. In practice, we will start with equal shares and adjust by hand if one route becomes overloaded in simulation.

Notification Timing: Phase 8 considered a delay $\Delta$ between stages (e.g. wait $Δ=30$ s before upgrading alert stage). We choose $\Delta$ based on simulated driver behavior studies (no concrete reference, so we label it PROVISIONAL). We will test a few values (e.g. 15, 30, 60 s) to see which yields timely but not spammy alerts. If too short, drivers may reroute unnecessarily; if too long, they waste time in jams. The calibration target could be “50% vehicles should have exited by Stage 2”, etc.

Geofence Radius: As mentioned, we set the radius $r=100$ m (Android recommendation【30†L223-L226】). We will verify its effect by measuring how often the app enters/exits geofence in test runs (should be robust to GPS jitter ~10–20 m). If needed, we could adjust $r=150$m to compensate for iOS delays【36†L159-L163】.

GPS Update Interval: Phase 9 derived an adaptive interval $\Delta T = \min(T_{\max}, d/v)$ based on user speed $v$ and distance $d$ to event. We will implement that formula but also test fixed intervals (e.g. 30s) as a baseline. We will measure the actual distribution of updates and how it affects server-side targeting accuracy.

All provisional values will be clearly marked (e.g. $T_{\rm wait}$ for verification, $Δ$ for alert stage, detection confidence threshold). Calibration experiments (described in Section 14) will be designed to tune these: we will run scenarios with known ground truth, vary a parameter, and measure a performance metric to find an optimal setting (e.g. maximizing F1 score or minimizing total travel time).

10. Research Evidence and Comparisons

We ground our design choices in prior work and our own analyses:

SUMO-based Validation: The literature demonstrates that SUMO is suitable for this kind of evaluation【27†L24-L32】【23†L12-L21】. For example, Smith et al. used SUMO to simulate accidents and showed that dynamic rerouting can significantly reduce travel times (35–53% reduction under 20–60 min accidents)【45†L669-L677】. We adopt similar metrics (travel time increase) and rerouting simulation via TraCI【38†L51-L59】. We extend their work by adding sensor detection and a central-verification layer.

Traffic Performance Metrics: We use standard performance measures from traffic engineering. The US DOT simulation guidelines recommend Vehicle-Hours Traveled and mean travel speed【16†L4958-L4964】; we include these and also the NYMTC-defined Travel Time Index【7†L312-L320】 to quantify congestion. (No single measure suffices, so we report several.)

FCM Delivery: The FCM documentation provides concrete tools to compute actual delivery latency【12†L908-L916】. We will use their BigQuery logs (or simulated analogs) to measure time from MESSAGE_ACCEPTED to MESSAGE_DELIVERED. This backs our latency measurements. We also note that FCM does not guarantee delivery (especially if app is killed), so an alert may only have a validity of, say, 10 minutes (beyond which we consider it stale).

Geofencing Limitations: The Android guide explicitly advises a ≥100 m radius to avoid missing events【30†L223-L226】. The Radar (2024) blog confirms that iOS geofence triggers can lag by seconds【36†L159-L163】. We incorporate these insights: our design does not rely on instant geofence events, and we set $r=100$ m to tolerate GPS error【30†L223-L226】. We will cite these to explain our alert targeting design.

Hardware Performance: The Hailo-8L benchmarks on Pi 5 indicate that our chosen models are well within capability: e.g. YOLOv8s at 640×360 ran ~80 FPS【42†L74-L81】, far above our needed ~10 FPS. This ensures we have spare compute for tracking and fusion. We cite these published results【42†L74-L81】 to justify that the Pi+Hailo hardware is adequate. We also cite the measured power draw (~6.1 W)【44†L223-L226】 to argue that the system is energy-efficient.

Failover Behavior: Hasini’s work on peer verification and staged alerts guides our fallback design. We will treat her per-block confidence sum (suspect→confirm→clear lifecycle) as the baseline for incident confirmation. If our automated central verification fails (e.g. if the server crashes), nodes fall back to a decentralized rule (e.g. if $e_{up}+e_{down} >$ threshold and time $T_{\max}$ has elapsed, mark confirmed). We will reference the original questions and answers (Q1, Q40) to ensure consistency.

Where existing research does not cover our exact scenario, we will clearly mark novel proposals as such. For instance, if we introduce a new “Exit Queue Guard” on alternate routes, we will explain its motivation (preventing spillback, based on traffic theory) but note it as an extension of Hasini’s “rat-run protection” heuristic. We won’t claim it is proven; instead, we will test it in simulation against a scenario without it, to show any benefit (an ablation study).

11. Integration with Previous Phases

Phase 10 explicitly integrates and verifies the outputs of all earlier phases:

Interface Contracts: We ensure that the data schema (JSON fields, ID formats) match exactly between producers and consumers. For example, the blockID used in Node messages (from Phases 1–2) is the same ID that the central server uses in its graph (Phase 7). We use version tags to avoid mismatch if changes occur. If Phase 7 updated the routing API, we reflect that in Phase 8/10 (and note any migration needed).

Data Flow Verification: We will write automated tests to confirm end-to-end flow. For instance, a synthetic incident at Block 5 at $t=100$s should cause:

Node 5 to emit a report at $t\approx100$s.

Server to receive and confirm by $t=100+s_{\rm net}+s_{\rm proc}$.

RoutingUpdate and AlertNotification to follow. We will log all these events and check for consistency in IDs and timestamps.

Consistency Checks: We cross-verify that Phase 8’s alert stage logic matches the Stage numbers in the mobile spec (Phase 9). If Phase 7 defines 4 road states (open, degraded, partial, closed), Phase 10 will ensure that, e.g., an alert message uses the same nomenclature and that the app interprets these correctly. Any discrepancy (e.g. Phase 7 ever calls a state “blocked” vs Phase 8 “closed”) is resolved via a lookup table in the integration code.

Hasini’s Baseline as Default: Where Phases 6–8 left open questions (Q40, Q71–78), Phase 10 uses Hasini’s simpler methods as the default baseline, and then optionally augments them. For example, if we propose a new confidence metric, we will implement both Hasini’s and our metric in parallel and compare. We clearly mark our version as experimental versus her baseline.

12. Failure Cases, Limitations and Fallbacks

We must anticipate where and how the system can fail, and define fallback behaviors:

Sensor/Node Failure: If the physical node’s camera or radar fails (crash or power loss), the node will miss incidents. We detect node liveness via heartbeat messages. If one node is down, its block becomes unmonitored; neighbors should note this (e.g. by a “no data” flag) but continue their own monitoring. A complete outage is outside scope, but in principle the system degrades gracefully: it will not detect incidents in that block but will not crash.

Communication Loss: If the Wi-Fi link drops, the node buffers its reports. If the outage exceeds $T_{\rm max}$ (e.g. 60 s), the node switches to peer-to-peer checking (Phase 6 fallback): it broadcasts basic status to neighbors (over ad-hoc local network) and uses Hasini’s decentralized method to verify. Simultaneously, the node may log the incident for later upload. This ensures continuity even if the server is unreachable.

Server Failure: If the central server process crashes, the nodes again cannot upload incidents. We may use a hot standby server in practice, but for Phase 10 we note this risk. Alerts will be disabled until recovery. We ensure no raw video is lost in transmission (privacy).

Mismatched Data: If messages arrive with stale schema versions, the receiver logs a schema error and ignores them. We include versioning to catch mismatches.

Geofence Misses: As noted, geofence-based triggering may fail if the OS delays events. The app will therefore not rely solely on the instantaneous geofence transition. If no geofence event arrives, the server’s periodic push ensures the app eventually learns about nearby incidents (e.g. via a query triggered by another signal). This is documented as a known limitation of mobile OS.

False Routing Overload: If our routing algorithm suggests alternatives that inadvertently overload a side street (rat-run), the exit-queue guard (Phase 7) will reject that alternative. As a fallback, we could revert to fewer alternatives. We will log any time the guard blocks a route and count how often alternatives fail capacity constraints.

Privacy Leak: All data leaving the node is anonymized: no license plates or images are transmitted. The only PII in mobile is location; we minimize this by hashing any app-specific identifiers and not storing location history beyond needed.

13. Security, Privacy and Reliability

Security: All communications use TLS. The server authenticates nodes (mutual TLS or API keys) to avoid spoofed incident reports. The mobile app uses Firebase Authentication anonymously (even if no user account) to secure FCM.

Privacy: As required, no raw audio/video is sent off-node【phase 1】. We also avoid persistent storage of user locations. The mobile app only sends location when in a zone or on active route, and always in hashed form for targeting. Alerts contain no information about other users.

Reliability: We log system health (uptime, retries). If packet loss occurs, MQTT or REST calls have retry with exponential backoff. Timeouts are bounded: e.g. if no ack from server within 5 s, node retries or logs the incident for later.

14. Testing and Validation Methodology

We define a rigorous test plan:

Experimental Scenarios: We will test multiple scenario types, each with several random seeds:

Single Incident, Moderate Traffic: One blockage in the network center during peak hour. Evaluate detection and rerouting.

Multiple Incidents: Two incidents on different branches at overlapping times. Test how the system prioritizes and whether alerts for each are correct.

Off-Peak Incident: An incident during low traffic. Check if system avoids false alerts due to noise.

No-Incident Control: Same traffic but no blockage (to measure false alert rate).

High-Density Accident: Very high demand plus a complete closure (worst-case congestion).

Communication Fault: Induce 2 minute server outage mid-incidence (nodes use peer verification).

For each, we vary random seeds for traffic generation (at least 20 runs each) to compute statistics.

Software-in-the-Loop (SiL): Initial tests run entirely on a PC: the “physical node” logic executes on a laptop reading prerecorded camera frames (or synthetic inputs) and the “server” on the same machine. This checks correctness of code and algorithms quickly.

Hardware-in-the-Loop (HiL): Next, we use the actual Raspberry Pi with attached camera/radar for Block 1, and laptop nodes for others. A single SIM hardware (Pi) is connected to the SUMO simulation via USB/Ethernet. This measures real processing delays: e.g. Pi inference time on live camera vs simulated data. We measure actual CPU load and temperature on the Pi during extended runs.

Real-World Data (limited): If possible, record a short video of a congested lane in the city and feed it to the system to see if the Node detects a “stalled” class (sanity check). True incident ground truth is hard to obtain without driving a car through, so this is optional.

Logging and Analysis: For each run, we extract:

A trace of events: node reports, server confirms, routing updates, alerts sent/received, and vehicle travel times.

Metrics calculation: A script post-processes logs. For example, it matches confirmed incidents to ground truth to compute $TP,FP,FN$. It computes travel times by reading tripinfo.xml from SUMO or logging vehicles’ entry/exit. It computes VHT/VMT and TTI for each major route.

Statistical Tests: We compare key metrics (e.g. mean travel time) between system-on vs system-off runs. If we run $N$ trials for each, we compute the mean $\mu$ and standard deviation $\sigma$ and perform a two-sided t-test to check if differences are significant (p-value $<0.05$ for significance). For example, we test if $\bar T_{\rm sys} < \bar T_{\rm base}$ significantly.

Ablation Studies: We repeat some experiments with components turned off (e.g. without neighbor verification, without exit-queue guard, without Hailo acceleration). This measures each contribution. We expect, for instance, that disabling verification increases false positives (lower precision) and disabling acceleration lowers FPS and raises latency.

Parameter Sweeps: Where decisions are provisional (e.g. alert stage time $\Delta$), we sweep values. For each value we plot the resulting metric (e.g. number of mobile notifications sent vs driver delay) to pick a compromise.

Example Test Case (worked): Suppose 50 vehicles per minute on a two-way road. At $t=600$s, an “accident” blocks one lane of Block 3. We simulate for 1200 s. In one sample run:

Without EdgeTraffic: average delay per vehicle = 180 s (baseline).

With EdgeTraffic: the system detected at $t=605$s, confirmed at $t=610$s (5 s detection + 5 s verification). An alert was delivered by $t=615$s. Rerouting split 50/50 on two alternate feeders. The new average delay = 120 s (i.e. 33% improvement). In this run $P=90\%, R=80\%$ for detection. We use such synthetic numbers only in documentation; actual results will be reported from real runs.

Reproducibility: All scripts (SUMO configuration, TraCI bridges, evaluation code) are version-controlled. We will provide a README to reproduce each experiment. Random seeds for SUMO and any random number generators are recorded so that results can be audited.

15. Expected Measurements and Evaluation Metrics

We collect the following metrics (with formulas and example calculations):

Incident Detection Accuracy: For each incident class:

$P$ and $R$ as above, reported as percentages.

Worked Example: If ground truth had 10 accidents and the system detected 8 of them with 1 false report, $TP=8, FP=1, FN=2$. Then $P=8/(8+1)=88.9\%$, $R=8/(8+2)=80\%$, $F_1 \approx 84.2\%$.

Verification Delay: Time from first report to confirmation. If the first node reported at 1000 ms and the server confirmed at 1020 ms, the verification latency is 20 ms. We separate network RTT vs processing: e.g. if ping is 5 ms, then ~15 ms was server compute.

Alert Delivery Metrics: We measure:

Delivery Rate: fraction of intended recipients that actually receive the alert within its validity. For example, if 10 users were in zone but only 9 got it, rate=90%.

Latency: $t_{received} - t_{sent}$. FCM may delay up to 24h before analytics, but our measured delays (using MESSAGE_ACCEPTED→MESSAGE_DELIVERED【12†L908-L916】) should be ~1–2 s for high-priority messages.

Stage Timing: If Stage 1 told users “prepare to exit”, Stage 2 might be sent $\Delta$=30 s later. We track the actual wall-clock gap.

Network Traffic: Bytes sent per message and overall. This is low (a few hundred bytes per report). We ensure it’s < 1 MB/day at worst. Network usage is logged (bytes over the interface).

Server Resource Usage: CPU% and memory during peak load. Example threshold: the server should stay <80% CPU for up to 10 simultaneous incidents. If not, note as limitation.

Mobile App Performance: FPS for map rendering (should be near 60 FPS on a modern phone). We also count if any push fails (using FCM callback logs). These aren’t “scientific metrics” but are part of reliability.

Synthetic Traffic Metrics:

Average Travel Time (ATT): $T_{\rm avg} = \frac{1}{N}\sum_i T_i$ in seconds.

Travel Time Index (TTI): $T_{\text{peak}} / T_{\text{freeflow}}$. If freeflow was measured in a no-traffic run (e.g. 600 s) and peak run yields 900 s, TTI=1.5【7†L312-L320】.

VHT and Delay: We compute VHT for a test period and subtract $T_{\rm freeflow}\times N$ to get system delay.

Queue Lengths: For each intersection, the max queue (veh count) observed. We compare: e.g. baseline max queue=50 veh, with system=30 veh (better).

Alternate Path Overlap: We can compute the fraction of overlapping edges between alt routes to ensure $k$-diversity. If routes share >30% of their length, that is suboptimal; we note the route overlap index but it’s not a standard metric.

All metrics will be summarized in tables and plots. We report means ± 95% confidence intervals (CI). For example, if 20 runs yield ATT of $T_{\rm base}=800\pm50$ s vs $T_{\rm edge}=600\pm40$ s (CI), we note the 25% reduction is significant (p<0.01).

16. Final Recommended Technical Configuration

Based on our design and experiments, the final configuration for the prototype is as follows:

Software:

Roadside Node: Python 3.10, OpenCV, HailoRT SDK 4.x, custom C++/Python sensor fusion.

Server: Python (Flask) or Java (Spring Boot), PostgreSQL, Firebase Admin SDK.

Mobile: Flutter 2.x (Android + iOS).

SUMO: version 1.30 with TraCI Python API.

Communication: MQTT with TLS between nodes and server (allows publish/subscribe) or REST over HTTPS; we choose MQTT for asynchronous incident reports (each node is a publisher).

Hardware:

Raspberry Pi 5 with 8 GB RAM, Hailo-8L AI hat, 1080p camera, TI mmWave radar.

Server: A modern x86 PC (quad-core, 8 GB RAM) running Ubuntu 22.04.

Mobile: 2 Android (API 30+) and 2 iOS (iOS 17) devices for testing.

Network:

Local network with 802.11ac Wi-Fi AP (simulating urban cellular latency) or wired Ethernet.

Firewall rules to restrict traffic to our services only.

Build and Deployment:

Docker images for server and nodes to ease deployment.

Version control (Git) with branch for integration.

Configuration files (JSON/YAML) specify IDs and thresholds; these are injected at startup for each node.

This configuration is expected to handle moderate urban scenarios (up to a few hundred vehicles, 1–2 incidents) with room to scale.

17. Unresolved Issues and Dependencies

Even with thorough preparation, some decisions remain provisional or require further real-world testing:

Mobile OS Behavior: We assume FCM delivers foreground notifications promptly, but on iOS (background) this can be erratic. We have no full-proof method to force timely delivery if the app is killed. This risk is acknowledged: we rely on the user to keep the app at least in background (with Always-allow location) for critical alerts.

Driver Compliance: We do not know how drivers will actually respond to rerouting. Our simulation can only assume compliance ratio $\rho$ (say 80%). Real-world adoption would require a field trial. We plan to measure compliance in a limited pilot by comparing GPS tracks, but in Phase 10 we note this as outside scope.

Multimodal Effects: Our scenario is vehicle-centric. Effects on pedestrians or public transit (though multi-modal was a goal of SUMO【27†L24-L32】) are not considered. This is noted for future work.

Environmental Factors: Weather (rainwater floods) was marked as extended scope in earlier phases. We do not simulate waterlogging in SUMO, so that remains untested.

Hardware Limitations: The Pi 5/Hailo combo seems adequate for current models (Section 7), but if we upgrade to higher-resolution (1080p→4K) or more cameras, performance could degrade. Thermal conditions in hot climates (India) may throttle the Pi. These can only be assessed in situ.

Scalability: Our prototype is single-block (plus virtual). Extending to a network with dozens of physical nodes would require managing more connections and a more powerful server or distributed servers. We identify that as future work.

Ground Truth Data: For phase 10 we rely on simulation ground truth. True on-road incident severity and exact capacities are unknown. Field data (e.g. from city CCTV or loop detectors) would be needed to refine models.

Potential Feature Enhancements:

Image recognition of emergency vehicles (for accident context).

Social compliance incentives (e.g. ADAS integration). These are beyond current scope.

18. References

SUMO Traffic Simulator documentation【27†L24-L32】【38†L51-L59】.

Travel time reliability and congestion metrics【7†L312-L320】【16†L4958-L4964】.

Firebase Cloud Messaging latency and delivery reports【12†L908-L916】.

Android geofencing guide (min radius 100 m)【30†L223-L226】.

iOS Core Location limitations (latency of geofence events)【36†L159-L163】.

Hailo-8L performance benchmarks (Pi 5 + Hailo)【42†L74-L81】【44†L223-L226】.

SUMO rerouting extension and travel time improvement results【45†L669-L677】.

Road Traffic simulation guidelines (VHT, VMT metrics)【16†L4958-L4964】.

EdgeTraffic Guard research papers and Phase answers (project knowledge base).

Sources are cited inline above. The EdgeTraffic Guard project’s own technical documentation (Phases 1–9 and Q&A) was also used extensively, but is not publicly accessible for citation.
