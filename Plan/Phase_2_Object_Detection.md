# Phase 2 — Dataset and Object Detection

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Primary detector YOLOv8s, 640 input, INT8 Hailo deployment; YOLOv8n fallback. ByteTrack primary; BoT-SORT required tracking ablation. Eight classes: car, two_wheeler, auto_rickshaw, bus, truck, bicycle, person, animal. A motorcycle/scooter plus rider is one two_wheeler box; do not separately label rider as person. Waterlogging segmentation is stretch-only.

**Primary responsibility.** Aditya (primary); Lokesh (dataset/training support); Sumith (annotation QA).

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Primary detector YOLOv8s, 640 input, INT8 Hailo deployment; YOLOv8n fallback. ByteTrack primary; BoT-SORT required tracking ablation. Eight classes: car, two_wheeler, auto_rickshaw, bus, truck, bicycle, person, animal. A motorcycle/scooter plus rider is one two_wheeler box; do not separately label rider as person. Waterlogging segmentation is stretch-only.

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
Primary detector YOLOv8s, 640 input, INT8 Hailo deployment; YOLOv8n fallback. ByteTrack primary; BoT-SORT required tracking ablation. Eight classes: car, two_wheeler, auto_rickshaw, bus, truck, bicycle, person, animal. A motorcycle/scooter plus rider is one two_wheeler box; do not separately label rider as person. Waterlogging segmentation is stretch-only.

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
Primary detector YOLOv8s, 640 input, INT8 Hailo deployment; YOLOv8n fallback. ByteTrack primary; BoT-SORT required tracking ablation. Eight classes: car, two_wheeler, auto_rickshaw, bus, truck, bicycle, person, animal. A motorcycle/scooter plus rider is one two_wheeler box; do not separately label rider as person. Waterlogging segmentation is stretch-only.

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
Phase 3 receives stable track-ID scope, class map, pixel/world coordinate transforms, speed units, count-line direction, confidence and quality flags.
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
**Primary / supporting:** Aditya (primary); Lokesh (dataset/training support); Sumith (annotation QA).

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

EdgeTraffic Guard — Phase 2: Edge Perception

Nov 30, 2026 · @Aditya Kalla

1. Objective, scope and role in the system

Decision in one line: one shared YOLOv8s-class detector, fine-tuned on Indian mixed-traffic data and compiled to INT8 for the Hailo-8L, plus a ByteTrack-class tracker on the Pi CPU, produce every per-vehicle quantity that Phase 3 needs; waterlogging and work zones use a second small segmentation network run at 1–2 fps; and stationary-vehicle, speed and queue measures come from rules over tracks, not from extra neural networks. You asked that tasks not each get their own model, and this layout follows that.

Legend. [P] published by a source I opened, [E] my estimate, [T] a target or test to confirm on your hardware. Where a number is borrowed from a different model (for example a YOLO26 benchmark standing in for YOLOv8), it is flagged as a proxy.

Scope. Detection, classification into a small set of Indian road classes, tracking, the fine-tuning and quantisation workflow, Hailo deployment, the segmentation model for water and work zones, robustness to night, rain, glare and fog, and the evaluation of all of these. Out of scope here: deciding what counts as a stalled vehicle, congestion or an accident, sensor fusion and capacity estimation (Phase 3), and container and process layout (Phase 4).

Dependencies. Phase 1 fixes the 640 px  input, the 15 fps budget and the Hailo-8L timing in its section 3. Phase 3 consumes the tracks and measures defined in sections 7 and 8, and Phase 4 packages the processes drawn in section 2.

2. Role in the system and pipeline

Phase 2 turns each camera frame into tracked vehicles and a water share, and hands calibrated measures to Phase 3. A single detector and tracker serve every vehicle measure (flow, speed, density, queue, time stationary), so the accelerator is not duplicated per measure. The segmenter runs in a slow lane at 1–2 fps because water changes over minutes, not frames. A quality monitor watches the frame itself and tells downstream phases when the camera cannot be trusted.

3. Object classes and datasets

Decision: detect eight classes, treat a motorcycle and its rider as one "two_wheeler" object, start from COCO weights, adapt on public Indian and roadside-view data, and finish with a few thousand frames labelled from your own camera. No public dataset I could verify combines Indian vehicles with an elevated roadside CCTV view, so your own site data is not optional.

Class map

Merging rider and motorcycle avoids counting one vehicle twice, gives the tracker one stable box, and matches how Phase 3 counts vehicles. Extended classes (traffic cone, barricade) are added only if you find or label enough examples for the work-zone goal. The IDD page I read says it has 13 classes but lists 12, and the list shows neither motorcycle nor animal, so check the actual label files before relying on either (IDD page).

Datasets

Viewpoint and domain gap. IDD trains the network on Indian vehicle appearance, but from a vehicle at eye height. Your camera looks down from about 6 m, which changes vehicle shape and overlap. UA-DETRAC supplies that viewpoint but not the vehicles. The training sequence in section 5 therefore uses each source for what it is good at, and ends on your own frames.

Own-data plan [E]. Record 1080p clips in labelled collection mode across morning, afternoon, evening, night, and at least two rain events. Sample about one frame every 2 s from each clip to avoid near-duplicates, aiming for 2,000–3,000 labelled frames including at least 300 night and 200 rain frames. Pre-label with a large pretrained detector and correct by hand in CVAT or Label Studio, which is usually several times faster than labelling from scratch. Hold out entire sessions (and later, entire sites) for testing, never random frames.

4. Detector selection

Decision: YOLOv8s at 640×640, INT8, as the primary detector, with YOLOv8n as the speed fallback. It has the best-documented Hailo-8L path, the smallest quantisation loss in the sources I read, and enough accuracy headroom over the n model for small two-wheelers.

Candidates (Hailo Model Zoo figures, 640×640, COCO) (Hailo Model Zoo, Hailo-8L detection page). I read these numbers through a mirror of that page, and the text I received did not name the device, so treat the fps as indicative. [P]

Why YOLOv8s. Its quantisation loss is 0.6 mAP, and Ultralytics reports about 100% mAP50 retention for YOLOv8n on Hailo-8L. Export is supported for YOLOv8, YOLO11 and YOLO26 detection, INT8 only, with a free Hailo Developer Zone account for the compiler (Ultralytics Hailo docs). [P] The s model gains about 7.6 mAP over the n model at about 28.6 GOPs against 8.7.

Why not the others

YOLO11s: about 1.5 mAP better on COCO, but Ultralytics says its attention blocks are more sensitive to INT8 quantisation, and the Model Zoo loss is 0.8. Keep it as one ablation, not the baseline.

YOLO26: the newest, and the one the third-party Hailo benchmark used, but Ultralytics reports about 93% mAP50 retention for the n model on Hailo-8L and advises lowering the confidence threshold. Too new to make the baseline.

YOLOv10 and RT-DETR: the Ultralytics export rejects them, so they would need a different toolchain.

YOLOv8m: 50.8 fps in the Zoo, and 19.9 fps end to end for a medium YOLO26 in the third-party test (Dubinsky). That leaves no room for a second network at 15 fps.

YOLOv6n: fastest, but 32.5 mAP and the largest quantisation drop (1.8) in this table.

YOLOX-S: keep as the licence-safe fallback (YOLOX is Apache-2.0 to my knowledge, unverified).

Licence. Ultralytics models are, to my knowledge, AGPL-3.0, which is fine for a course project but obliges you to publish source if you ever distribute a product built on them [E, verify at ultralytics.com/license].

Speed reality check. The Zoo's 110 fps for YOLOv8s is accelerator throughput. The third-party test measured 41.8 fps end to end for a small YOLO26 on the same chip class, because host-side image preparation and box decoding cost CPU time (a different model, so only a proxy). Plan for about 30–40 fps end to end [E] for YOLOv8s on the Pi, against the 15 fps you need. That leaves headroom for the tracker and the segmentation network, and the benchmark in section 11 must confirm it.

Frame-time budget at 15 fps (66.7 ms) [E, to be measured]. Crop and resize 3–5 ms; Hailo inference 10–22 ms; box decoding and NMS on CPU 2–6 ms; tracking 1–3 ms; measures under 1 ms. These run as pipelined threads, so throughput is set by the slowest stage rather than the sum.

5. Training and fine-tuning plan

Decision: fine-tune, do not train from scratch. Three stages: COCO-pretrained YOLOv8s, then adaptation on Indian and elevated-view public data, then a short, low-learning-rate pass on your own site data. Train at the same scale the Pi will see, which means road-region crops resized to 640, not whole frames.

Stages

Stage A, Indian vehicles. Start from COCO weights. Train on IDD-Detection with labels remapped to the eight classes (rider and motorcycle merged). Subsample frames from video-like sequences so near-duplicates do not dominate.

Stage B, viewpoint. Add UA-DETRAC frames (about one in ten) mapped to car, bus and truck so the network learns the elevated view. Do not let it overwrite the two-wheeler and auto-rickshaw classes: sample batches class-balanced, and watch per-class recall.

Stage C, your site. Fine-tune on your own labelled frames with the first 10 backbone layers frozen and a lower learning rate. This stage matters most for accuracy at your pole.

Starting hyperparameters (Ultralytics-style, [E])

Loss. The YOLOv8 family uses a box loss built on CIoU plus distribution focal loss, and binary cross-entropy for classes. No change is proposed; the choice matters less than data quality here. [P, Ultralytics design]

Augmentation for Indian conditions [E]. Beyond the defaults (colour jitter, scale, flip): random gamma and brightness drops for night, ISO noise, JPEG compression to imitate camera bitrate, motion blur, synthetic rain streaks, fog, and sun-flare or headlight bloom (for example with the Albumentations library). Apply them at moderate probability and validate each on a held-out condition set; an augmentation that does not raise night or rain recall is dropped.

Scale-matched training. Deployment feeds a road-region crop shrunk to 640 wide. Training should therefore take random crops of full frames at that same scale, so a two-wheeler at 23 m looks the same to the network in training and on the Pi.

Class imbalance. Two-wheelers will dominate and auto-rickshaws, buses and animals will be rare. Oversample rare classes, report per-class AP, and never rely on mAP alone.

Compute. A free Kaggle or Colab T4 is enough in principle. I estimate roughly 5–10 minutes per epoch on about 20,000 images, so 100 epochs is about 8–16 GPU-hours, split over several sessions with checkpoints [E]. Use your college GPU if available.

Splits. Train, validation and test are separated by recording session and, where possible, by site. The test set is touched once at the end.

6. Hailo deployment

Decision: export the fine-tuned weights through the Ultralytics Hailo path, compile for hailo8l on a Linux x86_64 machine with the Hailo Dataflow Compiler, quantise to INT8 with at least 1,024 in-domain calibration images, and verify accuracy on the device before trusting it. Ultralytics states that Hailo export is INT8-only, each HEF is built for one fixed input size and one device, FP16 and FP32 are not supported, and compilation cannot run on the Pi (Ultralytics Hailo docs). [P]

Workflow

Train and select a float checkpoint; record float mAP on the test set.

Build the calibration set: 1,024–2,048 frames from your own camera at deployment crop and scale, covering day, night, rain and glare in proportion to what you expect. Ultralytics warns that out-of-domain calibration reduces accuracy.

Export with format="hailo" and name="hailo8l" on Linux x86_64 (a laptop with Ubuntu or WSL2, or a free cloud notebook). The Dataflow Compiler 3.x wheel needs a free Hailo Developer Zone account.

Collect the outputs: the .hef file, metadata.yaml, and nms_config.json for detection models.

Copy to the Pi and run with HailoRT.

Re-measure mAP on the same test set using the on-device outputs. Proposed acceptance [T]: at most 1.5 points of mAP50 lost against float, and at most 2 points of recall lost for two_wheeler and auto_rickshaw. If it fails, change the calibration set first, then try quantisation-aware options in the compiler, then drop to a different architecture.

Runtime layout on the Pi. Use Python with the HailoRT asynchronous API and a threaded pipeline: capture/decode thread, preprocessing thread, inference callback, post-processing and tracking thread. The Hailo examples repository offers ready GStreamer pipelines for detection, instance segmentation and depth, but it is marked outdated in favour of the newer hailo-apps project, its README does not name its tracker, and it lists USB and Pi-camera inputs but not RTSP (hailo-rpi5-examples). I therefore recommend your own Python pipeline for transparency, using those examples as reference. [P for the repo contents, E for the recommendation]

Two networks on one chip. HailoRT can time-share the accelerator between networks through its model scheduler, which I recall but have not verified from a source I opened, so check it in the Hailo documentation before relying on it [E]. Run the detector at 15 fps and the segmenter at 1–2 fps; at an assumed 15–25 ms per segmentation frame that adds roughly 3–5% accelerator time [E].

Host-side work that costs CPU. Cropping and resizing, letterbox padding, decoding the network's box tensors (or reading NMS output when on-chip NMS is configured through nms_config.json), and mapping boxes back to full-frame and then to ground coordinates. Keep every transform invertible and versioned with the calibration file from Phase 1, so a changed crop or lens cannot silently shift positions.

Thresholds. Evaluate mAP with a very low score threshold (about 0.001) so the curve is complete. Deploy with a higher one, starting around 0.25–0.35 [T], tuned per class on your validation sessions for a target false-alarm rate rather than a target mAP.

Versioning. Name each artefact by model, input size, quantisation set and date, and store the calibration-image list. A report from the node carries the HEF identifier so results are reproducible.

7. Tracking

Decision: ByteTrack-style tracking on the Pi CPU, run in the image plane and then projected to the ground plane. It needs only the detector's boxes (no second neural network), it keeps low-confidence boxes alive across occlusion, and it costs little CPU [E: about 1–3 ms per frame for under 50 objects]. Heavy occlusion by buses and trucks is the main failure mode on Indian roads, and Charran and Dubey attribute about 60% of missed detections to occlusion (your corpus, Source 23), which is the case ByteTrack's low-score association targets.

How it works. Each track carries a Kalman filter (constant-velocity motion of box centre, size and aspect). In every frame, boxes with confidence at or above τ_high are matched to existing tracks by IoU using the Hungarian algorithm. Boxes between τ_low and τ_high are then matched to the tracks left over, which recovers partly hidden vehicles instead of discarding them. Unmatched tracks are kept for a buffer of frames before deletion. New tracks start only from high-confidence boxes and are confirmed after a few consecutive hits.

Starting parameters (ByteTrack repository defaults as I recall them, to be tuned [E])

Alternatives

SORT: simplest, but no low-score recovery, so more ID switches under occlusion.

DeepSORT / StrongSORT: use an appearance network, which is a second model on a chip with no spare time, and appearance helps less when many vehicles look alike.

BoT-SORT: adds camera-motion compensation and optional re-identification. Pole sway is handled by the drift check in Phase 1, so compensation is not needed in the baseline; keep BoT-SORT and OC-SORT (better for non-linear motion) as ablations in section 11.

Hailo's own example tracker: exists, but its README does not name the algorithm, so it is less transparent for a thesis.

Stationary-track protection (proposed, central to stalled-vehicle detection). A standard tracker deletes a track after its buffer expires, and a vehicle that has stopped is exactly the one the detector may lose for several seconds when something passes in front of it. Therefore, if a track's recent ground speed is near zero, move it to a held state instead of deleting it, keep it for up to about 60 s [T], and re-attach it to any new box that overlaps its last position (IoU above 0.5). Without this rule, one long-stopped vehicle would appear as a string of new tracks, each with a short dwell time, and Phase 3 would never see a long stationary time.

Ground-plane projection. Take the bottom-centre of each box, apply the Phase 1 homography, and smooth with a small Kalman filter in metres. Report position, velocity, class and the track's age.

8. From tracks to block measures

Decision: Phase 2 reports raw, well-defined measures per time window and leaves the interpretation (congested, stalled, accident) to Phase 3. All measures are computed on the ground plane in metres, from tracks, and each carries a censoring flag when the camera cannot see the whole quantity.

Measures

Censoring matters. The camera sees about 60 m for cars and about 21 m for two-wheelers (Phase 1). A queue longer than the visible stretch is reported as "at least X m, censored", never as X m. Phase 3 can then combine it with the radar and with neighbour nodes.

Windows. Emit measures every 1 s for fast signals (positions, speeds) and aggregate over 10 s, 30 s and 60 s windows for flow and queue. The right window per hazard is a Phase 3 decision.

Example hand-off record (illustrative field names, fixed in Phase 5)

{
  "block": "B-017",
  "t_utc": "2026-12-02T09:14:30Z",
  "window_s": 30,
  "flow_veh_h": {"two_wheeler": 640, "car": 210, "bus": 12, "auto_rickshaw": 90, "truck": 18},
  "mean_speed_kmh": 24.5,
  "density_veh_km": 58,
  "occupancy": 0.31,
  "queue_m": 35, "queue_censored": false,
  "max_stationary_s": 4.2,
  "quality": 0.82,
  "hef": "yolov8s-640-int8-2026-12-10",
  "calibration": "cal-v3"
}

9. Waterlogging and work-zone perception

Decision: a small segmentation network runs at 1–2 fps beside the detector and outputs a water mask. The mask is intersected with the road-region polygon on the ground plane to give the share of usable road covered by water. Physical depth is not claimed. Segmentation alone meets the routing need you stated (is this block waterlogged, how much of it, should capacity drop); a physical level sensor at flood-prone blocks, and refraction-based depth from your brief, are optional additions I have not reviewed here. How accurate a small edge network will be on Indian roads is unknown until you measure it.

What the evidence shows. UW-Bench has 7,677 labelled images (5,584 train, 2,093 test) with pixel masks, hard cases such as night, strong reflection and clear shallow water, and a surveillance-camera test set. On it a full-size SegFormer reaches F1 70.98 and IoU 55.01, and the best published adapter reaches F1 73.75 and IoU 58.42, but that adapter has 121.8 M parameters and needs 0.327 s per image on a V100S GPU (Urban Waterlogging Detection, ECCV 2024). [P] Two lessons: even large models reach only about 55–58% IoU, so expect less from a small one; and the large model cannot run on the Pi.

Model options for the edge

Recommendation: start with YOLOv8n-seg, because it shares tools and the compile path, and compare it with a semantic model on your own monsoon frames. Water is one class; wet road and reflections are trained as hard negatives.

Data. UW-Bench for pre-training (availability and licence are not stated, so contact the authors), then your own frames. UW-Bench is Chinese urban data and does not mention rain, so Indian monsoon scenes (brown water, heavy rain, floating debris, reflections from headlights) must come from your own collection. [E]

From mask to a usable number

r_w = \frac{A\!\left(H(\text{mask}\cap\text{road polygon})\right)}{A_{road}}

Here H is the Phase 1 ground homography, so areas are measured in square metres on the road, not in pixels. Image-plane fractions overweight the near field, where each pixel covers less road. Water beyond the camera's reliable range is reported as censored, not as dry. Smooth over time with an exponential average, r̄(t) = α·r(t) + (1−α)·r̄(t−1) with α about 0.3 [T], and confirm waterlogging only after r̄ stays above a threshold for a persistence window of tens of seconds [T]. A rough severity scale (under 5%, 5–20%, 20–50%, over 50% of road area) is a hypothesis for Phase 3 to calibrate against measured capacity loss, not a validated result.

Work zones (stretch). Add traffic cone and barricade classes to the detector only if you can label enough examples; public cone datasets exist but I have not verified their licences. The effect on capacity is better inferred from tracks (vehicles steering around a region) in Phase 3.

Hardware. Run through the model scheduler at 1–2 fps; an assumed 15–25 ms per frame adds about 3–5% accelerator time [E].

10. Robustness to night, rain, glare and fog

Decision: get robustness from the camera settings and the training data first, add only cheap image enhancement where it measurably helps, and make the node report when it cannot see well. Do not add heavy enhancement networks: the accelerator budget cannot afford them, and an enhanced image can produce confident wrong detections.

Public adverse-weather datasets exist, but I have not verified one with Indian roadside views, so collect your own condition-labelled sessions. [E]

Perception quality score (proposed, not established). Each window gets a score in [0, 1] built from four cheap signals:

Q = w_1 s_{light} + w_2 s_{sharp} + w_3 s_{conf} + w_4 s_{track}

Here s_light measures mean image brightness against a plausible range, s_sharp is the variance of the Laplacian against a reference, s_conf is the mean confidence of confirmed tracks against a reference, and s_track is the share of tracks that survive at least 1 s. Start with equal weights of 0.25, a hypothesis. Calibrate by comparing Q with the per-window F1 measured on your labelled sessions across conditions, and set Q_min where F1 falls below a level you choose (for example 0.7). When Q is below Q_min the node marks the camera degraded, and Phase 3 must not confirm an incident from camera evidence alone. Whether this beats simply thresholding mean confidence is an experiment to run, not a claim.

Radar and audio. Their contribution under each condition is evaluated independently in Phase 3, with the Phase 1 test results as inputs.

11. Evaluation

Decision: evaluate each component with its own metric, on held-out sessions, split by condition, and report the quantisation and hardware gaps separately. Targets below are proposed starting values [T]; tighten or relax them after the first real measurements.

Benchmark protocol on the physical node. Run the full pipeline (decode, crop, Hailo, decode boxes, track, measures) for 1 hour at about 30 °C ambient with the segmenter enabled, then repeat for 24 hours (Phase 1 test V6). Log per-stage times, CPU and RAM, accelerator utilisation, temperature and throttle flags, and wall power from an external meter. Measure on the real node only; laptop numbers do not transfer.

Ablations that make the thesis defensible

YOLOv8n versus YOLOv8s versus YOLO11s versus YOLOX-S, same data and calibration.

Whole frame at 640 versus road-region crop at 640 (the range argument in Phase 1).

ByteTrack versus BoT-SORT versus OC-SORT, with and without stationary-track protection.

With and without night and rain augmentation, on night and rain test sessions only.

INT8 on device versus float, per class.

Hailo-8L versus Hailo-8, if you borrow one.

Honest limits. Public datasets validate the method, not your site. Splitting by session is what keeps the scores honest: random frame splits from the same video overstate accuracy because neighbouring frames are nearly identical.

12. Failure modes, open decisions and references

Failure modes and fallbacks

Open decisions for you

Final detector: YOLOv8s (current choice) or YOLO11s, after the Phase 2 ablation. Reasonable people may disagree here.

Class list: confirm the eight classes and the merge of rider and motorcycle into one two_wheeler box.

Whether to collect site data before the system is built, or fine-tune on public data first and collect later (I recommend collecting early).

Whether to add a level sensor to the water stretch goal.

Whether Phase 1's install site is confirmed, since the view geometry drives every number here.

Unverified claims, so you do not rely on them blindly. DriveIndia could not be read, so it is listed but not used for any number. The Hailo Model Zoo fps table device was not confirmed. The first Model Zoo link may point to a mirror; use the canonical GitHub page. The Ultralytics AGPL-3.0 licence and the Hailo scheduler behaviour are from memory and must be checked before you commit. Radar frame layout (Phase 1) is community-reported.

References

Ultralytics, Hailo integration and export

Hailo, Model Zoo

Zhang et al., ByteTrack, ECCV 2022

Urban Waterlogging Detection, ECCV 2024

IDD, India Driving Dataset (IIIT Hyderabad)

UA-DETRAC; TU-DAT (Source 43 in your knowledge base)

Tao 2022 (Source 39); Almaadeed 2018 (Source 41); Ahmad 2025 (Sources 21/24); Charran & Dubey (Source 23); Tavori (Source 22); Rivas 2021 (Source 4); Canel (Source 12)

EdgeTraffic Guard: Phase 3, Edge traffic analysis, fusion and capacity estimation

Nov 30, 2026

1. Objective, scope, inputs and outputs

Objective. Phase 3 turns Phase 2's tracked-vehicle measures, Phase 1's radar and audio streams, and the water share into one compact, confidence-tagged description of a monitored road block: its traffic state, any incident hypotheses, and its usable capacity. Everything runs on the node. Verification against neighbouring nodes, and all routing decisions, happen on the server (Phases 6 and 7).

Legend. [P] published value or method, [E] my estimate, [T] starting value to test and calibrate on your site data. Where I could not verify a number it is marked "from memory".

Scope. In: block-level state classification, rule-based incident evidence from the camera, radar and audio evidence, multi-sensor fusion into a belief per incident, and capacity estimation. Out: lane-wise analysis (you chose block-wise), learning from other nodes, route computation, alert delivery.

2. Role in the system and pipeline

The node is a block observer: it reports on one monitored road segment, not on individual lanes or vehicles' identities. Phase 3 sits between perception (Phase 2) and the node runtime and uplink (Phases 4 and 5). Data flows one way: measures and raw sensor events come in, three evidence generators run side by side (camera rules, radar, audio), a fusion step combines them into incident beliefs, and a separate capacity estimator turns measures into C_eff. A small state machine combines the outputs into one record per 10 s.

Two design rules follow from your earlier decisions. First, the node reports beliefs and numbers, not commands: it never says "reroute", it says "this block's capacity is 38% of normal with 80% confidence". Second, every output carries a quality flag so the server can weight a degraded camera less.

3. Road state model: from measures to block state

Decision: classify each block into six states using speed relative to the site's own free-flow speed, plus PCU density, with hysteresis and minimum dwell times. Fixed km/h thresholds do not transfer between a highway and a city street, so the node learns its own reference.

Free-flow speed. v_f is the 85th-percentile speed of vehicles in off-peak windows where PCU density is below a low threshold, kept as a rolling 14-day value [E]. Until 14 days exist, use the posted limit scaled by 0.8 [T].

Speed ratio and density

\rho_v = \frac{\bar v_{60s}}{v_f}, \qquad k_{pcu} = \frac{\sum_i p_{c(i)}}{L_{block}}

Here p_c is the PCU factor for class c (next section), and L_block is the monitored length in metres, so k is PCU per metre. Phase 2 already supplies both.

Hysteresis. A state changes only after its rule holds for a dwell time (20–30 s [T]), and leaves only after a stricter condition (for example ρ_v rising 0.1 above the entry threshold). Without this, a block flaps between Dense and Congested every few seconds.

Jam density. Taken as k_jam of about 0.12–0.15 PCU per metre per lane, a rule-of-thumb range from general traffic-flow practice [E]. Replace it with your measured value in Section 7.

Why not a learned classifier first. A small classifier (for example gradient-boosted trees on the same features) could replace these rules, but needs labelled states from your site. The rule table is the baseline; the learned version is an ablation once data exists (Section 11).

4. Incident detection: camera rules

Decision: detect incidents with explicit, explainable rules on tracks and window measures, and turn each rule into an evidence score between 0 and 1. This keeps Hasini's event list (stalled vehicle, congestion and queuing, accident) and her baseline-relative scoring as the starting point, adds wrong-way and pedestrian-on-carriageway rules, and tightens the stalled-vehicle rule with a queue-context test. A learned video-anomaly model would need labelled incidents from your site, which you will not have in volume, so it is left as future work.

Baselines. Hasini's scores compare against the camera's own baseline. Keep that, but use one baseline per half-hour bin of the day, split into weekday and weekend, so a school-time peak is not read as congestion. Baselines are the median of the last 14 days of non-incident windows [E].

Queue-context test (new). A stopped vehicle at the back of a queue is not a stalled vehicle. Before scoring s_dwell, check whether vehicles ahead of the stopped track (within 15 m, same corridor) are also stationary. If so the track is queue members and feeds the congestion score instead.

Signal stops. A queue at a signal looks like a stall to a rule that has not heard of signals. The node gets the stop-line zone and the maximum red time (from Phase 1 site setup) and ignores stops shorter than that time inside the zone. Detecting signal phase from the camera is possible but is not planned.

Why rules and not a trained detector. Published work on traffic incident detection with radar plus camera (Tao 2022, Source 39 in your knowledge base) and on the incident taxonomy in your literature notes both treat incident detection as evidence on tracked motion. Rules here are cheap, explainable to your guide and tunable in simulation; the cost is that each threshold needs calibration (Section 7).

5. Radar and audio evidence, and multi-sensor fusion

Decision: fuse camera, radar and audio evidence as log-odds with decaying weights, and require corroboration before an incident is confirmed. Weighted sums like Hasini's are the same idea without a probabilistic reading; log-odds keeps her structure and lets each sensor's weight be learned from labelled data.

Radar evidence (Phase 1 LD2451). It reports moving targets only, so it cannot see a stationary vehicle. That limitation is useful: if the camera tracks vehicles but radar sees none in the same zone, those vehicles are stationary or the radar is faulty. Radar adds four independent signals:

Speed cross-check. Radar speed corrected by cos φ against camera speed; a persistent gap over 10 km/h flags calibration drift on one of them.

Direction. The sign of radial velocity independently confirms wrong-way travel.

Flow count. An independent vehicle count over each window for validating Phase 2 counts.

Silence. Radar-quiet with camera-busy gives an evidence boost for stalled or queued.

Camera-radar association uses time (within the measured latency of Phase 1) and range-and-lateral gating (within 3 m [T]).

Audio evidence. A pretrained audio-event network (YAMNet, a MobileNet-based model trained on the Google AudioSet ontology, [P] from memory; verify its class list for skid and tyre-squeal classes) runs on the Pi CPU on 0.96 s windows every 0.48 s. Fine-tune a small classification head on your own clips: impact or crash, tyre skid, horn burst, siren, ambient. Horn-burst rate is also a congestion cue in dense Indian traffic [E]. Almaadeed et al. (2018, Source 41 in your knowledge base) is the audio-event reference in your notes. Audio is a weak, impulsive witness: it can raise belief in a crash but never confirms an incident alone.

Privacy for audio. Only class scores leave the audio process. Raw audio lives in a short RAM buffer, is never written to disk or sent, and speech is never transcribed. State this in the thesis, because microphones at a public roadside draw objections.

Fusion rule. For each incident type i the belief is the logistic of a sum of evidence terms:

\ell_i(t) = \ell_{0,i} + \sum_{s \in \{cam,\,rad,\,aud\}} w_s \, q_s(t) \, \mathrm{LLR}_{s,i}(t), \qquad b_i(t) = \frac{1}{1 + e^{-\ell_i(t)}}

Here l_0 is the prior log-odds per 10 s window (start at logit 0.01, a guess [T]), q_s is the sensor quality (Q for the camera, a health flag for radar and audio), w_s is a shrinkage weight (0.6–0.8 [T], because camera and radar see the same slowdown and are not truly independent), and LLR is the log-likelihood ratio of the observed evidence given an incident versus none. Evidence expires with a half-life: camera 30 s, radar 20 s, audio 10 s [T]. LLR values start hand-set and capped at ±3, then are estimated from labelled sessions per evidence bin with Laplace smoothing (Section 7).

Belief lifecycle (the states in your abstract). Suspected when b is at least 0.5, confirmed when b is at least 0.8 and either two sensor types agree or the camera alone has held it for 60 s with Q at or above Q_min, faded when b drops under 0.5, cleared when b stays under 0.3 for 30 s [T]. Audio alone cannot move a belief past suspected.

Calibrating the output. After fitting, apply Platt scaling or isotonic regression so that b = 0.8 means about 80% of such events were real, and report a reliability diagram. Phase 6 multiplies this belief by neighbour agreement (Hasini's 1.25 and 1.5 multipliers are a starting point there), so a miscalibrated b would double count.

6. Capacity estimation

Decision: measure capacity from what the camera sees (discharge flow when a queue exists, usable road width when something blocks part of the road) and only fall back to a model when data is thin. The node reports an effective capacity C_eff in PCU per hour with an uncertainty band. Routing (Phase 7) turns that into travel time; the node does not.

The key subtlety: free-flowing traffic does not measure capacity. A block carrying 600 PCU/h at free speed tells you only that capacity is at least 600; this is a censored observation. Capacity is observed directly only when demand exceeds it, that is, while a queue discharges. So C_eff is estimated in three cases:

Usable width. Indian roads are often unlaned and traffic fills the width, so capacity scales roughly with the width actually used [E]. From the ground-plane tracks of the last 2 minutes, build a lateral histogram across the road in 0.5 m bins. A bin is usable if tracks pass through it at a normal rate, and unusable if it is blocked (stationary track, water mask above 50%, obstacle). Then:

f_{width} = \frac{W_{usable}}{W_{ref}}, \qquad C_{eff} = C_{ref} \cdot f_{width}

Here W_ref is the usable width in normal conditions, measured once at site calibration. A stalled bus covering a 3.5 m strip of a 7 m carriageway gives f of about 0.5 before any speed effect. The estimate is a first-order model; compare it with measured discharge during real incidents and fit a correction (Section 7).

Speed under restriction. Blocked width also lowers speed. Report the observed speed ratio ρ_v alongside C_eff, and let Phase 7 use the lower of the two effects instead of multiplying them, because they are not independent.

PCU factors. Mixed traffic is counted in passenger-car units so a motorcycle and a bus are not equal. Starting values [E], within the range reported in Indian PCU studies; I could not open IRC:106-1990 itself, so confirm against the code:

Published studies show dynamic PCU values change with flow and traffic composition, so these constants are a baseline. A better option is area-based PCU: a vehicle's footprint on the ground plane (box area projected through the Phase 1 homography) divided by a standard car's footprint [E]. Test both on your data.

Fundamental diagram fallback. When no queue has ever formed at the site (so discharge is never observed), fit the flow-density relation from the speed and density data. Greenshields' linear speed-density model gives:

v = v_f\left(1 - \frac{k}{k_j}\right), \qquad q_{max} = \frac{v_f \, k_j}{4}

Here v_f is free-flow speed and k_j is jam density. Greenshields is the oldest and simplest model [P]; others (Greenberg, Underwood, Drake) can be fitted by least squares and the one with the lowest error on your data kept.

Hand-off to routing. Phase 7 will use a travel-time function. The standard is the Bureau of Public Roads function, with default parameters of 0.15 and 4 [P]:

t = t_0\left[1 + 0.15\left(\frac{V}{C_{eff}}\right)^{4}\right], \qquad t_0 = \frac{L_{block}}{v_f}

Indian urban roads are known to need different parameters: a study calibrating volume-delay functions for urban roads in Delhi exists (TRB record), but I did not read it and cannot quote its values. Calibrate on your own data, or leave it to Phase 7.

Uncertainty. Report C_eff_lo and C_eff_hi as the 10th and 90th percentiles of the one-minute discharge flows in the last 5 minutes, widened when fewer than 3 minutes of data exist [E]. Phase 6 uses the band to avoid shifting traffic on a shaky estimate.

Time to clear a queue. With queue q_queue in PCU and demand q_in:

T_{clear} = \frac{q_{queue}}{C_{eff} - q_{in}} \quad (C_{eff} > q_{in})

If C_eff is at or below q_in the queue grows; report growing instead of a time.

7. Calibration and ground truth

Decision: calibrate every threshold and weight on labelled sessions from your own site, and use staged events where real ones are too rare. The honest position is that real incidents are infrequent, so a thesis-scale dataset will have tens of events per type at best, not hundreds.

Staged events. With permission, stage events on a closed or quiet campus road: a volunteer vehicle stopped with hazard lights; a vehicle driven the wrong way at low speed; a group of people on the carriageway; cones narrowing the lane. These give controlled positives with exact timestamps. Their weakness is that staged events are cleaner than real ones, so keep a separate real-event test set and never tune on it.

Real events. Keep every genuine incident or blockage the node records on its own, and have a second team member label it independently. Report inter-labeller agreement (Cohen's kappa).

Labelling. Use a simple per-window sheet (time, state, event type, notes) from the recorded video. Label the video, not the node output, to avoid labelling what the node already thinks.

Simulation ground truth. Phase 10 SUMO runs give exact capacity and incident times, but they validate the routing logic, not the camera. Do not mix them into the node's calibration.

Split. Calibrate on sessions from some days, test on other days. Frames from the same session are near duplicates, so a random frame split inflates scores.

8. Alternatives, Hasini's ideas versus ours, research comparison

Decision: keep Hasini's structure (per-block events, baseline-relative evidence, weighted confidence, staged validation) because it is simple and testable, and extend it in four places where the extra sensors and the capacity goal need more than her three papers cover.

Where Hasini's approach is better. For a first prototype, hand-tuned weights and thresholds are faster to build and easier to explain than learned likelihoods. That is why her weighted sum stays as the baseline; Section 11 asks whether the extra machinery earns its complexity.

Research comparison (sources as numbered in your knowledge base; I did not re-read each paper here, so treat these as pointers):

Tao 2022 (Source 39): mmWave radar with camera for incident detection. Supports using radar as independent evidence; their setup differs from a 24 GHz low-cost sensor, so their accuracy numbers do not transfer.

Almaadeed 2018 (Source 41): audio event detection at different noise levels. Supports audio as supporting evidence and the need to test across SNR.

Ahmad 2025 (Sources 21 and 24): multi-sensor edge deployment, the closest published match to this node.

Charran and Dubey (Source 23): cited in your notes for edge traffic analysis; not used for a specific number here.

Gap this design fills. The sources describe detection or deployment; none, as far as I have reviewed, estimates a continuous per-block capacity from a camera for use in routing. That is the contribution, and also the part with the least published validation, so Section 11 measures it directly.

9. Output record and integration

Decision: one small JSON record every 10 s while nothing changes, plus an immediate record whenever a belief crosses a threshold or the block state changes. Under 1 KB per record, so it fits a cellular uplink and an MQTT message (Phase 5) comfortably.

{
  "node": "N07", "block": "B07-A", "t": "2026-12-01T08:15:30+05:30", "seq": 18452,
  "state": {"name": "congested", "since_s": 140, "rho_v": 0.31, "k_pcu_per_m": 0.05},
  "capacity": {"c_ref": 2400, "c_eff": 1500, "lo": 1250, "hi": 1700, "basis": "discharge"},
  "queue": {"len_m": 62, "censored": false, "growing": true},
  "incidents": [{"type": "stalled", "belief": 0.84, "stage": "confirmed", "onset": "2026-12-01T08:13:10+05:30", "sensors": ["cam", "rad"]}],
  "water": {"r_w": 0.0, "censored": false},
  "quality": {"q": 0.82, "degraded": false, "radar_ok": true, "audio_ok": true},
  "sw": {"model": "v8s-2026-12", "rules": "r3"}
}

Who uses it

Sending rules. Send on a state or stage change; otherwise every 10 s. If nothing has changed for 5 minutes, drop to every 30 s to save data [T]. A record whose belief moves by less than 0.05 is not an event, which stops a flickering belief from flooding the uplink.

Timestamps. Use the chrony-synchronised clock and the fixed sensor latencies measured in Phase 1; record the onset of an incident, not the time the rule fired.

10. Failure modes, security and privacy

Security. The record contains no images, plates or faces. It carries only aggregates and an incident list, and Phase 5 signs it, so a forged record cannot slip in. Rate-limit incident records per node, so a faulty node cannot flood the server. Software and rule versions go in every record (sw), so a bad rule release can be traced.

Privacy. No vehicle identifiers are kept beyond the tracker's short-lived integer ids, which never leave the node. Audio is reduced to class scores on the node and discarded. Video clips for model improvement are stored on the node only for the retention you define in Phase 4, and never uploaded automatically [T].

Reliability. Every estimate has an age. If an input is older than 3 windows, the output is marked stale instead of repeated. A watchdog restarts the analysis process within seconds if it stalls, and the record queue is written to disk before sending.

11. Testing, metrics and targets

Decision: test each layer on its own, then the whole node, on held-out days. Targets are proposed starting values [T]; tighten or relax them after the first real measurements.

Ablations (these make the thesis defensible)

Camera-only weighted sum (Hasini's baseline) versus camera plus radar versus camera plus radar plus audio.

Log-odds fusion versus weighted sum, on calibration and false alarms.

With and without the queue-context test and the signal-stop rule.

Per-time-of-day baselines versus a single baseline.

Constant PCU versus area-based PCU, measured by discharge prediction error.

Usable-width capacity versus the Greenshields fallback versus a fixed capacity.

Rule-based states versus a small learned classifier, if you collect enough labels.

Degraded-camera behaviour: inject blur and darkness and show the node stops confirming from camera alone.

Fault-injection tests. Cut the radar, mask the mic, rotate the camera 3°, replay a night clip, and drop the uplink for 10 minutes; confirm each fallback in Section 10 fires and the record flags it.

Statistics. Report confidence intervals (bootstrap over sessions, not frames). With few events per type, say plainly how many there were; a 90% recall on 8 events is a weak claim.

12. Final configuration, open decisions and references

Final configuration (starting values, all to be calibrated)

Open decisions for you

Whether the site has a signal or junction in view; this decides how much of the stop-line logic is needed.

Which staged events your college and the road authority will permit.

Whether the thesis claims the capacity estimator as a contribution (my recommendation) or presents it as a supporting component.

Whether to keep audio. It adds the weakest evidence and the most privacy objection; it is easy to drop if the Phase 1 test shows poor results.

PCU values: constants, area-based, or both. Confirm against IRC:106-1990.

Whether the accident (crowd impact) event stays in scope. It is the least certain and has no validation plan beyond staged clusters.

Unverified, so do not rely on blindly. The PCU constants, the jam-density range, the YAMNet class list, the Greenshields and BPR parameters (from memory), and everything described under Research comparison beyond the paper titles. I did not read the Delhi volume-delay study, so I quote none of its values.

References

Hasini, EdgeTraffic Guard literature summary (Source 25 in your knowledge base)

Tao 2022, radar and camera incident detection (Source 39); Almaadeed 2018, audio events (Source 41); Ahmad 2025 (Sources 21 and 24); Charran and Dubey (Source 23)

Greenshields, B. D. (1935), A study of traffic capacity, Highway Research Board Proceedings

US Bureau of Public Roads (1964), Traffic Assignment Manual (BPR function)

IRC:106-1990, Guidelines for capacity of urban roads in plain areas (PCU values)

Calibrating Volume Delay Functions for Urban Roads in Delhi, India (TRB record; not read in full)
