"""Reorganise the repo into phase folders. Run from the repository root.

    python reorganize.py --dry-run    # show what would happen
    python reorganize.py              # do it (does not commit)

Stop containers first: docker compose --profile tls down   (NOT -v)
"""
import shutil
import subprocess
import sys
from pathlib import Path

DRY = "--dry-run" in sys.argv
ROOT = Path.cwd()
P0, P1, P2 = "Phase_0_Setup", "Phase_1_Camera_Hardware_Setup", "Phase_2_Dataset_Object_Detection"

MOVES = {
    "docker-compose.yml": f"{P0}/docker-compose.yml",
    ".env.example": f"{P0}/config/.env.example",
    "infra/postgres/10-app-role.sh": f"{P0}/infra/postgres/10-app-role.sh",
    "infra/postgres/verify.sh": f"{P0}/tests/verify-postgres.sh",
    "infra/mosquitto/mosquitto.conf": f"{P0}/infra/mosquitto/mosquitto.conf",
    "infra/mosquitto/mosquitto-tls.conf": f"{P0}/infra/mosquitto/mosquitto-tls.conf",
    "infra/mosquitto/start.sh": f"{P0}/infra/mosquitto/start.sh",
    "infra/mosquitto/start-tls.sh": f"{P0}/infra/mosquitto/start-tls.sh",
    "infra/mosquitto/gen-certs.sh": f"{P0}/scripts/gen-certs.sh",
    "infra/mosquitto/verify.sh": f"{P0}/tests/verify-mqtt.sh",
    "infra/mosquitto/verify-tls.sh": f"{P0}/tests/verify-mqtt-tls.sh",
}
# Untracked local state: moved if present, never added to Git.
LOCAL = {".env": f"{P0}/.env", "certs": f"{P0}/certs"}
OBSOLETE = ["infra/README.md", "infra/.gitattributes", "infra/gitignore.additions"]

EMPTY_DIRS = [
    f"{P0}/docs", f"{P0}/config",
    *[f"{P1}/{d}" for d in ("camera", "calibration", "config", "scripts", "tests", "data", "docs")],
    *[f"{P2}/{d}" for d in ("datasets/manifests", "datasets/raw", "datasets/processed",
                            "datasets/splits", "annotations", "models", "training", "tracking",
                            "evaluation", "exports", "scripts", "tests", "configs", "docs")],
    "shared/schemas", "shared/config", "shared/utilities",
]

GITIGNORE = """
# --- EdgeTraffic Guard phase layout ---
.env
.venv/
__pycache__/
*.py[cod]
.pytest_cache/
.ipynb_checkpoints/
certs/
*.pem
*.key
*.crt
*.p12
*.pt
*.pth
*.onnx
*.hef
*.engine
*.tflite
Phase_*/outputs/
Phase_*/runs/
Phase_1_Camera_Hardware_Setup/data/*
Phase_2_Dataset_Object_Detection/datasets/raw/*
Phase_2_Dataset_Object_Detection/datasets/processed/*
Phase_2_Dataset_Object_Detection/exports/*
!Phase_*/**/.gitkeep
"""

GITATTRIBUTES = """
Phase_*/**/*.sh text eol=lf
Phase_*/**/*.conf text eol=lf
"""

P0_README = """# Phase 0: Setup (development infrastructure)

## Purpose
Local PostgreSQL/PostGIS and Mosquitto (MQTT 5) for development. Not a production deployment.

## Structure
| Path | Contents |
|---|---|
| docker-compose.yml | Services: postgres, mosquitto; profiles `tls` (mosquitto-tls), `certs` (certgen) |
| infra/ | Broker configuration, ACL start scripts, database role script |
| scripts/ | Development certificate generator |
| tests/ | Verification scripts, mounted in the containers at /etg-tests |
| config/.env.example | Template; copy to `.env` in this folder |
| docs/open_items.md | Unresolved issues and blockers |
| certs/, .env | Local only, ignored by Git |

## Setup (run inside Phase_0_Setup; same in PowerShell and Git Bash)
    cp config/.env.example .env      # skip if .env already exists; then set the four passwords
    docker compose config --quiet
    docker compose run --rm certgen
    docker compose --profile tls up -d --wait

## Tests
    docker compose exec -T postgres sh -c 'sh /etg/10-app-role.sh'
    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh'
    docker compose --profile tls exec -T mosquitto-tls sh -c 'sh /etg-tests/verify-mqtt-tls.sh'

Persistence across container re-creation:

    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh persist-write'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh persist-write'
    docker compose --profile tls down
    docker compose --profile tls up -d --wait
    docker compose exec -T postgres sh -c 'sh /etg-tests/verify-postgres.sh persist-read'
    docker compose exec -T mosquitto sh -c 'sh /etg-tests/verify-mqtt.sh persist-read'

Stop: `docker compose --profile tls down` (add `-v` only to DELETE all data).

## Accounts and security
- POSTGRES_USER is for setup and migrations. The application uses APP_DB_USER (`etg_app`).
- Ports bind to 127.0.0.1. Certificates are development-only: no revocation, not a production PKI.

## Completion criteria
- [ ] All tests above pass on the development machine, including persistence
- [ ] Remaining items in docs/open_items.md are closed or explicitly marked BLOCKED
"""

OPEN_ITEMS = """# Phase 0 open items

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
"""

P1_README = """# Phase 1: Camera and hardware setup

**Status: not started under this layout.** Start only after Phase 0 is accepted.

## Purpose
Camera/video acquisition, timestamps, calibration (intrinsics, ground homography, ROI, count lines).
Spec: Plan/Phase_1_Camera_Setup.md

## Structure
camera/ (acquisition), calibration/, config/, scripts/, tests/, data/ (not in Git), docs/

## Setup, commands, tests
None yet.

## Completion criteria (from the phase spec)
- [ ] Baseline exists and is reproducible; input validation and failures tested
- [ ] Phase 2 handover: camera ID, calibration version, crop transform, timestamp source,
      geometry, ROI/count lines, provenance
- [ ] Physical Pi/Hailo, camera and radar tests run, or marked BLOCKED with reason
- [ ] No unlabelled or fabricated results
"""

P2_README = """# Phase 2: Dataset and object detection

**Status: not started.** Start only after Phase 1.

## Purpose
Dataset, labelling, detector training/evaluation, tracking and export.
Spec: Plan/Phase_2_Object_Detection.md, Plan/Dataset_and_Labelling_Guide.md

## Structure
datasets/{manifests,raw,processed,splits}, annotations/, models/, training/, tracking/,
evaluation/, exports/, scripts/, tests/, configs/, docs/

## Setup, commands, tests
None yet.

## Completion criteria
- [ ] Eight-class ontology fixed and versioned; licences verified in dataset manifests
- [ ] Splits by session/site/time; test set sealed
- [ ] Results reproducible with raw outputs kept; Hailo items marked BLOCKED until hardware
"""

SHARED_README = """# shared/

Only contracts or utilities that two or more phases actually use. Empty for now.

## Repository convention
Phase work goes in its own `Phase_N_*` folder (implementation, config, scripts, tests, docs,
outputs). Plan/ is the specification and is not edited.
"""

NEW_FILES = {
    f"{P0}/README.md": P0_README, f"{P0}/docs/open_items.md": OPEN_ITEMS,
    f"{P1}/README.md": P1_README, f"{P2}/README.md": P2_README, "shared/README.md": SHARED_README,
}


def compose_edit(text):
    """Targeted edits only, so your own changes to the file survive."""
    def sub(old, new, count):
        nonlocal text
        if text.count(old) != count:
            sys.exit(f"STOP: docker-compose.yml differs from expected near {old.strip()!r}")
        text = text.replace(old, new)

    sub("      - ./infra/postgres:/etg:ro\n",
        "      - ./infra/postgres:/etg:ro\n      - ./tests:/etg-tests:ro\n", 1)
    head, sep, tail = text.partition("  certgen:\n")
    if not sep or tail.count("./infra/mosquitto:/etg:ro") != 1:
        sys.exit("STOP: certgen service not as expected")
    text = head
    sub("      - ./infra/mosquitto:/etg:ro\n",
        "      - ./infra/mosquitto:/etg:ro\n      - ./tests:/etg-tests:ro\n", 2)
    return text + sep + tail.replace("./infra/mosquitto:/etg:ro", "./scripts:/etg:ro")


def git(*args):
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True)


def main():
    if not (ROOT / ".git").exists() or not (ROOT / "Plan").is_dir():
        sys.exit("STOP: run from the repository root (needs .git and Plan/)")
    missing = [s for s in MOVES if not (ROOT / s).is_file()]
    if missing:
        sys.exit(f"STOP: expected files not found (is the updated Phase 0 zip extracted?): {missing}")
    taken = [d for d in [*MOVES.values(), *NEW_FILES, *LOCAL.values()] if (ROOT / d).exists()]
    if taken:
        sys.exit(f"STOP: destinations already exist: {taken}")
    compose = compose_edit((ROOT / "docker-compose.yml").read_text(encoding="utf-8"))

    for src, dst in {**MOVES, **LOCAL}.items():
        if not (ROOT / src).exists():
            continue
        tracked = src in MOVES and git("ls-files", "--error-unmatch", src).returncode == 0
        print(f"{'git mv' if tracked else 'move  '}  {src} -> {dst}")
        if DRY:
            continue
        (ROOT / dst).parent.mkdir(parents=True, exist_ok=True)
        if tracked:
            r = git("mv", src, dst)
            if r.returncode:
                sys.exit(f"STOP: {r.stderr}")
        else:
            shutil.move(str(ROOT / src), str(ROOT / dst))

    for f in OBSOLETE:
        if (ROOT / f).exists():
            print(f"remove  {f}")
            if not DRY and git("rm", "-qf", f).returncode:
                (ROOT / f).unlink()

    if DRY:
        print("dry run: nothing changed")
        return

    def write(path, text):
        p = ROOT / path
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text, encoding="utf-8", newline="\n")

    write(f"{P0}/docker-compose.yml", compose)
    for path, text in NEW_FILES.items():
        write(path, text)
    for d in EMPTY_DIRS:
        (ROOT / d).mkdir(parents=True, exist_ok=True)
        if not any((ROOT / d).iterdir()):
            write(f"{d}/.gitkeep", "")
    for name, block in ((".gitignore", GITIGNORE), (".gitattributes", GITATTRIBUTES)):
        p = ROOT / name
        old = p.read_text(encoding="utf-8") if p.exists() else ""
        if block.strip() not in old:
            write(name, old.rstrip("\n") + "\n" + block if old else block.lstrip("\n"))

    for d in ("infra/postgres", "infra/mosquitto", "infra"):
        p = ROOT / d
        if p.is_dir() and not any(p.iterdir()):
            p.rmdir()
    left = sorted(p.name for p in ROOT.iterdir())
    print("\nDone, not committed. Root now contains:", ", ".join(left))


if __name__ == "__main__":
    main()
