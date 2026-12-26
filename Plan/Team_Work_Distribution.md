# Team Work Distribution

## Phase ownership
| Phase | Primary | Supporting |
|---|---|---|
| 0 Setup | Team-wide; Aditya coordinates | All |
| 1 Camera/hardware | Aditya | Sumith inventory/checklist |
| 2 Dataset/detection | Aditya | Lokesh training/data support; Sumith annotation QA |
| 3 Traffic analysis | Lokesh | Aditya track outputs; Sumith fixtures |
| 4 Edge runtime | Aditya | Lokesh interface tests |
| 5 Backend/MQTT | Aditya | Lokesh consumer validation; Sumith JSON tests |
| 6 Incident verification | Lokesh | Aditya envelope; Sumith test cases |
| 7 Routing | Hasini | Aditya/Lokesh mocks/contracts |
| 8 Alerts | Hasini | Aditya campaign consumer |
| 9 Mobile app | Aditya | Hasini notification/campaign integration |
| 10 Integration/testing | Team-wide; Aditya coordinates | Each phase contributor |

## Parallel work
- Aditya: Phase 1 site/camera preparation; Phase 2 detector/data; Phase 4 runtime shell; Phase 5 transport/backend; Phase 9 app client; Phase 10 integration.
- Hasini: Phase 7 routing using sample snapshots; Phase 8 campaigns using mock route outputs; Phase 9 notification integration.
- Lokesh: Phase 2 support; Phase 3 using sample tracks then real outputs; Phase 6 using mock evidence then real messages.
- Sumith: bounded tasks only: dataset inventory/licence check, annotation QA, JSON/schema tests, alert test cases, run logs, docs, app smoke tests. Critical path must not depend on Sumith.

## Mandatory handovers
P1→P2 calibration/geometry/timestamps; P2→P3 class map/tracks/speed units; P3→P6/P7 capacity semantics; P4/P5→P6 secure evidence envelope; P6→P7 verified incidents and immutable snapshot; P7→P8 route/release details; P8→P9 campaign ID/revision/expiry; P9→8 consent/revocation updates; P10 evaluator isolation.

## Working agreement
Use shared Git repository, short phase update Markdown, exact run commands, inputs/outputs, test evidence and incomplete items. Freeze shared schemas before integration. Use mocks to keep parallel work moving. Do not report workstation results as Pi/Hailo results.
