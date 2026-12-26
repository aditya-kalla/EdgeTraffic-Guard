# Source Traceability Audit

## Audit method and limits
The implementation master DOCX (159 pages; 2,079 paragraphs; 116 tables) was extracted and reviewed alongside the 14-page IEEE/NISE paper, the revised team plan and the v2 consolidated Markdown. The complete Research Knowledge Base named in the request was not present in the available project file listing; it is therefore not claimed as inspected. The following audit records source-to-destination mapping and explicit gaps. The original phase text is preserved inside the phase files so technical detail can be checked against the source.

## Traceability matrix
| Master source region | Key content | Destination | Status | Notes |
|---|---|---|---|---|
| Phase 1 chapter, paragraphs 1–171 | Camera, hardware, site, calibration and sensor setup | `Phase_1_Camera_Setup.md` | Included | Original chapter text preserved verbatim in phase file; freeze/audit governs conflicts. |
| Phase 2 chapter, paragraphs 173–428 | Perception, datasets, detection/tracking and calibration | `Phase_2_Object_Detection.md`; `Dataset_and_Labelling_Guide.md` | Included | Original chapter text preserved; licence/access facts still require current verification. |
| Phase 3–6 implementation material, paragraphs 430–866 | Traffic analysis, runtime/transport and verification content | `Phase_3_Traffic_Analysis.md` through `Phase_6_Incident_Verification.md` | Included with boundary caveat | Master combines some phase-specific subsections; original text is retained in sequential ranges and shared contracts normalize handovers. |
| Phase 7 chapter, paragraphs 868–1145 | Graph, travel time, candidate routes, allocation, staging and experiments | `Phase_7_Routing.md` | Included | Original text preserved; parameter conflicts called out. |
| Phase 8 chapter, paragraphs 1147–1397 | Campaigns, geographic targeting, delivery | `Phase_8_Alerts.md` | Included | Original text preserved. |
| Phase 9 chapter, paragraphs 1399–1628 | Flutter/mobile, geofencing, route sharing | `Phase_9_Mobile_App.md` | Included | Original text preserved. |
| Phase 10 chapter, paragraphs 1630–1874 | SUMO, replay, HIL and experimental validation | `Phase_10_Testing.md` | Included | Original text preserved. Hardware-dependent tests blocked until access. |
| Technical Audit and Consolidated Amendments, paragraphs 1876–1942 | Corrections and cross-phase handovers | All phase files; architecture/parameters | Included | Final freeze has higher authority. |
| Final Decision Freeze, paragraphs 1944 onward and source tables | Authoritative implementation baseline | All phase files; `Parameters_and_Decisions.md` | Included / needs manual review | Core frozen choices reflected; all source tables appended in traceability appendix below for audit. |
| Research paper, 14 pages | Proposed method, architecture and contribution | `Project_Architecture.md`; relevant phase files | Included at architecture/method level | Paper text inspected; project-specific performance claims remain unreported. |
| Team plan | Existing member split and parallel plan | `Team_Work_Distribution.md` | Included | Names and responsibilities retained. |
| v2 Markdown | Prior phase spec and shared content | All v3 docs | Audited/used as reference | Replaced non-authoritative or unresolved wording where master provides exact decision. |
| Complete Research Knowledge Base | Named by request | Not available in current project file listing | Unresolved | Must be supplied/attached if it is to be included in source-to-document audit. |

## High-risk technical checks
- Phase 6 Hasini baseline coefficients: recovered exactly; see `Parameters_and_Decisions.md`.
- Phase 6 log-odds: optional ablation only; not production baseline.
- Phase 7 detailed versus simplified parameters: retained as variants; do not conflate candidate pool K with displayed alternatives K.
- Capacity reduction: applied once only; if Phase 3 effective capacity already incorporates incident/width reduction, Phase 7 must not multiply it again.
- Physical edge performance: BLOCKED until Pi/Hailo access; no fabricated FPS, thermal, power or radar results.
- Site data: PENDING permission and collection; no assumption raw CCTV exists.
- FCM/APNs: provider acceptance is not device receipt/display; push best-effort.
- Path A mobile: no continuous GPS upload; Path B only explicit trip-scoped, revocable and expiring route sharing.
- SUMO truth: evaluator-only; never feed ground truth to the system under test.

## Required follow-up before claiming complete source coverage
1. Attach `EdgeTraffic_Guard_Complete_Research_Knowledge_Base.md` if it is intended to be authoritative.
2. Review the phase files' preserved source chapters against the final freeze tables; where a conflict remains, update the parameter register and obtain approval.
3. Confirm dataset release/licence and site recording permissions.
4. Pin exact dependency versions after environment compatibility tests.
5. Obtain actual Pi/Hailo hardware before closing physical deployment gates.

## Source tables retained for audit

### Source table 1
Direction | What | Format | Consumer
In | Road scene (visible light), vehicle motion in radar beam, ambient sound | Photons, 24 GHz echoes, air pressure | Sensors
Out | H.264 video, RTSP over Ethernet | 1920×1080 (main) + low-res sub-stream, 15–30 fps | Phase 2
Out | Radar target list: speed, distance, direction, SNR | UART frames, up to ~10 Hz [E] | Phase 3 fusion
Out | Audio frames (optional) | I2S PCM 16 kHz mono, 16-bit | Phase 3 audio events
Out | Shared clock and calibration file per sensor | UTC timestamps + YAML | Phases 2–4


### Source table 2
Option | Compute | Typical power | Verdict
Pi 5 8 GB + Hailo-8L (13 TOPS) | 13 TOPS INT8 | about 6–9 W system [E] | Reference node. Cheap, matches your hardware plan
Pi 5 + Hailo-8 (26 TOPS) | 26 TOPS | about 1 W more than 8L [P, third-party] | Upgrade. Same software, about 18–35% more fps on s/m models in that benchmark
Jetson Orin Nano (Super) | up to 67 TOPS sparse INT8 [P, vendor] | 7–25 W modes | Fallback if Hailo model compilation fails; better tooling, higher power and cost
Pi 5 CPU only | none | 8–10 W | Rejected: far too slow for 15 fps detection
Pi AI Camera (IMX500) | on-sensor | low | Rejected as primary: small models only, fixed pipeline


### Source table 3
Lens (1/1.8" sensor) | HFOV | f_in (px) | Two-wheeler R_max | Car R_max
2.8 mm | 104° | about 250 | about 11 m | about 28 m
4 mm | 84° | about 355 | about 16 m | about 40 m
6 mm (chosen) | 62° | about 533 | about 23 m | about 60 m
12 mm | 33° | about 1073 | about 47 m | about 120 m


### Source table 4
Lens | HFOV | f_in (px) | Two-wheeler R_max | Car R_max
2.8 mm | 87° | about 334 | about 15 m | about 38 m
4 mm (chosen) | 68° | about 476 | about 21 m | about 54 m
6 mm | 48° | about 715 | about 31 m | about 80 m
8 mm | 37° | about 951 | about 42 m | about 107 m


### Source table 5
Item | Value
Band, modulation | 24–24.25 GHz, FMCW
Range | up to 100 m (configurable 0–100 m)
Field of view | ±20°
Speed threshold | 0–120 km/h (slower targets ignored)
Supply | 5 V, supply capacity above 300 mA, average 107 mA
Interface | UART 115200 baud, 3.3 V logic; Bluetooth for app configuration
Reports | alarm, angle, distance, speed, approaching/receding
Configurable | max distance, direction (approach / recede / both), min speed, delay 1–30 s, trigger count 1–10, SNR threshold 1–255 (default 4)
Environment | −40 to 85 °C, 70 × 35 mm


### Source table 6
Event | Role | Reason
Crash-like impact | Core | Independent evidence for an accident the camera may see only as a stop
Tyre skid / hard braking | Core | Precursor evidence; covered by the same public dataset
Siren | Optional | Useful for emergency-vehicle awareness; not needed for incident confirmation
Horn | Excluded as a trigger | Horn use is constant in Indian traffic, so it has low specificity; at most a coarse noise-level feature
Engine and ambient level | Feature only | Cheap proxy for flow and noise, never an event


### Source table 7
Sensor | Typical latency source | How to measure
Camera | encoder GOP, network, decode: likely 100–300 ms [E] | A GPIO-driven LED in view; compare the GPIO time with the first frame showing it
Radar | internal processing, UART | Cross-correlate the speed profile of 20+ vehicle passes from camera and radar and take the lag with the highest correlation
Microphone | I2S/DMA buffering: 20–60 ms [E], plus sound travel at 343 m/s | A click from a speaker with a known GPIO time at a measured distance


### Source table 8
Component | Typical (W) | Peak (W) | Basis
Raspberry Pi 5 8 GB + Active Cooler | 6.0 | 12.0 | Idle about 3–3.6 W, full CPU about 8.8 W, cooler about 0.5 W (4 GB board, raspberry.tips)
AI HAT+ (Hailo-8L) | 2.5 | 3.0 | Chip typical 1.5 W; HAT adds about 2–3 W in inference (same source, Dubinsky)
PoE IP camera, 2 MP, IR | 6.0 | 12.0 | Typical bullet camera class; check datasheet
HLK-LD2451 radar | 0.5 | 0.6 | 107 mA at 5 V (manual)
4G modem or router | 4.0 | 6.0 | Typical USB modem or small router class
Fan, microphone, conversion loss (10%) | 2.0 | 4.0 | Estimate
Total | about 21 | about 38 | 


### Source table 9
Sensor | Interface | Raw format | Rate | Edge-ready form
IP camera | Ethernet, RTSP | H.264, 1920×1080, constant bitrate about 4–6 Mb/s | 15 fps [E] | Decoded RGB frames with arrival timestamp, road-region crop, 640×640 letterboxed copy for the detector
Radar | UART 115200 (or RS-485) | Binary frames, up to 5 targets, about 37 bytes [E] | about 10 Hz [E, measure] | List of (range m, bearing °, radial speed km/h, direction, SNR) per frame, in the ground-plane frame
Microphone | I2S | PCM 16 kHz, 16-bit, mono | continuous | 0.96 s windows with 50% hop, held in RAM only
Health | internal | counters | 1 Hz | Per-sensor status record


### Source table 10
Data needed | Source | Status
Road geometry, junctions, block boundaries | OpenStreetMap (ODbL licence), converted for SUMO | Available; check local completeness for your chosen area
Road width, usable carriageway | Sparse in OSM; tape or laser measurement on site, and the camera homography | Collect
Camera intrinsics, ground homography, drift reference | Checkerboard and surveyed markers (section 4) | Collect
Radar range, speed, detection-by-class, ghost rate | Bench and road tests (section 5) | Collect; no public dataset exists for this module that I know of
Sensor latencies | LED, click and cross-correlation tests (section 7) | Collect
Vehicle mix at your site | 30-minute manual class counts at several hours | Collect (also needed by Phase 2)
Power, thermal, uplink behaviour | Meter, vcgencmd, outage test (section 8) | Collect
Audio events | MIVIA road events is referenced in Source 41; confirm availability, licence and recording conditions before relying on it | Unverified; plan to collect your own site audio


### Source table 11
Test | Metric | Proposed pass
V1 Intrinsics | Mean reprojection error | at most 0.5 px
V2 Homography | Error on 4 held-out markers at 40 m | at most 0.5 m
V3 Camera speed vs GNSS | RMSE at 20, 40, 60 km/h | at most 5 km/h at 40 m
V4 Radar | Range RMSE; speed RMSE; car detection at 50 m | at most 2 m; at most 5 km/h; at least 80%
V5 Latency | Residual camera–radar lag spread after correction | at most 100 ms
V6 Soak | 24 h continuous: sustained fps, dropped frames, crashes | at least 14.5 fps; under 1% dropped; 0 crashes
V7 Thermal | SoC temperature, throttle flag at 45 °C ambient | at most 75 °C; flag never set
V8 Outage | 30 min uplink loss: sensing continues, reports buffered and delivered | no data loss from the queue


### Source table 12
Failure | How it is detected | Behaviour
Camera frozen, black or disconnected | No new frame for 2 s; mean brightness or sharpness below a threshold [T] | Report camera: no_observation; keep radar-only speed and counts; Phase 3 lowers confidence
Lens fouled, glare, heavy rain | Falling sharpness or contrast score | Mark degraded; Phase 3 trusts radar and audio more
Calibration drift (pole sway) | Reference-frame registration shift above about 2 px | Flag calibration stale; re-estimate; do not report metric speeds meanwhile
Radar silent or ghost-heavy | UART watchdog; ghost rate on empty road | Drop radar evidence; log the fault
Audio clipping or wind | Clipping fraction; wind-band energy | Drop those windows
SoC throttling | get_throttled flag, temperature above about 75 °C [T] | Shed in this order: audio, segmentation, then reduce fps to about 10; keep camera detection and radar
Uplink loss | MQTT disconnect | Keep sensing, queue reports on the SSD, reconnect with back-off, send queued reports in order
Power loss | Battery or UPS signal | Graceful shutdown; RTC retains time


### Source table 13
Item | Physical node | Virtual laptop nodes | Note
Camera, radar, microphone | Real | Simulated | Virtual nodes emit SUMO edge measures with the noise model from section 10; one can replay recorded video through the same perception container to check parity
Compute and thermal behaviour | Real Pi 5 + Hailo | Laptop CPU | Latency, fps, power and temperature results come only from the physical node
Calibration | Real | Not applicable | Virtual nodes use configured geometry
Uplink | Real 4G (or hotspot) | Local network | Do not quote virtual-node latency as field latency
Scale (many nodes) | One node | Many processes | Shows server and protocol scalability, not edge-device performance


### Source table 14
Element | Choice | Status
Compute | Raspberry Pi 5 8 GB + AI HAT+ 13 TOPS (Hailo-8L), Hailo-8 as upgrade | Evidence-backed, to be benchmarked
Camera | 2 MP PoE IP camera, 1/2.8" sensor, fixed 4 mm lens (about 68°); 6 m height, tilt about 26°, 1080p at 15 fps | Proposed design
Radar | HLK-LD2451 on the road axis, RS-485 for long cable runs | Proposed; conditional on acceptance test V4
Microphone | INMP441-class I2S MEMS inside the enclosure, 16 kHz mono, gated on CPU headroom | Proposed; optional
Time | chrony over NTP, one clock, measured fixed latencies | Proposed
Power | 12 V bus, about 21 W typical, LiFePO4 backup | Estimate
Network | Isolated camera Ethernet; USB 4G modem uplink, outbound only | Proposed


### Source table 15
Item | Approx. cost (₹)
Raspberry Pi 5 8 GB | 9,000–11,000
AI HAT+ 13 TOPS | 7,000–9,000
Active Cooler, official 27 W supply, RTC battery | 2,000–2,900
256 GB SSD plus industrial microSD | 3,000–4,500
2 MP PoE IP camera (fixed 4 mm, or varifocal if the site is undecided) | 3,000–6,000
PoE injector (802.3af) | 800–1,500
HLK-LD2451, RS-485 modules and cable | 1,800–3,600
MEMS microphone, vent, wind cover | 500–1,200
USB 4G modem (data plan extra) | 3,000–6,000
IP65 enclosure, glands, vent, sun shield, fan | 3,000–6,000
12 V supply, DC-UPS module, LiFePO4 pack | 5,000–9,000
Pole clamps, cables, surge protection | 1,500–3,000
Node total | about 40,000–64,000
Test gear (power meter, laser distance meter, GNSS logger, checkerboard) | 4,000–9,000


### Source table 16
Direction | What | Form
In | Frames from Phase 1: 1080p, 15 fps, stamped, with the road-region crop and calibration file | Decoded RGB plus timestamp
In | Health record and calibration version | From Phase 1
Out | Per-frame detections: class, box, confidence | List, 15 Hz
Out | Tracks: stable ID, ground-plane position, speed, time stationary, class | Updated each frame
Out | Block raw measures: counts through the lines, mean speed, queue extent, occupancy | Per time window, to Phase 3
Out | Water and work-zone mask with area fractions | 1–2 Hz, to Phase 3
Out | Perception quality score | Per window, to Phase 3


### Source table 17
Class | Covers | Public label sources
two_wheeler | Motorcycle or scooter with rider, one box | IDD motorcycle + rider (merged by box overlap); COCO motorcycle
auto_rickshaw | Three-wheeled taxi | IDD autorickshaw (not in COCO)
car | Cars, jeeps, vans, taxis | IDD car; COCO car
bus | Buses | IDD bus; COCO bus
truck | Trucks, tractors, small goods vehicles | IDD truck; COCO truck
bicycle | Bicycles | IDD bicycle; COCO bicycle
person | Pedestrians | IDD person; COCO person
animal | Cattle, dogs on the carriageway | IDD animal, if present


### Source table 18
Dataset | What it gives | Fit and limits | Availability and licence
COCO | Pretrained weights; car, bus, truck, motorcycle, person, bicycle | No auto-rickshaw; western scenes | Weights come with the model; check the terms of the weights you use
IDD-Detection / IDD-117K | 96,897 train, 20,202 val, 24,644 test images; JSON labels; 1.7 M instances in the 95K part [P] | Indian roads and vehicle mix; mostly vehicle-mounted view, not elevated CCTV; test labels not public | Page gives no licence; download via the IIIT-H smart-mobility site; confirm terms
UA-DETRAC | Video benchmark of elevated roadside views, multi-object tracking | Right viewpoint, wrong country and vehicle mix | I did not open it; recall it as research-only, verify (arXiv 1511.04136)
TU-DAT | About 280 real and BeamNG-simulated accident and anomaly videos with trajectories [P] | Useful for Phase 3 incident tests, not for detector training; mixed real and simulated | GitHub, research use only, no profit (Sensors 2025, your corpus Source 43)
UW-Bench | 7,677 waterlogging images with pixel masks (5,584 train, 2,093 test), surveillance and handheld [P] | See section 9 | No licence stated; project page github.com/zhang-chenxu/LSM-Adapter; contact authors
DriveIndia | Indian object detection dataset | I could not read the paper (rate-limited), so its classes, view and licence are unverified | Unknown
Your own site | Labels for your exact lens, height, lighting, vehicles | The only data matching deployment | You create it


### Source table 19
Model | Float mAP | Quantised mAP | FPS (batch 1) | Params (M)
YOLOv8n | 37.0 | 36.4 | 202 | 3.2
YOLOv8s | 44.6 | 44.0 | 110 | 11.2
YOLOv8m | 49.9 | 49.2 | 50.8 | 25.9
YOLO11s | 46.3 | 45.5 | 91.9 | 9.4
YOLOv10s | 45.9 | 45.0 | 87.6 | 7.2
YOLOX-S (leaky) | 38.1 | 37.3 | 109 | 9.0
YOLOv6n | 34.3 | 32.5 | 356 | 4.3


### Source table 20
Parameter | Stage A–B | Stage C | Reason
Image size | 640 | 640 | Matches the compiled HEF
Epochs | 100 | 50, early stop after 20 without gain | Small final set overfits quickly
Batch size | 16 | 16 | Fits a T4-class GPU
Initial learning rate | 0.01 | 0.002 | Gentle adaptation
Frozen layers | 0 | 10 | Keep generic features
Mosaic | on, off for the last 10 epochs | same | Standard recipe


### Source table 21
Parameter | Start | Meaning
τ_high | 0.5 | Confidence for first matching and for starting tracks
τ_low | 0.1 | Lowest box used in second matching
Match threshold | 0.8 (cost), about IoU 0.2 | Loosest overlap accepted
Buffer | 30 frames (2 s at 15 fps) | How long a lost track is kept
Confirm after | 3 hits | Suppresses one-frame ghosts


### Source table 22
Measure | Definition | Notes
Flow q (veh/h) | Tracks crossing a virtual count line in a window, by class | Two lines about 10–20 m apart; a vehicle counts once, when its ground position changes sides
PCU flow | Class counts weighted by passenger-car-unit factors | Use the IRC passenger-car-unit values and tune locally; I did not verify the numbers, so check IRC:106
Speed v (km/h) | Median over the track's transit of ground displacement over a 1 s sliding window; cross-checked by line-to-line travel time D/(t₂−t₁) | Line-to-line is the method Charran and Dubey use, with a stated MAE of 3.16 km/h at 100 m spacing
Density k (veh/km) | Vehicles inside the road region divided by its ground length | Region length is fixed by the Phase 1 coverage
Occupancy | Fraction of road-region ground area covered by vehicle footprints | Cheap congestion cue
Queue length L_q (m) | Distance from the exit line back to the last vehicle in a chain of slow vehicles (speed below about 5 km/h, gaps below about 8 m) | Starting values [T]. Censored if the chain reaches the edge of coverage
Time stationary | Seconds a track's speed has stayed below about 0.5 m/s and its position within about 1 m | Raw value only; the stalled threshold belongs to Phase 3
Headway | Time gap between successive vehicles crossing a line | Useful for flow-breakdown cues


### Source table 23
Option | Fit | Concern
YOLOv8n-seg or YOLO11n-seg | Same toolchain as the detector; Ultralytics supports Hailo export for YOLOv8 and YOLO11 instance segmentation [P] | Water is a shapeless region, not an object; one large polygon per patch can work
YOLO26 semantic segmentation | Ultralytics lists it as validated on Hailo-8L [P] | Newest and least proven
Hailo Model Zoo semantic-segmentation networks | Native to the toolchain | I did not verify which lightweight models are available; check the Zoo
Large model offline (SAM-style or SegFormer) | Cannot run on the Pi | Use as a teacher to pre-label your Indian images, then train the small model on the result (my proposal)


### Source table 24
Condition | Effect on perception | Mitigation | Test
Night | Low contrast, motion blur, dark two-wheelers without lights | Shutter at or below about 1/200 s, WDR, night frames in training and calibration; optional gamma or CLAHE (about 2–4 ms at 1080p, [E]) only if it raises recall | Night recall by class and range
Rain | Streaks, wet-road reflections, water on the lens | Rain augmentation, wet-road frames in training, lens-fouling check | Monsoon sessions, per-condition F1
Glare and headlights | Bloom, ghost boxes, lost vehicles | WDR, lens hood, flare augmentation, ghost rejection by track age | Evening sessions facing lights
Fog or haze | Low contrast at range, shorter effective range | Haze augmentation, report reduced range rather than guess | Winter-morning sessions


### Source table 25
Component | Metrics | Proposed target
Detector | mAP50, mAP50–95, per-class AP, recall by object size and range | mAP50 at least 0.80 on own-site test; two_wheeler recall at least 0.85 within 25 m
False alarms | False boxes per 10 min of empty or steady road | At most 1
Tracker | HOTA, IDF1, ID switches (TrackEval) | IDF1 at least 0.75
Speed | MAE and RMSE against GNSS | At most 5 km/h at 40 m (same as Phase 1 test V3)
Counting | Percentage error per 5-minute window against manual count | At most 10%
Queue length | MAE, and share of censored windows | Report, no target yet
Water mask | IoU and Dice on own monsoon frames | Report; expect below UW-Bench figures
Quantisation | mAP50 float versus on-device | At most 1.5 points lost
Pipeline | Sustained fps, P50/P95/P99 frame-to-measure latency, CPU use, accelerator use | At least 14.5 fps sustained; P95 latency under 150 ms


### Source table 26
Failure | Symptom | Fallback
Hailo compile fails or op unsupported | No HEF for the chosen model | Fall back to YOLOv8n or a Model Zoo pre-compiled HEF; keep float ONNX for CPU test runs
Accuracy collapse after INT8 | Quantised mAP drops more than 1.5 points | More in-domain calibration images (at least 1,024), per-class check, then quantisation-aware fine-tuning if needed
Sustained fps below 14.5 | Frame drops, rising latency | Drop to 10 fps, crop the road region tighter, or use YOLOv8n
Thermal throttling | Falling fps with rising temperature | Phase 1 thermal fixes; reduce frame rate before the CPU throttles
Heavy occlusion | ID switches, lost tracks | Stationary-track hold state; the tracker's low-confidence second stage
Camera degraded (Q below Q_min) | Fewer detections, low confidence | Flag degraded; Phase 3 stops confirming from camera alone and leans on radar, audio and neighbours
Water false positives (wet road, reflections) | Spurious high r_w | Hard negatives in training, persistence window, report censored area
Calibration drift (camera knocked) | Speeds and ranges shift | Phase 1 reference-marker check; recalibrate the homography


### Source table 27
Inputs | Source | Rate
Tracks (id, class, ground position, speed, heading, age, confidence) | Phase 2 | 15 fps
Window measures (flow, PCU flow, speed, density, occupancy, queue length, time stationary) | Phase 2 | per 10 s and 60 s window
Water share r_w and its confidence | Phase 2 | 1–2 fps, smoothed
Perception quality Q and a degraded flag | Phase 2 | per window
Radar targets (speed, signed range, angle) | Phase 1 | about 10 Hz
Audio event scores | Phase 1 mic, this phase's classifier | about 1 Hz
Site configuration (road polygon, direction vector, free-flow speed, lane count, ground-truth capacity) | Phase 1 calibration | static


### Source table 28
Outputs | Consumer
Block state with dwell time | Phases 4, 5, 6
Incident beliefs (type, belief 0–1, onset time, evidence list) | Phases 5, 6
Effective capacity C_eff with an uncertainty band, and queue length | Phase 7 routing
Data-quality flags (degraded, radar_ok, audio_ok, censored) | Phase 6 trust weighting


### Source table 29
State | Entry rule (starting values [T]) | Meaning for routing
Free | ρ_v above 0.7 and k below 40% of jam density | Normal
Dense | ρ_v 0.4–0.7 | Slower, still moving
Congested | ρ_v below 0.4 for 30 s | Delay, capacity reduced
Queued / stopped | ρ_v below 0.1 and time stationary above 20 s for most tracks | Treat as near-blocked
Blocked | No vehicle crosses the exit line for 60 s while the upstream queue grows | Unavailable
Water or work zone | Confirmed r_w, or cone/barricade evidence (Section 4) | Capacity penalty, not necessarily closed


### Source table 30
Event | Rule on tracks and measures (starting values [T]) | Evidence score
Stalled vehicle (core) | A track inside the road polygon with ground speed below 2 km/h for at least 20 s, while at least one other vehicle passed the same corridor in that period, and the track is outside any stop-line zone during red | s_dwell = clip(T / 60 s, 0, 1)
Congestion and queuing (core) | Speed ratio and PCU flow against the block's own baseline for that time of day, persisting 30 s, with queue length growing upstream | s_speed = 1 − v/v_base, s_flow = 1 − q/q_base, s_count = (n − n_base)/(n_max − n_base), each clipped to [0, 1]
Accident, crowd impact (planned, least certain) | Abrupt speed drop, then two or more stationary vehicles within 8 m of each other with a person detected within 6 m, lasting over 30 s | s_cluster, a product of the three conditions; unvalidated
Wrong-way | Heading within 120–180° of the lane direction for at least 2 s and 10 m of travel, on a one-way or divided carriageway only | s_ww = clip(distance / 30 m, 0, 1)
Pedestrian on carriageway | Person inside the road polygon, outside marked crossing zones, for at least 5 s | s_ped = clip(T / 15 s, 0, 1)
Obstacle or work zone | Cone or barricade detections if trained (Phase 2), otherwise 70% or more of tracks swerve more than 1 m around the same fixed point for 2 minutes | s_obs, from the share of swerving tracks
Waterlogging | Smoothed water share r_w above threshold for the persistence window (Phase 2, Section 9) | s_water = clip(r_w / 0.3, 0, 1)


### Source table 31
Fusion option | Strength | Weakness | Decision
Weighted sum (Hasini) | Simple, easy to test | No probabilistic meaning, weights hand-tuned | Kept as the camera-only baseline
Naive-Bayes log-odds | Interpretable, learnable weights, handles missing sensors | Independence assumption | Chosen
Dempster–Shafer | Models ignorance | Harder to calibrate and explain | Not used
Learned late fusion (logistic regression or gradient-boosted trees) | Learns interactions | Needs many labelled events | Ablation once data exists
Deep multimodal network | Strongest on big data | Needs large labelled data, heavy on the Pi | Not used


### Source table 32
Case | How C_eff is set
Queue present (state Congested, Queued) | C_eff = queue-discharge flow: PCU counted across the exit line over the last 5 min, smoothed. This is the standard definition of capacity as the maximum sustained discharge rate
Free or dense, no blockage | C_eff = C_ref, the reference capacity from Section 7, raised to the observed flow if that ever exceeds it
Blockage detected (stalled vehicle, water, obstacle, work zone) | C_eff = C_ref × f_width, from the usable width below


### Source table 33
Class | PCU
Two-wheeler | 0.5
Bicycle | 0.4
Car | 1.0
Auto-rickshaw | 1.0
Bus, truck | 2.5


### Source table 34
Item | How to calibrate | Ground truth
Free-flow speed v_f, baselines | Rolling 14-day off-peak percentile, per time bin | None needed (data-driven); check against GNSS runs
Reference capacity C_ref and k_jam | Peak-hour discharge flows over at least 2 weeks; fit Greenshields to the speed-density cloud | Manual exit-line counts on 10 short clips of 5 min each
PCU factors | Compare constant and area-based PCU by how well PCU flow predicts discharge | The same manual counts
Usable width model | Compare f_width with measured discharge during real partial blockages | Staged blockages (below) and any real ones
State thresholds (ρ_v, dwell) | Sweep thresholds, choose the point that meets your false-alarm target | Hand-labelled state per 10 s window on 2–3 hours of video
Event rules and LLRs | Per-event precision-recall sweep; LLR from evidence-bin counts with Laplace smoothing | Labelled events
Belief calibration | Platt or isotonic fit on held-out sessions | The same labels
Quality gate Q_min | From Phase 2 (F1 against Q) | Phase 2 labels


### Source table 35
Topic | Hasini's idea (Source 25) | This design | Why
Unit of analysis | Per block, not per lane | Same | Matches your decision; lane markings are weak on many Indian roads
Events | Stalled, congestion and queuing, accident | Same three, plus wrong-way, pedestrian on carriageway, water, obstacle | Your scope includes waterlogging and road work
Stalled rule | One vehicle stationary over N seconds, traffic still passing, not at a signal stop line | Same, plus a queue-context test | Prevents the back of a queue being called a stall
Baseline | The camera's own baseline | Per half-hour-of-day baseline | Peaks would otherwise read as congestion
Confidence | Weighted sum of four scores | Camera-only weighted sum kept as baseline; log-odds fusion across camera, radar, audio | Adds sensors, missing-sensor handling and calibrated probabilities
Neighbour validation | Upstream and downstream weights, E = e_up + e_down | Unchanged; runs on the server (Phase 6) | Your earlier decision: server-side verification
Rerouting | Staged, rat-run road alerted first | Unchanged; Phase 7 | Not an edge concern
Capacity | Not modelled | Discharge flow and usable width | Needed for capacity-aware routing


### Source table 36
Consumer | Uses
Phase 4, node runtime | Writes the record to a local queue; replays after an outage, so beliefs and timestamps must survive reboot
Phase 5, communication | Signs and sends it; sends on change events within seconds, not only on the 10 s tick
Phase 6, server | Neighbour verification multiplies the belief by upstream and downstream agreement; trust weighting uses the quality flags; capacity feeds the road graph
Phase 7, routing | Uses C_eff and its band as the edge capacity, the queue length for delay, and ignores any belief below the confirmed stage
Phase 8, alerts | Uses confirmed incident type and onset time


### Source table 37
Failure | Symptom | Fallback
Camera degraded (Phase 2 Q below Q_min) | Few or low-confidence tracks | Camera weight set to 0; radar and audio only; belief cannot exceed suspected; flag degraded
Radar dead or noisy | No targets, or a constant ghost | Radar weight 0, radar_ok false; camera and audio only
Audio mic faulty or masked by wind or rain | Constant high scores or silence | Audio weight 0; log a health flag
Signal stop mistaken for stall | Periodic false stalls at a junction | Stop-line zone plus maximum red time; tune on junction clips
Slow flow after a legitimate event (school, market) | False congestion | Time-of-day baselines; the server can weigh known events
Wrong baselines after a long outage or road works | Chronic false alarms or misses | Reset to posted-limit defaults; relearn for 14 days; flag baseline_young
Camera moved | Homography off, speeds and widths shift | Phase 1 marker check; stop reporting C_eff until recalibrated
Rare real incident never seen in calibration | Missed incident | Conservative priors, staged tests, and the server's neighbour check
Clock jump | Wrong onset times | chrony with a sanity bound; records carry the sync state


### Source table 38
Layer | Metric | Proposed target
Block state | Per-window accuracy and macro-F1 against hand labels; state-change delay | Macro-F1 at least 0.80; median delay at most 30 s
Stalled vehicle | Precision, recall, detection delay, false alarms per camera-day | Recall at least 0.85 on staged events; at most 1 false confirmed alarm per camera-day; delay at most 45 s from onset
Congestion | Precision and recall of congestion intervals | Both at least 0.85
Wrong-way | Precision and recall on staged runs | Recall at least 0.9; precision at least 0.9
Fusion | Reliability diagram and expected calibration error (ECE); precision-recall of confirmed incidents | ECE at most 0.1
Capacity | Error of C_eff against manual exit-line discharge counts | Median error at most 15% during queues
Usable width | Error against tape-measured open width in staged blockages | At most 0.5 m
Water | State agreement with hand labels (Phase 2 mask) | Report
Whole node | End-to-end latency from onset to the record leaving the node | At most 60 s for confirmed incidents; 5 s for state changes
Whole node | CPU use of Phase 3 on the Pi | Under 10% of one core [E]


### Source table 39
Parameter | Value
Window lengths | 10 s record tick; 60 s aggregate; 5 min capacity window
State hysteresis | 20–30 s dwell to enter; stricter exit
Stalled rule | Speed below 2 km/h for 20 s, with passing traffic and queue-context test
Wrong-way rule | 2 s and 10 m against the lane direction, one-way or divided roads only
Fusion | Log-odds, w = 0.6–0.8, half-lives 30, 20 and 10 s (camera, radar, audio)
Belief thresholds | Suspected 0.5, confirmed 0.8, cleared below 0.3 for 30 s
Confirmation | Two sensor types, or camera alone for 60 s with Q at or above Q_min; audio never alone
Capacity | Discharge flow when queued; C_ref × usable-width fraction when blocked; band from 10th–90th percentiles
PCU | Two-wheeler 0.5, bicycle 0.4, car 1.0, auto 1.0, bus and truck 2.5 (to verify)
Record | JSON under 1 KB, every 10 s, immediate on change


### Source table 40
Inputs | Source
Video stream (RTSP, H.264 or H.265) | Camera on the isolated Ethernet link (Phase 1)
Radar frames (UART) and audio samples (I2S or USB) | Phase 1 sensors
Time | Network time sources and the Pi 5's real-time clock
Power and thermal state | UPS and temperature sensors (Phase 1)
Site configuration, thresholds, model files, software versions | Server, pulled by the node (Section 7)


### Source table 41
Outputs | Consumer
Signed incident and state records | Phase 5 uplink, then the server
Heartbeat and health metrics | Server monitoring (Phase 6)
Event video clips and logs | Kept on the node; fetched by an operator on request
Node state: normal, degraded, safe | Every other service on the node


### Source table 42
Choice | Selection | Reason
Operating system | Raspberry Pi OS Lite, 64-bit, a pinned release [E] | The Pi 5 Hailo packages and examples target Raspberry Pi OS; pinning stops surprise kernel and driver changes
Containers | Docker Engine and Compose | Per-service isolation, restart policies, simple rollback by image tag
Hailo access | Driver and firmware on the host; the container gets /dev/hailo0 | A container cannot load a kernel driver
Data storage | USB 3 SSD, 128–256 GB [E] | The Pi 5 has a single PCIe lane, and the Hailo module uses it, so an NVMe drive cannot share it without extra hardware; SD cards wear out under constant writes
Language | Python 3 with asyncio for analysis, uplink and supervisor; the Hailo pipeline in the vendor's Python or GStreamer tooling | Fast to write and test; the heavy work runs on the accelerator, not in Python


### Source table 43
Service | CPU | RAM
perception (decode, crop, Hailo calls, tracking) | 1.0–1.5 cores | 0.8–1.2 GB
analysis (Phase 3) | 0.1 core | 0.2 GB
audio (classifier on CPU) | 0.2–0.4 core | 0.3 GB
radar parser | under 0.05 core | 0.05 GB
uplink and supervisor | 0.1 core | 0.2 GB
recorder (stream copy, no re-encode) | 0.05 core | 0.1 GB
Operating system and Docker | 0.2 core | 0.5 GB


### Source table 44
Service | Job | Talks to | On failure
perception | RTSP decode, crop, Hailo inference, tracking, window measures (Phase 2) | publishes tracks and measures | Restart; analysis sees a gap and lowers camera quality
radar | Parse UART frames, stamp time | publishes targets | Restart; radar_ok false meanwhile
audio | Capture, classify, publish scores only | publishes event scores | Restart; audio_ok false meanwhile
analysis | State, rules, fusion, capacity (Phase 3) | subscribes to the three above; hands records to the uplink's queue | Restart; replay the last window from the queue
uplink | Own the queue; read it, sign, send, retry (Phase 5) | the queue, then the network | Restart; nothing is lost because the queue is on disk
recorder | Keep a 30 s video ring in RAM; write a clip when analysis raises an incident | the camera stream, a clips folder | Restart; clips only
supervisor | Self-test, health, watchdog feed, config pull, update agent | all services | Restarted by systemd and the hardware watchdog


### Source table 45
Level | Condition | How the uplink detects it | Verification tag on records
C0 Online | Broker session up and a server acknowledgement seen within 30 s [T] | MQTT session state plus server ack | server (set by the server, never by the node)
C1 Broker up, server silent | Broker session up, no server acknowledgement for 30 s [T] | MQTT up, ack timer expired | peer, if neighbour agreement was read (Section 10), otherwise awaiting
C2 Offline | No broker session: modem down, no signal, DNS or TLS failure | MQTT disconnected | awaiting


### Source table 46
Function | C0 | C1 | C2
Sensing, tracking, analysis, capacity estimate | runs | runs | runs
Belief lifecycle (suspected, confirmed, cleared) | runs | runs | runs
Records | sent | queued; peer evidence attached | queued
User alerts and rerouting | issued by the server (Phases 7, 8) | none | none
Config pull and updates | normal | paused | paused; last-known-good config stays valid
Evidence clips, baselines | continue | continue | continue
Clock | chrony with network sources | chrony with network sources | RTC and free-running chrony (Section 6)


### Source table 47
Class | Content | Backlog rule
P0 | Incident transitions (suspected, confirmed, faded, cleared), wrong-way, tamper, power loss, update failure | Never dropped, never merged away, sent oldest first
P1 | Block-state and capacity-band changes | A newer unsent record for the same block supersedes an older one
P2 | The 10 s ticks | All kept; sent newest first after reconnect
P3 | Heartbeats and diagnostics | Latest only


### Source table 48
Condition | State | Flags set | Effect
Radar down | degraded | radar_ok = false | Phase 3 sets radar weight to 0
Audio down or disabled | degraded | audio_ok = false | Audio weight 0
Camera quality below Q_min (Phase 2) | degraded | degraded = true | Belief cannot pass suspected from the camera alone
Camera lost, or perception cannot recover | degraded | no_camera = true | Radar-only flow and speed; incident and capacity fields report no_observation
Camera and radar both lost | safe | observation = none | Heartbeat only; block state no_observation
Calibration stale (Phase 1 drift check) | degraded | calib_stale | C_eff and metric speeds not reported
Clock unsynchronised and RTC untrusted | degraded | time_q = unsynced | Baseline learning paused (Section 6)
Thermal or CPU pressure | degraded | shed_level 1 to 3 | Load-shedding ladder below
SSD missing or queue unwritable | degraded | no_persistence | RAM-only queue, 20 MB cap [T], loud P0 event
Disk below 10% free | degraded | disk_low | Clips and debug logs stop
Revoked credentials | safe | quarantined | Section 9
Update switch in progress | unchanged | maintenance | Server does not read the gap as a failure
Raw collection mode | unchanged | collect | Visible to the server, for transparency (Section 9)


### Source table 49
Level | Trigger | Action
1 | SoC at or above 75 °C for 60 s, or CPU idle below 25% for 5 min | Audio off
2 | Still at or above 77 °C after 60 s, or the throttled flag set | Waterlogging segmentation off; water share reported as censored
3 | Still at or above 79 °C after 60 s | Frame rate 15 to 10


### Source table 50
State | Meaning | Where wall time comes from | time_q flag
unset | No sync ever, RTC invalid | last saved time plus monotonic elapsed | unsynced
rtc | RTC valid, no sync yet this boot | RTC | unsynced until the first sync
synced | chrony tracking, root distance under 50 ms [T] | system clock | synced
holdover | Was synced, sources now unreachable | system clock, free-running | drifting from 50 ms, unsynced beyond 2 s [T]


### Source table 51
Step | Event | Action
1 | Mains lost (UPS signal or bus voltage) | Set power = battery; send a P0 power_lost record; shed audio and segmentation (load-shedding levels 1 and 2) to stretch runtime; keep sensing and sending
2 | Battery at 30% or estimated runtime under 10 min [T] | Start the shutdown sequence
3 | Shutdown, target at most 30 s [T] | Stop perception; close the open clip; analysis writes baselines and state; uplink finishes its batch, runs wal_checkpoint(TRUNCATE), closes the database and sends a final P0 if the link is up; sync; poweroff
4 | Mains returns | Boot, self-test, P0 power_restored with the gap flagged, baselines and state reloaded, time from RTC


### Source table 52
Layer | Detects | Mechanism | Time bound [T]
1 Service progress | A service alive but stuck, such as a frozen inference loop | Each service increments a progress counter (frames, windows, radar frames); the supervisor checks every 5 s and runs docker restart after 3 misses | recovered within 30 s
2 Container exit | A crash | Docker restart: unless-stopped; a policy takes effect only once the container has been up 10 s (Docker docs) [P] | within 15 s
3 Supervisor | The supervisor itself hangs | systemd Type=notify, WatchdogSec=30, Restart=on-failure; the service must send WATCHDOG=1 regularly or it is killed and restarted (systemd.service) [P] | within 30 s
4 Host | Kernel or systemd hang | systemd RuntimeWatchdogSec=10 feeding the SoC watchdog; the bcm2835 driver's timer field is 20 bits, about 15 s maximum, and it defaults to nowayout (driver source) [P] | reset within 15 s, then boot


### Source table 53
Path | Content | Single writer | Cap | When full
/data/outbox | The queue database | uplink | 2 GB | Prune acked rows older than 7 days; then P3, then superseded P1; P0 never
/data/state | Baselines, mode, counters, last good time | analysis and supervisor | 200 MB | Atomic overwrite, two generations
/data/clips | Evidence clips | recorder | 3 GB, 200 clips, 14 days [T] | Oldest first
/data/models | Model files (current, previous, candidate) | updater | 1 GB | Keep three
/data/releases | Image tarballs and manifests | updater | 4 GB | Keep current and previous
RAM (journald) | Live logs | journald | 100 MB | Rotate
/data/logs | Warning-level logs | journald export | 500 MB | Rotate by size and 14 days
/data/dataset | Raw collection clips, collection mode only | manual | leaves 20% free | Manual


### Source table 54
Artefact | Contents | Changes | Applied by | Undone by
Release | Container images by digest, compose file, supervisor unit, the tested Hailo driver and HailoRT pair, the pinned SQLite version | Weeks to months | Switch containers one at a time | Previous release kept on disk
Model bundle | .hef, metadata.yaml, nms_config.json, calibration-image list, acceptance report (Phase 2) | Months | Swap at a quiet hour after a replay gate | Previous .hef kept
Rules config | Phase 3 thresholds, LLR tables, weights, PCU factors, calibration maps; its id (for example r3) is in every record | Days to weeks | Hot reload at a 10 s tick boundary | Previous kept; instant revert
Site calibration | Phase 1 file: intrinsics, homography, polygons, latencies, mic gain | Rarely, on site | Atomic replace | Previous kept
Identity | Keypair and certificate (Section 9) | Months | Renewal request | Old certificate until the new one works
Host OS and kernel | Raspberry Pi OS, Hailo driver | Rarely | Manual, in a maintenance window | Golden image (see 7.5)


### Source table 55
Group | Fields | Used for
Identity and versions | node id, boot_id, queue epoch, release_seq, model hash, config version, Hailo driver and library pair | Fleet inventory; spotting a node left on an old release
State | mode (normal, degraded, safe), all flags from Section 5.4, shed_level, maintenance, collect | Server weighting and alerting
Perception | frames per second, P95 frame-to-measure latency, dropped frames, analysis windows skipped, Phase 2 quality Q | Detecting slow or blind cameras before incidents are missed
Resources | CPU and RAM per service, SoC temperature, throttle flags, restarts per service in 24 h, reboots in 24 h | Thermal and leak trends
Storage and queue | disk free, queue depth per priority, age of the oldest unacknowledged record, queue integrity result | Backlog and disk-risk warnings
Network | connectivity level C0 to C2, modem signal, reconnects in 24 h, bytes sent per day | Link health, SIM data use
Power and time | mains or battery, battery charge, time_q, clock error bound, clock_epoch | Section 6 checks


### Source table 56
Condition (server side) | Severity | Meaning
No heartbeat for 3 min [T] and no maintenance flag | Warning | Node silent: power, modem or broker problem; check the last-will message
Silent for 15 min [T] | Critical | Treat the block as unobserved; Phase 6 stops using its evidence for routing
mode = safe, quarantined, or reboot-cap reached | Critical | Operator action needed
Oldest unacked record older than 1 h while connectivity is C0 | Warning | Server or acknowledgement path is failing
fps under 14.5 for 10 min, or shed_level above 0 | Warning | Load or thermal pressure
release_seq or model hash differs from the intended release for more than 7 days | Info | Update stuck waiting for a window


### Source table 57
Threat | Countermeasure
Forged incident record from outside | Per-record Ed25519 signature by the node key, mutual TLS to the broker, broker access rules limiting each node to its own topics (the topic layout is Phase 5)
Replay of an old valid record | The server accepts a record only once per (node, queue epoch, sequence number). Timestamp windows are not used, because a legitimate backlog is old
Stolen node credential | Per-node keys and certificates with a 180-day lifetime [T], revocation at the broker and server, short-lived enrolment tokens
Malicious or broken update | Signed manifests, probation and automatic rollback (Section 7)
Forged command (reboot, clip upload, tunnel) | Commands signed with a separate server command key, bound to one node id, expiring within 10 min [T], with a command id the node remembers
Carrier or network attacker | TLS with the project CA pinned on the node; no inbound ports; camera on its own isolated link
Clock manipulation | Several time sources, a step-size sanity bound and the clock flags from Section 6
Compromised node flooding the server | Per-node rate limits at the broker and server; a node cannot exceed its priority budgets from Section 5.2
Physical access | Locked enclosure, tamper switch raising a P0 tamper record, short-lived certificates, revocation. A determined attacker with the SSD can read keys; see 9.2


### Source table 58
Topic | Chosen | Alternatives considered | Why not the alternatives
Packaging | Docker Compose, supervisor on the host | Plain systemd services; K3s or KubeEdge; balenaOS | Systemd alone lacks image rollback; Kubernetes variants cost RAM and add moving parts for one to a few nodes; balena ties you to its platform
Node messaging | ZeroMQ over local sockets | A local MQTT broker; gRPC; shared memory | A local broker adds a process; gRPC suits request-reply more than streams; shared memory is faster but harder to isolate and debug
Durable queue | SQLite in WAL mode with full sync | Broker-side persistence only; flat files; an embedded key-value store | Broker queues are bounded and live off the node; flat files need hand-built crash safety; SQLite gives atomic commits with simple tooling
Updates | Scripted signed pipeline with probation and rollback (Section 7) | RAUC, Mender, balena | Section 7.5 explains why a full A/B host update is a project of its own on the Pi 5
Observability | Push heartbeat plus local time series | Prometheus, Telegraf, a hosted service | Extra resident processes and an inbound or persistent connection


### Source table 59
ID | Test | Procedure | Pass criterion [T]
S1 | Boot to first record | 20 cold boots, with and without network | At most 90 s to the first normal record; warming_up flag correct
S2 | Power-cut loop | Cut power at random points, including mid queue write, mid clip write and mid update switch; 100 cycles | Zero queue corruption; zero lost P0 records; node returns to normal each time. With 100 clean cycles the 95% upper bound on the failure rate is about 3% (rule of three)
S3 | Process kill | kill -9 each service, 20 times each; stop the Hailo device or reload its module once | Recovery within 15 s; escalation ladder (Section 6.3) fires in order; no reboot loop
S4 | Uplink outage | Block egress for 24 h, then pull the modem for 7 days; also pre-load 30 days of records | All P0 delivered after restore, no duplicates after server dedup; drain order as in Section 5.3; drain rate under the cap
S5 | Server-only failure (C1) | Stop the server process, leave the broker up | Level C1 detected within 30 s; records tagged peer or awaiting; no loss
S6 | Clock | Boot with no network and no RTC battery; reconnect after a long outage; read chrony tracking | time_q and error bound correct; clock_step handling per Section 6.1; no TLS failure after the first NTP step
S7 | Disk pressure and corruption | Fill the disk to 90, 95 and 99%; corrupt the queue file | Behaviour as in Section 6.4; P0 never evicted; corrupt file moved aside and a new epoch started
S8 | Thermal and load | 1 h and 24 h at about 30 °C ambient (Phase 1 V6) with all services on | Load-shedding ladder behaves; at least 14.5 fps without shedding; no throttle at the design ambient
S9 | Updates | Good update; bad signature; expired manifest; downgrade attempt; image that crash-loops; image that fails self-test; power cut during the switch; interrupted download | Only the good update activates; every bad case rolls back or is refused; state file resumes correctly
S10 | Security | Reuse and expired enrolment token; revoked certificate; forged and replayed records; inbound port scan; default-credential check on camera and modem | Each rejected or quarantined as specified; no open inbound ports
S11 | Soak | 7 days, all services, normal traffic | No memory growth above 5% a day; no unexplained restarts; fps stable
S12 | Configuration | Push invalid, out-of-range and inconsistent threshold files | Rejected with a P0 config_rejected; last-known-good stays active


### Source table 60
Metric | Definition | Target [T]
Availability | Share of time the node produces valid records, excluding mains loss without UPS | At least 99% per week
P0 record loss | Confirmed-incident and critical records not delivered after outage and restore | 0
Duplicate deliveries visible to Phase 6 | Records processed twice after server dedup | 0
Service recovery time | Kill to healthy again, per service | At most 15 s; median under 5 s
Boot time | Power-on to first normal record | At most 90 s
Reboot loops | Supervisor reboots beyond the cap of 3 in 60 min | 0
Update success and rollback correctness | Good updates committed; bad updates reverted in the test matrix | 100% of the S9 cases
Offline endurance | Days offline with no P0 loss, correct tags and valid credentials | At least 30 days (queue limit is about 290)
Queue write latency | P99 time to commit one record with full sync on the SSD | Under 20 ms [E, measure]
CPU headroom | Idle CPU share during normal traffic | At least 25%
Heartbeat cost | Bytes per day, compressed | Report; under 1 MB expected
Silent-node detection time | Silence to server alert | At most 3 min


### Source table 61
Item | Value
Platform | Raspberry Pi 5, pinned Raspberry Pi OS Lite 64-bit, Docker Engine and Compose, Hailo host driver and container library as one tested pair, USB 3 SSD
Services | perception, radar, audio, analysis, uplink and recorder in containers; supervisor as a host systemd service
Local messaging | ZeroMQ publish-subscribe, drop-oldest; analysis hands records to the uplink by an acknowledged local call
Queue | SQLite, WAL, synchronous=FULL, owned by the uplink; priorities P0 to P3; 2 GB cap; 7-day retention of acknowledged rows
Connectivity levels | C0 online, C1 broker up and server silent after 30 s, C2 offline
Offline target | At least 30 days with no P0 loss; stale_config after 7 days
Heartbeat | Every 60 s, P3, plus a P0 on state change; last-will on the broker session
Evidence clips | 15 s before to 15 s after; 3 GB and 200 clips cap; 14-day limit; never uploaded automatically
Recovery ladder | Restart, restart with dependents, reload the Hailo module, reboot; safe state after 3 reboots in 60 min
Updates | Signed manifest, quiet window (02:00 to 04:00 default), 30 min probation, automatic rollback, previous release kept
Identity | Ed25519 identity key and ECDSA P-256 client certificate per node; 180-day certificates renewed from 60 days before expiry; single-use enrolment token valid 24 h
Commands | Signed, node-bound, 10 min expiry, logged; maintenance tunnel closes after 30 min
Privacy | No automatic video upload; audio never recorded; collect mode visible to the server


### Source table 62
Channel | Path | Transport | Used for
A. Uplink | node to broker to server | MQTT 5 over TLS 1.2 or higher, client certificate, port 8883 | Records, state, heartbeat, last-will
B. Downlink | server to broker to node | Same MQTT session | Acknowledgements, signed commands, pointers to configuration and releases
C. Bulk | node pulls from release host | HTTPS with resumable range requests | Container images, model files, configuration bundles
D. Peer | neighbour node to broker to node | Same MQTT session, read-only subscription | Neighbour state in connectivity level C1
E. Phones | server to phone | Push service plus an anonymous live feed (Phase 8) | Alerts and route status


### Source table 63
Option | For | Against | Verdict
MQTT 5 with TLS | Light header, persistent sessions, last-will, per-topic access control, QoS 1, mature brokers and client libraries, works through NAT on one outbound TCP connection | TCP can half-open on mobile links, so application-level acknowledgements are needed | Chosen
HTTPS POST per record | Simplest to build, firewall-friendly | Request and TLS cost per record, no push channel to the node, no last-will | Used only for bulk downloads (channel C)
CoAP over UDP | Very light | NAT bindings expire quickly on cellular, reliability and security must be rebuilt | Not used
gRPC or WebSocket streaming | Bidirectional, typed | No built-in session persistence or topic access control; custom reconnect logic | Not used for nodes
LoRaWAN or NB-IoT | Very low power | Payload and duty-cycle limits too small for records and clips; coverage dependent | Not used; noted for a future low-cost node
SMS | Works with almost no signal | Tiny payload, cost, unauthenticated by default | Optional last-resort alarm only (Section 11)


### Source table 64
Topic (prefix et/v1/n/{node}/) | Direction | QoS | Retained | Content
rec/p0 | node to server | 1 | no | Incident transitions and other critical records (Phase 4 P0)
state | node to server and neighbours | 1 | yes | Latest block-state record: sent on change and every 60 s [T]
hist | node to server | 1 | no | Compressed batches of full-rate 10 s records (P1 and P2 history)
hb | node to server | 0 | no | Heartbeat every 60 s (P3, latest only)
lwt | node to server | 1 | yes | online with boot_id, epoch, next_seq, release_seq on connect; broker publishes offline as the last-will
ack | server to node | 1 | no | Range acknowledgements, sync reply, and a server pulse every 20 s [T]
cmd | server to node | 1 | no | Signed commands; MQTT message expiry 600 s
cfg | server to node | 1 | yes | Pointer to the current configuration or release manifest (release_seq, URL, digest)


### Source table 65
Field (MQTT 5 user property) | Meaning
v | Schema version of the payload
node, epoch, seq | Dedup key: unique per (node, queue epoch, sequence number)
prio | P0 to P3, as in Phase 4 Section 5.2
t, tq | Node UTC time and time-quality flag (synced, drifting, unsynced), as in Phase 4 Section 6.1
kid | Key id of the signing key, so keys can rotate
sig | Ed25519 signature, base64url, over: v|node|epoch|seq|prio|t|tq|kid| followed by the payload bytes
enc, n | For batches only: zstd and the record count


### Source table 66
Stream | Per day [E] | Basis
Live state (on change and every 60 s) | about 1.7 MB | 1 KB, 1,440 messages plus changes
Heartbeat | about 1.0 MB | 0.7 KB every 60 s
History batches (10 min) | about 1.3 MB | 60 records of 1 KB compressed 6 to 8 times, 144 batches
P0 and command traffic | under 0.1 MB | rare events
Server acknowledgements and pulses | about 0.4 MB downlink | 100 bytes each
Keep-alive and TLS overhead | about 0.4 MB | about 10% overhead plus ping packets
Total | about 5 MB, 150 to 160 MB a month | plus updates: a model bundle or image set of tens of MB each


### Source table 67
ID | Test | Pass criterion [T]
C1 | Publish the same (node, epoch, seq) ten times, and out of order | Server stores one copy; acks cover the range
C2 | Kill the broker, then the server consumer, for 10 min each, under live load | No record lost; node resends until acked; no duplicate stored
C3 | Emulate a bad cellular link with Linux tc netem (5% loss, 500 ms round trip, 1 Mbit/s) and with idle NAT timeouts | Reconnect within 60 s of link return; records delivered; measured idle-binding time recorded
C4 | Replay a 30-day backlog | Drain order as in 5.1; live latency unaffected; rate under the cap
C5 | Session takeover with a stolen id but no valid certificate; publish to another node's topic | Refused by TLS or ACL
C6 | Send an expired command and a forged command | Not delivered after 600 s; rejected on signature
C7 | Neighbour state forged on the broker with a wrong key | Node discards it; peer evidence not attached
C8 | 7-day data measurement on a real SIM | Within 1.5 times the budget in Section 8


### Source table 68
Failure | Effect | Handling
Half-open TCP after a signal loss | Node believes it is connected | Ack timer expiry moves the node to C1; resend after reconnect
Broker restart | Sessions drop | Persistent session and reconnect backoff; unacked records resent
Broker queue full for the server session | Messages dropped silently | Raise the server session queue; unacked records are resent by nodes anyway
Duplicate burst after reconnect | Server load | Dedup key; per-node rate limit
Clock wrong at the node | Records look old or future | tq flag and epoch; server bounds (Phase 6 Section 5)
Revoked credentials | Connection refused | Node goes to quarantined (Phase 4 Section 9.2)
Carrier blocks or throttles the port | No uplink | Fallback to port 443 with MQTT over WebSocket if the broker supports it [E]; test per SIM


### Source table 69
Channel | Strength | Limit | Status
Push service data message (Firebase Cloud Messaging) | Reaches phones in the background | Payload limit 4096 bytes for data and notification messages [P] (FCM message types); needs a Google-based device token | Candidate; token is a persistent identifier
Push topic messaging, one topic per geohash cell or road segment | Server need not hold device tokens | I recall topic messaging being tuned for throughput over latency and limited per-device subscriptions; I could not verify this in the page I read | Verify before relying on it for urgent alerts
Anonymous live feed (MQTT over WebSocket or server-sent events) while the app navigates | Low latency, no account, random client id | Works only while the app is open or running a foreground service | Candidate for active routes
Pull API (GET route status for a corridor) | Simple, cacheable | Polling delay | Always available
Roadside beacon, SMS or cell broadcast | Reaches phones without the app | Out of scope here; hardware, regulation and cost | Phase 8 and future work


### Source table 70
Item | Value
Protocol | MQTT 5 over TLS 1.2 or higher, port 8883, client certificate, CN as username
Broker | Mosquitto in the prototype; clustered broker as the scaling path
Topic tree | et/v1/n/{node}/ with rec/p0, state, hist, hb, lwt, ack, cmd, cfg
QoS | 1 for records, state, lwt, ack, cmd, cfg; 0 for heartbeat
Session | Clean start false, keep-alive 60 s, session expiry 7 days, last-will offline retained
Envelope | JSON payload, MQTT 5 user properties, Ed25519 signature over exact bytes
Dedup and ack | (node, epoch, seq); range acks; resend after 120 s with backoff; 10 in flight
Live schedule | State on change and every 60 s; heartbeat 60 s; history batches every 10 min; server pulse every 20 s
Commands | Signed, message expiry 600 s
Budget | About 5 MB per node per day, 1 GB a month plan


### Source table 71
Inputs | Outputs
Signed records, state, heartbeats, last-will messages (Phase 5) | Acks and pulses to nodes; signed commands; configuration and release pointers
Road graph, block-to-edge mapping, node registry (set at installation) | Verified incidents with stage and confidence
Operator actions (confirm, dismiss, enrol, revoke, release) | Edge capacity snapshot (C_eff, band, queue, speed ratio, age)
Optional: user reports and external traffic feeds (Section 6.3) | Fleet health, audit log, history for calibration and the thesis charts


### Source table 72
Component | Job | Notes
ingest | Subscribe, verify signature, dedup, store, ack | Python service; stateless apart from the database
verifier | Neighbour agreement and consistency checks; belief update | Section 5
incident manager | Server-side lifecycle, clustering, operator override | Section 5.4
capacity service | Per-edge capacity, smoothing, staleness, versioned snapshots | Section 6
fleet manager | Registry, enrolment CA, releases, commands, heartbeat monitoring | Section 7
API gateway | Read APIs for routing, alerts, app; operator console API | Section 8
stores | PostgreSQL with PostGIS and a time-series extension; a small cache | Section 4
console | Operator web page: node map, state, incidents, commands | Grafana for charts plus a simple admin page


### Source table 73
Table | Key fields | Retention [T]
nodes | node id, public keys and key ids, certificate serial, status, install site, neighbour list, calibration reference hash, release_seq | permanent
blocks | block id, node id, geometry, length, width and lanes, v_f, C_ref, direction, upstream and downstream block ids, graph edge ids | permanent
records_raw | node, epoch, seq, prio, t, tq, receive time, late flag, payload (JSON) | full rate 14 days, then dropped
block_state | block id, latest state, capacity, queue, quality, age | current only; plus history rows
block_agg | block id, 1-minute aggregates of state, flow, speed, C_eff | 2 years
incidents | id, block, type, stage, node belief, verified belief, onset, clear time, evidence references, operator actions | permanent
verification_events | incident id, neighbour evidence terms, formula version, result | permanent
edge_capacity | graph edge id, C_eff, low, high, t0, BPR parameters, confidence, source, revision | current plus history
commands, releases, audit | command id, signer, node, expiry, result; manifests; every operator action | permanent


### Source table 74
Nodes | Raw 10 s records, 14 days | 1-minute aggregates, 2 years
10 | about 1.8 GB | about 3 GB
100 | about 18 GB | about 31 GB


### Source table 75
Stage | Entry rule [T] | Meaning for Phases 7 and 8
suspected | Node belief at suspected stage, not yet verified | Informational only; no rerouting
confirmed_verified | b_ver at least 0.8 with neighbour support (E above 0) or, at the network edge with no neighbour, a second sensor type and 120 s persistence | May trigger rerouting suggestions and alerts
fading | Node reports faded, or neighbours return to normal | Alerts taper; capacity recovers
cleared | Node cleared and neighbours normal for 60 s | Incident closed
contradicted | Neighbour evidence rejects it | Kept for analysis; no action


### Source table 76
Function | Design
Registry | Node id, keys, certificate serial, neighbours, calibration reference; the source for broker access rules
Enrolment and CA | Single-use token (24 h), certificate request, a small private CA with an offline root and an online intermediate [E]; 180-day certificates; renewal as in Phase 4 Section 9.2
Keys | Three separate keys: the release signing key (offline, on a team member's machine or a hardware token), the command key (on the server, passphrase-protected), the CA keys
Releases | A static HTTPS host serving signed manifests and files; canary first (one node, then the rest after probation), a pause or rollback switch
Commands | Signed, node-bound, expiring, audited (Phase 5)
Monitoring | The alert rules of Phase 4 Section 8.2 evaluated over heartbeats; maintenance flags suppress false alarms
Revocation | Mark revoked, regenerate the broker ACL and reload; the node enters quarantined


### Source table 77
Interface | Consumer | Notes
GET /v1/network/snapshot and a stream of deltas | Routing (Phase 7) | Edge capacity, band, queue, speed ratio, age, rev; GeoJSON where spatial
GET /v1/incidents?active=1&bbox=... and an event stream | Alerts (Phase 8) | Verified incidents with stage, type, onset, affected edges
GET /v1/corridor-status for a list of segments | App (Phase 9) | Public, read-only, rate-limited, no accounts
Operator API | Console | Login with a password and a second factor [E]; every action audited
Internal service calls | Phases 7 and 8 services | Mutual TLS or signed service tokens


### Source table 78
Nodes | Records per second (live and batches) | Comment
10 | about 1 | trivial on one VM
100 | about 10 to 20 | one broker and one ingest process are enough
1,000 | about 100 to 200 | clustered broker, several ingest workers on a shared consumer group, partitioned database


### Source table 79
ID | Test | Pass criterion [T]
S1 | Virtual node farm (50 to 100 simulated nodes replaying recorded and synthetic records) | No loss; ingest P95 under 500 ms; find the maximum sustainable rate
S2 | Truth-table tests of the verification rule against the written spec | All cases pass for both the baseline and the log-odds variant
S3 | Property tests: dedup is idempotent; ordering never moves live state backward; snapshots are internally consistent | No violations in 1 million random cases
S4 | Attack tests: forged signature, unknown or revoked key id, replay, far-future clock, flooding | Rejected, logged, rate limited
S5 | Chaos: kill the database, restart the broker, delay acknowledgements | No record lost; recovery within 60 s
S6 | SUMO-driven runs (Phase 10) with ground-truth incidents | Time to verified incident, false verification rate, and missed incidents, per variant
S7 | Backup and restore | Restore within 30 min, data intact


### Source table 80
Topic | Chosen | Alternatives | Reason
Verification | Server-side, neighbour agreement with physical timing | Fully distributed peer validation (Hasini); a learned verifier | Server sees all nodes and one authority decides; peer validation survives only in C1; a learned verifier needs labelled incidents you lack
Broker | Mosquitto | EMQX, HiveMQ Community, NATS, a managed IoT service | Simplest for the prototype; clustered or managed brokers are the scaling path, at cost and lock-in
Database | PostgreSQL with PostGIS and a time-series extension | InfluxDB, SQLite, a document database | Spatial queries and relational integrity in one place
Backend language | Python | Go, Node | Fast to build and test; Phase 7 routing and SUMO tooling are Python-friendly


### Source table 81
Item | Value
Deployment | One VM, 4 vCPU and 8 GB, Docker Compose: broker, PostgreSQL with PostGIS and time-series extension, cache, ingest, verifier, incident manager, capacity service, fleet manager, API gateway, Grafana
Live rule | Node time within 120 s of receipt and newer than current state
Verification | Baseline: Hasini's E rule. Variant: log-odds with g = +1.2, +0.5, 0, -1.5; wave window widened by 60 s
Confirmation | b_ver at least 0.8 with neighbour support; edge-of-network nodes need a second sensor type and 120 s
Clear | Node cleared and neighbours normal for 60 s
Capacity | Smoothing alpha 0.3; decay over 5 min; unobserved after 15 min; snapshot every 10 s with a revision number
Retention | Raw 14 days; aggregates 2 years; incidents and audit permanent; request logs 24 h
Keys | Release key offline; command key on the server; CA offline root plus online intermediate


### Source table 82
# | Decision | Section
D1 | Routing runs centrally on the server, on one consistent snapshot revision, in a local subgraph around each incident, not on the whole city graph | 3, 4
D2 | The unit is the block (Phases 3 and 6); each block maps to one or more directed graph edges. No lane-level routing | 4
D3 | Edge travel time is a BPR-type delay function on the estimated effective capacity, floored by the speed actually observed; a closed edge is removed, never given a large cost | 5
D4 | There is no single universal weighted-sum cost. The incident class and severity select an action, and each action uses only the terms that apply to it | 5
D5 | Alternatives are generated by a loopless K-shortest-path search on the local subgraph, then selected under diversity and bottleneck constraints. The algorithm choice stays open until the SUMO comparison (Section 16) | 6
D6 | The overlap formula O = 0.4E + 0.3J + 0.3C is not adopted as the main method. It is kept as a tested variant. The main method uses shared length plus a hard shared-bottleneck rule | 6
D7 | Allocation is a capacity-capped logit split solved by a short fixed-point loop, with compliance treated as an uncertain input and recomputed every snapshot | 7
D8 | Release is staged (Hasini's rat-run protection, generalised to K alternatives) and guarded by the exit queue of each alternative | 8
D9 | Changes are damped by hysteresis and minimum dwell times; a policy changes only on a confirmed change of class or severity | 8, 9
D10 | No machine learning and no metaheuristic in the routing core. Every parameter is physical or has a stated test | 6, 11


### Source table 83
Input | Content | Interface
Network snapshot | per graph edge: C_eff, band [C_lo, C_hi], queue length and growth flag, speed ratio ρ_v, observation age, confidence, source (node, neighbour-inferred, static default), revision rev | GET /v1/network/snapshot and a delta stream, every 10 s
Incident list | per confirmed incident: id, stage (suspected, confirmed_verified, fading, cleared, contradicted), class, block ids, severity or usable-width fraction f_width, verification confidence b_ver, start time | GET /v1/incidents?active=1&bbox=… and an event stream
Block table | block id, node id, geometry, length, width, lanes, v_f, C_ref, upstream and downstream blocks, graph edge ids | database table blocks
Static network | road class, lanes, speed limit, one-way, turn restrictions from the map | Phase 7's own graph store
Scheduled works | permitted lane closures with start, end and remaining capacity | operator entry (Section 13)


### Source table 84
Output | Content | Consumer
Routing decision | per incident: policy (none, advisory, partial diversion, full diversion, restricted), reason code, revision used, validity period | Phase 8
Alternative set | up to K routes per decision point: edge list, free-flow and expected time, stretch, expected load, residual margin, release stage | Phase 8, Phase 9
Exclusion set | edges removed from routing and why (closed, waterlogged for a vehicle class, work zone) | Phase 8 and the router itself
Allocation targets | per alternative, the share of informed users to recommend it to | Phase 8
Decision log | inputs, parameters, chosen policy, outcome, for later replay | Phase 6 database, SUMO replay


### Source table 85
Stage | Job | Reads | Writes
1. Snapshot reader | Pins one rev of the snapshot and incident list; rejects a mixed view | Phase 6 APIs | in-memory view
2. Edge state model | Converts each edge's report into capacity, band, time and exclusion flags (Section 5) | view, static graph | edge table for this rev
3. Policy selector | Maps each confirmed incident to one action: none, advisory, partial, full, restricted (Section 5.4) | edge table, incidents | policy per incident
4. Alternative generator | Builds the local subgraph, finds candidate paths, selects a diverse set (Section 6) | edge table, graph | alternative sets
5. Allocator | Splits the diverted demand over the alternatives within residual capacity (Section 7) | alternative sets, edge table | allocation targets
6. Stability controller | Applies staging, the exit-queue guard, hysteresis and dwell times (Section 8) | previous decision, new proposal | published decision
7. Publisher and logger | Writes the decision and the log; emits an event only on change | decision | Phase 8, database


### Source table 86
Option | What it is | Cost
Node-only graph | one vertex per junction, no turn information | cannot forbid U-turns or right turns across traffic; cannot charge junction delay by movement
Edge-based (line) graph | each directed edge becomes a vertex, and each allowed turn becomes an arc | 3 to 4 times larger, but exact turn restrictions and turn costs


### Source table 87
Road class (OSM highway) | Lanes (default) | v_f (km/h) [T] | C_ref per lane (PCU/h) [E]
primary | 2 per direction | 40 | 1,200
secondary | 1 to 2 per direction | 35 | 900
tertiary | 1 | 30 | 700
residential or service | 1 | 20 | 400


### Source table 88
Code | Policy | Meaning
N | No reroute | no message beyond optional awareness
A | Advisory | tell users about the incident and the time cost; offer alternatives but allocate no target
P | Partial diversion | a measured share of the stream is advised to leave
F | Full diversion | the whole stream is advised to leave; the block is excluded
R | Restricted recommendation | route advice depends on vehicle type or conditions, with a warning


### Source table 89
Incident class | Condition | Action | Edge treatment
Accident | f_width ≤ 0.1 (closed) | F | edge excluded for the incident duration
 | 0.1 < f_width < 1 and r > 1 | P | C_eff = C_ref × f_width, band widened; stay in graph
 | 0.1 < f_width < 1 and 0.8 < r ≤ 1 | A | stay in graph
 | r ≤ 0.8 | N | stay in graph
Stalled vehicle | blocks a lane and r > 1 | P | C_eff = C_ref × f_width
 | shoulder or no capacity loss, or r ≤ 0.8 | N | no change
 | stalled in the only lane (f_width ≤ 0.1) | F | excluded; clearance usually short, so use the short-incident rule below
Congestion without obstruction (demand exceeds capacity, no physical blockage) | queue growing, alternatives with residual margin and gain ΔT above threshold | A or P (small) | no capacity change; this is a load problem and must not be treated as a closure
 | queue stable or alternatives lack margin | N | none
Waterlogging | depth class impassable or confidence high that flow stopped | F for all, or R if two-wheelers and high vehicles differ | excluded or class-restricted
 | passable but slow | R | v_f reduced; capacity by observed discharge
Work zone | scheduled, remaining capacity known | P or F by remaining capacity, planned in advance | capacity from the permit; band narrow (known)


### Source table 90
Concept | Meaning | Treatment in the search
Closed | no usable width, or impassable (water, work zone fully closed) | removed from the graph for the incident duration. Never given a large finite cost: a large finite cost can still be chosen if no other route exists, and it also corrupts the path-length stretch and overlap calculations
Restricted | passable only for some vehicle classes or conditions (waterlogged but passable by high vehicles, a narrow work zone) | kept in the graph for permitted classes; the recommendation text carries the restriction; a separate path set is computed per class where the restriction applies
Degraded | open with reduced capacity or speed | kept, with higher time through the BPR formula with C_eff
Uncertain | low confidence or stale | kept; wider band; lower allocation cap; flagged in the output


### Source table 91
Test | Rule | Why
T1 Stretch | t(P) ≤ σ_max · t(P_1), σ_max = 1.5 [T] | a diversion that is much longer than the best is not followed and costs more than it saves
T2 Shared length | for each chosen Q, shared length / min(l_P, l_Q) ≤ R_max, R_max = 0.5 [T, from Zhang] | removes near-copies; the min makes it symmetric and stricter than Zhang's one-sided ratio
T3 Shared bottleneck | no shared edge or shared turn arc e with residual(e) < κ · D_div, κ = 0.5 [T] | two alternatives may overlap on an edge that can carry the combined flow, but not on one that cannot
T4 Exposure | P avoids excluded edges, edges in a block with its own active incident, and edges within a queue-tail radius of the incident | alternatives must not run into the problem they avoid


### Source table 92
Variant | Difference | Purpose
V0 | Yen only, top K | shows the overlap problem
V1 | Yen + Zhang's R filter (R = 0.5) | reproduces the published method
V2 | V1 + T3 and T4 (proposed) | tests the added tests
V3 | V1 with O = 0.4E + 0.3J + 0.3C instead of R | tests the earlier weighted proposal, with a weight sweep
V4 | penalty method (iteratively inflate edges of the found path) | alternative generator without K-shortest search


### Source table 93
Condition on the alternative's exit block | Action
queue length above q_guard (20 m) [T], or the growing flag set, or ρ_v below 0.5 for 30 s [T] | pause new advice to this alternative immediately; keep existing advice only if the queue is not growing
predicted spill-back time q_len / v_jam below the time to travel the alternative | pause early, before the queue reaches the entrance
clear (no queue, ρ_v above 0.7) for 60 s [T] | allow the alternative back at its stage with a reduced cap (half for the first 2 min)


### Source table 94
Event | Rule
First detection (suspected) | informational only; routing unchanged (Phase 6 rule)
Confirmed (verified) | policy chosen per Section 5.4; stage 1 released; decision published
Contradicted | withdrawn at once; Phase 8 sends a clearing notice
Confidence change within confirmed | no change unless b_ver falls below the confirmation threshold (then treated as fading)
Worsening (f_width falls, r rises, queue grows) | escalate immediately: stronger policy, next stage; no dwell wait
Improving or clearing | de-escalate only after the improvement lasts 180 s [T]; then release in stages (below)
Alternative becomes congested | guard (8.2): pause that alternative; reallocate to others within their caps; if none remain, shortfall branch (Section 14)
Simultaneous incidents | joint allocation (Section 7.6); each incident has its own dwell timer


### Source table 95
Quantity | Value | How
C_ref (3 lanes) | 3,600 PCU/h | 3 × 1,200 (Section 4.3)
Usable-width fraction f_width | 1/3 | Phase 3, one lane open
C_eff | 1,200 PCU/h | 3,600 × 1/3
Approach flow q_in | 2,800 PCU/h | node count
Ratio r | 2.33 | 2,800 / 1,200
Policy | P (partial) | accident row, 0.1 < f_width < 1, r > 1.1


### Source table 96
Route | Time (min) | Stretch vs A | Bottleneck: C_lo, flow | Residual = 0.85·C_lo − v | Verdict
A | 6.0 | 1.00 | 1,650; 700 | 1,402.5 − 700 = 702.5 | chosen first
B | 6.9 | 1.15 | 2,000; 700 | 1,700 − 700 = 1,000 | passes T1 to T4
C | 7.8 | 1.30 | shares an edge with A whose residual is 702.5 | 702.5 < κ · D_div = 0.5 × 1,720 = 860 | rejected by T3 (shared bottleneck)


### Source table 97
Level | Source | What it can establish | What it cannot
L1 Simulation | SUMO on a network built from the same OSM extract, with every edge's flow, speed and queue known exactly | effect of routing choices, allocation, staging and compliance; ablations; all statistical tests | whether SUMO driver behaviour matches Indian mixed traffic (Section 14)
L2 Replay | Phase 6 snapshots and incident logs from the prototype, replayed through Phase 7 offline | latency, stability (flapping), behaviour on real, noisy, partly missing inputs | the effect on traffic, since no one followed the advice
L3 Field | GPS test drives on the original and recommended routes during a staged or real incident, with manual timing | whether advised routes are physically passable and how long they take | any statistical claim: too few runs


### Source table 98
Parameter | Symbol | Start | Range to sweep | Status | How it is set
BPR coefficient | α | 0.15 | 0.10 to 0.60 | [P] default | nightly per-edge fit (Phase 6); SUMO check
BPR exponent | β | 4 | 2 to 6 | [P] default | nightly per-edge fit, bounded
Lane capacity by class | C_ref | Section 4.3 | ±30% | [E] | IRC:106, then node measurements
Free-flow speed by class | v_f | Section 4.3 | ±25% | [T] | night probe speeds
Turn delay | — | 0 to 15 s by type | ×0.5 to ×2 | [T] | SUMO junction behaviour; node approach data
Local subgraph stretch | γ | 1.5 | 1.3 to 2.0 | [T] | covers all feasible paths; run time
Candidate count | K_cand | 12 | 6 to 30 | [T] | where more candidates stop changing the set
Alternatives offered | K | 3 | 2 to 5 | [T] | marginal benefit in SUMO; user comprehension (Phase 9)
Max stretch | σ_max | 1.5 | 1.2 to 2.0 | [T] | compliance versus detour length
Max shared length | R_max | 0.5 | 0.3 to 0.7 | [T, Zhang] | sweep; Zhang et al. report 0.5
Shared-bottleneck factor | κ | 0.5 | 0.25 to 1.0 | [T] | sweep; ablation V1 versus V2
Target utilisation (incident block) | u_tgt | 0.9 | 0.8 to 1.0 | [T] | queue versus diversion volume
Max utilisation (alternative) | u_max | 0.85 | 0.7 to 0.95 | [T] | alternative congestion rate in SUMO
Logit scale | θ | 4 | 1 to 10 | [P] (Zhang), scale [T] | fit to observed route split in SUMO with known guidance
MSA iterations | — | 5 | 3 to 10 | [T] | change in x below 5%
Default-edge factor | g_def | 0.5 | 0.3 to 1.0 | [T] | error of default capacity vs node-measured
Response range | ρ_lo, mid, hi | 0.2, 0.4, 0.7 | 0.1 to 0.9 | [T] | swept in SUMO; pilot data
Policy thresholds | r for A, P | 0.85, 1.1 (enter) | ±0.1 | [T] | scenario sweeps; false-trigger rate
Gain threshold (congestion) | Δ_min | 90 s | 30 to 180 s | [T] | avoids diverting for small gains
Closure threshold | f_width | 0.1 | 0.05 to 0.2 | [T] | closed versus open-with-restriction in SUMO
Dwell time | — | 120 s | 60 to 300 s | [T] | flap count versus responsiveness
Clear hold | — | 180 s | 60 to 300 s | [T] | second-queue rate after withdrawal
Exit-queue guard | q_guard | 20 m | 10 to 40 m | [T] | against ground-truth queues in SUMO
Stage-open utilisation | — | 0.6 | 0.4 to 0.8 | [T] | queue on alternatives versus speed of diversion
Jam-wave speed | v_jam | 15 to 20 km/h | — | [P] from memory | verify; or measure from node queue growth


### Source table 99
# | Limitation | Consequence for Phase 7
L1 | Overlap is a one-sided shared-length ratio only; a short shared choke point is invisible to it | T3 adds a capacity test on shared elements
L2 | R = 0.5 is picked without a shown sweep | R_max is swept (Section 11)
L3 | θ = 4 on a cost of unstated units | scale-free logit with calibration (Section 7.3)
L4 | Logit shares ignore capacity; nothing stops an alternative exceeding its capacity | water-filling cap (Section 7.4)
L5 | Guidance is time-triggered (an operator sets the start), not triggered by a verified detection | Phase 6 confirmation triggers routing
L6 | Only two scenarios, both on a freeway; no work zone, water, demand-only congestion or multiple incidents | decision table per class (Section 5.4); scenario set (Section 16.2)
L7 | Compliance appears only inside the logit; no compliance sweep, no reach limit | ρ range and a compliance sweep
L8 | Results are shown as charts; no repeated seeds, confidence intervals or statistical tests are reported in the text I read | repeated seeds and tests (Section 16.4)
L9 | Typo-level inconsistency: Table 3 gives incident duration as 60 (s) while the text says 60 min | acknowledged when the experiment is described; do not cite the duration unqualified
L10 | Detector data come from simulated loops at 300 s; no sensing error, latency or missing data | Phase 6 snapshot at 10 s with a band and age; degraded-input scenarios
L11 | No hysteresis or stability analysis for guidance that changes every 5 min | Section 8.3
L12 | Dijkstra and Yen are described but computational cost is not reported | measured in Section 16


### Source table 100
Approach | Optimality | Diversity | Complexity (typical) | Scalability | Dynamic updates | Urban suitability | Multi-incident | Feasibility here
Dijkstra (Dijkstra 1959) | exact shortest | none (one path) | O(m log n) | good | recompute is cheap | good | unaware | trivial, but one route only
A* (Hart, Nilsson, Raphael 1968) | exact with admissible heuristic | none | usually faster than Dijkstra | good | cheap | good; heuristic needs a lower bound on time (free-flow time) | unaware | easy; Zhang found it best on network flow
Yen (1971) | exact K loopless | low: top K often near-copies | O(K n (m + n log n)) | fine on a local subgraph, heavy on a city graph | recompute | good | unaware | easy; implemented in common libraries
Eppstein (1998) | K shortest, loops allowed | low | O(m + n log n + K) | very good | static | poor if loops are returned | unaware | fast but not directly usable for drivers
Limited-overlap kSPwLO (Chondrogiannis et al. 2020) | exact algorithms (OnePass, MultiPass) and heuristics | explicit | exponential worst case for exact; heuristics faster | needs heuristics on large graphs | recompute | good | unaware | feasible on a local subgraph
Penalty and plateau (Paraskevopoulos and Zaroliagis 2013; Abraham et al. 2013) | heuristic | good; designed to give different routes | a few Dijkstra runs | very good | recompute | good | unaware | easy; strong candidate
Diversity-constrained (this design) | greedy; first exact, rest best feasible | constraints T2 to T4 | Yen cost plus O(K_cand K ℓ) | fine on subgraph | recompute | good | joint allocation | proposed
ACO | heuristic, no guarantee | emergent | depends on iterations | poor at small time budgets | slow to reconverge | uncertain | unaware | excluded from the core (Section 12.4)
Multi-objective / Pareto | set of Pareto routes | by objectives | can be large | poor | costly | good | unaware | needs objective weights; deferred
Dynamic traffic assignment (DTA) | equilibrium over time | via assignment | very heavy | poor without OD data | heavy | good | native | not feasible without OD demand; used only as a simulation reference


### Source table 101
Candidate contribution | Why it may be new | Evidence needed | Status
Routing driven by verified, uncertain, edge-derived capacity bands (C_eff with lo and hi, confidence, age) rather than detector flows or an assumed capacity loss | Published guidance papers I read use assumed or simulated capacity reductions (Zhang: 0.35 and 0). A band with provenance feeding the allocation cap is not something I found | SUMO runs showing the band-based cap reduces alternative overload versus a point-estimate cap | claim to be tested
Incident-class policy with an explicit "do nothing" and "restricted" action, including demand-only congestion | Zhang et al. and the overlap paper assume the incident is a closure; I did not find a decision table of this kind | ablation: one-policy-fits-all versus class policy | claim to be tested
Shared-bottleneck constraint (T3) instead of a length-only or weighted-sum overlap | related to bottleneck-aware routing, but I did not search this literature exhaustively | V1 versus V2 versus V3 | claim to be tested
Exit-queue guard from a monitored exit block | derived from Hasini's work | ablation against staged release without the guard | claim to be tested
Integration with privacy-preserving edge verification | system-level, not an algorithm | the full system comparison | system claim


### Source table 102
Field | Meaning
decision_id, incident_id, rev | identity and the snapshot used
policy | N, A, P, F or R, with reason_code
valid_from, valid_until | validity; valid_until is the next decision time, not a clearance forecast
alternatives[] | route id, edge list as GeoJSON, time, stretch, residual margin, confidence, stage, release state
allocation[] | informed-flow share per alternative (a ratio of the informed stream, not a promise of arrival)
restrictions[] | edge, vehicle class, condition (waterlogged, work zone)
shortfall | PCU/h not absorbed by the alternatives, and a flag
confidence | minimum along the bottleneck edges, with a reason if low


### Source table 103
Case | What goes wrong | Response
No alternative | all candidates fail T1 to T4, or the rejoin node is unreachable | return policy A with an explicit "no alternative" reason; never route over a closed edge; tell Phase 8 to give only the incident information
Shortfall | alternatives cannot absorb D_div | allocate only to the caps; report shortfall; do not raise caps to fit; queue at the incident is accepted and reported
Alternative congests after release | exit queue or utilisation above u_max | guard pauses it (Section 8.2); reallocate to others; if none, shortfall branch
Rat-run overload | traffic enters a low-class road | class eligibility rule, lower cap, staged release, exit guard
Capacity estimate wrong (C_eff too high or low) | wrong policy or cap | band and C_lo in the cap; hysteresis; feedback from realised flows; later snapshots correct it
Compliance very different from ρ | alternatives under- or over-used | cap at ρ_hi; realised-flow feedback (fast down, slow up)
Unmonitored edges on an alternative | queue invisible | g_def, unverified flag, lower cap; reported as a coverage limit
Stale or missing snapshot | Phase 6 not publishing | keep the last published decision for up to 60 s [T]; afterwards withdraw to policy A with the incident information only; never invent capacity
Incident contradicted or fading | advice may be wrong or unnecessary | immediate withdrawal on contradiction; staged withdrawal on fading (Section 8.3)
Two incidents interact | alternatives of one lie in the other | joint allocation and T4 exposure rule
Surge after clearing | diverted traffic returns together | staged withdrawal; hold while the queue persists
Waterlogging with uncertain depth | passability unknown | policy R with a low-confidence flag; exclude for vehicle classes at risk; no claim of safe passage
Map error (wrong one-way, missing turn ban) | advice an illegal or impossible route | the L3 field check on the corridor; an operator can mark an edge as excluded in a patch file; reports from users (Phase 9) can flag it
Routing service down | no decisions | withdraw to Phase 6 information only; restart is stateless (Section 3)
Over-trust of the model | confident wrong advice | every alternative carries confidence and a reason; no message states a time as certain


### Source table 104
ID | Scenario | Variation
S1 | Accident, one of three lanes blocked | f_width = 0.67; duration 20 and 40 min
S2 | Accident, two of three lanes blocked | f_width = 0.33
S3 | Accident, full closure | f_width = 0
S4 | Stalled vehicle | short (2 min) and long (15 min)
S5 | Congestion without obstruction | demand surge, no capacity loss
S6 | Waterlogging | segment closed to all, and passable only for high vehicles
S7 | Maintenance (work zone) | scheduled one-lane closure with known duration
S8 | Multiple incidents | two on one corridor; two independent
S9 | Changing severity | accident worsens then clears; confidence falls then recovers
S10 | False detection | a suspected incident that is contradicted; and a confirmed one reported late
S11 | Rising demand | demand scaled by 1.0, 1.15, 1.3
S12 | Compliance sweep | ρ = 0.1, 0.3, 0.5, 0.7, 0.9
S13 | Degraded sensing | node coverage 100%, 50%, 20% of blocks; C_eff noise ±20%; 30 s delay


### Source table 105
ID | Method | Source
B0 | No guidance | reference
B1 | Dijkstra shortest path, single route, recomputed on the updated costs | classical
B2 | A* single route (free-flow time heuristic) | Hart et al.
B3 | Yen top-K, logit split, no overlap control | Yen
B4 | Yen + shared-length filter (R = 0.5), logit | Zhang's filter without the rest
B5 | Zhang reproduced: B4 with θ = 4, 5 min time-triggered updates, BPR α = 0.15 β = 4 | Zhang et al. 2024
B6 | Staged rerouting with one alternate and exit guard | Hasini
P | Proposed: class policy, T1 to T4, capped allocation, staging, hysteresis | this phase
ACO | ant colony baseline (optional) | as in Zhang


### Source table 106
Metric | Definition
Average travel time | mean over completed trips (s)
Total travel time | sum over all vehicles (veh·h), including those still in the network at the end, so queues are not hidden
Reliability | travel-time buffer index, TBI_j = (t_0.95,j − t_j)/t_j^f, per section and VKT-weighted for the network, as in Zhang et al.
Delay | travel time above free-flow time
Throughput | vehicles arrived per hour
Queue | maximum and mean queue length (m) on the incident block and on each alternative
Alternative congestion | share of time any alternative's edge has speed ratio below 0.5 or utilisation above u_max; time to first congestion
Overlap and diversity | mean pairwise shared-length ratio; number of shared edges with residual below κ·D_div; mean dissimilarity 1 − R
Utilisation | flow/capacity on alternatives (mean, 95th percentile)
Stability | number of changes in published advice per incident; time to first advice
False diversion | PCU diverted under contradicted or short incidents
Computation time | milliseconds per decision, median and 95th percentile, on the target server
Robustness | spread of the above under S11 to S13


### Source table 107
ID | Removal | Question
A1 | capacity cap | does the cap prevent alternative overload?
A2 | shared-bottleneck test T3 | does T3 beat the length-only filter?
A3 | exit-queue guard | what does the guard add to staging?
A4 | staging | what does staged release add?
A5 | hysteresis and dwell | how many flaps without it?
A6 | class policy (always full diversion) | does "do nothing" and "partial" help?
A7 | band (use C_eff instead of C_lo) | does the pessimistic bound help?
A8 | weighted overlap O = 0.4E + 0.3J + 0.3C, with a weight sweep | is the earlier formula better than T2 + T3?
A9 | node-measured capacity (use defaults only) | how much does edge sensing add?


### Source table 108
Area | Setting
Placement | server-side service, one process, reads Phase 6 snapshot revisions; local subgraph per incident
Graph | OSM extract, directed multigraph, split at block boundaries; edge-based (line) graph for search; patch file for corrections
Static defaults | Section 4.3 table, replaced by IRC:106 and then by node measurements
Edge time | BPR (α 0.15, β 4, per-edge fit when valid), floored by observed speed; over-capacity branch with queue wait; closed edges removed
Capacity use | C_eff for time; C_lo for residual; u_max 0.85; u_tgt 0.9
Policies | N, A, P, F, R per the decision table; thresholds r 0.85 and 1.1 (enter), 0.75 and 0.9 (leave); closure f_width 0.1; short-incident cap at A
Candidates | Yen on the local subgraph, K_cand 12, γ 1.5
Selection | T1 stretch ≤ 1.5; T2 shared length ≤ 0.5 of the shorter path; T3 shared-bottleneck factor κ 0.5; T4 exposure; road-class eligibility; relaxation of T2 only
Alternatives | K = 3
Choice model | scale-free logit, θ 4
Allocation | water-filling cap, MSA 5 iterations; ρ range 0.2 / 0.4 / 0.7; cap at ρ_hi
Staging | release by residual order; stage-open utilisation 0.6 for 30 s
Exit guard | queue 20 m or growing or ρ_v < 0.5 for 30 s to pause; 60 s clear to resume at half cap for 2 min
Stability | dwell 120 s; share change 15 points; clear hold 180 s; staged withdrawal at 60 s intervals
Unverified edges | g_def 0.5; class below tertiary a further 0.5
Safety | exclusion list that cannot be overridden; single low-confidence edge capped at A
Output | decision record (Section 13), events on change only
Logging | per decision, edge-level only, no individual trajectories
Evaluation | SUMO scenarios S1 to S13, methods B0 to B6, P and ablations A1 to A9, at least 20 paired seeds, Wilcoxon with Holm


### Source table 109
# | Question | Options | Recommendation and what decides it
U1 | Study area for the prototype and SUMO network | one corridor near the college; a larger district | one corridor with at least two plausible alternatives, chosen with the node placement of Phase 1; you must confirm the location
U2 | Candidate generator | Yen; penalty method; plateau | Yen first; switch only if SUMO shows an equal result at lower cost
U3 | Overlap rule | length-only R; R + T3 (proposed); weighted O | R + T3 as the main method; weighted O only as ablation A8
U4 | Path-choice model | logit; deterministic split; learned from data | logit; re-estimate θ from pilot data if any
U5 | Reach and compliance in the pilot | assume; measure; deliver through other channels | measure, and report the limit (Section 7.5); depends on Phases 8 and 9
U6 | Weather and waterlogging inputs | node-only evidence; external rainfall data | node-only in the prototype; confirm whether Phase 3's waterlogging class has enough accuracy to drive policy F
U7 | Origin-destination information | none (current); aggregated phone-less estimate | none; revisit if shortfalls prove common
U8 | Handling of destination-in-block traffic | ignore (current); estimate | ignore for now and log the realised diversion rate
U9 | Emergency-vehicle priority | later extension | out of scope; keep exclusion list hooks
U10 | Server stack for routing (Q47) | NetworkX in Python (simple, enough for subgraph size); a routing engine (OSRM, Valhalla, GraphHopper) | NetworkX for the prototype because the cost model changes per edge every 10 s and engines assume mostly static graphs; confirm with a timing test
U11 | Weights of any composite term | none; calibrated | none in the main method
U12 | Real-world validation | none beyond L2 and L3; instrumented pilot | L2 and L3 only; say so in the paper


### Source table 110
Scenario | Controlled variables | Measurements
Incident class | Accident, stall, congestion-only, waterlogging, road works, clearance | Class P/R/F1, false alarms/hour, detection/verification delay
Capacity loss | 0/25/50/75/100% loss; partial/full closure | Capacity MAE, policy correctness, route cost
Demand | Low/medium/peak; mixed vehicle classes | Travel time, delay, throughput, queues, TTI
Path diversity | K=3/5/7; overlap 0.5/0.7/0.8 | Overlap, stretch, residual margin, route diversity
Dynamic events | Multiple incidents, changing severity, stale data, jitter/loss | Revision churn, recovery, spillback
Alerts/mobile | Path A/B, background, GPS error, expiry, duplicate pushes | Target precision, receipt/display latency, battery/hour
Hardware | Day/night/rain; sustained one-hour run; 15 fps target | P50/P95 latency, FPS, CPU/RAM/temp/power, dropped frames


### Source table 111
Metric | Definition
Precision | TP/(TP+FP)
Recall | TP/(TP+FN)
F1 | 2PR/(P+R)
False-positive rate | FP/(FP+TN)
False alarms/hour | false-positive incident events / monitored camera-hours
MAE | (1/n)Σ|y−ŷ|
Travel-time index | T_peak/T_freeflow
Total system delay | Σ_i(T_i−T_i,freeflow)
Route overlap | shared directed-edge length / min(route lengths)
Capacity utilisation | assigned diverted demand / residual capacity; feasible value ≤1


### Source table 112
Decision area | Final selection | Status
System architecture | Edge perception at each node; central server performs incident verification, network state, routing, traffic allocation and alert orchestration. | LOCKED
Monitoring unit | Directed road block / carriageway segment. Lane effects appear as block capacity degradation; no lane-level tracker in this prototype. | LOCKED
Physical node | Raspberry Pi 5 (8 GB) + Hailo-8L (13 TOPS), one wired PoE IP camera, HLK-LD2451 radar as corroborating sensor, 4G router uplink. | LOCKED
Audio | Microphone and audio classifier disabled in the baseline prototype. Keep an optional interface only; do not buy or integrate audio hardware now. | LOCKED
Primary detector | YOLOv8s, 640-pixel inference input, INT8 Hailo deployment; YOLOv8n is the performance fallback. Benchmark before claiming FPS. | LOCKED
Tracker | ByteTrack as the primary tracker. BoT-SORT is the only required tracking ablation; do not add appearance/Re-ID complexity to the baseline. | LOCKED
Incident scope | Core: congestion, stalled vehicle, road obstruction/works. Stretch: waterlogging. Collision/accident: suspected-event flag only; no autonomous high-confidence accident declaration without independent corroboration or operator review. | LOCKED
Sensor fusion | Hasini-style weighted evidence rule is the primary, explainable baseline. Log-odds fusion is an optional research ablation, not the production path. | LOCKED
Capacity | Prefer observed queue-discharge capacity; use usable-width obstruction estimate as a secondary correction; use a conservative calibrated prior when unobserved. Never claim free-flow volume equals capacity. | LOCKED
Node runtime | One edge-application container with internal modules; host-managed Hailo driver, systemd, time sync and watchdog. Do not split every model into a separate container. | LOCKED
Offline behaviour | Durable local queue and three connectivity states. C1 peer evidence may be attached as provisional evidence; it cannot independently trigger routing or driver alerts. | LOCKED
Transport | Mosquitto MQTT 5 over mutual TLS, JSON envelope, QoS 1 for important records, deduplication and application-level acknowledgements. No Protocol Buffers or WebSocket fallback in v1. | LOCKED
Central server | Python FastAPI modular monolith; PostgreSQL + PostGIS; one local x86 machine for the demonstration; Docker Compose. No Redis/TimescaleDB until measurement justifies it. | LOCKED
Neighbour verification | Centralised verification is authoritative. Hasini's neighbour evidence is retained as the baseline evidence mechanism; the proposed log-odds variant is an ablation only. | LOCKED
Routing | Snapshot-based directed graph, hybrid measured-speed/BPR cost, Yen loopless K paths, limited-overlap filtering, capacity-capped allocation, staged release and exit-queue guard. | LOCKED
Alerts | FCM for Android and APNs/FCM bridge for iOS; push is best-effort and carries a revisioned wake-up payload. HTTPS fetch is authoritative. No SMS or roadside beacon in v1. | LOCKED
Mobile privacy | No account required. Path A uses coarse regional push plus on-device location/geofence filtering. Path B is opt-in, trip-scoped, revocable and auto-expiring. | LOCKED
Evaluation | SUMO network-scale simulation plus separate real-video perception tests and hardware-in-the-loop integration. SUMO ground truth is evaluator-only. | LOCKED
Research claim | Contribution is the integrated privacy-preserving edge-to-server pipeline and the experimentally evaluated capacity-aware, verified, staged routing/alert policy—not a claim of outperforming Google Maps/Waze. | LOCKED


### Source table 113
Period | Build focus | Exit criterion
Week 1 | Freeze interfaces and data contracts; prepare Pi/Hailo OS; camera ingest; detector export and Hailo smoke test; create virtual-node simulator; create Git repo and reproducible environment. | Pi receives camera frames; model runs; a signed sample JSON report is generated; virtual node can publish the same schema.
Week 2 | Complete tracking and block-level metrics; implement congestion/stall rules; radar adapter if regulatory and technical gate passes; local durable queue; Mosquitto mTLS and ACLs. | Annotated replay produces measurable tracks/state; node buffers during broker outage and resends without duplicate storage.
Week 3 | Implement FastAPI ingest, verification, incident lifecycle, PostgreSQL/PostGIS, road graph, routing engine, alert campaign API; run SUMO through TraCI. | Synthetic incident flows from node/virtual node to verified incident and route decision on a fixed snapshot; routing baselines run.
Week 4 | Implement alert push proof-of-concept, end-to-end tests, fault injection, calibration, metrics and demonstration script. Mobile app full UX remains a later workstream. | One end-to-end controlled event reaches a test phone; all phases emit traceable IDs/timestamps; test report records pass/fail and measured latency.


### Source table 114
Workstream | Primary responsibility | Required interface
Edge perception and hardware | Camera/Hailo setup, YOLOv8s/n, ByteTrack, data collection, calibration, device benchmarking. | Per-block ObservationReport with units, timestamps, quality and model versions.
Traffic intelligence and verification | Block states, incident evidence, capacity estimation, neighbour evidence, server verification lifecycle. | IncidentReport, SensorHealth, VerifiedIncident and CapacitySnapshot.
Routing and simulation | Road graph, travel-time model, Yen K paths, overlap, allocation, exit guard, SUMO/TraCI scenarios and metrics. | RoutingDecision with snapshot revision, candidate paths, allocations, guard reasons and expiry.
Integration and mobile/alerts | MQTT security/schema, FastAPI APIs, alert campaigns, Flutter client, privacy/permissions, end-to-end tracing. | Versioned API/message contracts, campaign payload and app delivery/display telemetry.


### Source table 115
Parameter | Prototype starting value / rule | Treatment
Detector input | 640 px; YOLOv8s INT8 primary; YOLOv8n fallback | Fixed baseline; benchmark actual pipeline.
Processing cadence | 15 FPS target | Measured acceptance target; reduce only with logged justification.
Traffic update | 10 s state snapshot; immediate event/state transition report | Fixed initial cadence; measure bandwidth and freshness.
Server snapshot | 10 s revisioned capacity snapshot | Fixed initial cadence; one revision per routing run.
Incident confirmation | Belief ≥0.80 plus fresh neighbour support; edge-of-network requires independent modality/operator | Calibration candidate; never bypass evidence requirement.
Observation freshness | Node event time within 120 s of server receipt; reject older sequence/state | Initial protocol guard; monitor clock health.
Routing alternatives | K=5; stretch ≤1.50; directed-length overlap ≤0.70 | SUMO calibration parameters.
BPR | α=0.15, β=4 only as baseline comparator | Calibrate by road class; do not call India-specific.
Reroute stability | Material update thresholds and dwell/hysteresis from Phase 7 appendix | Calibrate; hard safety closure immediate.
App route sampling | 15 s stationary, 5 s slow/urban, 2 s fast during opt-in trip | Battery and accuracy test; not used in Path A.
Retention | Raw video not uploaded; local optional clips max 14 days; no location history after trip expiry | Institution-approved privacy policy may shorten it.
SUMO seeds | 10 exploratory; 20 headline paired runs where feasible | Report exact count and uncertainty.


### Source table 116
Gate | Required action | Default if not satisfied
Site and mounting | Obtain written permission; survey field of view, height, tilt, power, weather exposure and camera privacy boundary; save calibration sheet. | Bench/campus private-property test only; no public-road installation.
Radar compliance | Confirm exact LD2451 module documentation, radio approvals and local rules with vendor/institution. | Disable radar in outdoor operation; camera-only pipeline with lower confidence.
Power and network | Measure Pi+Hailo+camera/router power; test the chosen SIM's signal, NAT idle timeout and daily data use. | Use lab Ethernet/Wi-Fi for software demo; no claim of field connectivity.
Data collection | Obtain consent/approval, define retention, blur faces/plates before any external sharing. | Use public/licensed datasets and synthetic/recorded test data already lawfully available.
Cloud cost | Ask supervisor before provisioning a paid VM or paid mapping/API service. | Run local x86 server and local network demo.
Institutional approval | Confirm demonstration, publication, privacy and IEEE submission requirements with supervisor. | Do not claim formal approval or publication acceptance.