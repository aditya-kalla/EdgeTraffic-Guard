# Phase 0 open items

## Contract
- UNRESOLVED: Plan/Data_Schemas_and_APIs.md requires the environment in MQTT topics. The
  implementation master tree (`et/v1/n/{node}/rec/p0` ...), preserved in
  Plan/Source_Traceability_Audit.md, has none. No segment added.

## Not verified
- Container run, health checks, volumes, certgen image, first-start role creation, Windows/WSL2.

## Listed in Plan/Phase_0_Setup.md and not covered by this folder
(check what already exists from the workstation setup)
- Version lock and workstation manifest (Python, pip freeze, Flutter, Docker, OS, GPU driver)
- Lint, unit, integration and experiment run scripts; clean-clone bootstrap check
- Experiment directory convention, run manifests, seeds, config hashes
- CPU-only and CUDA training environments recorded
- Virtual-node development path and mock API
- Database migration
- Branch protection, code review, issue tracker

## Environment note
The Plan documents name Ubuntu 22.04.5 on the Dell Precision 3680. Current setup is Windows 10
with WSL2 Ubuntu 24.04. Record the machine with every result.
