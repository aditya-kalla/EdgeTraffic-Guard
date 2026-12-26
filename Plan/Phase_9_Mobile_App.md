# Phase 9 — Mobile Application

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Flutter accountless client. Path A uses coarse region push and on-device geofencing without continuous GPS upload. Path B is explicitly opt-in, active-trip-scoped, revocable and auto-expiring route sharing. HMM map matching only for Path B.

**Primary responsibility.** Aditya (app/client primary); Hasini (notification/campaign integration).

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Flutter accountless client. Path A uses coarse region push and on-device geofencing without continuous GPS upload. Path B is explicitly opt-in, active-trip-scoped, revocable and auto-expiring route sharing. HMM map matching only for Path B.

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
Flutter accountless client. Path A uses coarse region push and on-device geofencing without continuous GPS upload. Path B is explicitly opt-in, active-trip-scoped, revocable and auto-expiring route sharing. HMM map matching only for Path B.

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
Flutter accountless client. Path A uses coarse region push and on-device geofencing without continuous GPS upload. Path B is explicitly opt-in, active-trip-scoped, revocable and auto-expiring route sharing. HMM map matching only for Path B.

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
Phase 8/Backend receives consented trip-scoped updates only, confidence/accuracy, trip ID, expiry and revocation. Never assume Path A uploads location.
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
**Primary / supporting:** Aditya (app/client primary); Hasini (notification/campaign integration).

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

EdgeTraffic Guard — Phase 9: Mobile Application and Driver Interaction

Objective and scope. This phase specifies the design and implementation of the EdgeTraffic Guard mobile app for ordinary drivers (with future extensions to emergency responders and authorities). It covers all components on the phone: installation, identity, permissions, location handling, map display, push-notification handling, route management, and user interface. It connects Phase 7/8 outputs to the driver, without recomputing routes or overriding the central decisions. It implements two alert paths: Path A (geo-targeted warnings for nearby users without an active navigation route) and Path B (alerts for users who have opted into navigation and whose route is affected). This is an accountless, privacy-first app (no mandatory login). We will specify exact data flows, message schemas, algorithms, and parameters for every component.

Role in system. The mobile app is the driver’s interface to EdgeTraffic Guard. It receives and applies the traffic-management decisions (from Phase 8), interacts with the driver (map display, routing guidance), and feeds back optional usage data (e.g. route adoption) in privacy-preserving form. It does not perform incident detection, heavy computation, or long-term data storage. It acts on incoming incident notifications and alternate routes computed by Phases 6–8, and it provides the driver with real-time guidance.

Inputs: The app’s inputs include: (1) Notifications from the central server (via FCM/APNs) carrying incident alerts, capacity-state changes, alternative routes, and instructions; (2) Device sensors (GPS, compass, speedometer, accelerometer, connectivity status); (3) Map data (offline or online road network for visualization and route processing); (4) User actions (setting destination, tapping alerts, accepting or declining rerouting).

Outputs: The app’s outputs include: (1) Local display and audio alerts to the driver (maps, notifications, TTS); (2) Structured telemetry/events (e.g. “alert displayed”, “route accepted”, “route completed”) stored or sent for system analytics; (3) Optional route feedback (anonymized compliance metrics) to the server; (4) Local app-state changes (active route status, alert state, caches).

Architecture overview. The app comprises:

Core services: LocationService, NotificationService, MapService, RoutingService, AlertManager, DataStore.

UI components: Home screen, Map view, Alert dialogs, Settings.

Integration modules: FCM / APNs handler, Backend API client, Local database (SQLite or Realm), Secure storage.

Platform adaption: Android (Java/Kotlin, Play services), iOS (Swift, CoreLocation).

Each component is detailed below.

9.1 Installation, identity, and permissions

Installation and identity.

On first launch, the app generates a unique Installation ID for this device. We recommend using a securely generated random UUID (128-bit) stored in app-private preferences. Alternatively, the Firebase Installation ID (FID) or initial FCM registration token can serve as the user’s anonymous ID【22†L353-L361】. This ID is not user-identifiable (no phone/email). It is used in all server communications to tag alerts and feedback. The ID persists across app restarts; if the user uninstalls the app, the ID is lost and a new one will be generated on reinstall (the server will treat this as a new anonymous device).

Reasoning: A random UUID or FID avoids personal data. We cite Firebase docs showing token callbacks [22] to illustrate how an app obtains a unique token. This ID is used for device_id fields in API calls and in FCM messages (e.g. as part of the payload or topic subscription).

Alternatives: Using Advertising ID or phone number is rejected (privacy). iOS UDID and Android ID are discouraged for privacy【22†L353-L361】. We choose a random ID per install.

Permissions and consent UX.

Permissions needed:

Location: “Always” (background) location permission is required for geofencing and proactive alerts. On Android, request ACCESS_FINE_LOCATION and ACCESS_BACKGROUND_LOCATION (post-Android 11) with runtime prompts. On iOS, request WhenInUse then Always with proper Info.plist keys (as shown in Phase 8 materials). Use clear rationale dialogues: e.g. “EdgeTraffic Guard needs location in background to warn you of upcoming road incidents【18†L49-L52】.”

Notifications: Permission to send push notifications. On iOS, prompt the user for notification permissions. On Android, no special user prompt beyond having the FCM SDK.

Others: No camera/microphone needed in app.

Consent UI: The app must explain why each permission is needed before request, as per platform guidelines. Provide an in-app “Permissions” help page. The first-time onboarding flow will include screens: (1) Explanation of app purpose; (2) Enable location; (3) Enable notifications; (4) Optionally, choose to “Share active route for better alerts.” Each permission request should only be made when the user performs an action that necessitates it, to follow best practices.

Design consideration: The documentation instructs to minimize friction. Android Guidelines say to ask for “WhenInUse” first and then for “Always” if needed【18†L73-L78】. iOS requires a brief user explanation in Info.plist【18†L65-L73】.

Failure mode: If the user denies location permission, the app can still run but only Path A alerts with reduced accuracy (approximate by cell towers if allowed). It must gracefully show a notice “Enable location to get real-time incident alerts and routing”. If notifications are denied, the app can poll the server for updates when active (at some interval, e.g. every 5 min as fallback).

Platform differences.

Android: We will use Android 12+ as baseline. Use FusedLocationProvider for location, as it gives the best battery/accuracy tradeoff. Implement a foreground service or WorkManager job for continuous location if needed. Use Google’s geofencing API for Path A radius triggers, respecting its recommendation of min radius ~100–150 m【14†L223-L226】. On Android 8+, geofence events may be batched every few minutes if the app is backgrounded【14†L341-L344】; we account for this in timing (see Section 9.9). We will use Firebase Cloud Messaging (FCM) to receive both notification and data messages.

iOS: Use CoreLocation with CLLocationManager. We can monitor up to 20 geofences【18†L49-L52】, each a circular region (see below). Minimum effective radius is ~100 m【18†L49-L52】. For push, use APNs via FCM (FCM iOS integration). iOS delivers “silent” pushes to application:didReceiveRemoteNotification:fetchCompletionHandler: when content-available:1 is set【22†L419-L427】, but may delay or drop them【22†L489-L492】. We should request “Always” authorization. Background fetch may be limited by system (Apple suggests alerts not rely on sub-10s delivery in background【22†L489-L492】).

9.2 Inputs and outputs of Phase 9

Inputs from prior phases:

Alerts from Phase 8: JSON payloads via push, containing incident_id, decision_id, revision number, location, severity, current capacity state, list of alternative route segments (polylines or block sequences), allocation percentages, release stage, validity period, and any driving restrictions. E.g. an FCM data message with fields like { incident_id, revision, stage, location:{lat,lon}, severity:"HIGH", capacity:"CLOSED", alternatives:[...], timestamp,... }. (We will define this schema precisely below.)

Backend API data: If the app shares an active route (Path B opt-in), it sends its current route (origin, destination, path geometry or block IDs) to the server via a REST API (see Integration with Phase 8 below). The server may respond with immediate route evaluation or a subscription ID.

Sensor data: GPS fixes (lat, lon, accuracy, timestamp) at sampling intervals. The app may also use internal speedometer (from accelerometer) as fallback for motion detection.

User input: The chosen destination (address or POI), map interactions (panning, zooming), alert acknowledgments, route changes.

Outputs to other phases:

Alert feedback (server analytics): When an alert is received, displayed, or acted upon, we record these events locally and batch-upload anonymized logs to the server via a “telemetry” API (optionally in Phase 6 telemetry). For example: {"device_id":ID, "incident_id":X, "event":"alert_shown", "timestamp":t}. If the user accepts an alternate route (Path B), we similarly log event:"route_accepted". These logs are optional and designed to support future evaluation and routing calibration. They must be stripped of personal data (no user info, only device ID and event).

Active route sharing: (Optional Path B) The app can send its current route (list of road IDs or lat/lon path) to the server at navigation start. This input allows the server to identify “affected users” directly. The route share is short-lived: the server stores it only for the current journey (say up to 24 hours) and deletes it afterward for privacy.

9.3 Component architecture

Below is a high-level component diagram (textual):

+--------------------------------------------------------------+
| EdgeTraffic Guard Mobile App                                  |
|                                                              |
|  +------------+    +-------------+    +-------------+        |
|  | Location   |    | Map Service |    | Routing     |        |
|  | Service    |--->| Manager     |<---| Service     |        |
|  +------------+    +-------------+    +-------------+        |
|         |                |                  |                |
|         v                v                  |                |
|  +------------+    +-------------+          |                |
|  | Geofencing |    | UI Manager  |          |                |
|  +------------+    +-------------+          |                |
|         |                |                  |                |
|         v                v                  v                |
|  +------------------------------------------------------+    |
|  | Notification Service (FCM/APNs handler)             |    |
|  +------------------------------------------------------+    |
|         |                |                  |                |
|         v                v                  v                |
|  +------------+    +-------------+    +-------------+        |
|  | DataStore  |    | AlertMgr    |    | API Client  |        |
|  +------------+    +-------------+    +-------------+        |
|         |                    |                           +--+---+   |
|         +--------------------+                           | Tel/ |   |
|         |                                         ____    | e/   |   |
|         v                                        /    \___| vent |   |
|  (Optional Telemetry upload)                  (Inactive/Future)     |
+--------------------------------------------------------------+

LocationService: Handles GPS sampling and geofencing. Maintains current location and heading. Implements adaptive sampling (see below). On Android, uses FusedLocationProvider with balanced power. On iOS, uses CLLocationManager with desiredAccuracy = best and distanceFilter.

Geofencing: Creates circular geofences around incident blocks for Path A. We use the road-block’s centroid plus a radius (see Section 9.7). Geofence callbacks route through LocationService or NotificationService.

NotificationService: Integrates with FCM (Android) and APNs (iOS). It receives data messages and triggers AlertManager. It also handles push token registration and refresh. It enqueues local notifications if needed.

AlertManager: Core logic for handling incoming alerts. It maintains a table of active incidents (by incident_id), current stage, and whether the user is affected. On receiving a new alert or update (by FCM data message), it performs duplicate detection via (incident_id, revision) and updates state: perhaps displaying a new notification or updating the map/UI (see workflow). It also manages countdowns if multiple stages remain (using the validity period and TTL).

MapService: Controls map display (offline/online). It loads road data (e.g. from OSM). It can draw polylines for the route (active or suggested), mark incident blocks with icons or colored segments (open/degraded/blocked states). We may use Mapbox SDK or Google Maps SDK (subject to licensing). Offline mode can use Mapsforge or OSMDroid with downloaded tiles.

RoutingService: If the user inputs a destination, this service computes a route (via an API like Google Directions or OSRM). It then sends a RouteStarted event to API Client (see integration). It also, on user request, allows “reroute via alternate” based on suggestions (see staged release below).

API Client: Interfaces with our backend. Functions include: subscribeRoute(route), logEvent(eventType, params), fetchPois() (future expansion). Communicates via HTTPS (JSON over REST). Uses TLS for encryption. The API endpoints and JSON schemas are defined in Phase 6/7 docs; e.g. POST /api/routes, POST /api/analytics.

DataStore: Local storage (e.g. SQLite or Realm) for persistent state: current route, pending alerts, configuration. It contains tables like ActiveIncidents(incident_id,revision,state,received_ts), Route(table), DeviceConfig, UserSettings. Schema detailed below.

Throughout, we keep the app battery-efficient: using geofencing and adaptive GPS to minimize power, caching map tiles, and offloading heavy work to background threads or the cloud.

9.4 Functional workflow

We describe the sequences of events in the app.

9.4.1 Onboarding and permission grant

First-run wizard: On install, app generates a UUID. Show welcome screens and request Notification and Location permission in context. Only after acceptance do we fully enable features. If denied, we fall back to minimal functionality (the app can still inform the user of incidents if manually refreshed).

Background location: Once the user agrees to location permission “Always”, LocationService starts. It registers for location updates and geofencing transitions (initially none until an incident arrives).

Notification token: NotificationService obtains the FCM token (Android) or APNs token (iOS) and sends it to the server via API Client: POST /api/register_device {device_id, token, platform}. This links the device ID to the push service. The token refresh callback also does this【22†L353-L361】.

9.4.2 Setting up active navigation (Path B opt-in)

User enters destination: The home screen allows the user to enter an address or select a point on the map. The app queries the RoutingService (e.g. Google Maps API) for a route to the destination. We acquire a polyline or list of road-block IDs, along with distance and ETA.

Route sharing decision: Prompt the user: “Help us keep your route clear: share your route with EdgeTraffic Guard server? (Optional)” Briefly explain that sharing allows proactive alerts for this trip. If the user accepts, we send the route to server: POST /api/subscribe_route with JSON {"device_id":ID,"route_id":R,"geometry":[(lat,lon),...],"timestamp":t_start,"expires":t_end}. The server returns {"route_id":R, "expires":t_end}. The app stores this route until trip ends.

Privacy note: The route (sequence of coordinates or road IDs) is sent securely via HTTPS. It is kept only transiently (deleted after a configurable period, e.g. 24h) on server. We cite Phase 7 that the route path is needed only for alert targeting.

Active routing state: The app now enters Navigating mode. It displays the route on the map (green polyline), and sets up a location update loop (see below) to track progress.

9.4.3 Location updates and map matching

Adaptive GPS sampling: The app adjusts GPS sampling rate based on speed and context to save battery. For example: if speed < 5 km/h, sample once every 15 s; if 5–30 km/h, every 5 s; if >30 km/h, every 2 s. These thresholds (equivalent to 1.4 m/s and 8.3 m/s) are initial values. This dynamic rate control is similar to RAPS (rate-adaptive positioning) schemes【9†L436-L444】. We define: $$ t_{interval} = \max\big(2\text{ s}, 15\text{ s} - \min(v \times 0.4, 13\text{ s})\big) $$ where $v$ is speed in m/s. This ensures higher speed yields more frequent fixes, up to ~5 Hz max (every 0.2 s; but in practice GPS will be ~1 Hz). We will calibrate via road tests (see Calibration).

Map matching: Each raw GPS fix is matched to the underlying road network. We implement a Hidden Markov Model (HMM) map matcher as in Newson & Krumm (2009)【20†L13-L21】. In practice, we use an open-source library (e.g. GraphHopper’s map-matching or Valhalla’s, which use HMM). The inputs are the sequence of recent GPS points $(lat_i,lon_i,t_i)$; the road graph (from OSM); the outputs are a sequence of road-segment IDs or snapped coordinates. The HMM will use:

Emission probability: $p(\text{GPS} | \text{road} ) = \exp(-d^2/(2\sigma^2))$, where $d$ is distance from GPS to road and $\sigma$ models GPS error (e.g. 10 m).

Transition probability: based on path distance and time. Newson’s formulation considers the most likely path between candidate road projections. We can simplify: If consecutive fixes $(i, i+1)$ match to candidate roads $r_i,r_{i+1}$, compute the shortest-path distance $D$ along roads; compare to linear distance $L$; define $$ p(\text{transition}) = \exp\Big(-\frac{|D - L|^2}{2\tau^2}\Big), $$ with $\tau$ ~ 10 m.

The Viterbi algorithm finds the most probable road path.
The map matcher outputs a confidence score (probability) for the match. We discard fixes with confidence <50%, which typically occur in urban canyons.
Refs: We cite [20] as justification for HMM map matching (handles noise and sparsity). This ensures we identify the correct road-block the user is on, even with GPS jitter.

Heading determination: The device’s orientation is derived from the map-matched road direction. If $v>5$ km/h, we use the vector from the last two matched points to get heading. If stopped or moving slowly, we fall back to the device’s magnetometer (but on Android, GPS bearing is often unreliable at low speed【20†L73-L77】).

Location data usage: The matched position determines if the user is on an affected route segment or near a geofence (see below). The raw GPS (lat,lon) with accuracy (m) and timestamp is also stored temporarily for local features (like any map marker).

9.4.4 Handling Path A alerts (no active route)

When the app receives an FCM data message for a new incident (Path A or B), the NotificationService passes it to AlertManager with payload fields: incident_id, revision, type:"INCIDENT", location, stage, alternatives, restrictions, timestamp. AlertManager checks if (incident_id, revision) is newer than what’s stored; if not, it discards it to avoid duplicates.

For Path A, the app then determines which users should see the alert. On the device, we do geofence-based filtering and trajectory-based filtering:

Geofence check: Upon receiving an incident at block $B$ (with known center coordinate $(lat_B, lon_B)$ and block length $L_B$ from map data), the server’s payload includes a relevance distance $R$ (e.g. 300 m) for initial alerts. We set up a circular geofence of radius $R$ around $(lat_B, lon_B)$【14†L223-L226】. If the user’s current location (after map-matching) enters this geofence (transition callback) while the incident is active, we trigger a local notification (see below).

Calculation of $R$: We derive $R = k \times L_B$ (road length), e.g. $k=2$ plus a safety margin of 50 m to cover turn divergences. For short blocks ($L_B<100$ m), we use minimum $R=100$ m as per Android advice【14†L223-L226】. If the road is multi-lane or a highway, we may increase $R$ (up to e.g. 300 m) to account for overpass/underpass roads that lie nearby on the map. These parameters (like $k$) will be calibrated (Section 9.9) but initial values come from the Android best practices (100 m floor)【14†L223-L226】 and geometry.

Limitations: Circular geofences can still include traffic in the opposite direction or adjacent roads. We mitigate this by also checking heading and connectivity (next point).

Road-corridor filtering: Instead of a pure circle, we refine the “alert region” by the directed graph topology【9†L430-L439】. We compute the set of blocks that feed into block $B$ within a travel-time horizon (say 300 s) upstream (using the road graph from Phase 7). If the user’s map-matched route falls on any of those feeder blocks and heading is towards $B$, we also consider the alert relevant. In practice, we do:

Project the user’s location onto the road graph. If it lies on block $X$ in the upstream tree of $B$ (within $H$ seconds of driving at speed limit), and the travel direction is consistent (within ±45° of the direction of travel toward $B$), then the user is likely heading towards $B$.

We combine both tests: deliver an alert if (user enters circular geofence AND (heading matches or route intersection holds)), OR (user’s active route intersects $B$, see Path B below).

This double-check reduces false alerts (like someone on a parallel road nearby).

If the criteria are met, AlertManager triggers a local notification (or an in-app popup if the app is foreground). The notification includes: “Alert: congestion ahead on [StreetName] (block X of Y). Expected delay. Recommended alt: [StreetName2]. Tap for details.” This message is templated from the payload (incorporating severity, alternatives, capacities). We use the latest revision’s alt route for the content.

9.4.5 Handling Path B alerts (active route)

When a user has an active route (they chose to navigate), the app tries to proactively find if an incident affects them:

Server-driven approach: The simplest is to leverage the server to identify affected users. If the app subscribed its route, the server already knows the route path. When computing alternative routes in Phase 7, the server can flag user-routes that intersect the incident block. The server then sends a push only to those users, using the device’s token. In this case, Path B handling on device is the same as Path A: just display the alert.

App-driven approach (for redundancy): We also implement local intersection checks for robustness. AlertManager receives the incident data (including block $B$ and alt routes). It checks: “Is block $B$ on my current route ahead of me?” We compute the remaining route polyline from the user’s current position onward, and test if $B$ lies on it. Concretely:

The RoutingService gave us a sequence of (polyline, block IDs). We store the list of remaining block IDs: [b_i, b_{i+1}, ...].

On each new location fix, find the index $i$ of the block the user is on (from map matching).

If $B$ is in that list at position $j > i$, the user is en route to $B$. If $j$ is imminent (say $j \le i+2$) or distance < 500 m, we consider it a direct impact.

If so, we immediately display the Path B alert with high prominence (possibly an alert dialog or banner, not just a notification). The alert message might say: “Your route passes [BlockName]; congestion reported ahead. We recommend rerouting via [StreetName]. Tap to reroute.”

Staged feeder-block logic: Phase 7’s staged release means not all alt routes are recommended at once. We implement as follows:

Phase 7 decided a staged release sequence for alternatives (for example: Alt1 at Stage1, Alt2 at Stage2).

The alert payload includes which alt-route is active in this stage (stage = 1,2,...). When we get an alert with stage=1, only the first alternative is suggested in the app. If later (via another push) stage=2, we update the alert to now include the second alt-route. In practice, AlertManager keeps track of the current stage (locally or by reading the payload). If a new stage arrives, it updates the notification text to include “Another alternative path is now available,” or similar, and updates the map overlay.

If Phase 7 pauses an alternative (exit-queue guard), it may send a special update (e.g. “pause alt1”). The app detects this via a flag in JSON and stops recommending alt1 (removes it from map highlight) and notifies the user (“Stay on your current route; alt1 is currently congested”).

Once the incident is cleared (Phase 6 sends a “clear” signal, e.g. type:"INCIDENT_CLEARED"), AlertManager cancels all alerts and notifies the user “Road reopened, normal routing restored.”

User response: If the user taps the alert and accepts rerouting, we invoke RoutingService to apply the suggested alternative. If using Google Maps, we can send an INTENT to Google Maps with waypoints that bypass $B$. If offline, we recompute a route to the destination with a waypoint on the last intersection before $B$. The new route is drawn (blue line) and navigation resumes. We log route_accepted to telemetry.

9.4.6 Local notifications and UI presentation

Notification payload: We use FCM data messages, not notification messages, to have full control. The JSON includes fields title, body, incident_id, revision, stage, severity, alt_route_ids, restrictions. For example:

{
  "incident_id": "I12345",
  "revision": 3,
  "stage": 2,
  "type": "INCIDENT",
  "timestamp": "2026-11-30T10:15:00Z",
  "block_id": "B_1012",
  "capacity": "DEGRADED",
  "severity": "HIGH",
  "description": "Accident and stalled truck on Main St Block 12",
  "alternatives": [
     {"route_id": "AltA", "via": ["Oak St","Pine St"], "geometry": "...polyline..."}
  ],
  "restrictions": [{"road": "Main St Block 13", "type": "no left turn"}],
  "valid_until": "2026-11-30T11:00:00Z",
  "priority": "high"
}

- The app’s NotificationService (Android) or didReceiveRemoteNotification (iOS) extracts this JSON. - We set FCM Android priority=high, and ttl:60s in the message (see [23]) to ensure the message is discarded if not delivered quickly. For APNs, we set apns-expiration similarly to 60s【23†L285-L293】. This keeps alerts fresh. - The notification banner shows title: "EdgeTraffic Guard Alert" and body: [Short summary from description]. We can also set sound and vibrate for high severity alerts (but respect platform guidelines to avoid excessive distraction). - In-app, the alert is a dialog or bottom sheet with details: road name, severity (color-coded), estimated clearance time. The map view pins the incident block in red and draws the new route (if accepted). - Deduplication: Each notification uses the unique incident_id. We include it as collapse_key: "incident_I12345" on Android and apns-collapse-id on iOS【23†L341-L350】. This means if multiple updates arrive while the device is offline, only the newest is delivered. We also check (incident_id,revision) to ignore old updates (if user’s device was sleeping and wakes up to an outdated message). - Stale alert validation: When an app wakes (e.g. user opens the app), it should verify that any displayed alert is still current. We do this by checking the valid_until timestamp in the latest alert. If now > valid_until or if Phase 6 has signaled the incident is resolved, we clear the alert UI.

9.4.7 Alert prioritization and throttling

If multiple incidents affect the user concurrently (rare), we must prioritize. We sort alerts by severity level (HIGH > MEDIUM > LOW) and proximity (closer incidents first). We display one at a time; others are queued. If a new alert with higher severity arrives, it preempts the current one (cancel current toast and show new).

We also enforce a minimum interval between repeated alerts of the same incident to avoid spamming: e.g. no more than one alert per minute per incident per user. This is implemented by storing last_alert_time for each incident in DataStore and ignoring duplicates until 60s pass.

Voice alerts and TTS: We support an optional setting to use Text-to-Speech for critical alerts. If the user enables it, a high-severity alert triggers a TTS announcement: “Warning: Accident ahead on Main Street. Expect delays.” We use Android’s TextToSpeech engine or iOS AVSpeechSynthesizer. We cite that TTS for driving alerts is common practice (Android Auto recommends spoken alerts) and emphasize it should only play once per alert to avoid distraction.

9.4.8 Map display and UI details

The map shows: the user’s location (blue dot), current route (green polyline), alt-route suggestion (dashed orange polyline when recommended), and incident block (red icon). Road capacity states from Phase 7/8 are indicated by overlay colors (e.g. green=open, yellow=degraded, red=closed) along the road geometry.

On-screen instructions: If rerouted, display “Rerouting via [StreetName]” and ETA update. If staying on original route, show “Continue straight to [Next Junction] to use alternative path,” etc.

At any time, the user can tap the incident icon to see details (severity, congestion level, suggested route). A “Clear” button dismisses the alert.

9.4.9 Background and offline behavior

Background: Even if the app is in background or killed, FCM can still deliver data messages (Android) or silent notifications (iOS). The background handler should wake the AlertManager to process them. We ensure to re-request location permission if denied.

Offline: If network is down, FCM will queue up to the TTL. The app should also register a BroadcastReceiver (Android) or equivalent (iOS) for connectivity changes. If the internet drops, we rely on any delivered alert (stored in DataStore) and continue geofencing. When connectivity restores, we sync: e.g., send any queued telemetry, refresh active incidents via a pull API (GET /api/incident_status). For location offline, the app continues to use last-known fixes and map (if offline tiles are pre-cached).

Retry: If an API call fails (e.g. route share, telemetry), we retry with exponential backoff (e.g. 2s,4s,8s) up to 5 attempts, as per standard mobile guidelines.

9.5 Hardware/software selections

Platforms: Android 12+ (Kotlin) and iOS 15+ (Swift). Min SDKs chosen to support needed APIs (geofencing, background location).

Location: Use Google’s FusedLocationProvider or iOS CoreLocation. No external SDK for location beyond OS-provided.

Mapping: We recommend Google Maps SDK (Android) or MapKit (iOS) for base map (subject to licensing cost) or open alternative like OSMDroid/Mapsforge for offline mode【23†L285-L293】. The selection depends on project constraints. For prototyping, OSMDroid (Android) and MapKit (iOS) can be used.

Navigation: We will call Google Directions API or use OSRM/GraphHopper if using offline OSM. Since Phase 7’s routing is done server-side, the mobile side only needs to compute initial user-chosen route. We note that implementing a full turn-by-turn engine is out of scope unless absolutely needed; we can rely on existing libraries.

Notifications: Firebase Cloud Messaging (Android and iOS) is chosen for its ubiquity and cross-platform support. We considered MQTT (not ideal for mobile devices) and local BLE/V2X (future work). FCM supports TTL, collapse keys, topics (but we use direct tokens for targeted alerts)【23†L285-L293】【23†L341-L350】.

Other libs: Use Jetpack WorkManager for background tasks on Android. Use Retrofit/Alamofire for network. Use SQLite/Room (Android) or CoreData (iOS) for DataStore.

Devices: Test on mid-range Android and iPhone models typical of Indian market.

9.6 Models, algorithms and formulations

We now detail the core algorithms used in the app.

9.6.1 Location confidence

Define location confidence $C$ for each fix, to detect if the GPS fix is valid. A simple model: $$ C = \exp\Big(-\frac{\sigma^2}{2\sigma_0^2}\Big), $$ where $\sigma$ = horizontal accuracy (from GPS) and $\sigma_0=30\text{m}$ (tunable). Thus $C$ ranges 0–1. We require $C \ge 0.5$ (approx $\sigma<35$ m) to accept a fix; otherwise we may disregard or re-sample faster.

9.6.2 Adaptive sampling interval

We set the GPS interval $T$ in seconds as: $$ T = \max(2,\, \min(15,\, 15 - 0.5 v )), $$ where $v$ is speed in m/s. For example, at 0 m/s, $T=15$ s; at 10 m/s (~36 km/h), $T=10$ s; at 26 m/s (~94 km/h), $T=2$ s (the cap). This linear model can be refined. We mention studies showing such adaptive schemes can cut battery use ~70% with >99% location accuracy【9†L436-L444】. The exact coefficients (0.5 here) will be calibrated in testing (Section 9.9).

9.6.3 Route intersection test

Let the user’s route be represented as an ordered list of road-block IDs $R = [r_1, r_2,\dots,r_n]$, and the incident block be $b$. We say the route intersects the incident if

if b in R[i..n] (user is at R[i] now) 
   and index(b) > i
then intersect = true else false.

Alternatively, using geometry: compute shortest path distance $D_{\text{to_B}}$ from user’s current projected point to block $b$ along the known route (precomputed by routing engine), and estimate time $t = D_{\text{to_B}}/v_{\text{avg}}$. If $t$ is less than a threshold (e.g. 300 s), consider it an on-route alert.

This logic is straightforward list search (O(n)) since routes are typically <50 blocks. We will code this exactly to ensure consistency with Phase 7’s block numbering.

9.6.4 Alert freshness and timing

Define alert age $A = t_{\text{now}} - t_{\text{incident_report}}$. We only deliver an alert if $A < T_{\text{max}}$ (we might choose $T_{\text{max}}=300$ s initially). The payload’s valid_until timestamp gives $T_{\text{expiry}}$. If current time exceeds that, we skip or clear the alert. We set FCM TTL = min($T_{\text{expiry}}-t_{\text{send}}$, 300 s)【23†L285-L293】, so stale messages are dropped. We measure end-to-end latency by logging timestamps: at edge detection $t_{\text{detect}}$, server verification $t_{\text{verify}}$, push sent $t_{\text{push}}$, device receipt $t_{\text{recv}}$, user notification displayed $t_{\text{disp}}$. We target $t_{\text{disp}} - t_{\text{detect}} < 10$ s. Individual components: network (2–3 s), server processing (≈0.5 s), FCM delivery (1–5 s), app wakeup (0–3 s)【23†L285-L293】【22†L489-L492】.

9.6.5 Rate limiting

For per-device rate limiting, we set a policy: at most 1 alert per minute per incident, and at most 3 alerts per 15 min total (all incidents). These values are provisional; they will be tuned to avoid distraction. This is enforced by counting events in DataStore.

9.6.6 Route adoption feedback

We define a simple compliance metric: if after an alert the user’s route (as logged by GPS for the next minute) deviates to the recommended alt-route, we count that as “adopted”. Let $P_{\text{alt}}$ be the proportion of distance traveled on an alternative route vs original. We can send aggregate $\langle P_{\text{alt}}\rangle$ over many drivers to server for evaluation. The actual user device sends only anonymized counts, never raw location. This completes a feedback loop for Phase 7’s routing efficacy.

9.7 Data schemas and interfaces

JSON payload for alerts

We define the schema for the FCM data message (as JSON). Required fields:

{
  "incident_id": "string",       // unique ID
  "revision": integer,           // increasing version
  "type": "INCIDENT",            // or "INCIDENT_CLEARED"
  "timestamp": "ISO8601 string", // when alert was generated
  "valid_until": "ISO8601 string", // expiration
  "stage": integer,              // release stage (1..K)
  "block_id": "string",          // the road-block identifier
  "location": {"lat": float, "lon": float}, // block center
  "road_name": "string",
  "capacity": "OPEN|DEGRADED|PARTIAL|CLOSED",
  "severity": "LOW|MED|HIGH",    // driver-categorized severity
  "description": "string",       // e.g. "Accident on X St"
  "alternatives": [              // list of alt routes
    {"route_id":"AltA", "via":["Road1","Road2"], "geometry":"polyline"}
  ],
  "allocations": {"AltA":50, "AltB":50}, // percentage traffic split
  "restrictions": [               // road restrictions list
    {"block_id":"B_1003", "type":"no_left_turn"}
  ]
}

All coordinates use WGS84 lat/lon in decimal degrees (Google style).

Polylines are encoded (e.g. Google Encoded Polyline) or we can list points. We specify in documentation that decimals are JSON numbers with 6 decimal places.

Timestamps are ISO8601 UTC (Append ‘Z’).

stage starts at 1 and increments with each new alternation release.

This schema ensures the app can show consistent info.

Local storage schemas

In SQLite (Android) or CoreData (iOS), we define tables:

ActiveIncidents: (incident_id TEXT PRIMARY KEY, revision INT, block_id TEXT, stage INT, expiry DATETIME, last_notified DATETIME, status TEXT) where status ∈ {“active”,“paused”,“cleared”}. last_notified is when the user was last alerted (to enforce rate limits).

Routes: (route_id TEXT PRIMARY KEY, device_id TEXT, start_lat REAL, start_lon REAL, end_lat REAL, end_lon REAL, path TEXT, active BOOLEAN, subscribed_at DATETIME) storing user-shared routes (Path B). path can be a serialized JSON list of blocks or polyline.

Events: (event_id INTEGER PRIMARY KEY AUTOINCREMENT, device_id TEXT, incident_id TEXT, event_type TEXT, timestamp DATETIME) for logging telemetry events like “alert_shown”, “alert_clicked”, “route_accepted”. These rows are synced to server occasionally (in batches of ~10 events) via /api/analytics.

DeviceConfig: (device_id TEXT PRIMARY KEY, fcm_token TEXT, settings TEXT) where settings may store user preferences (TTS enabled, geofence radius multiplier, etc).

All data is stored encrypted or sandboxed by OS to protect privacy. No PII or long-term GPS logs are kept beyond what’s needed above.

APIs

We outline key API endpoints (building on Phase 6–7 definitions):

POST /api/register_device – body {device_id, fcm_token, platform}. Registers this app instance. (Called on token refresh【22†L347-L355】).

POST /api/subscribe_route – body includes route_id, geometry, expires. Server returns confirmation. (Used for Path B opt-in).

POST /api/analytics – body is a batch of event objects from Events table. Server responds with success/fail.

GET /api/incident_status?incident_id=... (used if reconnecting to refresh status of an incident).

FCM/APNs are considered push, not REST.

All API calls use JSON over HTTPS (TLS 1.2+). We assume the backend implements authentication via signed JWT or API key using the device_id (not user credentials). This is delegated to Phase 6 security specs.

9.8 Calibration and parameter selection

Key parameters and how to calibrate them:

Geofence radius $R$: Start with $R = \max(100\text{ m}, 2\times L_B)$【14†L223-L226】. In testing, we will collect data of true vehicle approach times vs. geofence trigger times (using SUMO or field test) and adjust $k$ and min radius so that alerts are triggered when drivers are still safely distant from the incident but not too early.

Sampling rate constants: As above ($T$ formula). We calibrate by battery profiling: measure power at various rates, adjust coefficients to hit ~1–2% battery per hour.

Alert TTL: Initial TTL=60 s【23†L285-L293】 to avoid stale guidance. We will test worst-case network delays (e.g. simulated packet loss) to confirm that 60s is sufficient to deliver ~95% of alerts; adjust if needed.

Rate-limit timings: (60 s per incident, 3 per 15 m). These are guesses; we will tune them based on user feedback / pilot studies.

Map-matching noise $\sigma_0$: Start at 30 m (urban GPS). After collecting data (Phase 10 simulation), calibrate to actual urban accuracy.

TTS policies: We set TTS only for HIGH severity and never more than once per incident to avoid annoyance.

Notification priority: Use FCM priority=”high” for all alerts to minimize delay, as recommended for time-sensitive messages【23†L285-L293】.

9.9 Integration and consistency

This phase must fit exactly with the earlier phases’ contracts:

Phase 7/8 interfaces: We rely on the incident payload defined by Phase 8 (see Inputs section). We do not re-run any of the server’s decision logic (no independent rerouting or capacity calculation).

Routing: We do not implement multi-route generation; Phase 7 already did that. We only display the recommended alt routes on map if needed.

Hasini’s staged rerouting: We faithfully implement “notify feeder-blocks first, then next stage” logic. The app will follow the stage and alternatives from the payload in order, exactly as Phase 8 designed.

Validation with SUMO: We will simulate driver app behavior in SUMO by scripting “virtual drivers” that follow our mobile logic: e.g. consume alerts, potentially change route. This tests the impact on traffic allocation. The mobile app design should allow an emulator to inject location and alert messages.

Mobile vs simulation: In prototype, the mobile app can run on a laptop/emulator with synthetic GPS input from SUMO. The API and FCM can be mocked to test. The separation of concerns (e.g. don’t rely on real-time location if offline) ensures the app logic can run without actual hardware.

9.10 Failure cases and fallback

No GPS fix: If the device’s GPS is unavailable (indoors or poor signal), the app falls back to network location (Cell Tower/WiFi) if allowed. We mark confidence low and will not trigger alerts. The UI shows “Waiting for GPS”.

Denied permissions: If location permission is denied, Path A geofences won’t work. We could fall back to “approximate location” and only show very local static alerts (e.g. major highway in the same city). This severely degrades function (user sees no alerts), so we must strongly encourage permissions.

App killed: If the user force-kills the app, FCM data messages on Android (with high priority) can still launch it to handle alerts【23†L285-L293】. On iOS, a terminated app will not receive silent pushes until relaunched; we must accept this limitation (Apple policy【22†L489-L492】).

Server unreachable: If the API is down, the app can still display any already-received alerts and follow geofencing. It will retry server calls later.

Invalid data: If an incoming JSON is malformed, the app discards it with a logged error. We employ schema validation (e.g. using a small JSON schema checker library) to avoid crashes.

Misbehaving alert (false positive): If the user determines an alert is irrelevant (e.g. the alt-route is worse), they can dismiss it. This feedback is logged. The app will not automatically re-alert for that incident in this session (until a new revision arrives).

9.11 Security, privacy, reliability

Accountless: No personal identification is used. The device_id is a random UUID.

Data minimization: We do not store or transmit raw GPS tracks or personal data. Only aggregated, anonymized events are sent (see DataStore). Location logs are kept only short-term for map matching and then discarded.

Consent: We comply with Indian guidelines: inform user about data use (in Privacy Policy screen). Location data is “personal data” under GDPR/Indian laws, but we do not share it with third parties.

Encryption: All server communication (token registration, route share, analytics) uses HTTPS (TLS). The local DB can be encrypted (Android Keystore) to prevent data theft.

FCM security: We use FCM tokens to address messages. FCM ensures messages come only from the server (with appropriate auth key).

Reliability: We use WorkManager on Android to schedule periodic checks if needed. We also subscribe to device reboot and refresh tokens on reboot.

Authentication: Each device presents its device_id to the API. We assume a shared secret or token mechanism prevents spoofing (Phase 6 describes auth).

Thwarting misuse: To prevent app spoofing, we limit token lifespan and reject analytics if device time is out-of-sync by >2 min (to avoid replay).

Deployment: The app should be obfuscated/proguarded (Android) and signed to prevent tampering.

9.12 Testing and validation

We will validate Phase 9 through:

Unit tests: For individual components (location algorithm, JSON parsing, database logic). E.g. test the map-matcher on known GPS traces with ground truth.

Integration tests: Using an Android emulator and real device, simulate FCM messages (via Firebase console or CLI) and check UI response. Test geofence triggers by simulating movement (e.g. through Android’s Mock Location).

SUMO simulation: We integrate the app logic into a SUMO-based test: generate vehicle trips on a test network, inject incidents, and run an “AppAgent” that follows the policies (we can script this in Python or use a tool like SumoLight).

Edge cases: Simulate denial of permissions, network drop, iOS background limits. Verify the app degrades gracefully.

Performance tests: Measure app’s CPU/memory usage, battery impact during navigation (use Android profiler). Target <2% CPU overhead in idle, and GPS use <5% battery per hour.

Acceptance criteria:

App correctly receives and displays >90% of alerts in normal conditions (tested with controlled pushes).

Geofence alerts fire within ±10 s of entering radius (GPS uncertainty accounted).

Path B reroute works within ±5 s after alert (locally).

No crashes or freezes during normal use.

No more than 2% battery per hour on standby, <10% during active navigation (to be measured).

Privacy check: no user identifier visible in network logs.

9.13 References

The design above draws on platform guides and research:

Android geofencing guidelines【14†L223-L226】 and iOS region monitoring limits【18†L49-L52】 for radius and behavior.

Newson & Krumm’s HMM map-matching algorithm【20†L13-L21】 informs our route-snapping method.

Firebase FCM docs【23†L285-L293】 for TTL and collapse behavior, and the iOS FCM guide【22†L419-L427】【22†L489-L492】 for silent push handling.

A whitepaper on geofencing strategies【9†L430-L438】 gave numbers on adaptive sampling and power.

User privacy best practices are guided by Android/iOS developer docs and general privacy laws (e.g. Indian Personal Data Protection Bill considerations).

Additional references will include Android developer docs (e.g. [12],[14] above) and any mapping SDK documentation (Google Maps or OSMDroid) used.

This completes the Phase 9 specification: every app component and interface is defined, with algorithms instantiated for our project’s data, supported by platform guidance and research where available. This phase, like prior phases, forms part of the end-to-end EdgeTraffic Guard design, ready for implementation.
