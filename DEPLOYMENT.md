# Deployment and recovery

The verified runtime is the native Windows application described in [README.md](README.md). The API can serve the built React application from `frontend/dist`, including deep links and PWA assets. The separate worker is required for queued inference, research execution, configured notification deliveries and escalation checks. Use one worker for this local SQLite edition; no multi-node or HA claim has been validated.

## Native static deployment

Install the pinned Python requirements and frontend lockfile dependencies, then build the frontend with `npm ci` and `npm run build` in `frontend/`. Run `.venv/Scripts/python.exe -m backend.database.init`, `scripts/start_backend.ps1` and `scripts/start_worker.ps1` from the repository root. Open `http://127.0.0.1:8000` and create the first administrator. Vite is only needed while developing the frontend.

The API defaults to loopback. For authorized LAN deployment, use an HTTPS reverse proxy that forwards WebSocket upgrades, and set `QSO_ORIGINS` to exact trusted HTTPS origins and `QSO_SECURE_COOKIES=true`. Create the first administrator locally before exposure. The backend rejects remote initial setup and does not trust arbitrary origins or grant permissions based on UI visibility. Keep SQLite, deployment artifacts and source folders on a local disk with appropriate account permissions; do not place a live WAL database on a network share.

## Container configuration

`Dockerfile` builds the React bundle and Python application. `compose.yaml` defines an API and worker with the same database. The three original research directories and deployment artifacts are mounted read-only under their exact names. Only `data/` and temporary files are writable; experiments execute in `data/runs/<run-id>/workspace`. Originals, datasets, environments, secrets and application databases are excluded from the image build context.

Docker was not available in the development environment. These files are supplied for deployment review; image build, Linux wheel availability, container startup, device access and Linux model parity are **unverified**. The pinned environment was exercised on Windows, and a successful native test does not establish container compatibility.

Prepare `.env` from `.env.example` if it does not already exist and ensure `data/` exists. Preserve the original source directories and `artifacts/` beside the Compose file. Then run:

```powershell
docker compose config --quiet
docker compose build
docker compose up -d
docker compose logs --tail 100 api worker
```

The published port remains on `127.0.0.1:8000`. Docker network address translation can make a browser's setup request appear non-local to the API. Create the first administrator interactively **inside the API container**, using its loopback connection:

```powershell
docker compose exec api python scripts/create_admin.py
```

The script prompts for credentials without putting the password in a command argument, environment variable or log, then calls the same single-use setup endpoint. It cannot replace an existing administrator. Do not run this command when an administrator already exists.

The Compose database path overrides `QSO_DATABASE_URL` to the mounted `data/quantum_security_operations.db`; other provider/origin settings come from `.env`. `/healthz` indicates API process availability. Verify worker freshness and provider/model blockers in System Health before using asynchronous workflows. Container restart does not retry interrupted training: stale work is recorded as failed and requires explicit confirmed retry from a saved workspace.

Container networking does not automatically expose a Windows host capture interface. Use the native authorized capture setup in [REALTIME_SETUP.md](docs/REALTIME_SETUP.md) for that environment. No Docker privileged mode or fabricated physical-device success is included.

## Backups, upgrade and restore

`scripts/backup_database.py` uses SQLite's online backup API and checks the output. It refuses to replace an existing backup. To back up the native database:

```powershell
.venv/Scripts/python.exe scripts/backup_database.py
```

For the container deployment, run `docker compose exec api python scripts/backup_database.py`. Backups remain in mounted `data/backups/`. Back up `.env` separately through an appropriate secret store, and retain `data/runs/`, immutable `artifacts/`, source audit manifests and original research separately. A database backup alone does not include run output files.

Before an upgrade, stop new research/capture work, retain a verified backup, record versions and run source integrity verification. Install/build the new application, apply `python -m backend.database.init`, then restart API and worker against the same database. Check authentication, stored evidence, worker state and compatible sample inference. Do not automatically resume interrupted training.

To restore, stop API and worker and preserve the current database, its `-wal`/`-shm` sidecars and run files in a separate recovery directory. Restore the chosen verified database backup with the services stopped; avoid mixing stale WAL sidecars with a restored main file. Restore matching run files and artifacts, run `PRAGMA integrity_check` and `PRAGMA foreign_key_check`, apply only compatible migrations and restart. Keep the prior files until recovery has been verified. The automated suite verifies consistent backup generation; a full production disaster-recovery drill has not been performed.

## Validation boundary

Run `.venv/Scripts/python.exe -m pytest tests -q -p no:cacheprovider`, build the frontend and run `scripts/verify_source_integrity.py` after integration changes. The September 20 check passes Classical (60 files) and Hybrid (1,134 files), but the Pure Quantum baseline manifest `artifacts/pure_quantum/source_manifest.json` is missing. Earlier validation reports remain historical evidence. Do not recreate expected hashes merely to obtain a pass. See [application capacity](docs/APPLICATION_CAPACITY.md) for disk-backed imports/exports and retained history.
