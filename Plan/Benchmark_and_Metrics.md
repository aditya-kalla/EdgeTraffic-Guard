# Benchmark and Metrics

## Evidence labels
`[LOCKED]` architecture choice; `[P]` published/source-reported; `[E]` engineering estimate; `[T]` test target/starting value; `[C]` calibrated on project evidence; `[MEASURED]` actual project result with reproducible run; `[UNRESOLVED]` missing/conflicting decision.

## Evaluation separation
Report separately: detector validation, tracking/video replay, block-state/incident detection, backend transport, verification, routing/SUMO, mobile notification, virtual node, physical Pi/Hailo and field checks. Do not combine simulated or replay results into physical edge performance.

## Detector
Report per-class precision, recall, AP/mAP at stated IoU thresholds, confusion matrix, performance by day/night/rain/occlusion/distance and dataset split. Ground truth is held-out annotated sessions. Do not report COCO published numbers as project measurements.

## Tracking
Report IDF1, MOTA where appropriate, ID switches, track fragmentation and detection-conditioned tracking performance. Ground truth requires identity-consistent annotated sequences.

## Traffic/incident
Define block-state confusion matrix, macro-F1, event precision/recall, detection delay, false alarms per hour, queue/speed/count error and capacity estimation error. Ground truth must be independently annotated/manual count or evaluator-only SUMO truth; do not use system outputs as their own truth.

## Verification
Report verified-event precision/recall, false verification rate, rejection rate, time-to-verification, calibration (Brier/ECE/reliability curve when probabilities are claimed), edge-of-network behaviour and contradiction handling. Compare Hasini baseline with log-odds only as ablation.

## Routing
Report travel-time ratio, excess delay, route overlap/shared length, alternative-road utilisation/capacity violations, exit queue, diversion compliance sensitivity, stability/oscillation, route compute median/P95 and incident clearance response. Paired-seed comparisons; final routing comparison uses at least 20 paired seeds where specified by master. Use Wilcoxon signed-rank with Holm correction and paired bootstrap CI where appropriate.

## Notification/mobile
Report campaign creation latency, deduplication correctness, expiry correctness, provider acceptance separately from device receipt/display, geofence false positives/negatives, battery/background behaviour and route-share consent/revocation. Never claim guaranteed push delivery.

## Acceptance states
PASS only with valid evidence and a predeclared gate. FAIL when a tested required gate is violated. BLOCKED when hardware, permission, data or credential is unavailable. NOT RUN when no valid test was executed. If source gives no numerical gate, agree it before final evaluation rather than inventing it.
