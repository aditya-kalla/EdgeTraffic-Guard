# Parameters and Decisions

## Source precedence
1. Final Decision Freeze in implementation master.
2. Technical Audit and Consolidated Amendments.
3. Detailed original phase chapters and experiment definitions.
4. Research paper methodology/architecture.
5. v2 Markdown.
6. New engineering recommendations, labelled proposals.

## Global frozen baseline
- Pi 5 8 GB + Hailo-8L; fixed wired PoE IP camera; optional corroborating HLK-LD2451 subject to validation; audio disabled.
- YOLOv8s 640 INT8 primary; YOLOv8n fallback; ByteTrack primary; BoT-SORT ablation.
- Directed road block; eight road-user classes.
- Edge perception; central verification/routing/alerts.
- MQTT 5/mTLS; FastAPI; PostgreSQL/PostGIS; Flutter accountless.
- Only `confirmed_verified` changes routing.
- SUMO truth evaluator-only.

## Phase 6: exact Hasini baseline
For upstream and downstream neighbours:
- Upstream: `e_up=+1` if queue growing, `+0.5` if only slowing, `-1` if freely flowing.
- Downstream: `e_down=+1` if flow thinning, `+0.5` if slightly lower, `-1` if normal.
- No neighbour data contributes `0`; absence/degraded/stale data is not negative evidence.
- `E=e_up+e_down`.
- If `E<=0`, reject.
- If `0<E<1`, confidence becomes `min(1, 1.25*c)`.
- If `E>1`, confidence becomes `min(1, 1.5*c)`.
- With no neighbour data, remain suspected/unvalidated.
The 1.25/1.5 multipliers are source starting values and are tuned in simulation. Master also specifies physical timing consistency: queue-wave speed about 15–20 km/h [E], timing window widened by 60 s [T]. Edge case confirmation requires a second sensor type and 120 s persistence; lifecycle threshold `b_ver>=0.8` is [T]. Log-odds extension uses `g(+1)=+1.2`, `g(+0.5)=+0.5`, `g(0)=0`, `g(-1)=-1.5`, `w_n=0.6..1.0` [T], and is an ablation only.

## Phase 7 known parameter variants
The detailed phase chapter and final freeze contain parameter variants; keep them distinct and consult the master source text embedded in `Phase_7_Routing.md`. Earlier detailed settings include `K_cand=12`, displayed alternatives `K=3`, stretch `γ=1.5`, shared-length ratio `R_max=0.5`, bottleneck factor `κ=0.5`, logit `θ=4`, MSA 5 iterations, target utilisation `u_tgt=0.9`, max utilisation `u_max=0.85`. Final freeze has simplified candidate settings including K=5 and shared overlap 0.70. Do not merge K candidate pool and displayed K. Resolve any final parameter conflict in configuration before comparing results.
Other starting gates include warning/diversion/critical capacity ratios 0.80/0.55/0.25; confidence 0.75 for two consecutive snapshots; minimum reroute interval 90s; hysteresis dwell 120s; material share change 15 pp; clear hold 180s; staged withdrawal 60s; stage-open utilisation 0.6 for 30s; exit guard queue >=20m or growing or speed ratio <0.5 for 30s; resume after 60s clear at half capacity for 2min. Treat as source [T] unless final freeze explicitly locks.

## Other values
- BPR starting `α=0.15`, `β=4`; sweep α 0.10–0.60 and β 2–6 where specified.
- Phase 1 nominal processing target 15 FPS and 2-hour stress test are targets, not measured results.
- Phase 9 optional route sampling tiers are only for explicit Path B consent: speed <1.4 m/s: 15s; 1.4–8.3 m/s: 5s; >=8.3 m/s: 2s; within 300m incident one tier faster.
- Phase 10 final routing comparisons: at least 20 paired seeds where specified; Wilcoxon signed-rank + Holm correction and paired bootstrap CI as applicable.

## Unresolved / verify
- Exact software/toolchain versions must be pinned in Phase 0 based on installed compatibility.
- Dataset release counts/licences and DriveIndia provenance require official verification.
- Camera mounting/FOV/geometry require site survey.
- Radar protocol and regulatory suitability require validation.
- Any simplified-vs-detailed Phase 7 conflict not resolved by final freeze must be approved and logged.
