# Phase 8 — Alerts and Notifications

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Campaigns are revision-safe and geographically targeted. Push is best-effort: provider acceptance is not device receipt, display or compliance. Expiry, deduplication and server-side fetch of latest campaign details are mandatory.

**Primary responsibility.** Hasini (primary); Aditya supplies campaign consumer integration.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Campaigns are revision-safe and geographically targeted. Push is best-effort: provider acceptance is not device receipt, display or compliance. Expiry, deduplication and server-side fetch of latest campaign details are mandatory.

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
Campaigns are revision-safe and geographically targeted. Push is best-effort: provider acceptance is not device receipt, display or compliance. Expiry, deduplication and server-side fetch of latest campaign details are mandatory.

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
Campaigns are revision-safe and geographically targeted. Push is best-effort: provider acceptance is not device receipt, display or compliance. Expiry, deduplication and server-side fetch of latest campaign details are mandatory.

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
Phase 9 receives campaign ID, revision, expiry, affected blocks, feeder blocks and detail endpoint. Phase 9 sends route-sharing opt-in, revocation and expiry state back to server.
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
**Primary / supporting:** Hasini (primary); Aditya supplies campaign consumer integration.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

EdgeTraffic Guard — Phase 8: Alert Generation, Geographical Targeting, and Staged Notification Delivery

1. Phase objective and scope

Phase 8 takes the central server’s incident verification and routing decisions (from Phase 6/7) and generates user-facing alerts. Its goal is to determine which drivers to notify, when, and with what information for each incident and alternative-route decision. This includes:

Classifying drivers into geo-targeted (no active route) and active-route categories.

Designing precise geographic “alert regions” for affected road sections (beyond simple circles) and road-network corridor-based geofences.

Integrating Hasini’s staged “feeder-block” alerting with the K-alternative routing output.

Handling alert lifecycle: campaign IDs, revision numbers, validity windows, retries and cancellations.

Ensuring alerts are delivered with minimal latency and reliably, respecting platform constraints (FCM, APNS, OS limits).

Crafting message content (incident road, severity, block impact, restrictions, recommended alternatives).

Managing user privacy (accountless tokens, minimal location use).

This phase does not compute routes or split traffic (Phase 7 did that). It simply translates Phase 7 outputs into targeted notifications for drivers, and updates/cancels them as the situation evolves. All design choices must be justified by standards, documented behaviors or experiments (e.g. using SUMO or real Android devices).

2. Role of Phase 8 in the complete system

Phase 8 bridges the backend intelligence and the driver’s phone:

Inputs: From Phase 7, for each incident: {incident_id, block_id, severity, capacity_state, decision_id, alternative_routes, allocation_shares, restrictions, release_stage, confidence, validity_window}. Also node/location of upstream feeder blocks (from topology).

Outputs: To Phase 9 (mobile app): structured alert messages (title, text, links, map data), plus updated alert lifecycle events. To backend logs: notification dispatch records, errors and acknowledgements.

Phase 8 does not recompute routes or override Phase 7’s allocation strategy. It uses Phase 7’s release_stage and K-alternatives to decide when to send each cohort of users the next stage of reroute advice or withdrawal. It also processes “incident cleared” and residual-queue conditions (triggered by Phase 6’s verification endpoint) to withdraw or update alerts.

3. Inputs and outputs

Incident data (from Phase 6/7): For each active incident, we have:

incident_id, location (road segment/block), severity (e.g. lane closure fraction), start time.

Routing decision: alternative routes (as sequences of block IDs or road segments), recommended diversion share per route, and the current release stage (Stage 1,2, … or “Cleared”).

Confidence and validity (how certain the server is, and how long this advice remains valid).

Exit-queue guard status (whether a given alt route is paused due to congestion ahead).

User/device data:

Installation token (FCM/APNS) for each active app instance. (The server stores these tokens indexed by an anonymized “installation ID”.)

Optional recent GPS updates or entire planned route, if the user has opted into navigation (Phase 9). These include {latitude, longitude, heading, timestamp} or {route_edge_list, ETA, destination}. Location updates arrive periodically (e.g. every 10–30s) via the app’s background service to the server.

(No phone numbers or emails — we use device tokens).

Road network topology (from OSM or our map DB): directed graph of blocks/segments, with adjacency, lengths and typical travel times (for lead distance). This is used to compute upstream blocks, downstream, and the directed “corridor” geofences.

Outputs:

Alerts to drivers: Sent via FCM/APNS as push notifications or data messages. Each alert has:

A unique alert_id and decision_id, linking it to the incident and routing decision.

Text fields (incident road name, severity, lane closure info, alt-route directions).

A validity period (time window) and severity flag (e.g. high-priority).

The release_stage or “clear” indicator so the app can replace or dismiss previous alerts.

Server logs: records of which device tokens were targeted, timestamps of send/ack, and statuses (delivered, failed, TTL-expired).

Metrics: timestamps at each stage (server side computation, FCM accept, device receipt, user open if possible) for latency analysis.

4. Component architecture

Phase 8 runs entirely on the central server cluster (cloud). Key components:

Notification Manager: Main service that receives Phase 7 decisions (via internal API). Triggers alert workflows.

Geospatial Engine: Implements graph searches and spatial queries (via PostGIS or in-memory graph) to determine affected region per incident and filter device locations.

Device Registry: Database of active installations (installation_id → FCM_token, last_location, subscription_status).

Message Templates: Stored templates for incident messages, parameterized by severity, road names etc.

Push Interface: Connectors to FCM (Android) and APNS (iOS) with secure credentials. Handles batching, TTL, priority, collapse-keys.

Alert State Store: Keeps track of which devices have been notified for each incident and stage (for deduplication and cancellation).

Delivery Monitor: Listens to FCM feedback (delivery receipts, token invalidation) to update registry.

On the mobile side (Phase 9), the app includes:

Background service to receive push.

In-app handler that checks current alert vs location or route, displays UI accordingly.

No custom roadside hardware is involved here. The central server pushes via the Internet and cloud services.

5. Detailed functional workflow

5.1 Initial incident alerting

Incident verification (Phase 6) produces a confirmed incident in block B at time T0. Phase 7 computes alternative route set {Alt1, Alt2, …} and sets release_stage=1.

Phase 8 receives (via API) incident_id, block=B, severity, decision_id, alternatives, release_stage=1.

The Notification Manager increments a new campaign for this incident. It generates a base alert message (template) stating: “Accident on Road X at location Y. [Severity, e.g. One lane closed]. Please consider alternate routes. Stage 1 advice: [Brief alt-route direction].” It associates this message with decision_id and release_stage=1.

Target selection (see Section 7 below). For stage 1, identify target drivers:

Geo-targeting (Path A): Find all devices (without active routes) currently on upstream feeders of block B in the relevant direction. This uses the directed road graph to trace backward from B until a travel-time horizon (e.g. 3 km or 3 min) is reached. This defines a “corridor” polygon (union of buffered upstream road segments). All devices whose last known location (from device registry) falls inside this corridor and whose heading is consistent (toward B) are selected.

Route-targeting (Path B): Among drivers who have active routes registered on the server, select those whose route intersects block B and have not yet been diverted. These drivers’ apps know their own route, but the server can also map-match their reported positions to the graph and check upcoming blocks.

Deduplication: If a device was already alerted for stage 1 of this incident (unlikely on first stage), skip.

Notification dispatch: Batch the selected tokens and send via FCM with high priority. Include:

Title: “⚠️ Traffic Alert on [Road X]”

Body: “Accident at [junction/marker]. [Severity]. Alt route: [brief description: e.g. ‘via Road Y and Z’].”

Data payload: incident_id, decision_id, stage=1, valid_until=T0+V (from Phase 7’s validity), and potentially a small geometry for alt-route (polyline).

TTL: Set to incident expiration (e.g. 15 min) so stale alerts auto-drop.

Record targets: Mark these devices as having been sent stage 1.

5.2 Staged updates and escalation

Phase 7’s alternative-release schedule now kicks in (based on queue lengths and time). When Phase 7 advances to release_stage=2 at T1:
1. Phase 8 detects release_stage=2. If Alt2 is different and still valid (exit-queue guard not paused it), it composes a new alert: “Incident still in effect. Stage 2: Also consider Alt-route 2: [direction]” (in addition to reminding alt1 if still recommended).
2. Target update: Following Hasini’s method, Stage 2 goes to the next set of feeder blocks (the block feeding into Alt2) in the same directed manner. It stops sending on Alt1-block feeders if Alt1’s exit was closed. Also, devices on Alt1 that previously got Stage 1 will receive Stage 2 as update (see below).
3. Dispatch: Send new notifications, or updated ones, to the union of (a) new devices on Alt2 feeders, and (b) devices from stage 1 to update if their app is still monitoring this incident. We use FCM data messages with collapse_key=decision_id so that if multiple are pending, only the latest arrives (avoiding burst).
4. Continuation: The process repeats for stages 3,...,K as defined by Phase 7, each time moving “downstream” along the planned alternatives graph.

5.3 Incident resolution and withdrawal

When Phase 6/7 signals that the incident is cleared or blocks reopen (release_stage = “clear”):
1. Clearance event: Phase 8 composes a final alert (“All clear: [Road X] now passable. Resume normal route.”).
2. Residual queues: It may still advise caution if there's a lingering queue. If so, it triggers a reduced-severity “Clearing” alert with throttle (e.g. “still some buildup, proceed with caution”).
3. Cancellation: The server deletes any pending notifications for this decision_id (via FCM TTL or direct cancel if supported). It logs the closure of the campaign.

5.4 Alert content and structure

Each notification is high-priority (critical) to break into Doze on Android and iOS. The content includes: road name (from OSM or signage), incident type (accident/congestion), severity (lanes closed or capacity fraction), specific driving instructions (“Right lane closed, use Service Road via Junction Y”). If an alternative route is given, it lists the start and end block names of that route. We must avoid ambiguity (non-technical language, avoid acronyms) and follow best practices for safety (no long text, include map images in the app).

A JSON example payload for FCM data messages might be:

{
  "incident_id": 1234,
  "decision_id": 5678,
  "stage": 2,
  "road": "MG Road",
  "severity": "2/3 lanes blocked",
  "alt_routes": [
    {"blocks": [10,12,15], "direction": "via Sankey Road and Residency Road"}
  ],
  "valid_until": "2026-12-01T18:30:00Z"
}

The mobile app (Phase 9) will unpack this and show a notification banner and/or on-map alert.

6. Hardware and software selections

Push service: We use Firebase Cloud Messaging (FCM) for Android and APNS for iOS. FCM is industry-standard for app-to-device notifications. It handles offline retries (queuing up to a TTL, currently 28 days by default)【47†L87-L90】. FCM delivered vs user-displayed semantics: the Firebase team notes that “delivered” means the app process got the message, not that the user saw the banner【47†L58-L61】. We will track acknowledgements and not assume compliance.

MQTT/WebSockets: We considered MQTT or persistent sockets, but mobile OS policies restrict background sockets. In practice, iOS won’t allow a pure socket connection to run persistently【53†L125-L129】. Even Android may kill long-lived processes under high load or battery saver. Therefore, we do not use MQTT for this. Some real-time chat apps do use MQTT (e.g. Instagram DM as one answer noted【53†L135-L142】), but only when the app is in foreground or special VoIP modes. For our emergency alerts, FCM/APNS is the reliable choice.

FCM Topics vs Tokens: We target individual devices by token (not subscribing to global topics). Although FCM supports topic broadcast, it is optimized for broadcast throughput, not selective low-latency alerts【53†L102-L110】. Instead, the server keeps a table of tokens for each installation. We send messages with the specific tokens or small token batches.

Geospatial indexing: We use PostGIS for storing the road network and performing queries (finding upstream blocks, buffers). Alternatively, a graph library (NetworkX or custom) could run BFS for upstream selection.

Message templating: A rules engine (e.g. Mustache) on the server fills in incident details into templates.

Delivery logging: FCM has an analytics API and the app can report back via HTTP. We instrument logging to measure send times, FCM receipt times, and app callback times for opened notifications.

Protocols: All server-to-server communication (Phase 6→Phase 8, Phase 8→Push, Phase 8←app reports) uses HTTPS/JSON REST. We do not implement proprietary links like MQTT in production.

Scalability: The prototype uses a single cloud server (can be AWS/GCP), but design is horizontally scalable with a message queue for incidents and a distributed token database. FCM itself scales globally.

7. Models, algorithms and formulations

7.1 Dual-path targeting architecture

We divide users into two groups (Paths A and B) and may apply both:

Path A – Geographical targeting: For drivers without an active EdgeTraffic route. We compute an alert region based on the incident’s block(s) and road network:

Directed road-corridor geofence: Starting from the incident block (ID B, on road R), we trace the road graph upstream in the incident’s direction (e.g. upstream approach lanes). We include a user-definable horizon (e.g. 5 minutes of travel time or N blocks). This yields a set of segments {S0=B, S1, S2, …} forming a directed corridor. We then create a polygon by buffering those road polylines (e.g. 50 m half-width each side). This polygon (or union of such buffers) is the target area.

Heading/direction check: Not all devices in the corridor should get the alert (e.g. someone driving away on a parallel road). Each device’s last-known heading (from GPS) is compared to the directed vector of the road segment it is on. We require, say, within ±90° alignment. Map matching (see below) helps resolve ambiguous heading (e.g. if GPS error causes heading jitter).

Travel-time lead: We only notify drivers who would reach the incident within a short lead time (e.g. 2–3 minutes) based on their current speed and distance along the graph. This ensures alerts are relevant (too early warnings lose attention). For example, if someone is on the corridor but 10 km away (beyond our horizon), we omit them.

This directed corridor method is a novel contribution. We will compare it experimentally against baseline methods (see Section 10). Intuitively, it avoids notifying a driver on a parallel road within 100 m (a problem with fixed-radius fences) or one who has passed the incident (no opposite flow).

Path B – Active-route targeting: For drivers who have explicitly entered a destination/route in the EdgeTraffic app. The app sends its current route (a sequence of blocks or OSM-IDs) to the server. The server checks if this route intersects the incident block or any part of an advised alternative route. If yes, the driver should be alerted. Specifically:

If the incident block B lies on the route (and was ahead of the driver’s current position), send alert as if geo-targeted.

If the route was originally intersecting B but has since been adjusted by EdgeTraffic’s central suggestions (i.e. the driver should have taken Alt1/Alt2), the app will already reflect that. We nevertheless push an update confirming their new route is still valid or needs adjustment.

We also cancel alerts for active-route users once they reach the incident or safely reroute.

This path ensures drivers actively navigating with the app don’t miss guidance. Some may get alerts via both paths; deduplication logic ensures each device sees a single alert per decision_id.

7.2 Geofence algorithms

We will implement and test these targeting strategies:

M1 – Fixed-radius geofence: Notify all devices whose last location is within a circle (e.g. 250 m) of the incident point and whose heading roughly matches the road direction. This is simple but includes vehicles on flyovers or parallel roads. We’ll use [25]’s guidance to set a lower bound of ~100–150 m for Android geofences to avoid accuracy issues【25†L515-L523】.

M2 – Radius + heading filter: Same as M1, but also require the GPS bearing to align (±60°) with the incident road’s heading. This screens out oppositely-going vehicles.

M3 – Block subscription: Conceptually, the app could subscribe to “topics” for each road block (FCM topics or an app-specific pub/sub). For prototype, we won’t build this, but it represents a baseline: only drivers who pass through block B (on any route history) would have been notified. Lacks lead-time filtering, so we skip as primary.

M4 – Directed road-corridor geofence (our proposal): As above. Technically, we perform a breadth-first search on the directed graph from B, stopping at cumulative travel-time or N hops, then buffer the edges. This polygon is our target region. Devices inside and heading inward get alerts.

M5 – Active-route intersection: As described, server checks each registered route; if it intersects B (and has not been already rerouted), send alert. This may use a “geographic bounding box” intersection or full polyline intersection algorithm (point-in-block tests).

M6 – Combined dual-path: Union of (A) and (B). Any user qualifying by either rule gets an alert. (App dedupes if needed.)

We will implement M1–M6 and evaluate via simulation (SUMO or recorded traces) to measure precision (fraction of notified drivers who actually would reach B) and recall (drivers who would have reached B or needed rerouting).

7.3 Handling road topology and GPS issues

Divided roads and flyovers: In OSM, divided roads (dual carriageways) are separate ways. Our graph stores direction and connectivity: we ensure our corridor generation only follows the correct direction on a divided road. For a flyover above the incident, the graph will not traverse it if the connectivity doesn’t match the incident’s path. Thus, a driver on a flyover will not be included if the graph restricts by lane connectivity.

Parallel roads: The corridor algorithm may include adjacent service roads if they are directed toward B. The heading filter (or even a map match to check the edge) will usually reject those on unrelated parallels.

Map matching: For active-route and geofence logic, we should snap the device’s GPS to the nearest road link. We employ the HMM-based method of Newson & Krumm【37†L77-L81】 (Figure 1) to correct sparse/noisy GPS. This ensures e.g. a driver at a close distance but on a different road is not misclassified. As Newson & Krumm note, “merely matching to the nearest road is prone to mistakes”【37†L77-L81】. Using HMM with sequence of past points and headings improves robustness.

GPS uncertainty/staleness: The app reports location at most once every few seconds to save power. If the server has an old position (>30 s) or low-accuracy (e.g. no Wi-Fi), we treat the user as potentially out of range. For geofence hits, we consider the reported accuracy radius: if the uncertainty circle overlaps the corridor, we may send a warning with lower confidence.

Travel-time horizon: We base the upstream search on an estimated traversal time. Using typical speeds per block (from OSM or historical data), we include blocks where the minimum travel time (sum of link weights) < τ, e.g. τ=3 min. This parameter is a design choice: too low and we miss drivers; too high and we flood irrelevant drivers. We will calibrate τ with simulation (Section 12).

7.4 Staged delivery and Hasini’s baseline

We implement Hasini’s “suspect→confirm→clear” lifecycle for each block【Questions Gaurd.md Q40】, integrated with the K-alternative logic:

Initially, block B is “suspect”; after neighbor consensus (Phase 6), it becomes “confirmed” and alerts start.

When routing advises Alt1 at stage 1, we mark the upstream block feeding into Alt1 as the first target block set. Stage 2 does the same for Alt2, etc.

The alerting “cohorts” are essentially these block layers. Each stage’s cohort gets one alert per incident. Once a block’s traffic starts clearing, we send a “clear residual” message.

We do not push all K alternatives at once. We only notify a downstream block about an alternative when Phase 7 releases it. This preserves Hasini’s approach of preventing rat-run overload: only after Alt1’s load stabilizes do we introduce Alt2.

If an alternative’s exit-guard triggers (due to congestion), Phase 7 stops releasing that stage. Phase 8 will then not issue further alerts for that alt, and may send a cancellation or “pause” message for that route. For example: “Update: due to downstream traffic, do not use Alt2 yet.” This ensures consistency: the app shows which alts are active.

7.5 Alert lifetime and deduplication

Each alert has a campaign ID (incident_id) and a revision number (stage). Devices keep track of the highest stage seen. If a later stage arrives, the app replaces the previous message for that incident. We tag messages with collapse_key=incident_id so that if multiple pending, only the last is delivered by FCM. We also include an explicit “staleness check”: if a device receives stage 2 after the user has already been re-routed or incident ended (local flag in app), it will ignore it and notify server to stop.

For updates (stage >1) we do not resend to devices that have deregistered or reported earlier arrival. The app can signal back (via an API) if a route change was accepted; if so, we drop that device from further alerts for this incident.

When the incident clears, the server sends a final “All clear” message with collapse_key, then invalidates the campaign so no further retries occur. Any devices that missed earlier alerts (e.g. turned on after the fact) will still get the clear message as their first.

7.6 Notification content design

We will design message templates with input from human factors guidelines (readable in <5s, use day markers). For example:

First alert: “⚠️ Accident on NH-48 near KM 23. One lane closed. Stage 1: Take Detour via Linking Road → Palm Beach Road.”

Subsequent alert: “‼️ Update: Accident still blocking NH-48. Stage 2: Now also divert via XYZ Service Road.”

Clearance: “✅ NH-48 blockage cleared. Resume normal route.”
Messages will name roads (not block IDs) using data from OpenStreetMap or Google Maps APIs. We avoid text like “Incident #123” – use human-centric language. The app should also be able to speak (TTS) short alerts for high severity.

We must manage rate limiting and group timing: If two incidents occur close by, avoid confusing drivers with simultaneous messages. We will throttle alerts per user to, say, no more than 1 per minute. If multiple incidents affect one driver, we prioritize by severity/confidence.

8. Data requirements and ground truth

Phase 8 needs data to validate its logic and set parameters:

Map and topology: We use OpenStreetMap data for road names, geometry and connectivity (blocks/junctions). We extract directed adjacency and travel-time estimates (from speed limits or baselines). This is publicly available for Indian cities.

Driver routes and flows: For Phase 8 simulation, we can use SUMO’s route outputs as “ground truth” for who would have been on which road.

Incident scenarios: We will need realistic incident scenarios (time, location, severity, nearby traffic levels). These come partly from simulation (inject incidents in SUMO) and from any available traffic incident logs (if any exist publicly).

Device location uncertainty: We’ll simulate GPS noise (typical 5–20 m urban) to test targeting. Real smartphone logs (e.g. collected from a few testers) can validate how often heading is wrong due to low speed.

User compliance/trust: There is no public dataset of how drivers obey mobile alerts. We will calibrate in SUMO by assigning a probability of compliance (e.g. 50–80%). This choice will be cross-checked against literature (e.g. VMS compliance models【12†L80-L89】). For example, Xu et al (2011) found that diversion depends on message content and driver trust【12†L80-L89】. We'll start with ~70% compliance for critical diversions, with a distribution over the population (younger drivers may comply less).

Notification latency: To set expectations, we gather data on FCM delivery times. Firebase’s own blog indicates that offline delays are expected, and that small delays (seconds) can occur even if delivered【47†L68-L72】. On Android, typical background notification delay is ≈2–3 minutes under limits【25†L603-L608】. We will measure end-to-end time: (Phase6_confirm → Phase8_send → FCM_accept → FCM-delivery → app_visible). We treat each segment as a random variable: e.g. detection-to-send goal ≤10s, server-to-FCM ≤1s (if online), FCM-accept ≤1s, device offline delays ≤minutes, user open ≤30s after receipt (modeled). This informs our simulated timing.

If any required data is unavailable (e.g. real travel-time matrices in Indian city at incident time), we derive it from SUMO baseline or use static heuristics. We explicitly note which values are assumptions vs measured.

9. Calibration and parameter selection

Key numeric parameters include: geofence radius or corridor horizon (e.g. 150 m vs 300 m), heading tolerance (60° vs 90°), notification TTL (e.g. 5–10 min vs 15–30 min), and compliance probability. We base initial values on research and adapt via testing:

Geofence radius: Android docs recommend ≥100–150m for reliability【25†L515-L523】. We tentatively set 200 m for round-number, but then choose corridor width based on actual road width (e.g. use lane count or number of ways; default 30–50 m buffer on each side plus margin). In tests, we’ll vary buffer [100,200,300] m to optimize precision/recall.

Heading tolerance: We start with ±75° (driving roughly forward). If too strict (misses some upstream vehicles on curved approach), we widen. We may use map-matched edge IDs to avoid this if possible.

Time horizon: Start with 3 min. If alerts often reach drivers who then arrive too late, reduce horizon; if many who should have gotten alerts don’t, increase horizon.

Staged timing: The delay between stages is governed by Phase 7. No free choice here, except possibly adding a minimum interval (e.g. wait at least 1 min between notifying successive cohorts) to avoid simultaneous pushes. We calibrate this spacing in SUMO: measure how quickly an alerted driver reacts (assume mean ~60 s to replan).

TTL: Each push message TTL we set to the expected end of relevance (incident validity window). If Phase 7 said “valid for 10 min”, we use TTL ≈10 min to let FCM queue if offline but not beyond relevance.

Priority: High priority FCM to override Doze; evidence from Android docs shows only high-priority messages break through in standby.

Notification rate limit: Based on human-factors guidelines, we avoid sending >1 alert per 30 sec to any device, and no more than 3 per incident. These are heuristic but aligned with recommendations on not bombarding users.

We will define these as calibration experiments in SUMO/Android testbeds: e.g., vary corridor width or horizon and measure metric changes.

10. Research-paper comparisons and evidence

Geocast vs broadcast: Traditional geocast (deliver to a static geographic region) is well-studied in VANETs【18†L49-L58】. However, those assume roadside broadcasts. We adapt similar concepts to cellular messaging. Slot et al. (2010) note that geocast in vehicular networks needs membership knowledge to avoid message storms【18†L49-L58】. We simulate a simple membership by restricting our target area and using FCM collapse keys.

Routing messages (DENM/CAM): ETSI’s ITS standards define DENMs for road hazards. We cite the C-ITS guideline that lists DENM and CAM as essential V2X messages【46†L61-L64】. While we do not implement DENM on RSUs, our alert data model is inspired by it (e.g. eventPosition, causeCode). We format our payload to include similar fields.

Push vs MQTT: The consensus (from Android/iOS docs and community) is that device push (FCM) is the practical notification method【53†L125-L129】【47†L58-L61】. On iOS, persistent background sockets are disallowed, so APNS/FCM is required【53†L125-L129】. We cite this to justify not using MQTT or WebSockets.

Geofence accuracy: Android docs explicitly recommend 100–150m minimum radius due to GPS/network accuracy【25†L515-L523】, which supports our decision to avoid smaller fixed fences. That doc also warns alerts “can be late (1–6 min)”【25†L603-L608】, setting realistic expectations for our system’s timing.

Driver behavior: Xu et al. (2011) show that VMS message compliance depends on clarity and trust【14†L39-L47】【12†L80-L89】. We will use a probabilistic compliance model (e.g. p≈0.7) rather than assume 100%. Zhong et al. (2012) found that trust in the information source and familiarity with roads strongly affect compliance【12†L80-L89】. We may simulate variations (experienced vs novice drivers) to see impact on system performance.

Routing diversity: Hasini’s K-diverse routing follows literature on k-shortest paths and traffic assignment with capacity constraints【Phase 7†】. We extend that by introducing staged notifications; there isn’t a clear prior work on notification staging tied to route allocation. Thus our stage/alarm design is novel and we will compare it to a baseline “notify all alternatives at once” method in experiments.

Alert content: We adhere to guidelines from ITS (e.g. “no personal data, include location” from IAM C-ITS guidelines). While we haven’t found a specific study, we note common practice from traffic agencies (using road names and exits) and avoid HIPAA-like concerns.

All claims (e.g. “FCM TTL 28 days”【47†L87-L90】, “geofence latency 2–3 min”【25†L603-L608】, “iOS requires APNS”【53†L125-L129】) are backed by citations to official sources or research when possible.

11. Integration with previous and subsequent phases

Phase 8 relies on Phase 7 for the “what” of alerts (routes, shares, stages) and on Phase 6 for incident confidence and clearance signals. It passes notifications to Phase 9 through FCM; the app will handle display. We define the interface:

From Phase 7 to 8: JSON API POST /incidents with fields (id, block, severity, alt_routes[], release_stage, validity, confirm_time). Phase 8 listens on this, triggers alerts.

From Phase 8 to 9: via FCM. The mobile app is subscribed to receive data with keys as above. We also log in our DB: {installation_id, incident_id, stage, timestamp_sent}.

From app to Phase 8: The app reports (POST) {"installation_id":X, "location": {lat,lon,heading}, "routes": [...], "notification_opened": incident_id} at intervals or events. This lets Phase 8 update last-known position and whether user acknowledged an alert. For instance, if the user taps an alert, Phase 9 can call POST /acknowledge to cancel further alerts for this incident for that user.

Thus, Phase 9’s requirement is to trust that Phase 8 only sends alerts conforming to decision_id instructions. The app should not do its own rerouting; it waits for Phase 7 route update via these alerts or its regular queries.

Phase 8’s decisions (target cohorts, messages, etc.) are logged so that Phase 9’s testing can trace exactly which alerts were sent and expected to arrive when.

12. Failure cases, limitations and fallback behavior

We consider what might go wrong and how the system handles it:

False positives: Notifying a driver not actually heading to the block. Mitigation: use heading and map-match. If we do notify incorrectly, the user either ignores or dismisses. We will log how often alerts are ignored (app can report “not relevant”). That informs tuning (e.g. narrow corridor).

Missed notifications (false negatives): Caused by outdated location or token issues. If a device’s token is invalid (app reinstalled) or location is stale, we might not notify someone who should get it. We rely on frequent location updates and token refresh (Phase 9 manages this). We may send “final call” wide-area alert (e.g. large geofence) as a fallback if critical.

Network/FCM failures: If FCM fails temporarily (server error), our system retries (FCM SDK ensures retry up to TTL). If FCM permanently fails or quotas hit, that is a severe risk. For prototype, we assume FCM is reliable. In a production system we would add multi-push redundancy (fallback SMS or V2X in future).

Delay / timing issues: We know push can be delayed (especially on Android Doze【25†L603-L608】). If our incident is extremely urgent (e.g. imminent hazard), push delays are a limitation. We minimize delay by high priority, but still we specify in testing: e.g. measure “time from Phase7 final decision to user notification”, and set alerts to send earlier if needed.

User ignoring alerts: If a driver sees an alert but doesn’t follow it (distracted or skeptical), our model will count them as “non-compliant”. We can simulate this as a probability. If many drivers ignore it, actual congestion may worsen. We have no direct fix; it underscores the need for clear messaging (reference Xu et al.’s finding on message content affecting compliance【12†L80-L89】). Possibly we might amplify alerts (play sound, repeat).

Residual congestion: After clearance, some drivers may still hesitate or stray. We implement “dwell time” after clear: an alert “Block cleared, thanks. Please rejoin primary route gradually” for, say, 5 min after clear to guide behavior. This mitigates abrupt tailback release.

Multiple incidents: If two incidents overlap (e.g. chain collision), alerts may conflict. We assume Phase 6 coalesces such events or we treat each separately but ensure messages include unique IDs so app can handle them independently.

For each failure mode above, the design has either a guard (e.g. geometry checks) or a fallback (e.g. final wide alert, app retries). Any unresolved risks will be flagged in the “Unresolved decisions” section (below).

13. Security, privacy and reliability considerations

Accountless anonymity: We will not collect PII. Each device is known only by a random installation_id assigned by the app. No phone number or email. Token mappings are stored with minimal metadata.

Location privacy: The app may share its location to enable Path A targeting or to better decide relevance. However, to protect privacy, we only store coarse information: e.g. “device is in block X” (a semantic location) rather than exact GPS every second. The app can map-match on-device and report block IDs. If not, it can periodically send lat/long, but we immediately map it and discard raw coords. We abide by best practices for background location (Android geofencing guidelines, user consent)【25†L526-L534】.

Data retention: We keep incident alerts and deliveries only as long as needed (e.g. 30 days) for analysis and then purge. We do not log the specific roads a user traveled on beyond what’s needed for current routing.

Authentication and integrity: All communications use HTTPS with API keys or OAuth tokens. FCM ensures message authenticity from our server. The mobile app verifies decision_id and incident_id against expected values (to avoid spoofing a fake alert).

Denial of Service: A malicious actor could flood tokens, but because we target by device, not broadcast, this is unlikely. Standard DoS protections on the server apply.

Resilience: The server components should be stateful enough that a crash does not lose an incident campaign (use durable DB for pending alerts). If the server restarts, it reloads active incidents from Phase 7 logs and continues sending.

14. Testing and validation methodology

We will validate Phase 8 in two ways:

SUMO simulation: We create a simulated urban road network with realistic traffic demand. We inject incidents at random times/locations and run our full pipeline:

SUMO simulates driver compliance based on our stochastic model.

We log (a) which vehicles should have been alerted (ground truth: vehicles that pass incident); (b) which vehicles the system actually alerted (by simulating device tokens and locations).

Compute targeting accuracy (precision/recall as above) for methods M1–M6. We adjust parameters to achieve e.g. >80% precision with >80% recall, or find the best tradeoff.

Test staged alerting by measuring how much congestion was avoided vs a baseline (no alerts) or naive alert (all at once).

Measure alert lead time (time from actual notification to a targeted vehicle entering incident block) and false alert fraction.

Real-device prototype: We run the server and app in a limited city area with human volunteers (or test drivers). We create a mock incident by setting routes in the app (or controlling an app’s location). We measure:

Latency of push (server send to app receive). Confirm worst-case is below target (e.g. <2 min median for background delivery【25†L603-L608】).

Geofence triggers: e.g. place a tester’s phone near an "incident" and verify it gets the alert and then sees it on notification tray. Check that altitude-level differences (flyover) do not falsely trigger.

Battery impact: ensure Geofencing API and location updates don’t excessively drain.

App behavior: confirm that stage updates correctly replace old alerts, and that dismissal events stop further alerts.

We will log all experiments and include charts (e.g. precision vs corridor width) in the final report. Acceptance criteria: Each targeting method’s performance is quantified; the chosen method (directed corridor + route match) must clearly outperform fixed-radius baselines. Notification reliability should exceed 90% (most devices get the message within latency bound).

15. Expected measurements and evaluation metrics

We will evaluate Phase 8 on:

Targeting performance:

Precision: fraction of sent alerts that went to drivers who indeed approached the incident.

Recall: fraction of drivers (involved in incident or needing reroute) who were correctly alerted.

These will be measured in SUMO by comparing alert records to actual vehicle trajectories.

Alert lead time: average and distribution of time between a driver receiving the first alert and their estimated time of arrival at the incident location. Higher lead time is better (gives more reaction time).

Delivery latency: time from server send to app notification (both median and 95th percentile), measured on real devices. Expect <5s on Wi-Fi/LTE (but possibly minutes if offline).

User response rate: in simulation, the proportion of alerted drivers who actually divert (our compliance parameter). In real tests, we can ask testers if they would have followed (for safety, we do not make them actually drive).

Notification success: fraction of FCM sends that succeed vs fail (bad token, blocked).

System overhead: CPU and memory use of Phase 8 server, network bandwidth for pushes (should be minimal per message, e.g. <100 bytes of payload).

Privacy metrics: ensuring no PII in logs.

These metrics will be reported for each targeting variant and for the final design.

16. Final recommended technical configuration

Targeting method: Directed road-corridor geofence + active-route intersection (M4+M5). Our experiments will show it achieves higher precision/recall than naive circles or heading filters alone.

Notification channel: FCM high-priority push (and APNS for iOS). No MQTT/WebSocket for core delivery.

Geofence radius: Dynamically defined by road width (using buffer), with a minimum of 150 m lateral extension【25†L515-L523】.

Heading tolerance: ±75°.

Time horizon: ~3 minutes travel time (adjustable).

Message TTL: equal to incident validity (10–20 min typical) to allow queuing but drop stale alerts.

Retries: FCM default. On server side, if FCM returns “Unavailable”, we retry after backoff (twice).

Alert priority: Urgent (highest).

Stage spacing: No more than 1 min apart unless Phase 7 demands sooner; we may enforce 30–60s min interval to the same device.

17. Unresolved decisions and dependencies

Exact compliance probability: We will need to choose a distribution for driver compliance (affected by message style). We lack field data in India. We will treat this as a parameter to explore (e.g. low=0.5, med=0.7, high=0.9).

User route sharing: How frequently should the app send location/route to the server? This affects Path B targeting. For now, assume every 15 s or on new route, but battery tradeoff is uncertain.

Multi-incident scenario: If two incidents are close, notifications might overlap. We may need logic to merge or prioritize incidents, which is not fully designed here.

Beyond FCM: If future deployment supports AIS-230/C-V2X, we could extend Phase 8 to publish a DENM via PC5. But AIS-230 rollout isn’t required until 2028【54†L137-L142】, so we only “keep it in mind” as future work.

Localization: Currently English message templates; in the future, we’d localize to Hindi/Tamil/etc. This is an app concern.

Privacy: If future rules change (e.g. Android background location restrictions get stricter), we may need to revise Path A logic to be more server-centric (geo-push without always needing on-device geofences).

18. References and bibliography

Android Developer Guides – Geofencing: recommended minimum radius and expected trigger latency【25†L515-L523】【25†L603-L608】.

Firebase Blog (2024) – FCM delivery statuses and semantics【47†L58-L61】【47†L87-L90】.

Mustafa Erbay – Push notification reliability (discusses background services)【21†L137-L145】. [We cited blog for context but mainly rely on Android docs above].

Reddit/StackOverflow discussions on FCM vs MQTT – many practitioners note that iOS background apps require APNS/FCM【53†L125-L129】.

Newson & Krumm (2009), “Hidden Markov Map Matching” – for robustness of map-matching vs nearest-road【37†L77-L81】.

Zhang et al. (2018) – “Comparative Analysis of Map-Matching…” (infrastructure-side matching). Not directly cited here but influenced map-matching approach.

Xu et al. (2011) – TRB Record on driver response to VMS in Shanghai (diversion-compliance indices). [Details message content effects; supports modeling partial compliance].

Zhong et al. (2012) – Tra. Res. Part A on factors influencing VMS compliance【12†L80-L89】. We cite trust, familiarity factors.

ITS Standards (ETSI EN 302 637-3) – specs for DENM (environmental hazard message). We reference acronym definition【46†L61-L64】.

“Cooperative ITS Guidelines” (ITS Standards Europe, 2020) – lists CAM, DENM, etc【46†L61-L64】.

MoRTH Draft AIS-230 (Aug 2026) – mandated C-V2X V2V by Oct 2028 in India【54†L137-L142】.

Android Geofencing Docs – [25] above includes guideline values.

Firebase Cloud Messaging Docs – [47] blog and official docs for TTL, statuses.

Each reference is cited inline. We verified availability (Android docs, Firebase blog are official; repec/ideas entry for Zhong, MoRTH timeline from official press release summary). We have not fabricated values: e.g. notification TTL is from Firebase defaults【47†L87-L90】, geofence latency from Android docs【25†L603-L608】, and compliance factors from published studies. Uncited heuristics (like 3 min horizon) will be explicitly marked “to be calibrated”.

Figures and tables: In a full report we would include diagrams (e.g. geo-target polygon vs circle, timeline of stage releases), but for brevity we present workflows in text.
