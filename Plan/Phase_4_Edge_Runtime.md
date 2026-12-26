# Phase 4 — Edge Processing and Runtime

> Engineering handover v3. Source authority: implementation master's Final Decision Freeze, then Technical Audit and Consolidated Amendments, then original phase chapter, then research paper, then v2. Numerical labels: [LOCKED], [P], [E], [T], [C], [MEASURED], [UNRESOLVED].

## A. Phase overview
**Objective.** One edge application container with internal modules; host-managed Hailo runtime/driver, systemd, time sync, watchdog and durable local queue. Continue laptop video replay/virtual-node development while Pi/Hailo unavailable. Never label virtual performance as physical edge performance.

**Primary responsibility.** Aditya (primary); Lokesh supplies traffic-analysis interface tests.

**Scope boundary.** Implement this phase's outputs and tests. Do not silently absorb downstream responsibilities. Shared contracts live in `Project_Architecture.md` and `Data_Schemas_and_APIs.md`.

## B. Methodology and architectural decisions
One edge application container with internal modules; host-managed Hailo runtime/driver, systemd, time sync, watchdog and durable local queue. Continue laptop video replay/virtual-node development while Pi/Hailo unavailable. Never label virtual performance as physical edge performance.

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
One edge application container with internal modules; host-managed Hailo runtime/driver, systemd, time sync, watchdog and durable local queue. Continue laptop video replay/virtual-node development while Pi/Hailo unavailable. Never label virtual performance as physical edge performance.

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
One edge application container with internal modules; host-managed Hailo runtime/driver, systemd, time sync, watchdog and durable local queue. Continue laptop video replay/virtual-node development while Pi/Hailo unavailable. Never label virtual performance as physical edge performance.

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
Phase 5 receives signed/validated node identity, sequence/epoch, timestamp quality, health state, event and telemetry envelope, and offline backlog semantics.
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
**Primary / supporting:** Aditya (primary); Lokesh supplies traffic-analysis interface tests.

Parallel work is permitted against versioned mocks. The critical path must not depend on Sumith's availability. Phase 10 is team-wide integration and evaluation.

## Original implementation-master source chapter (preserved)
The following text is transcribed from the corresponding phase range of the implementation master. It is retained to preserve the original equations, parameters, procedural details and experiment notes; the final decision freeze and technical audit supersede any conflicting legacy instruction.

Delivery states and identity. Every row has an epoch (a random 64-bit number created when the database is created, so a wiped database cannot reuse old sequence numbers) and a sequence number that survives reboots. A row moves through four states:

queued, written and committed.

sent, the broker returned PUBACK.

acked, the server confirmed it stored the record, using one cumulative acknowledgement per batch.

retained for 7 days [T], then pruned.

Only the server's acknowledgement moves a row to acked. PUBACK only paces sending, because it proves the broker has the message, not that the server stored it. This is custody transfer in the sense of RFC 4838, which compares it to "a database commit transaction" (RFC 4838, section 3.10) [P]. MQTT QoS 1 can deliver a message twice, so the server de-duplicates on (node, epoch, sequence) and the retained week lets it ask for a resend from any sequence number.

5.3 Reconnection and drain

Reconnect delays use exponential back-off with full jitter, so fifty nodes that lose a cell tower together do not reconnect in the same second:

d_k = \mathrm{Uniform}\left(0,\ \min\left(d_{max},\ d_0 \cdot 2^{k}\right)\right), \qquad d_0 = 1\ \mathrm{s},\ d_{max} = 60\ \mathrm{s}

Here k counts consecutive failed attempts. The keep-alive is 30 s [T], chosen to sit under typical carrier NAT idle timeouts, which I have not verified for your network; measure the shortest idle time that survives on your SIM. The MQTT session uses Clean Start false with a finite Session Expiry Interval so that messages queued for the node survive a short disconnect (HiveMQ explanation of the two expiry intervals) [P]. In Mosquitto, persistence is off and each client's queue is capped at 1,000 messages by default (mosquitto.conf) [P], so Phase 5 must set both explicitly.

Drain order after reconnect

A live snapshot: the latest P1 record for the block, and every active incident restated at its current stage. The server learns the present state first.

The P0 backlog, oldest first.

P1 backlog.

P2 history, newest first, at no more than 20 records per second [T], with live records always sent ahead of backlog.

The drain time is the backlog divided by the rate:

T_{drain} = N_{backlog} / r_{drain}

For 8,640 ticks (one day) at 20 per second that is 432 s, about 7 minutes; a 7-day outage takes about 50 minutes [E, arithmetic]. Volume is small, so the queue is not rate-limited for bandwidth; the limit protects live traffic.

Late records must not raise alerts. Replayed rows carry replayed: true, the original creation time and the send time. An incident that was confirmed and cleared while the node was offline is sent as one episode summary (onset, confirmation, clearance, peak belief, sensors); the individual transitions stay in the local database. Phase 6 must ignore any record older than a maximum alert age (starting value 120 s [T], to be agreed with Phase 8) when deciding whether to alert, while still storing it as history.

flowchart LR
  A[analysis] -->|enqueue, acknowledged after commit| Q[(uplink queue, SQLite on SSD)]
  Q -->|publish, QoS 1| B[broker]
  B --> S[server]
  S -.->|cumulative application ack| Q

5.4 Node states and what triggers them

The node has three states, with flags that say why. Normal: everything works. Degraded: output is valid but weaker, and the flags tell the server how to weigh it. Safe: the node cannot observe the road, so it says so and nothing else. Safe never reports a block as free (Phase 1's rule: "I cannot see", not "the road is empty").

Load-shedding ladder (Phase 1's order: audio first, segmentation second, frame rate third; the temperatures are [T], taken from Phase 1's 75 °C target):

Restore one level at a time after 5 minutes below 70 °C [T].

5.5 Evidence clips and retention

Phase 3 left the retention rule to this phase. The rule: when a belief reaches suspected, the recorder writes a clip from 15 s before to 15 s after, stream-copied without audio, with its SHA-256 and the record sequence number. The folder is capped at 3 GB and 200 clips, oldest deleted first, and nothing older than 14 days [T] is kept. Clips are never uploaded automatically; an operator retrieval is a node-initiated, logged upload triggered by a signed command (Section 9). Audio is never recorded. Whether clips are on by default in the field is a privacy-policy decision (Section 14); in the prototype they are on.

5.6 How long can a node run offline?

Design target: at least 30 days [T] with no loss of P0 records and every record correctly tagged. The limits are the queue (about 290 days at the 2 GB cap), the clock (RTC holdover, Section 6), credential lifetime (at least 90 days, Section 9), and configuration freshness; after 7 days offline the node sets stale_config so the server knows its thresholds may be old.

6. Time, power loss, watchdogs and storage integrity

Decision: chrony keeps the clock with the Pi 5's battery-backed RTC as the fallback; a mains failure triggers a graceful shutdown from the UPS signal, with SQLite and ext4 as the safety net for a hard cut; and a four-layer watchdog chain ends in the SoC's hardware watchdog. Every layer is tested by deliberately breaking it (Section 11).

6.1 Time

All fusion inside the node uses the monotonic clock, so wall-clock error never breaks the camera–radar tolerance windows of Phase 1. Wall time matters for three things only: correlating nodes on the server (tolerance ±2 s, Phase 1), the time-of-day bins of the Phase 3 baselines, and TLS certificate validity. That makes the requirements loose, and the design uses them.

chrony configuration (starting point, [P] directives)

makestep 1.0 3: step the clock if it is off by more than 1 s, but only during the first three updates after start; chrony's documentation advises stepping "only on boot" so programs that assume time moves forward are not disturbed (chrony.conf).

rtcsync: the kernel copies system time to the RTC every 11 minutes while synchronised, and chrony does not model RTC drift (same page).

driftfile: stores the measured frequency error so chrony compensates from the first second after a restart, before it has fresh measurements (same page).

Sources: three or four public or carrier NTP servers plus the project server, and the Pi serves NTP on the camera link as in Phase 1. The default maxdistance is 3 s (same page).

The Pi 5 RTC needs a backup battery on its connector, and trickle charging is enabled with dtparam=rtc_bbat_vchg=3000000 in config.txt according to a vendor accessory page (Core Electronics) [P, vendor page]. I did not find the RTC's accuracy or the battery's holdover time in a source I could open, so both are measured in Section 11.

Time states. The state tells Phase 3 and the server how far to trust a timestamp:

Without sources, the worst-case error grows linearly with the uncertainty of the clock frequency:

e(t) \le e_0 + \rho \, t

Here e_0 is the error at the last sync (s), ρ the residual frequency uncertainty (parts per million, i.e. µs of error per s), and t the time since the last sync (s). The time to exceed the 50 ms bound is 0.05 / ρ. For an uncompensated 20 ppm crystal that is 2,500 s (about 42 min); for a drift-compensated 2 ppm it is about 7 h [E, arithmetic on assumed ppm values]. The 2 s limit is reached after about a day at 20 ppm. The real ρ of your Pi is a Section 11 measurement: reconnect after a long outage and read chrony's first correction.

Rules

Each record carries boot_id, the monotonic nanosecond stamp, the UTC time, time_q and an error bound in milliseconds.

A clock step larger than 1 s produces a clock_step event (old time, new time, monotonic stamp) and increments clock_epoch; Phase 3 discards windows that straddle a step, as Section 4 promised.

Baseline learning pauses unless the state is synced or drifting, so a wrong clock cannot file a morning peak under the wrong half-hour bin.

With no valid RTC and no network at boot, wall time is the last saved time (written atomically every 60 s [T]) plus monotonic elapsed time, and records say unsynced.

A node with a bad clock may reject a valid TLS certificate whose notBefore lies in its future. The first correction therefore uses plain NTP over UDP, and TLS starts only after the first step. Authenticated time (NTS, RFC 8915, supported by chrony) is an option if the carrier's NTP cannot be trusted [from memory, not read].

6.2 Power loss

Phase 1 sized the unit at about 21 W typical on a 12 V bus with a 12.8 V, 6 Ah LiFePO4 pack of about 77 Wh, which is 1.8 to 3 h of runtime [E, Phase 1]. The UPS model is not yet chosen; the requirements are a mains-state signal the Pi can read and an output that restores power by itself when mains returns.

A halted Pi 5 does not necessarily restart when 5 V stays present. The Raspberry Pi documentation describes an RTC wake alarm through /sys/class/rtc/rtc0/wakealarm and an EEPROM POWER_OFF_ON_HALT setting [from memory, to verify]. The simplest dependable arrangement is a UPS that cuts its output after the shutdown delay and restores it with mains; the RTC wake alarm set to "in 10 minutes" before shutdown is the backup.

Brown-out. vcgencmd get_throttled reports under-voltage now (bit 0), throttling now (bit 2), soft temperature limit (bit 3), and the sticky "has occurred" versions (bits 16 to 19) [from memory of Raspberry Pi documentation; Phase 1 uses the same command]. Any under-voltage bit raises a flag, and three events in a day mark the supply as suspect in the health record.

Hard cut (no UPS, or the battery ran out). Protection comes from the ext4 journal, SQLite synchronous=FULL, and atomic file replacement for every state file: write a temporary file, fsync it, rename it over the old one, fsync the directory. The honest limit is hardware: consumer SSDs have no power-loss protection, and some USB-to-SATA bridges mishandle cache flushes, so no document can promise zero corruption. Section 11 runs a power-cut loop to bound it.

6.3 Watchdog chain

Two supervisors for one thing conflict: Docker advises restart policies and warns against combining them with a host process manager managing the same containers (same Docker page) [P]. So systemd supervises only the supervisor, Docker supervises the containers, and the supervisor's docker restart is an explicit action for hangs, which restart policies do not see. Plain Docker marks an unhealthy container but does not restart it [from memory, to verify], which is why layer 1 exists.

The supervisor runs on the host, not in a container, because restarting containers needs the Docker socket, and a container holding that socket has root on the node.

Escalation, with a boot-loop guard

First failure of a service: restart it.

A second failure inside 10 min: restart it and the services that depend on it (perception then analysis).

A third inside 30 min, for a Hailo or PCIe fault: reload the hailo_pci kernel module and restart perception [E, to verify on your unit].

A fourth: reboot the node.

More than 3 supervisor-initiated reboots in 60 min: stop rebooting, enter the safe state, send a P0 record and wait for an operator. The counter lives on disk so it survives the reboots it counts.

Memory limits. Each container gets a limit from the Section 3 budget with a margin of about 50% [E]: perception 1.8 GB, audio 0.6 GB, analysis 0.5 GB, uplink 0.4 GB, recorder 0.3 GB, radar 0.15 GB, about 3.8 GB in total against 8 GB. A leak then kills the culprit, and the restart policy brings it back, instead of starving the node.

6.4 Storage integrity

The operating system sits on a high-endurance microSD (read-mostly) and /data, including /var/lib/docker, on the SSD (Phase 1's split).

Docker's local log driver rotates at 20 MB per file and keeps 5 files by default (Docker docs) [P], which is already bounded; set it explicitly anyway.

Disk pressure. Below 20% free the self-test warns; below 10% clips and debug logs stop; below 5% the node prunes acknowledged rows and drops P3. P0 records are the last thing written and never evicted.

Corruption handling. At boot the uplink runs PRAGMA quick_check on the queue. If it fails, the file is moved aside as outbox.corrupt.<time>, a new database with a new epoch is created, recovery of the old one is attempted offline, and a P0 storage_corruption record is sent. State files carry a CRC and a schema version, and the loader falls back from the newest generation to the previous one, then to the Phase 3 defaults with baseline_young set.

Baseline snapshots. Phase 3's 14-day baselines are stored as compact per-bin summaries (48 half-hour bins, weekday and weekend, a handful of quantiles per measure), a few kilobytes [E], written every 10 min [T] and at shutdown. An outage of any length therefore does not reset them; only a corrupted pair of snapshots does.

Wear. Queue writes are about 7 MB a day, perhaps 35 MB a day after WAL write amplification of 3 to 5 times [E]. Clips are the heavy writer, at most a few GB a day, so endurance is not the binding constraint on a 256 GB SSD, but check the TBW rating of the drive you buy.

7. Configuration, model and update management, with rollback

Decision: nothing on the node changes unless it arrives as a signed, versioned artefact, passes a pre-flight check, survives a probation period and is then committed. Every change can be undone automatically, and an update that breaks the node's own connection to the server is rolled back instead of stranding the node. Updates are pulled by the node, never pushed to it, which keeps the outbound-only rule.

7.1 What is versioned

7.2 Authenticity

Every release and model bundle is described by a signed manifest with: a release id, a monotonic release_seq, a creation time and an expiry, the sha256 of every image and model file, the compatibility fields (IPC schema, record schema, calibration schema, host driver and HailoRT versions) and an Ed25519 signature by an offline release key, identified by a key id [E]. The node verifies the signature against a trusted key list baked into its image, requires release_seq to be higher than the committed one, and rejects an expired manifest. The sequence number stops an attacker replaying an old, vulnerable release; the expiry stops a frozen server from silently keeping a node on stale software. These two ideas come from the attack classes (rollback, freeze) described by The Update Framework [from memory, not opened]. Full TUF roles and thresholds are not needed at prototype scale and are listed as production work.

A deliberate rollback is itself a new manifest with a higher release_seq that points at old content, so rolling back never needs a sequence number to go down.

7.3 Delivery

The supervisor polls for a manifest every 15 min [T] and also reacts to a "config available" notice on the node's MQTT subscription. Image layers are large relative to a cellular plan: a first full set of images is probably 1 to 2 GB and later releases a few hundred MB of changed layers [E, unmeasured]. Downloads are resumable, verified per layer, run only when the link is idle, and capped at 30% of the measured uplink [T]. On a metered SIM, bulk downloads can instead be done over the maintenance link at the site; this is a cost decision for you (Section 14).

7.4 The update pipeline

Verify the manifest: signature, key id, release_seq, expiry, compatibility with the running host driver pair.

Download to /data/releases/incoming, resumable, digest checked per layer, refused if free disk is under twice the download size.

Stage: load or pull images by digest and create the containers without starting them.

Pre-flight: hailortcli fw-control identify answers (the check Hailo staff recommend for a broken device or socket link, Hailo community) [P], the SQLite version is not in the affected range, the configuration validates.

Replay gate (model bundles only): run the candidate on recorded clips at 1 to 2 fps in a quiet period, because the accelerator budget (Phase 1) cannot run two detectors live. Pass criteria [T]: it loads, runs 1 h without a crash, class-wise vehicle counts stay within a tolerance of the current model on the same clips (the tolerance comes from Phase 2's acceptance test), and P95 latency stays inside the Phase 2 budget. Accuracy against labels is checked off the node on the golden test set, as Phase 2 specifies.

Activate, only when the node is normal, no confirmed incident is active, and the local time is inside the quietest window (lowest-flow half-hour bins of the baseline; 02:00 to 04:00 until a baseline exists [T]). Otherwise wait, up to 7 days, then tell the operator. The state file records phase = switching, the maintenance flag is set, and containers are swapped one at a time, perception last. Expected outage at most 60 s [T].

Probation, 30 min [T]. All self-test items pass; frame rate at least 14.5 fps (Phase 1's V6 figure); no restarts; records pass schema validation; the server acknowledges a record within 5 min (a connectivity-gated commit); and the rate of suspected incidents stays under 3 times the 7-day median.

Commit or roll back. Commit marks the release good, keeps the previous release and model, and deletes older ones. Roll back automatically on: 3 restarts in 10 min, a failed self-test, no record for 60 s, frame rate under 10 fps for 5 min, no server acknowledgement within 10 min of activation when the link was up beforehand, or more than 2 reboots during probation. Rolling back restores the previous release, marks the candidate bad with a reason, sends a P0 update_failed record, and never retries that release id.

The state file (current, previous, candidate, phase, boot counter, committed flag) is replaced atomically, so a power cut at any step resumes correctly: a node that boots while in probation increments the counter and rolls back at the third boot; a node found mid-switch finishes or reverts by the marker. The boot counter has to be kept by software, because the Raspberry Pi firmware "does not keep track of boot attempts" (Bootlin on RAUC for the Pi 5) [P].

7.5 Why the host OS is not A/B updated

A/B root partitions with automatic rollback are the standard answer for embedded Linux, and RAUC is the common open-source tool. On the Pi 5, the Bootlin write-up had to write a custom RAUC backend around the firmware's autoboot.txt and tryboot mechanism, and notes that one workaround relies on an undocumented firmware feature (same article) [P]. That is a project of its own. The decision is: the OS, kernel and Hailo driver are pinned (apt-mark hold on those packages, no unattended upgrades), updated rarely by hand in a maintenance window with a golden image of the SSD taken first, and everything above them is updated by the container pipeline above. OS-level A/B is production work. The accepted risk is that a bad kernel or driver update needs a visit to the pole.

7.6 Rules and threshold changes
