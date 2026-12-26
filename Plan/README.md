# EdgeTraffic Guard — Implementation Handover v3

This folder contains 11 phase documents (Phase 0–10), seven shared support documents and a source traceability audit.

## Read in this order
1. `Project_Architecture.md`
2. `Parameters_and_Decisions.md`
3. `Team_Work_Distribution.md`
4. Assigned `Phase_N_*.md`
5. Shared contracts: `Data_Schemas_and_APIs.md`, `Dataset_and_Labelling_Guide.md`, `Benchmark_and_Metrics.md`
6. `Source_Traceability_Audit.md`

## Evidence labels
- `[LOCKED]` frozen architecture choice
- `[P]` published/source-reported result
- `[E]` engineering estimate
- `[T]` target/starting value to test
- `[C]` calibrated from project evidence
- `[MEASURED]` actual project result with reproducible evidence
- `[UNRESOLVED]` missing or conflicting decision

## Important status
The team currently has a Dell Precision 3680 workstation (i7-14700, 32 GB RAM, RTX 2000 Ada 16 GB, Ubuntu 22.04.5) for development/training. It does not currently own the physical Pi/Hailo node. Physical deployment, Hailo performance, radar, thermal/power and HIL tests remain BLOCKED until hardware access. Site footage and permission are not assumed.

## File map
- `Phase_0_Setup.md` — Setup and Environment
- `Phase_1_Camera_Setup.md` — Camera and Hardware Setup
- `Phase_2_Object_Detection.md` — Dataset and Object Detection
- `Phase_3_Traffic_Analysis.md` — Traffic Analysis and Incident Detection
- `Phase_4_Edge_Runtime.md` — Edge Processing and Runtime
- `Phase_5_Backend_MQTT.md` — Backend and MQTT Communication
- `Phase_6_Incident_Verification.md` — Incident Verification
- `Phase_7_Routing.md` — Routing and Traffic Allocation
- `Phase_8_Alerts.md` — Alerts and Notifications
- `Phase_9_Mobile_App.md` — Mobile Application
- `Phase_10_Testing.md` — Simulation and Final Testing
- `Project_Architecture.md`
- `Data_Schemas_and_APIs.md`
- `Dataset_and_Labelling_Guide.md`
- `Benchmark_and_Metrics.md`
- `Parameters_and_Decisions.md`
- `Team_Work_Distribution.md`
- `Source_Traceability_Audit.md`

The original phase chapters are preserved in their respective files. For any mismatch, follow source precedence in `Parameters_and_Decisions.md`. The research knowledge base was not available in the current project file listing and is explicitly marked as not inspected in the audit.
