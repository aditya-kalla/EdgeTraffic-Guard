# Phase 7 — Routing and Traffic Allocation

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** Use revision-pinned directed graph snapshots, hybrid measured-speed/BPR travel times, Yen loopless candidate paths, overlap/bottleneck screening, capacity-capped logit allocation, water-filling/MSA, staged release, hysteresis and downstream exit-queue guard. Preserve all parameter variants and mark conflicts explicitly.

**Primary responsibility.** Hasini (primary); Aditya/Lokesh supply mocks and interface clarification.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
Use revision-pinned directed graph snapshots, hybrid measured-speed/BPR travel times, Yen loopless candidate paths, overlap/bottleneck screening, capacity-capped logit allocation, water-filling/MSA, staged release, hysteresis and downstream exit-queue guard. Preserve all parameter variants and mark conflicts explicitly.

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
Use revision-pinned directed graph snapshots, hybrid measured-speed/BPR travel times, Yen loopless candidate paths, overlap/bottleneck screening, capacity-capped logit allocation, water-filling/MSA, staged release, hysteresis and downstream exit-queue guard. Preserve all parameter variants and mark conflicts explicitly.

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
Use revision-pinned directed graph snapshots, hybrid measured-speed/BPR travel times, Yen loopless candidate paths, overlap/bottleneck screening, capacity-capped logit allocation, water-filling/MSA, staged release, hysteresis and downstream exit-queue guard. Preserve all parameter variants and mark conflicts explicitly.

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
Phase 8 receives route edge IDs, release stage, shares, residual margins, exit guard, validity and reason codes.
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
**Primary / supporting:** Hasini (primary); Aditya/Lokesh supply mocks and interface clarification.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Objective. Phase 7 turns the server's picture of the road (Phase 6: a revisioned snapshot of per-block capacity bands, queues, speeds and confirmed incidents) into a routing decision: for each confirmed incident, whether to do nothing, advise, divert part of the traffic, divert all of it, or recommend with restrictions; which alternative routes to offer; and how much traffic each should receive so that an alternative does not become the next bottleneck. It stops at the decision. Wording, push delivery and the user interface are Phase 8 and Phase 9.

Legend. [P] published or standard, [E] my estimate, [T] starting value to test in SUMO or on the prototype. Citations written from memory and not re-opened are marked (from memory, verify) and listed in Section 19. Numbers from the Zhang et al. paper and the limited-overlap paper were read from the copies in your knowledge base.

Scope. In: road graph and its link to blocks; edge cost and capacity semantics; the incident-to-policy mapping; alternative generation and diversity; allocation of diverted demand; staged release and the exit-queue guard; update rules that prevent flapping; SUMO evaluation. Out: detection, verification and capacity estimation (Phases 2, 3 and 6), message transport (Phase 5), alert text and delivery (Phases 8 and 9), emergency-vehicle priority and signal control (later extensions).

Decisions made in this phase (each is argued in the section named):

What this phase does not claim. It does not claim a better algorithm than the published ones. It claims a decision framework in which known routing components are driven by verified, uncertain, edge-derived capacity information, with explicit rules for when not to reroute. Section 12 assesses what is and is not new.

2. Role, inputs and outputs

Phase 7 is the last stage on the server before a person sees anything. Phase 6 decides what is true (which blocks are in which state, with what confidence). Phase 7 decides what to advise because of it. Phase 8 decides how to say it and to whom.

Inputs (all from Phase 6, read-only).

Outputs.

Timing. Routing recomputes on each snapshot revision (every 10 s [E]), but a published decision changes only under the rules of Section 8. Target compute time for one incident on a local subgraph of a few hundred edges: under 1 s [E], to be measured (Section 16).

Rule inherited from Phase 3 and Phase 6. Suspected incidents are informational only and never alter routing. A policy other than "none" requires the incident to be confirmed_verified. A fading incident moves toward the unaffected state with the dwell rules of Section 8, and a contradicted incident is withdrawn immediately.

3. Component architecture

The routing service is one server process with seven stages that run in order on each snapshot revision. It holds no state that cannot be rebuilt from the snapshot, the incident list and its own small policy-state table, so it can restart without losing correctness.

Why central. The node sees one block. Alternatives span many blocks and the allocation needs everyone's residual capacity at once, so routing cannot be done at the edge. This also matches the server-orchestrated verification of Phase 6, and the Phase 6 snapshot is already the consistent view that routing needs.

Why a local subgraph. A diversion is a local problem: drivers upstream of the incident need a way around it that rejoins the original route downstream. Searching the full city graph for every incident wastes time and returns routes that leave the area. The subgraph is the set of edges within a travel-time budget of the incident (Section 6.1), typically a few hundred edges [E].

Concurrency. Each incident is solved independently first. Where subgraphs of two incidents share edges, the allocator solves them jointly in a single pass (Section 7.6). Two incidents on the same corridor are the common case and the one most likely to break a per-incident design.

Order of precedence across phases. If Phase 6 reports a node or block as unobserved, Phase 7 uses the static default for that edge, widens its band and marks the alternative as lower confidence. It never invents an observation.

4. Road-network representation

4.1 Graph model

The road network is a directed multigraph G = (N, E). Nodes are junctions, plus split points inside long links. Edges are directed road sections. Each edge e carries: length L_e (m), road class, number of lanes n_e, free-flow speed v_f,e, reference capacity C_ref,e (PCU/h), turn-allowed relation to its successor edges, and the identifier of the Phase 6 block it belongs to (if any).

Source of the graph. OpenStreetMap, extracted for the study area and converted to a routable directed graph (the OSMnx library does this and also gives lengths, speeds and one-way handling) (from memory, verify against the OSMnx documentation). OSM is chosen because it is open, covers Indian cities reasonably and is the same source SUMO's netconvert reads, so the routing graph and the simulation network can be built from one extract. Its known weaknesses are missing lane counts, incomplete turn restrictions and uneven tagging of minor roads. The prototype area must be walked or checked against satellite imagery once, and the corrections recorded.

Blocks to edges. A Phase 6 block is a section between two nodes of the monitoring network. Graph edges are split at monitored-block boundaries so that each block is a whole number of edges (usually one). The mapping is stored in the blocks table's graph edge ids. This is a design requirement on the graph build, and it keeps the routing model block-wise: every capacity, queue and incident attaches to a block, never to a lane.

4.2 Junctions and turns

Urban delay is often at junctions, not on links. Two representations are possible:

Decision: use the edge-based form for the path search on the local subgraph (a few hundred edges, so the size is immaterial) and keep the node-based graph for storage and display. Turn arcs get a fixed delay by turn type, from an assumed urban default (left or straight 0 to 5 s, right across traffic 5 to 15 s, U-turn forbidden unless the map allows it) [T], replaced by observed values where a junction approach is monitored. Phase 3 produces approach-level queue and discharge figures, so a monitored approach supplies its own junction delay.

4.3 Static defaults for unmonitored edges

Phase 6 assigned Phase 7 the default capacity and free-flow speed for every edge without a node. They are set by road class and lane count, from the map, then overridden wherever a node reports.

The lane capacities are my estimates from the range reported in Indian urban road studies, where per-lane capacity on arterials depends heavily on width and the share of two-wheelers. The Indian Roads Congress guideline IRC:106 gives design capacities by carriageway type in PCU/h and, for mixed traffic, area-based PCU factors (from memory, verify the exact table values and factors). Phase 3 already adopted PCU as the unit, so the table must be replaced by IRC:106 values once checked, and then by measured values for any block with a node (Phase 3's queue-discharge estimate). Free-flow speeds should be taken from the prototype area's own probe or test-drive speeds at night, not from the posted limit, because posted limits are rarely the achieved free-flow speed.

Provenance flag. Every edge in the edge table carries source: node (fresh measurement), inferred (neighbour-based, Phase 6), default (this table). Alternatives that depend on default edges are reported with lower confidence and wider capacity bands (Section 5.2).

4.4 Monitored versus unmonitored coverage

The prototype has one physical node and several virtual ones, so most of any city-scale graph will be unmonitored. The design handles this explicitly:

A decision can only be as good as the weakest edge on a recommended alternative. If an alternative's bottleneck edge (lowest residual capacity) is a default edge, the alternative is marked unverified and receives a lower allocation cap (factor g_def, Section 11).

Where the final system has sparse nodes, the allocation is deliberately conservative: it diverts less and relies on the continuing snapshot for feedback.

Simulation gives every edge ground truth. The gap between "all edges known" and "only monitored edges known" is itself a result to report (Section 16).

5. From node reports to edge capacity, cost and policy

This is the core of the phase. The principle: separate four things that a single cost number would blur: how long the edge takes (time), whether it may be used at all (restriction), how sure we are (confidence) and how much more flow it can take (capacity). Each is carried as its own field, and each routing action uses only the fields that apply.

5.1 Edge state from Phase 6

For each edge e at revision r the snapshot gives: C_eff (PCU/h), the band [C_lo, C_hi] (10th and 90th percentiles, Phase 3), queue length q_len and a growing flag, speed ratio ρ_v = v̄_60s / v_f, age a_e, confidence, and source. Phase 3 defines C_eff as a censored quantity: it is the discharge rate when a queue exists, C_ref × f_width when blocked, and C_ref when the block is free. Free-flowing traffic only shows that capacity is at least the flow, so an unqueued edge's C_eff is not a measured limit. Phase 7 therefore treats unqueued edges as "capacity ≥ observed flow" and uses C_ref for the delay function.

The flow on the edge, v_e (PCU/h), comes from the node's count; for unmonitored edges it comes from a background-flow table by road class and time of day [E], and the allocation adds the diverted flow on top.

5.2 Using the band and the age

Two rules turn uncertainty into routing behaviour:

Planning uses the pessimistic end. Residual capacity for allocation is computed from C_lo, not C_eff (Section 7). Free-flow time estimates use C_eff. A wide band therefore costs an edge some of its allocation but does not remove it.

Stale data degrades gracefully. Phase 6 already widens the band and decays C_eff toward C_ref after 30 s of staleness, reports unobserved after 15 min. Phase 7 adds nothing to this and does not smooth again; it only reads age to set the confidence flag.

A derived edge confidence c_e in [0, 1] is the Phase 6 confidence, multiplied by g_def (default 0.5 [T]) if the source is default, and by 0.8 if age exceeds 30 s [T]. An alternative's confidence is the minimum of c_e along its bottleneck edges, not an average, because one unknown edge can spoil the route.

5.3 Edge travel time

The baseline is the BPR function with the free-flow time t0 = L/v_f [P] (Bureau of Public Roads, 1964; Zhang et al. use α = 0.15 and β = 4 as the usual defaults):

t_e(x) \;=\; t_{0,e}\Big[\,1+\alpha_e\Big(\frac{v_e + x}{C_{\mathrm{ref},e}}\Big)^{\beta_e}\Big]

where x is the extra flow Phase 7 adds by diversion. Because this function is smooth, it understates delay once demand exceeds capacity (a queue forms and delay then grows with time, not with the ratio). So the model uses three regimes:

t_e \;=\; \begin{cases}
\max\!\big(t_e^{\mathrm{BPR}},\; L_e/(\rho_v v_f)\big) & \text{edge observed, ratio } (v_e+x)/C_{\mathrm{eff}} \le 1\\[4pt]
t_{0,e}\,\big(1+\alpha(1)^{\beta}\big) + \dfrac{q_{\mathrm{len}}}{\bar v_{\mathrm{jam}}} + T_{\mathrm{wait},e} & \text{over capacity (queue present)}\\[8pt]
\text{no cost; edge removed} & \text{closed (Section 5.5)}
\end{cases}

with the queue wait for an over-capacity edge from Phase 3's relation T_clear = q_queue / (C_eff − q_in) when the inflow is below capacity, and from the discharge time q_queue / C_eff otherwise. For an edge where capacity is reduced, BPR is evaluated with C_eff in place of C_ref (this is how a lane blockage enters delay).

Two rules from Phase 3 apply here. (a) Speed and capacity effects are not multiplied. A speed reduction and a capacity reduction at an incident are two views of the same disturbance, and the model takes the larger resulting time (the max above), not their product. (b) The observed speed floor L/(ρ_v v_f) keeps the model honest when the observed edge is slower than BPR predicts, which happens in Indian mixed traffic because of friction from parked vehicles and two-wheeler weaving.

α and β. Starting at 0.15 and 4, the published defaults. Phase 6's nightly job fits α and β per monitored edge, with β limited to 2 to 6. For unmonitored edges the class default is used. Phase 7 owns the use of these parameters; Phase 6 owns the fitting. A Delhi study of volume-delay functions (TRB record 2671565) indicates BPR defaults can be a poor fit to Indian mixed traffic (not opened; from the knowledge base list of sources, verify before citing a figure). This is one reason α and β are fitted, and one more reason the cost model is tested in SUMO with its own car-following parameters.

Jam-wave and spillback. A queue on an alternative does not stay in that edge. It spills back to the upstream junction at the jam-wave speed, taken as 15 to 20 km/h in the literature on stop-and-go waves (from memory, verify). The exit-queue guard in Section 8 uses this to estimate when an alternative's own queue will reach its entrance.

5.4 Incident-to-policy mapping

The routing action is chosen by the incident class and the measured effect on the block, not by a universal formula. Let q_in be the current approach flow (PCU/h) and r = q_in / C_eff the demand-to-capacity ratio. The policies are:

Decision table (all rows require stage = confirmed_verified):

Why congestion without obstruction is its own row. It is the case most likely to be mishandled. Demand-driven congestion has a normal C_eff and a high flow, so the correct tool is to spread the excess demand, not to exclude the edge. Excluding it would be wrong (it still carries traffic) and diverting everyone would overload the alternatives. The decision is made only if the alternative really has spare capacity and the time saved is above a threshold (Section 11), and it is by default the weakest action (A).

Short-incident rule. If the best estimate of clearance (Phase 6's incident duration, or the class default) is shorter than the time needed to act on a diversion (the sum of message delay, driver reaction and travel to the diversion point, about 3 to 5 min [E]), the policy is capped at A. A stalled vehicle that is removed in 2 minutes should not trigger a diversion that arrives after it has cleared. Clearance estimates are uncertain; the rule uses the lower bound of the estimate, and Section 8 withdraws advice on clearance.

Thresholds used above (r = 0.8 and r = 1, f_width = 0.1) are starting values [T]. They are tested by SUMO scenario sweeps (Section 16) and should not be treated as published constants. In particular, r = 1 as the boundary of "partial" uses C_eff, and C_eff has its own uncertainty, so a margin zone 0.9 to 1.1 is treated as "A, with re-evaluation every revision" rather than flipping between A and P (Section 8).

5.5 Exclusion, restriction and confidence are separate

A diversion with no feasible alternative returns an explicit no-alternative result (Section 14), not the least-bad closed road.

6. Alternative-route generation

6.1 Problem statement

Given a confirmed incident that excludes or degrades one or more blocks, find for each decision node d (a junction upstream of the incident where a driver can still choose) a small set of routes from d to a rejoin node s (the node just past the incident's downstream end, so that the diversion is local) such that the routes are (a) not much slower than the best, (b) different enough that they do not fail together, and (c) able to take the diverted flow. This is a k shortest paths with limited overlap (kSPwLO) problem with extra constraints taken from capacity and incident state.

Local subgraph. The subgraph H contains every edge whose travel time from d plus travel time to s is within a budget of γ times the best detour time (γ = 1.5 [T]), computed by one forward Dijkstra from d and one backward Dijkstra from s on the incident-adjusted graph. Edges failing the test cannot be on any path within the stretch limit, so the pruning is exact for the stretch rule, and H is typically a few hundred edges [E].

Decision nodes. The nearest junction upstream of the first affected block, and each earlier junction up to the point where the upstream queue tail is expected (queue length plus a margin), because a driver already inside the queue has only a few feasible exits. For a closed block the decision nodes include the junction before it; for a mid-block partial blockage the same rule applies.

6.2 Candidate generation

Candidates are produced by a loopless K-shortest-paths search (Yen's algorithm [P]: Yen 1971 (from memory, verify)) on the line graph of H, with K_cand = 12 [T]. Yen finds the shortest path with Dijkstra and then repeatedly deviates from earlier paths, forbidding the edges already used at each deviation point. It returns simple paths in non-decreasing order of cost; on a few-hundred-edge subgraph this is cheap.

This is a baseline generator, not a final choice. Section 12 compares it to Eppstein's algorithm (fast but allows loops and returns near-copies), penalty and plateau methods (which produce diverse routes directly) and others, and Section 16 tests Yen, Yen with the limited-overlap filter, a penalty method and the proposed selection side by side. Per Q53 I do not pick the generator ahead of that test; Yen is used because its output is easy to reason about and easy to reproduce from Zhang et al.

6.3 Diversity: what to measure

A set of alternatives is useful only if they do not fail together. Zhang et al. measure overlap as shared length over path length, R_ij = l_ij / l_j, with a threshold R = 0.5 [P]. That catches long shared stretches but not a short shared choke point. The KB's earlier proposal for a combined score was O = 0.4E + 0.3J + 0.3C (edge, junction and congestion overlap), stated there as a proposed design, not a published result.

The proposed score is not adopted as the main method for three reasons. First, the weights have no physical meaning, and a weighted sum lets a large overlap in one term be hidden by small ones in the others: two routes sharing a saturated junction but nothing else would score low while being a real hazard. Second, the three terms are strongly correlated (shared edges imply shared junctions), so the weights are not separable and any tuning will overfit one network. Third, the thing we actually care about is a capacity question: can the shared element carry the combined flow? That is a constraint, not a score.

Instead, the selection uses four independent tests, applied in order to each candidate against the alternatives already chosen:

Residual capacity is defined in Section 7.2 as res(e) = u_max C_lo,e − v_e. T3 is the main departure from Zhang: where Zhang forbids any large shared length, T3 forbids shared elements that cannot carry the load, whatever their length. A critical junction shared by two routes is caught by T3 on its turn arcs; a long shared stretch of ample capacity passes T3 and is caught only if it also breaks T2.

Road-class eligibility (rat-run control, a hard rule, not a weight). An alternative may use a road below tertiary class only if it is the sole way to the rejoin node, and then only with the staged release of Section 8 and a reduced allocation cap (Section 11). This keeps routes off residential lanes without hiding the decision inside a penalty.

Relaxation. If fewer than two alternatives pass, the generator relaxes T2 in steps (R_max to 0.6, then 0.7), which is the completeness-oriented heuristic of Chondrogiannis et al. (kSPwLO, VLDB Journal 2020 [P]). It never relaxes T3 or T4. If still fewer than one remains, the result is no-alternative.

6.4 Selection procedure

GENERATE_ALTERNATIVES(H, d, s, D_div, K):
    candidates <- YEN(H, d, s, K_cand)          # simple paths, ascending time
    chosen <- []
    for P in candidates:                          # in order of increasing time
        if not T1(P, candidates[0]):  continue   # stretch
        if not T4(P):                  continue   # exposure and eligibility
        ok <- true
        for Q in chosen:
            if shared_length(P, Q) / min(len(P), len(Q)) > R_max: ok <- false
            if exists e in shared_elements(P, Q) with residual(e) < kappa * D_div: ok <- false
        if ok: chosen.append(P)
        if len(chosen) == K: break
    if len(chosen) < 2: relax R_max stepwise and repeat (T3, T4 fixed)
    return chosen (possibly 1, possibly empty -> NO_ALTERNATIVE)

This is a greedy construction. It is not guaranteed to return the globally best set of K (that is NP-hard in general for the dissimilarity form; Chondrogiannis et al. give exact algorithms that are exponential in the worst case and heuristics for speed (from memory of their abstract: exact OnePass and MultiPass, plus heuristic classes; verified against the paper's abstract in the KB)). It is exact for the first path, and each later path is the shortest feasible one given the earlier choices. That property is what Zhang et al. also use, so the comparison is fair.

6.5 Complexity

Let n = vertices and m = arcs of the line graph of H. Dijkstra with a binary heap is O(m log n). Yen's algorithm needs, for each of K_cand paths, up to path-length spur searches, so O(K_cand · n · m log n) in the worst case. The diversity filter costs O(K_cand · K · ℓ) for path length ℓ (each pair compares edge sets). With n ≈ 600, m ≈ 1,500 and K_cand = 12 this is a few million basic operations [E], well below a second even in Python; measured time is reported in Section 16. Running it per decision node adds a factor equal to the number of decision nodes (3 to 5 [E]). Without the local pruning, the same search on a city graph of 10^5 edges would be thousands of times slower, which is why pruning is part of the design and not an optimisation.

6.6 Variants kept for the SUMO ablation

The weights in V3 are swept over a grid (a simplex of E, J, C weights in steps of 0.1) so that the result does not depend on the arbitrary 0.4/0.3/0.3 choice. If V3 does not beat V2 in the experiments, the weighted formula is dropped from the final report, and that outcome is reported.

7. Capacity-aware traffic allocation

Generating good routes is half the problem. If every informed driver is sent to the single best alternative, that alternative becomes the new bottleneck, which is the failure Zhang et al. set out to avoid and that Hasini's staged rerouting was built to prevent. This section decides how much flow each alternative receives.

7.1 How much demand to divert

Let q_in be the flow approaching the affected block (PCU/h, from the upstream node, smoothed as in Phase 6) and C_eff the block's effective capacity. The diverted demand is the flow above a target utilisation:

D_{\mathrm{div}} \;=\; \max\!\big(0,\; q_{\mathrm{in}} - u_{\mathrm{tgt}}\,C_{\mathrm{eff}}\big)

with u_tgt = 0.9 [T], so that the affected block is not driven to saturation. For a closed block, C_eff ≈ 0 and D_div = q_in (all through traffic). The flow includes a short trend term: q_in is replaced by q_in + τ_h · dq/dt, with the horizon τ_h = 5 min and the slope clipped to ±30% of q_in [T], so a demand surge is not under-served.

Two cases are not diverted from this formula:

Demand-driven congestion (class "congestion without obstruction"): D_div is computed the same way but is capped at the measured gain: a diversion is made only if the time saved per diverted PCU, ΔT = T_stay − T_alt, exceeds Δ_min = 90 s [T] after the induced delay on the alternative is included. Otherwise the policy stays at N or A.

Local traffic with a destination inside the affected block cannot be diverted. Without origin-destination data, the model assumes the diverted share is q_in, and the shortfall between planned and realised diversion appears in the feedback (Section 7.7). A split by an origin-destination estimate is a later extension.

7.2 Residual capacity of an alternative

For each edge e of an alternative:

\mathrm{res}(e) \;=\; u_{\max}\,C_{\mathrm{lo},e} \;-\; v_e

with u_max = 0.85 [T], C_lo the pessimistic end of the band (Section 5.2), and v_e the current flow plus any flow already reserved by another incident (Section 7.6). The residual of an alternative is its bottleneck:

\mathrm{res}(P_k) \;=\; \min_{e\in P_k}\ \mathrm{res}(e)\ \cdot g_k

where g_k = 1 for fully monitored routes, g_def = 0.5 [T] if the bottleneck edge's source is a static default, and a further factor 0.5 for a road class below tertiary (Section 6.3). The factors g are deliberately blunt: they are safety margins pending calibration, not estimates of anything.

7.3 Path choice: logit on relative cost

Drivers do not all choose the exact shortest path, and the system should not assume they do. Zhang et al. use the multinomial logit, p_k = exp(−θ c_k) / Σ exp(−θ c_l), with θ = 4 [P]. Their cost c_k has unspecified units, so θ = 4 cannot be carried over to a different network. Phase 7 uses a scale-free form:

p_k \;=\; \frac{\exp\!\big(-\theta\,(t_k - t_{\min})/t_{\min}\big)}{\sum_{l}\exp\!\big(-\theta\,(t_l - t_{\min})/t_{\min}\big)},\qquad \theta = 4\ \textbf{[T]}

so that a path 15% slower than the best has a weight of exp(−0.6) ≈ 0.55 of it, regardless of whether the trip is 5 or 25 minutes. The value 4 is a starting point inherited from Zhang et al.'s θ and is calibrated in SUMO against the observed split under known guidance (Section 11). Logit is chosen over a deterministic split because it is a standard model of imperfect route perception (Dial 1971; Sheffi 1985, from memory, verify) and over full dynamic traffic assignment because DTA needs origin-destination demand and long computation that are not available at this scale.

7.4 Capacity-capped allocation

The plain logit split ignores capacity. Phase 7 adds the cap by water-filling:

ALLOCATE(D_div, alternatives {P_k}):
    remaining <- D_div;  active <- all k with res(P_k) > 0
    x_k <- 0 for all k
    repeat at most K times:
        compute logit shares p_k over active set, from times t_k(x_k)
        for each k in active: proposal_k <- x_k + remaining * p_k
        if all proposal_k <= res(P_k): x_k <- proposal_k;  remaining <- 0;  stop
        else: for each k with proposal_k > res(P_k): x_k <- res(P_k); remove k from active
              remaining <- D_div - sum(x_k)
    shortfall <- remaining
    return {x_k}, shortfall

One pass of this gives the allocation for a fixed set of times. Because times rise with load (Section 5.3), a second loop updates t_k from the new flows and repeats, with the method of successive averages: x^(n+1) = x^(n) + (1/n)(y^(n) − x^(n)), where y^(n) is the capped logit result at iteration n. Five iterations [T] are enough for a small subgraph; convergence is checked by the change in x between iterations (below 5% of D_div). This is a capacitated stochastic user equilibrium on the local subgraph; it is not a full network equilibrium, because background flows are held fixed at their observed values.

If Σ res(P_k) < D_div, the shortfall is reported. A shortfall means the alternatives cannot absorb the demand, and the correct response is to divert only what they can take, accept a queue at the incident and tell Phase 8 that the diversion is partial, not to push more traffic into overloaded alternatives. Section 14 covers this case.

7.5 Compliance and recommendation

What the system recommends and what drivers do are different things. Two factors separate them: the share of the approaching stream that receives a message (app reach p_app, unknown in the prototype), and the share of those who then follow it (compliance π). The effective response is:

\rho \;=\; p_{\mathrm{app}}\cdot \pi

The informed flow to recommend an alternative is the target diverted flow divided by the response: y_k = x_k / ρ_mid. The cap on y_k uses the high end of the response: y_k ≤ res(P_k) / ρ_hi, so that if more drivers than expected comply, the alternative still does not overflow. Under-response is the safer error: the incident block stays more loaded than planned and the next snapshot shows it, while over-response can create a second bottleneck. ρ starts as a range, for example ρ_lo = 0.2, ρ_mid = 0.4, ρ_hi = 0.7 [T], to be replaced by measured values (the response of the first users in the pilot, and in SUMO a swept compliance parameter, Section 16). Evidence on compliance is mixed in the route-guidance literature (from memory; not searched here), which is why it is a sweep and not a constant.

Practical limit. In a pilot with few app users, p_app is small and the system cannot move meaningful flow by itself: it improves the information, not the capacity. Phase 8 and Phase 9 cover other delivery channels (roadside signs, partner navigation feeds) that raise p_app. This limit must appear in the results as an explicit finding, not be hidden by assuming high reach.

7.6 Several incidents at once

When incident subgraphs share edges, the allocator solves them in one pass: incidents are ordered by D_div (largest first); each allocation reserves its flow on the shared edges (v_e is increased), and the next incident's residuals are computed after the reservation. A second pass repeats the order with the final reservations to correct early choices. Incidents on the same corridor, where one incident's alternatives include the other's affected block, are handled by T4 (exposure): the second incident's block is excluded from the first's alternatives while it is active.

7.7 Dynamics: lag, propagation and feedback

Lag. Drivers take time to reach the alternative's entrance. An allocation made now affects the alternative's flow after the travel time from the decision node to that edge. The model is quasi-static per revision but the 10 s refresh and the residual margin handle the lag, and the staged release (Section 8) prevents all drivers arriving in one wave.

Propagation. A queue forming on an alternative spills back at the jam-wave speed (Section 5.3). The exit-queue guard (Section 8) uses the observed queue at the alternative's exit, not the model's prediction.

Feedback. Each snapshot shows how much flow the alternatives actually carry. The allocator compares the realised diverted flow with the planned x_k. If the realised flow is below the plan, the informed flow is raised, up to the cap. If it is above, the informed flow is lowered at once. The asymmetry (fast down, slow up) is part of the stability rule of Section 8.

8. Staged rerouting, the exit-queue guard and stability

8.1 Hasini's staged rerouting, generalised

Hasini's design (KB, "EdgeTraffic Guard" abstract and methodology) is: alert only the block that feeds the nearby alternate (rat-run) road first, and withhold further suggestions once that road congests, as shown by the exit camera. This is the right idea, and it is the special case K = 1 of the allocation in Section 7. Phase 7 keeps it as the baseline and the ablation point (Section 16): staged release with a single alternative is exactly her protocol, so every gain claimed over it is measured against it.

Generalisation to K alternatives.

Each alternative P_k has an entrance feeder block (the upstream block whose traffic can turn into it). The release unit is the feeder block, not the individual driver.

Alternatives are released in order of residual capacity, largest first. Stage 1 alerts only the feeders of the first alternative, and only for the target flow y_1 of Section 7.5.

Stage k+1 opens when, for at least 30 s [T], the previous alternative's bottleneck utilisation is below 0.6 [T] (it still has room) and its exit block shows no queue, and the incident block still needs diversion (the realised flow minus plan is positive).

The staging prevents the whole stream arriving as one wave. Because drivers take minutes to arrive, a stage-by-stage release also gives the snapshot time to show the effect before the next stage commits more flow.

8.2 Exit-queue guard

An alternative can fill from the exit, not the entrance: a queue at the alternative's far junction spills back along it. Entrance counts alone do not see this. The guard uses the monitored exit block (or the downstream node) of each alternative:

Where the exit is not monitored (default edge), the guard cannot see the queue. The alternative is then marked unverified (g_def) and gets the lower cap; this is a limit of sparse coverage and is reported in Section 14.

8.3 Update rules and stability (no flapping)

Routing is recomputed every 10 s but advice is published under the following rules. The aim is that a driver is never told A, then B, then A again within a few minutes.

Hysteresis (Schmitt trigger). The policy thresholds of Section 5.4 have separate entry and exit values: enter A at r > 0.85, leave A at r < 0.75; enter P at r > 1.1, leave P at r < 0.9 [T]. The width of the dead band (0.2 in r) is set larger than the typical fluctuation of r from the 10 s snapshot, which is measured from the pilot data and re-set accordingly.

Minimum dwell. A published alternative set or allocation changes only if (a) the set of routes changes, or (b) a target share moves by more than 15 percentage points, and in either case no more than once per 120 s per decision node [T]. Escalation under a worsening incident bypasses the 120 s timer; relaxation never does.

Release on clearing. When the incident clears, withdrawing all advice at once would send the diverted stream back in one wave. Advice is withdrawn in the reverse of the release order, one stage at a time at 60 s intervals [T], while the incident block's queue discharges (time T_clear = q_queue / (C_eff − q_in), Phase 3). Withdrawal is held while the queue persists.

Why asymmetric. Escalating late hurts safety and queue length; relaxing late only costs some inefficiency. Fast escalation and slow relaxation follow from that.

9. Workflow with a worked example

9.1 Workflow on each snapshot revision

Pin snapshot revision r and the incident list.

Build the edge table: capacity, band, time, source, confidence, exclusions (Section 5).

For each confirmed incident, compute r = q_in / C_eff and apply the decision table (Section 5.4). If the policy is N, publish nothing new and stop for this incident.

Build the local subgraph and pick decision nodes (Section 6.1).

Generate alternatives under tests T1 to T4 (Section 6.3).

Compute D_div and the capped allocation with the MSA loop (Section 7).

Apply staging, the exit-queue guard and hysteresis (Section 8). Publish only if the rules allow a change.

Log inputs, parameters, decision and, one revision later, the realised flows.

9.2 Worked example (illustrative numbers)

An accident blocks two of three lanes on block B7. All starting values are the [T] values of Section 11. The numbers are assumed for the example and are not measurements.

Step 1: capacity and policy.

Step 2: demand to divert. D_div = 2,800 − 0.9 × 1,200 = 2,800 − 1,080 = 1,720 PCU/h.

Step 3: candidate routes and the tests. Three candidates reach the rejoin node:

Route C would have passed the length test of Zhang et al. if its shared length was under half, and still have been rejected here because the shared element cannot carry two streams. Stretch limit: 1.5, so all three pass T1.

Step 3b: plain logit versus capacity cap. Plain logit with θ = 4 on A and B: relative cost of B is (6.9 − 6.0)/6.0 = 0.15, weight exp(−0.6) = 0.549, so p_A = 1/1.549 = 0.646 and p_B = 0.354. A plain split gives A 1,111 and B 609 PCU/h. A's residual is 702.5, so plain logit would overload A by 408 PCU/h (58% above its residual). The capped allocation gives A 702.5 and B 1,000, and the demand left over is 1,720 − 1,702.5 = 17.5 PCU/h (1%), reported as a shortfall.

Step 4: compliance. With ρ_lo = 0.2, ρ_mid = 0.4, ρ_hi = 0.7 (Section 7.5):

Informed flow wanted for the target: A 702.5/0.4 = 1,756 and B 1,000/0.4 = 2,500, total 4,256 PCU/h. That is more than the whole stream (2,800), so it is not achievable even if everyone is told.

The robust cap y_k ≤ res_k/ρ_hi gives A 702.5/0.7 = 1,004 and B 1,000/0.7 = 1,429, total 2,433 informed PCU/h (87% of the stream).

Expected diverted flow under this advice: at ρ_mid, A 401.6 plus B 571.6 = 973 PCU/h; at ρ_hi, 703 + 1,000 = 1,703 PCU/h (just inside the need); at ρ_lo, 487 PCU/h.

Step 5: what the incident block sees. At ρ_mid the flow into B7 is 2,800 − 973 = 1,827 PCU/h, above its 1,200 capacity, so the queue still grows at 627 PCU/h. After 10 min the queue holds 627 × 10/60 = 104.5 PCU and a vehicle arriving then waits 104.5/1,200 h = 5.2 min. With no advice the queue grows at 1,600 PCU/h, reaching 266.7 PCU in 10 min and a wait of 13.3 min. So the advice cuts the wait at 10 min from about 13.3 to about 5.2 min at the expected response, and the system reports honestly that it does not remove the queue.

Step 6: stages and checks. Stage 1 releases A's feeder with 1,004 informed PCU/h. When A's utilisation stays below 0.6 for 30 s and A's exit block shows no queue, stage 2 opens B at 1,429. If the exit queue on A appears, A is paused and its share is moved to B, capped at B's residual; the remaining demand is the shortfall.

What the example shows. (1) Capacity-capped allocation prevents a 58% overload of the first alternative. (2) The robust cap on compliance reduces the expected diversion, trading some queue at the incident for protection of the alternatives. (3) The shared-bottleneck test removes a route that a length-only filter would keep. The Step 5 numbers should be re-computed by the SUMO run before they are used as targets, because they depend on the assumed ρ range.

10. Data and ground truth

Routing quality cannot be judged on one city map and a handful of drives. Three levels of ground truth are used, from strongest control to weakest.

Network data. One OSM extract for the prototype area, checked by hand for lane counts, one-ways and turn restrictions on the corridor (Section 4.1), with the corrections stored in a versioned patch file so SUMO and the router use identical edits. The same extract feeds SUMO's netconvert, which avoids a mismatch between the routing graph and the simulated roads.

Demand for simulation. Origin-destination demand is synthetic: random trips on the study area weighted by road class and a time-of-day profile, scaled until the unperturbed network has realistic volume-to-capacity ratios on the main corridors (0.6 to 0.9 [T]). It is not claimed to be real city demand. Mixed traffic is modelled by SUMO vehicle types with different lengths, speeds and gaps (two-wheelers, autos, cars, buses). Phase 10's simulation chapter specifies the calibration; here only the routing-relevant inputs are fixed.

Incident data. Incidents are generated from a scenario table (Section 16.2). Capacity effects use f_width values and the Highway Capacity Manual's published capacity-loss fractions for lane blockages as the reference range (HCM; Zhang et al. use a 0.35 remaining-capacity case for one blocked lane out of two; verify the HCM table).

Compliance and route-choice data. Two sources, both weak: SUMO runs with swept compliance, and the first pilot users' responses. Anything measured from the pilot is reported with its sample size.

Logs kept for every decision (Section 7 outputs): input revision, edge table summary, policy and reason, alternatives with times and residuals, allocation, staging state, and, one and five minutes later, the realised flows and times. The log contains only edge and aggregate data, no individual trajectories (Section 15).

What is not available. No labelled dataset of Indian incidents with known diversion outcomes exists in the project. I did not find one in the knowledge base, and the results should not be described as validated on real diversions.

11. Calibration and parameters

Every parameter below is either physical (measured), a published default, or a starting value with a named test. Nothing is tuned to a favourable result: the sweep ranges are fixed before the runs, and the chosen values are those that hold up across scenarios, not those that win in one.

11.1 Procedures

Capacity and BPR. Capacity per class is first taken from IRC:106 and then overwritten per monitored block by the Phase 3 measurement. The BPR fit per edge uses at least one week of 10 s flow and speed pairs, with a robust (Huber) loss, and is accepted only if the fit's error is lower than the default curve's error on held-out days. Otherwise the default α and β are kept.

Logit θ. In SUMO, give guidance with known route shares and fit θ by maximum likelihood on the realised choices. Because SUMO's route choice is not the Indian drivers' route choice, the SUMO-fitted θ is a simulation parameter, and the pilot must re-estimate it from the first real observations. This is stated as a limit (Section 14).

Response ρ. SUMO: swept from 0.1 to 0.9 in steps of 0.2, each in all scenarios. Pilot: measured as the ratio of advised-route flow increase to informed flow; reported with sample size and a confidence interval.

Thresholds. All thresholds are chosen by a grid sweep over the scenario set, then confirmed on a separate seed set to avoid choosing the values that happen to fit the tuning seeds. The held-out seeds are not used until the final run.

Order of calibration. (1) network and capacities, (2) BPR, (3) free-flow and turn delays, (4) logit θ and ρ ranges, (5) selection thresholds (σ_max, R_max, κ), (6) policy thresholds and dwell times, (7) guard values. Each step fixes the earlier ones.

12. Research evidence and comparisons

12.1 Zhang et al. (2024), read critically

Paper. Zhang, Tang, Wang and Wang, "Route Guidance Model with Limited Overlap on Freeway Network under Traffic Incidents", Journal of Advanced Transportation 2024, article 4250807, DOI 10.1155/2024/4250807 [P]. All statements below were checked against the copy in the knowledge base.

What it does. (1) Finds K shortest paths with Yen's algorithm (Dijkstra for the first path) and keeps a path only if its overlap ratio with the earlier paths is below a threshold, R_ij = l_ij / l_j, with R = 0.5 chosen after "extensive experimentation" (the paper does not show the sweep). (2) Estimates link time with BPR, α = 0.15, β = 4. (3) Splits diverted flow by multinomial logit with θ = 4, then by Q_k = P_k / ΣP_k · N_0. (4) Recomputes every 5 min with time-triggered guidance. (5) Evaluates in SUMO on the Jinan G2001 ring freeway network (IDM car following, LC2013 lane changing, 300 s detector aggregation) against Yen, A* and ant colony optimisation (ACO), in two scenarios: one lane blocked (35% capacity remaining) and the road blocked (0%). Metrics: average travel time on the diversion section, network flow, and the travel-time buffer index (TBI) for the section and the network, weighted by VKT.

Findings reported. Guidance in general improves flow and reliability. ACO gave the slowest rise in diversion-section travel time in the one-lane case. A* gave the highest network flow. The limited-overlap method showed the best network-level TBI (smaller fluctuation). In the blocked-road case, algorithms did not differ significantly on travel time. The paper itself notes that efficiency and reliability do not move together and that the best algorithm depends on the metric.

Limitations (what I found).

What to reuse. The pipeline structure (alternatives, probabilistic assignment, periodic update), BPR with the default parameters as a baseline, the SUMO-in-the-loop evaluation using Python control, and the TBI as a reliability metric. I take the TBI definition as given in the paper, TBI_j = (t_0.95,j − t_j) / t_j^f.

12.2 Comparison of routing approaches

The assessment is qualitative, from the literature and the properties of the algorithms; it is not a ranking from experiments. "Dynamic updates" means cost of recomputing on a new snapshot.

Reading the table. No single row dominates. Yen with a diversity filter is the straightforward baseline; penalty and plateau methods are strong because they produce diverse routes without a filter. Capacity awareness and incident awareness are not properties of any of these algorithms: they come from the edge costs, exclusions and allocation wrapped around them. That is why this phase specifies the wrapping in detail and leaves the generator as a swappable component tested in Section 16.

12.3 Architecture recommended

A staged pipeline: incident-class policy → incident-adjusted local graph → candidate generator (swappable) → diversity and bottleneck selection → capacity-capped allocation → stability control. The generator is Yen in the baseline build. If the SUMO comparison shows the penalty method matches it with lower cost, the generator changes and nothing downstream does.

12.4 What is excluded and why

ACO and metaheuristics are excluded from the core. They have no optimality guarantee, depend on iteration counts and random seeds, and are slow to react to a changing snapshot. Zhang et al. found ACO best on one metric in one scenario, which is evidence worth testing but not a reason to adopt it. In line with Q53, no machine learning or metaheuristic is used for novelty's sake. ACO is kept as a reproduction baseline only if time permits.

Full DTA is excluded for lack of origin-destination data and run-time.

Pareto routing is deferred: it needs preference weights that this project has no data to set.

12.5 Novelty assessment

The individual components are known: K-shortest paths (Yen), limited-overlap alternatives (Chondrogiannis et al.; Zhang et al.), penalty and plateau alternatives, BPR, logit assignment, staged release. Combination alone is not a contribution. Where I think there is an original element, and what evidence is still needed:

I have not done a systematic literature search for each of these; "I did not find" means the knowledge base and the papers I opened do not contain it, not that it does not exist. Before the paper claims novelty, a structured search (Scopus, Google Scholar, TRB) for route guidance with uncertain capacity and incident-type policies is required. If prior work exists, the claim narrows to the integration and the evaluation.

12.5b What the evidence does not tell us

Published simulations are on freeways or synthetic networks. Whether any of them transfers to Indian mixed traffic with low app penetration is not established. The decision rules in Section 5.4 are my design, motivated by traffic-flow reasoning (capacity, queues, spillback), not derived from a published decision procedure.

13. Integration with Phases 5, 6 and 8

With Phase 6 (server). Phase 7 runs as a service next to the verification service and reads only the interfaces Phase 6 publishes: GET /v1/network/snapshot with its delta stream, GET /v1/incidents?active=1&bbox=… with its event stream, and the blocks and edge_capacity tables. It writes to its own tables (routing_decision, routing_alternative, routing_log) in the same PostgreSQL instance. Internal calls use the mutual TLS or signed service tokens that Phase 6 defines. Phase 7 never writes to edge_capacity or to the incident table; ownership stays with Phase 6, with two exceptions that Phase 6 assigned to Phase 7: the static defaults of Section 4.3 and the use of the fitted BPR parameters.

Consistency rule. All reads for one routing run use a single snapshot revision. If the incident list refers to a block missing from that revision, the run waits for the next revision (at most 10 s) rather than mixing.

Decision record (what Phase 8 receives).

Events are emitted on change only (Section 8.3): decision.created, decision.updated, decision.withdrawn, alternative.paused, alternative.resumed.

With Phase 8 (alerts). Phase 8 decides which users and which wording. Phase 7 sets what may be said and with what limits: it never marks an alternative as safe, only as "recommended, with confidence c", and any alternative flagged unverified must carry that caveat in the message. A policy of N means no alert at all; A means an information message without an instruction; P and F mean instructions with the alternatives; R means instructions with conditions.

With Phase 5 (communication). Nothing in Phase 7 travels over the node links. Node capacity reports reach the server by the Phase 5 uplink, and Phase 7 sees them through Phase 6. The only Phase 7 data that reach a node are none: it is a server-only service. (If a later phase adds roadside displays, they connect through Phase 8 as a client of the decision record.)

Operator inputs. Scheduled work zones come from a small operator form or file: edge or block, lane count remaining, start, end, vehicle restrictions. They are entered as scheduled incidents with a known, narrow band, and then pass through the same decision table (row "work zone"). An unscheduled work zone is detected like any other lane blockage and falls under the accident or stalled-vehicle rows until an operator marks it.

Service interface for testing. A single replay entry point takes a stored snapshot and incident list and returns the decision, so SUMO runs and the field pilot use the same code path. Parameter sets are versioned, and every decision records the parameter-set id.

14. Failure cases and fallbacks

Limits of this phase (also in Section 18). The design has not been validated on real diversions; the SUMO results depend on SUMO's driver models; the compliance and reach are unknown; and capacity defaults for unmonitored edges are estimates. These limits must be stated wherever results are quoted.

15. Security, privacy and reliability

Privacy by design. The app is accountless (project decision). Routing therefore works on aggregate edge data: flows, queues, capacity bands. It never needs a user's identity or a stored trajectory. A route request carries an origin and destination (or a position) and is answered from the current decision and the static graph; the request is not logged with an identifier, and any coordinates kept for debugging are rounded and expire (Phase 9 sets the exact app rules). The routing log holds edge-level and decision-level records only.

Integrity of the input. Routing trusts only the verified snapshot, not raw node messages (Phase 6 has already verified them). A forged or faulty node can at worst make one block appear closed or open; Phase 6's neighbour verification limits this, and Phase 7 adds a second guard: a policy of F or P that rests on a single edge whose confidence is below 0.5 is capped at A until a second edge or source supports it [T].

Abuse resistance. A person who wants to push traffic onto a street (or off it) could try to inject false incident reports. Because only confirmed, verified incidents change routing and user-submitted reports (if allowed in Phase 9) are informational, this path is closed in the prototype. If user reports later contribute evidence, they will need rate limits and corroboration.

Safety constraint. A diversion must not send traffic onto a road the system cannot assess. The class eligibility and unverified-cap rules limit the risk but do not remove it. The final system should include a human-reviewed exclusion list (school zones, hospital access, narrow lanes) that the router cannot override.

Reliability. The routing service is stateless apart from the policy-state table (previous decision per incident), which is stored in the database; restart takes seconds. The service is idempotent per snapshot revision (the same input gives the same decision), which makes replay, testing and recovery simple. Run time per revision is monitored, and if it exceeds half the snapshot period, a smaller subgraph (γ reduced to 1.3) is used and an alert is raised.

Determinism. Given a snapshot revision, a parameter set and a random seed (where used), the output is reproducible. The allocation and selection steps use no random numbers; only SUMO's driver model is stochastic.

16. SUMO testing, metrics and ablations

Phase 10 owns the full simulation and validation chapter. This section fixes what Phase 7 needs from it, so that the routing claims can be tested on their own.

16.1 Set-up

Network. Built from the prototype-area OSM extract with SUMO's netconvert (Section 10), with the corridor corrected by hand. Mixed traffic uses separate vehicle types (two-wheeler, auto-rickshaw, car, bus) with different length, speed and minimum gap, and SUMO's sublane model for lateral movement (from memory, verify the sublane options in the SUMO documentation). Car following and lane changing follow Zhang et al.'s choice of IDM and LC2013 as the default, with parameter ranges for the mixed fleet taken from Phase 10's calibration.

Control loop. A Python controller drives SUMO through TraCI at 10 s steps, as Zhang et al. did. Each step it (1) builds the snapshot Phase 6 would publish (from simulated node counts, with sensing noise, latency and coverage limits applied), (2) calls the Phase 7 replay entry point, and (3) reroutes the compliant fraction of informed vehicles by TraCI route change. Every method uses the same controller; only the routing module changes.

Incident implementation. Lane blockage by closing lanes or stopping a vehicle for a set duration (TraCI), with the usable-width fraction recorded as ground truth; waterlogging as a speed cap or a closure on a segment; a work zone as a scheduled lane closure.

Compliance. Each vehicle informed by the system follows the advice with probability π; vehicles are informed with probability p_app. The product ρ is swept (Section 16.2).

Ground truth. SUMO's own edge flows and queues, available to the evaluator but hidden from the router except through the simulated node reports.

16.2 Scenarios

16.3 Methods compared

Reproduction caveat. B5 is reproduced from the paper's description. The paper does not give every parameter (for example the exact time-trigger delay and the diversion points), so B5 is our reading of the method and is labelled as such. Differences from the published figures are expected and must not be reported as a refutation of the paper.

16.4 Metrics

16.5 Runs and statistics

Repeats. At least 20 random seeds per scenario and method for the main comparison, 30 for the headline scenarios (S2, S3, S5, S8) [E]. A seed fixes both demand and the driver-model randomness, and is shared across methods so that the comparison is paired.

Compute budget. About 13 scenarios × 9 methods × 20 seeds ≈ 2,300 runs. The run time of one scenario on a laptop is to be measured first; if it is several minutes, the sweep is cut by running full seeds only on the headline scenarios and a smaller seed count elsewhere, and the cut is reported.

Tests. Paired Wilcoxon signed-rank test between each method and P for each metric and scenario, with Holm correction across comparisons; a Friedman test across all methods first. Report the median difference with a bootstrap 95% confidence interval and an effect size, not only p-values.

Tuning versus testing. Parameters are tuned on one seed set and the final comparison is run on a separate seed set that was not used for tuning (Section 11.1).

Pre-stated hypotheses. H1: P reduces total travel time against B5 in S2, S3 and S8. H2: P reduces alternative congestion time against B3, B4 and B5. H3: P does no harm in S5 (demand-only) and S10 (false detection), with fewer false diversions than B5. H4: P has fewer advice changes than B5 in S9. Any hypothesis that fails is reported as failed.

16.6 Ablations

16.7 Timing and field checks

On the target server hardware, time the full decision for the largest subgraph used, over 1,000 replayed snapshots, and report median and 95th percentile against the 1 s target (Section 2). The field check (L3) is limited to confirming that recommended routes are physically passable and legal and that their free-flow times match the model within 20% [T].

17. Final configuration

The configuration below is the starting build for the prototype. Every [T] value is replaced by the calibrated value after Section 16 and the result is recorded in the parameter-set file (versioned, referenced by every decision).

18. Unresolved decisions

These need an answer from you or a result from testing before the design is final. I list a recommendation where I have one.

Questions 71 to 78 and 40 from your earlier list remain open and may change values in Section 11. I have not reopened them here.

19. References

Status: read = opened in the knowledge base copy; listing = existence and bibliographic details confirmed by a web search listing but the paper itself not opened; memory = from my memory, to verify before citing.

Core routing papers

X. Zhang, J. Tang, C. Wang, C. Wang, "Route Guidance Model with Limited Overlap on Freeway Network under Traffic Incidents," Journal of Advanced Transportation, 2024, Article 4250807. DOI 10.1155/2024/4250807. (read)

T. Chondrogiannis, P. Bouros, J. Gamper, U. Leser, D. B. Blumenthal, "Finding k-shortest paths with limited overlap," The VLDB Journal 29, 1023–1047, 2020. DOI 10.1007/s00778-020-00604-x. (read: abstract and introduction)

J. Y. Yen, "Finding the K shortest loopless paths in a network," Management Science 17(11), 712–716, 1971. (listing)

D. Eppstein, "Finding the k shortest paths," SIAM Journal on Computing 28(2), 652–673, 1998. (listing for the paper; page numbers and volume from memory)

I. Abraham, D. Delling, A. V. Goldberg, R. F. Werneck, "Alternative routes in road networks," ACM Journal of Experimental Algorithmics 18, 2013. (listing; DOI not confirmed, verify)

A. Paraskevopoulos, C. Zaroliagis, "Improved alternative route planning," in ATMOS 2013, OASIcs vol. 33, 2013. DOI 10.4230/OASIcs.ATMOS.2013.108. (listing)

V. Akgün, E. Erkut, R. Batta, "On finding dissimilar paths," European Journal of Operational Research 121(2), 232–246, 2000. (listing)

E. W. Dijkstra, "A note on two problems in connexion with graphs," Numerische Mathematik 1, 269–271, 1959. (memory)

P. E. Hart, N. J. Nilsson, B. Raphael, "A formal basis for the heuristic determination of minimum cost paths," IEEE Trans. Systems Science and Cybernetics 4(2), 100–107, 1968. (memory)

Traffic flow, assignment and capacity

Bureau of Public Roads, Traffic Assignment Manual, U.S. Department of Commerce, 1964 (BPR function). (memory)

S. Dial, "A probabilistic multipath traffic assignment model which obviates path enumeration," Transportation Research 5(2), 83–111, 1971. (memory)

C. F. Daganzo, Y. Sheffi, "On stochastic models of traffic assignment," Transportation Science 11(3), 253–274, 1977. (memory)

Y. Sheffi, Urban Transportation Networks, Prentice-Hall, 1985. (memory)

Indian Roads Congress, IRC:106 Guidelines for Capacity of Urban Roads in Plain Areas (PCU values and design capacities). (memory; table values to verify)

Transportation Research Board, Highway Capacity Manual (capacity loss under lane blockage). (memory; table values to verify)

Delhi volume-delay function study, TRB record 2671565. (listed in the knowledge base; not opened)

Tools and simulation

G. Boeing, "OSMnx: New methods for acquiring, constructing, analyzing, and visualizing complex street networks," Computers, Environment and Urban Systems 65, 126–139, 2017. (memory)

P. A. Lopez et al., "Microscopic traffic simulation using SUMO," IEEE ITSC, 2018. (memory)

M. Treiber, A. Hennecke, D. Helbing, "Congested traffic states in empirical observations and microscopic simulations," Physical Review E 62, 1805, 2000 (IDM). (memory)

J. Erdmann, "SUMO's lane-changing model," in Modeling Mobility with Open Data, Springer, 2015 (LC2013). (memory)

NetworkX documentation, shortest simple paths (Yen) and shortest-path functions. (to open when the implementation is written)

Project documents

EdgeTraffic Guard research knowledge base: sources on Zhang et al. (Source 33), kSPwLO (Source 32), Hasini's three papers (Source 25) and the staged rerouting summary.

EdgeTraffic Guard Phases 1 to 6 documents (capacity semantics from Phase 3; snapshot and incident interfaces from Phase 6).
