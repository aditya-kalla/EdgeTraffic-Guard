# Phase 1 — Camera and Hardware Setup

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Reference physical node is Raspberry Pi 5 (8 GB) + Hailo-8L (13 TOPS) + fixed wired PoE IP camera + 4G router. HLK-LD2451 is supporting moving-target evidence only, subject to protocol/regulatory validation. Audio is disabled. Site footage and permissions are pending until explicitly confirmed.

**Primary responsibility.** Aditya (primary); Sumith supports inventory and checklist.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Reference physical node is Raspberry Pi 5 (8 GB) + Hailo-8L (13 TOPS) + fixed wired PoE IP camera + 4G router. HLK-LD2451 is supporting moving-target evidence only, subject to protocol/regulatory validation. Audio is disabled. Site footage and permissions are pending until explicitly confirmed.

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
Reference physical node is Raspberry Pi 5 (8 GB) + Hailo-8L (13 TOPS) + fixed wired PoE IP camera + 4G router. HLK-LD2451 is supporting moving-target evidence only, subject to protocol/regulatory validation. Audio is disabled. Site footage and permissions are pending until explicitly confirmed.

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
Reference physical node is Raspberry Pi 5 (8 GB) + Hailo-8L (13 TOPS) + fixed wired PoE IP camera + 4G router. HLK-LD2451 is supporting moving-target evidence only, subject to protocol/regulatory validation. Audio is disabled. Site footage and permissions are pending until explicitly confirmed.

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
Phase 2 receives camera ID, calibration version, crop transform, timestamp source, camera geometry, block ROI/count-line geometry and provenance.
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
**Primary / supporting:** Aditya (primary); Sumith supports inventory and checklist.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

EdgeTraffic Guard — Phase 1: Roadside Hardware and Sensor Acquisition

Nov 30, 2026 · @Aditya Kalla

1. Objective, scope and role in the system

Decision in one line: the physical roadside unit is a Raspberry Pi 5 (8 GB) with an AI HAT+ (Hailo-8L, 13 TOPS), fed by a wired PoE IP camera as the primary sensor, an HLK-LD2451 24 GHz radar as a supporting speed/direction sensor, and an optional I2S MEMS microphone that stays only if Phase 2 benchmarks leave compute headroom. Only compact structured reports leave the box, over a 4G router.

How to read the numbers. You asked for the closest number rather than "unknown", so every figure below carries a tag: [P] published by the manufacturer or a cited source, [E] my engineering estimate from published parts, [T] a target that must be confirmed on your real hardware. Nothing tagged [E] or [T] is a measured result.

Objective. Define the physical sensing assembly for one real roadside node, and what the virtual laptop nodes must imitate, so that Phase 2 receives clean, timestamped, calibrated raw signals.

In scope: hardware selection with alternatives, wiring and interfaces, mounting geometry, power/thermal/connectivity budget, time synchronisation, calibration procedures, raw data formats, validation of the sensors themselves.

Out of scope here (later phases): detection models and datasets (Phase 2), traffic metrics and fusion logic (Phase 3), container design (Phase 4), message schema and security (Phase 5).

Dependencies. Phase 2 needs the camera geometry fixed here to choose input resolution. Phase 3 needs the radar and camera alignment defined here. Phase 4 inherits the power and thermal limits. Phase 5 inherits the 4G link constraints. Phase 10 reuses the calibration data.

2. Roadside unit architecture

The roadside unit is one weatherproof box on a pole: three sensors, each with its own acquisition path, all stamped by a single clock on the Pi, with only compact structured reports leaving over 4G. The picture below follows the signal chain from sensor to the streams that Phases 2 and 3 consume.

roadside unit signal chain · 3 sensors, 1 clock, 1 uplink

Dashed boxes are optional (microphone and its audio path); the highlighted clock stamps every observation before it leaves the Pi.

3. Compute platform: Raspberry Pi 5 + AI HAT+ (Hailo-8L)

Decision: keep Pi 5 (8 GB) + AI HAT+ 13 TOPS as the reference node. It can carry one camera stream with a nano or small YOLO-class detector plus tracking at roughly 15 fps with spare accelerator time, according to third-party benchmarks. It cannot be assumed to carry everything at once (detector, waterlogging segmentation, audio) until Phase 2 measures it.

What the sources establish

The AI HAT+ (13 TOPS) uses a Hailo-8L accelerator, rated 13 TOPS INT8, attached to the Pi 5 over PCIe. It has no onboard RAM and works only with the Pi 5. Raspberry Pi recommends the Active Cooler. (Raspberry Pi docs) [P]

A third-party comparison on Pi 5 measured YOLO26 end-to-end, including host pre/post-processing, at 70.9 fps (n), 41.8 fps (s) and 19.9 fps (m) on Hailo-8L, with accelerator latency of 12.1, 21.7 and 48.0 ms. COCO mAP@.5:.95 was 0.375, 0.451 and 0.502. System power was 3.3–3.9 W. The author notes that the Hailo power figure mixes a Pi measurement with the chip's datasheet typical of 1.5 W, and that thermals and sustained throughput were not tested. (Dubinsky comparison) [P, third-party]

Pi 5 board power from wall measurements: about 3.0–3.6 W idle, about 8.8 W under full 4-core CPU load. The Active Cooler adds about 0.5 W and the AI HAT+ about 2–3 W during inference. (raspberry.tips) [P, third-party, 4 GB board]

A Hailo community thread titled "Low FPS with YOLOv8m @ 640×640 on Raspberry Pi 5 – Only 16 FPS vs 130+ Expected" shows that real pipelines can land far below datasheet claims. I only saw its title, not its diagnosis. (thread) Treat it as a warning to benchmark the whole pipeline, not as a result.

Frame-time budget [E]. At 15 fps there are 66.7 ms per frame. A small detector at 21.7 ms of accelerator time uses about 33% of that, leaving about 45 ms for a second network (for example a waterlogging segmenter run at 1–2 fps) and scheduling overhead. A medium detector at 48 ms would use 72% and leave almost nothing. So the starting choice is the n or s model class, and the model scheduler in HailoRT time-shares the chip between networks.

Video decoding is the hidden CPU cost [E, verify]. To my knowledge the Pi 5 has hardware HEVC decoding but no hardware H.264 decoder, so an H.264 1080p stream is decoded on the CPU cores. That is workable at 15–25 fps, but it must be measured, and it is one reason to prefer a camera whose sub-stream gives a lower-resolution H.264 feed for the fast path. Rivas et al. (in your corpus) show that decoding and inference must be balanced, since decoding is often overlooked.

Why 8 GB. Containers for perception, fusion, and the local broker plus a decode buffer fit in 4 GB, but 8 GB leaves headroom for the model scheduler, a rolling baseline store and logging. The price gap is small compared with the cost of an out-of-memory failure during a demo.

Storage. Use an industrial-grade or high-endurance microSD for the OS and a small NVMe or USB SSD for logs and the buffered-report queue. Continuous logging will wear a consumer microSD. This is a reliability decision and avoids a power-loss corruption risk. [E]

What must be measured (Phase 2 benchmark, tagged [T])

Sustained fps and P95 latency of the full pipeline (decode → resize → Hailo → post-process → tracker) for n and s models for 1 hour at 30 °C ambient.

CPU and RAM use of decoding 1080p H.264 versus a 720p sub-stream.

Whole-unit wall power measured with a USB-C power meter, because the Pi's internal sensor does not see the HAT's draw.

4. Camera subsystem

Decision: a wired PoE IP camera, 2 MP (1920×1080), 1/2.8" starlight-type sensor, fixed 4 mm lens (about 68° horizontal field of view), H.264, RTSP/ONVIF, IP66 or better, mounted about 6 m high. This replaces the earlier 4 MP varifocal choice; see the revision note below. Read it at 1920×1080, 15 fps, with the road region cropped before inference. Example class: a Hikvision, Dahua or CP Plus 2 MP PoE bullet camera (verify the sensor size, lens and stock before buying). [E]

Revision: cheaper camera, same detection range. The 4 MP camera was not needed. Range depends on the field of view and the 640 px inference width, not on sensor resolution (next section), so a 2 MP camera with the same field of view detects at the same distance. The chosen class is a 2 MP PoE bullet with a 1/2.8" starlight-type sensor, H.264, RTSP/ONVIF and a fixed 4 mm lens, at roughly ₹3–6k instead of ₹9–15k [E]. You give up some low-light and dynamic-range headroom of a larger sensor (checked by the low-light test below) and the ability to re-zoom on site. If the install site is still undecided, spend about ₹2–3k more on a 2 MP motorised varifocal (roughly 2.7–13.5 mm). The radar (about ₹1.5–3k) and microphone (about ₹0.5–1.2k) are already near the price floor, and a cheaper replacement would change what they measure, so they stay. The 62° figures in the mounting paragraph below were worked out for the earlier lens; for the 4 mm lens, use the table that follows.

Why this and not the alternatives

Pi Camera Module 3 (CSI): cheap and good for the bench, but the ribbon cable limits placement to under a few metres and it has no weatherproof housing, IR-cut or PoE. Keep it as the lab fallback only.

USB webcam: no weatherproofing, auto-exposure you cannot lock, and cable length limits. Rejected.

Cheap 2 MP fixed-lens CCTV: now the chosen class (see the revision note). A fixed lens cannot be re-zoomed on site, so choose the lens before buying. A 4 MP varifocal model (about ₹9–15k) adds no detection range at a 640 px input and is worth it only for easier re-aiming and better low light. [E]

Pi AI Camera (IMX500): on-sensor inference limits you to small fixed models. Rejected as primary.

Resolution does not set detection range; the inference width does. For a pinhole camera, the focal length in pixels at inference width N_in is:

f_{in} = \frac{N_{in}/2}{\tan(\mathrm{HFOV}/2)}, \qquad w_{px} = \frac{f_{in}\,W}{R}, \qquad R_{max} = \frac{f_{in}\,W}{w_{min}}

Here W is the real object width in m, R the slant range in m, and w_min the minimum pixel width the detector needs. I assume w_min = 16 px at the detector input, a rule of thumb that Phase 2 must test. [E] Using N_in = 640 (the standard Hailo model-zoo input) and W = 0.7 m for a two-wheeler with rider, 1.8 m for a car:

Equivalent lenses on a 1/2.8" sensor (about 5.4 mm wide) [E]

With the 4 mm lens the vertical field of view is about 41°. A downward tilt of about 26° puts the top of the frame at 60 m ground range and the bottom about 6 m from the pole base, using the same geometry as below. A 6 mm lens buys about 50% more range but narrows the view to about 27 m across at 30 m (the 4 mm lens gives about 40 m), which may miss lanes on a wide road. Low-light check [T]: record 10 minutes at night with headlights and compare detector recall against the daytime value in Phase 2; if it falls by more than a few points, move to a 1/1.8" sensor model.

Two consequences. First, capturing 4 MP instead of 1080p adds no range unless you crop; it only adds decode cost. Second, a two-wheeler is the binding case on Indian roads: with a whole-frame 640 input it is reliably detectable only to about 23 m. Extending this means a road-region crop, a longer lens, or a larger input, and a 1280 input costs about four times the accelerator time [E], which the budget in section 3 cannot afford. This is where the radar earns its place (section 5): it keeps measuring speed and presence out to 100 m, where the camera has stopped seeing bikes.

Mounting geometry (computed, [E]). Height h = 6 m, VFOV about 36° for 16:9 at 62° HFOV. If the top edge of the frame should just reach 60 m ground range, the downward tilt is about 24°, and the bottom edge then lands about 7 m from the pole base. Coverage is therefore about 7–60 m. Ground distance covered by one input pixel along the road at range x is:

\Delta x \approx \frac{x^{2}+h^{2}}{h\,f_{in}}

That is about 0.13 m/px at 20 m and 0.49 m/px at 40 m. With one pixel of centroid noise over a 1 s tracking window, speed noise is about 0.7 km/h at 20 m and about 2.5 km/h at 40 m. For comparison, Charran and Dubey report a speed MAE of 3.16 km/h using two lines 100 m apart (your corpus, Source 23). This is an estimate to verify, not a result.

Frame rate. 15 fps. At 60 km/h a vehicle moves about 1.1 m per frame, which a tracker handles; the Pi budget does not allow 30 fps with decode included. Heavy tasks (waterlogging segmentation, snapshot checks) run at 1–2 fps on a separate schedule. Hold exposure at or below about 1/200 s so night-time motion blur does not break tracking, and enable WDR and IR-cut for headlight glare. Lock the white balance. [E]

Streams. Use the main stream (1080p, H.264, constant bitrate about 4–6 Mb/s [E]) for inference, and keep a manually triggered clip recorder at full 1080p, for building your own labelled dataset. Never expose RTSP outside the local Ethernet link.

Calibration procedure

Intrinsics: photograph a printed checkerboard in 20+ poses at the chosen zoom and run OpenCV calibrateCamera. Target mean reprojection error below 0.5 px [T]. Redo it if the zoom changes.

Ground-plane homography: place at least 6 markers on the road at tape-measured positions, spread across the near and far field, and solve the image-to-ground homography. Verify with 4 extra markers not used in the fit. Target error at most 0.5 m at 40 m [T].

Block geometry: draw the road-region polygon, the entry and exit count lines (about 10–20 m apart) and any stop line on a reference frame, and store them in the calibration file.

Drift check: keep a reference frame and re-register by feature matching every few minutes. If the image shifts by more than about 2 px, flag the calibration as stale and re-estimate. Pole sway and wind will cause this. [E]

Error sources. Lens distortion at wide settings, compression artefacts, rolling shutter on fast vehicles, auto-exposure pumping, rain on the lens, sun glare when facing sunrise or sunset (aim away from it and fit a hood), and occlusion by buses and trucks. Charran and Dubey attribute about 60% of missed detections to occlusion (your corpus), which is why the radar and the neighbour check exist.

Validation of the sensor chain itself. Drive a test vehicle through the zone with a GNSS logger and compare tracked speed and position, as Ahmad et al. do with RTK-GNSS (your corpus, Source 21). A phone GNSS at 1–10 Hz is adequate for speed to a few tenths of m/s [E]; a u-blox-class logger is better. Also time the vehicle between two painted markers with a stopwatch as an independent check.

5. mmWave radar: HLK-LD2451

Decision: keep the LD2451 as the supporting sensor, but treat it as unproven until it passes a bench acceptance test (below). It is cheap and already chosen, yet it is sold as a motorcycle/tricycle blind-spot module, its manual publishes no accuracy or update rate, and the serial protocol has to be reverse-checked. If it fails the test, the upgrade path is a TI IWR-class 60/77 GHz radar with a range-azimuth point cloud.

Published specifications (manual) [P]

Not published [P gap]: speed and range accuracy, output rate, elevation field of view, and the serial frame layout. The manual says to ask the vendor for the protocol. A forum user's reading of the Chinese datasheet gives a frame of header F4 F3 F2 F1, a 2-byte length and footer F8 F7 F6 F5, carrying up to 5 targets of 5 bytes each: angle (value minus 0x80, degrees), distance (m), direction (1 approaching, 0 receding), speed (km/h) and SNR. (forum thread) [community, unverified]. Confirm it with a logic capture on your unit before writing the parser. The same thread warns that software serial is unreliable at 115200, so use a hardware UART.

What it physically measures. The Doppler shift of moving reflectors gives radial speed; the FMCW sweep gives range; the receive array gives a coarse bearing. A Doppler radar does not see a stationary vehicle, a limitation Tao et al. state directly for mmWave traffic radar (Tao 2022, your corpus Source 39), together with weak classification. So radar cannot confirm a stalled vehicle by itself. What it can do is the reverse: a vehicle the camera sees with no radar return at that position and range is consistent with being stationary. Treat that as weak negative evidence, because radar silence also happens when the vehicle is out of the beam or masked.

What it adds that the camera lacks

Speed out to 100 m (versus about 23 m for two-wheelers by camera, section 4), including approaching-versus-receding.

Operation in darkness, glare, fog and heavy rain. Rain attenuation at 24 GHz over 100 m is a fraction of a dB, from standard rain-attenuation models [E].

A second, independent speed estimate for the fusion layer, which Tao et al. report raises incident detection accuracy over radar alone by more than 50% in some scenarios when fused with a camera. That is their radar, their scenarios and their fusion method, not a guarantee for this module.

Geometry and placement. Mount it beside the camera and point its boresight along the road axis, so radial speed is almost the true speed. The correction uses the reported angle:

v_{true} = \frac{v_{radial}}{\cos\varphi}, \qquad \varphi \approx \arctan\frac{d_{lat}}{R}

For a vehicle 3 m off the beam axis the under-read is 0.5% at 30 m but 6.4% at 8 m, so ignore targets inside about 10 m for speed. The ±20° beam is about ±10.9 m wide at 30 m, which covers two to four lanes. Mounting height about 1–2 m below the camera is fine; avoid pointing at metal barriers or gantries that cause ghost returns.

Wiring. Four wires: 5 V, GND, TX, RX. The Pi's GPIO UART is 3.3 V, matching the module, so a direct connection works at the bench. For a pole-mounted run longer than about 2 m, put a 3.3 V RS-485 transceiver pair (for example MAX3485) between radar and Pi, and power the radar from its own 5 V converter off the 12 V bus. Do not draw it through the HAT's pass-through header on a long cable. [E]

Data and time. UART frames carry no timestamp. The parser stamps each frame on arrival from the Pi's disciplined system clock (section 7). A 37-byte frame takes about 3.2 ms at 115200 baud [E], so serial delay is negligible; the radar's internal processing delay is unknown and must be measured. Assume about 10 Hz output as a planning value [E]; measure it.

Bench acceptance test (the radar is accepted only if it passes) [T]

Output rate and protocol: log 10 minutes of frames, confirm the layout, measure the real update rate and its jitter.

Range: corner reflector and a parked car at 10, 20, 40, 60, 80, 100 m (tape or laser measured); fit bias and RMSE. Pass: RMSE at most 2 m.

Speed: drive a test vehicle with a GNSS logger at 20, 40, 60 km/h, approaching and receding. Pass: RMSE at most 5 km/h.

Detection probability by class: two-wheeler, auto-rickshaw, car, bus at 20, 50 and 80 m. Pass: at least 80% detection for cars at 50 m. Record the actual bike range, which is likely well below 100 m [E].

Camera alignment: match radar tracks to camera tracks and solve the radar-to-ground rotation ψ and offset (dx, dy) by least squares: g = R(ψ)·[r cosθ, r sinθ]ᵀ + [dx, dy]ᵀ. This follows the shared-frame approach of Ahmad et al. (WGS84 frame, your corpus Source 21) and the coordinate-transformation calibration Tao et al. cite. Pass: median residual at most 1 m.

Ghost and clutter rate: 1 hour with an empty road. Count false targets per hour and tune the SNR threshold.

Alternatives considered. The HLK-LD2415H (speed-only) and LD2460 (short-range multi-target) are in the same vendor family but do not add range or tracking; a TI IWR6843/IWR1843 gives a 3D point cloud and proper tracking but costs several times more and needs its own toolchain. They remain the fallback if the test fails. [E]

Regulatory note. Confirm that 24 GHz short-range radar use is permitted in India for your intended outdoor deployment before any public-road trial; a college prototype using a commercial certified module is normally unproblematic, but check with your institution. I have not verified the current rules.

6. Microphone

Decision: include a low-cost digital MEMS microphone (INMP441 or ICS-43434 class) inside the sealed enclosure behind a weather vent, record 16 kHz mono, and run it only as a supporting sensor on the Pi CPU. It is gated: audio processing stays enabled only if camera plus radar leave at least 20% CPU headroom in the Phase 2 benchmark [T]. It never confirms a serious incident on its own. The final ranking of acoustic events and the fusion maths belong to Phase 3; the ranking below is provisional.

What the evidence supports. Almaadeed et al. argue that vision alone misses events such as crashes and tyre skids, especially in rain, fog and darkness, and that audio is unaffected by lighting, but that open, noisy roads give high non-stationary background noise (Sensors 2018, your corpus Source 41). Their dataset, MIVIA road events, contains car crashes and tyre skids, and their combined time/frequency features gave a 7% accuracy gain over single-feature methods. That is published evidence for the idea, on one dataset recorded in non-Indian conditions; it says nothing yet about your roads.

Provisional event ranking [E, final in Phase 3]

Hardware. The INMP441 is a 24-bit I2S MEMS microphone with an SNR of about 61 dBA and an acoustic overload point near 120 dB SPL; the ICS-43434 is similar with slightly better SNR [E from datasheet memory; verify before purchase]. I2S is a board-level bus, so the microphone sits inside the enclosure within about 20 cm of the Pi, with a small acoustic port, a hydrophobic (PTFE) vent membrane and a foam wind cover. Do not run I2S down a pole. If you need the microphone at the pole, use a USB audio interface with a weatherproof analogue microphone instead. The IP camera's own audio-in is a poor substitute: it usually delivers 8 kHz telephone-grade audio, which loses the 2–4 kHz band where skid energy lives [E].

Data. I2S PCM, 16 kHz, 16-bit, mono, processed in 0.96 s windows with 50% hop, the framing used by YAMNet-class models (Phase 3 chooses the model). [E] Acoustic propagation delay is real: sound from an event 30 m away arrives about 87 ms after the light, so the fusion window in Phase 3 must tolerate at least 0.3 s of offset between audio and video. The I2S buffering adds a further 20–60 ms [E], measured in section 7.

Calibration

Level: compare against a reference sound-level meter at 70, 80, 90 and 100 dB SPL and fix the dBFS-to-dB-SPL mapping. Choose the gain so heavy traffic peaks do not clip.

Wind and rain: test with and without the wind cover in rain and fan-generated wind, and record false events per hour.

Background profile: record each site's ambient levels at several times of day, so detection thresholds are relative to the site, as Hasini's design does for camera baselines.

Privacy. Keep audio only in a RAM ring buffer of at most 10 s, never write it to disk, never transmit audio or spectrograms, and send only event labels with confidence and time. A spectrogram can sometimes be inverted back to sound, so treating it as non-sensitive would be wrong. Collecting training audio is a separate activity and needs your institution's approval.

7. Time synchronisation and spatial alignment

Decision: every raw observation is stamped by one clock on the Pi, that clock is disciplined by NTP over the 4G link, and each sensor's fixed latency is measured once and subtracted. Spatial alignment uses one local ground-plane frame per node. Ahmad et al. found about a 200 ms offset between their LiDAR and GNSS logs and conclude that timestamp alignment is a real deployment problem (your corpus, Source 21), so this phase does not assume it away.

Clock architecture

Pi clock: run chrony against a public or server NTP source. Over cellular, expect roughly 10–50 ms of error [E], which is ample for cross-node correlation, since neighbour verification works on windows of tens of seconds. Fit the official RTC battery so the clock survives power loss.

Camera clock: point the camera's NTP setting at the Pi (the Pi serves NTP on the local Ethernet link) so frame metadata and Pi time agree, but do not trust it for frame-level timing. Record each frame's arrival time on the Pi as the primary stamp.

Within a node: use the monotonic clock for ordering and sensor fusion, and convert to UTC only when building the report.

Optional GNSS with PPS (u-blox class) gives microsecond-level time and surveyed site coordinates. It is not needed for the prototype; enter site coordinates by hand from OpenStreetMap. [E]

Measure each sensor's fixed latency once [T]

Fusion tolerance windows (starting values, [E]). Camera ↔ radar ±150 ms; camera ↔ audio ±500 ms; any node ↔ server ±2 s. Narrow them after the latency measurements, and report the residual spread.

Time-quality flag. Each report carries synced, drifting or unsynced, from chrony's tracked offset (above about 50 ms is drifting). A node that is unsynced still reports, but the server down-weights its evidence in Phase 6.

Spatial frame. One local metric ground-plane per node, origin at the pole base, x along the road axis, y across it. The camera maps into it by the ground homography from section 4. The radar maps into it as in section 5, with rotation ψ and offset (dx, dy) fitted on matched tracks. The microphone has no direction and is attached to the block, not to a position. Associating camera and radar tracks (gating and assignment) is specified in Phase 3; this phase only guarantees that both live in the same frame and the same time base, each with a stated uncertainty.

8. Power, thermal, enclosure and connectivity

Decision: a roadside unit that draws about 21 W continuously (about 0.5 kWh per day), in a shaded, IP65-rated, aluminium or sun-shielded enclosure with a filtered vent and a fan, powered from a 12 V DC bus with a small LiFePO4 battery. The camera sits on its own isolated Ethernet link to the Pi; the Pi reaches the server over a USB 4G modem. All figures in this section are estimates built from published component figures and must be confirmed with a USB-C or inline power meter on your real unit [E].

Power budget [E]

Daily energy [E]. Typical 21 W × 24 h = about 504 Wh (0.50 kWh). Peak 38 W × 24 h = about 0.91 kWh as an upper bound. Idle-like operation, around 14 W, is about 330 Wh. A solar-only site would need roughly a 200 W panel and a 100 Ah-class battery to ride through monsoon days; that is a future deployment issue, not a prototype requirement.

Power architecture. The field design is a 12 V DC bus feeding a 12 V→5 V/5 A converter for the Pi, a PoE injector for the camera, and the modem. The Pi 5 wants a 5 V/5 A supply for full USB current, so use an official-grade source. Prototype: mains plus the official 27 W USB-C supply for the Pi, an 802.3af PoE injector for the camera, and a small UPS or a 12 V LiFePO4 pack through a DC-UPS module. A 12.8 V, 6 Ah LiFePO4 pack holds about 77 Wh, so about 1.8 hours at 21 W if you use 50% of it, or nearer 3 hours at 80% depth of discharge (LiFePO4 tolerates this better than lead-acid) [E]. Lead-acid batteries lose life quickly in Indian summer heat. Add surge protection on the mains and PoE lines and a proper earth on any pole install.

Thermal. Raspberry Pi documents that the Pi 5 begins throttling at about 80 °C SoC temperature and states an operating ambient range of 0–50 °C [P, from product literature; verify]. In an Indian outdoor summer the ambient can reach 45 °C and a sun-heated enclosure can run well above it. A planning model is:

T_{SoC} \approx T_{amb} + \Delta T_{sun} + P_{in}\,R_{enc} + P_{SoC}\,R_{SoC\text{-}air}

Here P_in is the power dissipated inside the box (about 9 W if the camera and modem are outside it), R_enc the box-to-air thermal resistance in K/W, and ΔT_sun the solar heating. For a sealed 300×300×150 mm box I would expect 1.5–2.5 K/W, giving a 14–22 K rise [E], enough to push a Pi in 45 °C ambient past throttling. Mitigations in order of effect: shade or a sun shield (largest), a metal enclosure used as a heat spreader, a filtered fan vent, and keeping the camera and modem outside the box. Target [T]: SoC at or below 75 °C after 2 hours at 45 °C ambient with full inference load. Log vcgencmd measure_temp and vcgencmd get_throttled throughout; any throttling flag is a failed test.

Enclosure. IP65 or better, UV-stable, cable glands for every entry, a PTFE pressure-equalising vent, desiccant, and a service latch. The microphone port and the camera cable entry are the leak points to check first.

Network topology

Camera link: Pi Ethernet port ↔ PoE injector ↔ camera, on a private subnet with no default gateway. The camera cannot reach the internet or be reached from it.

Uplink: a USB 4G modem on the Pi (or a small industrial router over a USB-Ethernet adapter). Mobile networks use carrier-grade NAT, so the node always initiates the connection outward (Phase 5 builds MQTT over TLS on that). For demos, a phone hotspot is an acceptable substitute.

Bandwidth: continuous 1080p video at 4 Mb/s would be about 43 GB per day; a 400-byte report once a second is about 35 MB per day, roughly 1,200 times less [E]. Canel et al. cite about 2 Mb/s for a low-quality 1080p stream and 30–40 Mb/s for 4K (your corpus, Source 12). Uplink latency on 4G is typically tens of milliseconds [E]; measure it in Phase 5.

9. Data formats, interfaces and conversion to edge-ready streams

Decision: Phase 1 ends at three timestamped raw streams plus one calibration file per node. Nothing downstream reads a sensor directly; Phase 2 and 3 consume only these streams. Every raw observation carries a sensor ID, a sequence number, a monotonic nanosecond stamp and a UTC stamp.

Camera path in order. RTSP receive → H.264 decode (CPU, section 3) → stamp on arrival → crop to road region → resize and letterbox to the detector input → Hailo. The camera-to-frame delay of about 100–300 ms [E] is a fixed latency from section 7 and is subtracted from the stamp.

Radar path. Read bytes on a hardware UART → resynchronise on the F4 F3 F2 F1 header → validate length and footer → discard frames that fail → convert (range, bearing) to the node ground frame with the section 5 transform → apply the cos φ correction → emit.

Audio path. I2S DMA → ring buffer → windowing. No file is written.

Example radar record (illustrative field names, to be fixed in Phase 5)

{
  "sensor": "radar0",
  "seq": 18342,
  "t_mono_ns": 91823746120000,
  "t_utc": "2026-12-02T09:14:03.412Z",
  "time_quality": "synced",
  "targets": [
    {"range_m": 42, "bearing_deg": -3, "speed_kmh": 38, "dir": "approaching", "snr": 17}
  ]
}

Calibration file (one per node, versioned). Camera intrinsics and distortion, ground homography, road-region polygon, count lines, stop-line position, radar rotation and offset, the three fixed latencies, the microphone gain mapping, a calibration date and the reference frame used for drift checks. A report is stamped with the calibration version it was produced under, so a stale calibration is visible downstream.

Health record. Per sensor: last-seen time, achieved fps or frame rate, dropped-frame count, and a simple quality score (for example, camera mean brightness and sharpness, radar ghost rate, audio clipping rate). Phase 3 uses these to down-weight a degraded sensor instead of trusting it.

Local storage for dataset building [E]. A 4 Mb/s recording is about 1.8 GB per hour, so a 256 GB drive holds about 140 hours. Record only during labelled collection sessions, and keep raw clips on the node or a laptop, never on the server.

10. Data, ground truth and validation

Decision: almost none of the data Phase 1 needs exists off the shelf. Map data comes from OpenStreetMap; everything about your sensors (geometry, latency, error) must be collected on your own unit in a short set of site tests. Those tests also produce the error model that Phase 10 injects into the virtual laptop nodes, so simulation noise is based on measured numbers, not guessed ones.

Data inventory

Ground truth for the sensors themselves. A test vehicle carrying a GNSS logger gives reference speed and position (the approach Ahmad et al. use with RTK-GNSS, your corpus Source 21). Stopwatch timing between two painted road markers gives an independent speed check. Manual counting of vehicles, from recorded 1080p clips, gives reference counts. This is real-world ground truth. Anything produced inside SUMO is simulated ground truth and must be labelled as such in your report.

Acceptance tests. All thresholds below are proposed starting values [T], to be tightened or relaxed after you see real numbers. Report bias, RMSE and a 95% interval, with at least 30 passes per speed setting [E].

From tests to the virtual nodes. The speed RMSE and bias from V3 and V4, the camera and radar miss rates by vehicle class, and the latency spread from V5 become the noise parameters of the simulated nodes in Phase 10. Without this link, results from simulated nodes would claim accuracy the real sensors do not have.

11. Failure modes, privacy, security and what is real versus simulated

Decision: the node must say "I cannot see" instead of "the road is empty". Tavori et al. treat a missing camera as no observation, not zero traffic (your corpus, Hasini's summary of Source 22), and this phase applies the same rule to every sensor. A degraded sensor is flagged and down-weighted, and the node sheds work in a fixed order so the most valuable signals survive.

Failure modes and fallbacks

Security

Change all camera default credentials, turn off UPnP and any vendor cloud or P2P feature, and keep the camera on the isolated Ethernet link with no gateway.

SSH by key only, a host firewall that denies inbound connections, and a per-node key pair generated on the device so the private key never leaves it (Phase 5 builds the message signing on this).

The LD2451 broadcasts a Bluetooth configuration interface. The manual lists it and a vendor contact says it can be turned off over UART with the LD2410B command; verify that on your unit and disable it for any outdoor trial.

Physical access is a threat too: locked enclosure, and optionally a tamper switch.

Privacy. The design claim is: raw video, audio and spectrograms never leave the node; only structured observations do. That holds only if the buffers stay in RAM and no debug mode writes them out, so make raw recording an explicit, logged, manual collection mode. Number plates and faces are not read. Whether public-road footage is personal data under Indian law is a legal question I have not assessed; check with your institution before any recording outside your own property.

What is real and what is simulated in the prototype

12. Final configuration, bill of materials, open decisions and references

Recommended configuration (summary)

Approximate bill of materials, one physical node [E]. Prices are rough 2026 Indian market ranges from memory, not quotes. Check suppliers before budgeting.

Upgrading to the 26 TOPS Hailo-8 adds cost and about 1 W; do it only if the Phase 2 benchmark shows the 13 TOPS card cannot hold your frame budget.

Decisions still open

Install site. Where will the physical node be mounted, at what height, with mains power? This sets h, tilt and lens in section 4 and needs permission from whoever owns the pole or building.

Radar acceptance (V4). Keep the LD2451 only if it passes. Otherwise move to an IWR-class radar.

Minimum pixel width. The 16 px rule that sets camera range is an assumption; Phase 2 must measure detector recall against object width for two-wheelers.

Decode cost. Confirm on the Pi that decoding H.264 1080p leaves enough CPU, or choose an H.265 sub-stream.

Thermal margin (V7). Decide shade, fan and enclosure material after a real hot-afternoon test.

Microphone gate. Enable audio only if the CPU headroom test passes; confirm dataset availability and licence.

Uplink choice. USB modem versus router, after checking signal strength at the site.

Unverified claims in this document. I could not confirm these from a source I opened, so treat them as to-check: that the Pi 5 lacks a hardware H.264 decoder; the Pi 5 throttling threshold and ambient range; INMP441 and ICS-43434 datasheet figures; the sensor size and specifications of the example camera; the Jetson Orin Nano Super TOPS figure; the 24 GHz radar rules in India; all prices.

References (pages I opened or papers in your corpus)

Raspberry Pi Ltd. AI HAT+ documentation. https://raspberrypi.com/documentation/accessories/ai-hat-plus.html

Hi-Link. HLK-LD2451 user manual v1.0. https://laskakit.cz/user/related_files/hlk-ld2451_user_manual_v1-0.pdf

Arduino Forum. Using HLK LD2451 radar for speed measurement (community, unverified). https://forum.arduino.cc/t/using-hlk-ld2451-radar-for-speed-measurment/1328105

D. Dubinsky. YOLO26 at about 5 W: Hailo-8L, Hailo-8 and Jetson Orin Nano compared (third-party benchmark). https://danieldubinsky.github.io/personal-site/case-studies/yolo26-jetson-vs-hailo/

raspberry.tips. Raspberry Pi power consumption update 2026. https://raspberry.tips/en/faq/raspberry-pi-power-consumption-update-2026-all-models-compared

Hailo Community. Low FPS with YOLOv8m @ 640×640 on Raspberry Pi 5 (title only seen). https://community.hailo.ai/t/low-fps-with-yolov8m-640x640-on-raspberry-pi-5-only-16-fps-vs-130-expected/17313/2

Z. Tao et al. Traffic Incident Detection Based on mmWave Radar and Improvement Using Fusion with Camera. J. Adv. Transp. 2022, 2286147. https://doi.org/10.1155/2022/2286147 (corpus Source 39)

N. Almaadeed et al. Automatic Detection and Classification of Audio Events for Road Surveillance Applications. Sensors 2018, 18, 1858. https://doi.org/10.3390/s18061858 (corpus Source 41)

Rivas et al. Performance characterization of video analytics workloads in heterogeneous edge infrastructures. Concurrency Comput. 2021. https://doi.org/10.1002/cpe.6317 (corpus Source 4)

Ahmad et al. 2025, multi-sensor edge deployment for work-zone safety (corpus Sources 21 and 24; DOI not verified here)

Charran and Dubey. Edge-AI Perception Node for Cooperative Road-Safety Enforcement (corpus Sources 23 and 24)

Tavori et al., street cameras as a verification layer (corpus Source 22, via Hasini's summary, Source 25)

Canel et al. Scaling Video Analytics on Constrained Edge Nodes (corpus Source 12)

Next phase. Phase 2 (edge perception) depends on this document for the camera geometry and the 640 px input constraint, the 15 fps budget, and the Hailo-8L timing figures in section 3.
