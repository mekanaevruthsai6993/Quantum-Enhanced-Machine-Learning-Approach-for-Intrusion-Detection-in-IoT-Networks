# Quantum Security Operations

A local security operations product integrating preserved Classical ML and Quantum research with a React/TypeScript frontend, FastAPI API, background jobs, local PostgreSQL evidence, incidents, device heartbeats and authorized capture tooling.

**Current model readiness:** classical and final hybrid inference are available for compatible source-derived feature records. Pure Quantum research execution uses the supplied `Final Quantum.ipynb`; deployment inference remains unavailable because a verified fitted inference contract has not been recovered. Captured packets do not establish verified CICIDS features; that path reports a feature contract mismatch. Physical IoT hardware and quantum hardware have not been verified.

The original folders `Classical Machine Learning/`, `Pure Quantum/` and `Hybrid Quantum/` are preserved read-only. Begin with [source_audit.md](docs/source_audit.md) for the recovered algorithms, model evidence and limitations.

Production storage is local PostgreSQL on the configured storage drive. Open **Settings ? Database Management**. See [local storage setup](docs/LOCAL_STORAGE.md). Original research sources remain read-only; phase execution uses isolated working copies.

## Start locally on Windows

Use Python 3.14 and Node.js compatible with the frontend lockfile (the container recipe uses Node 24). Commands run from this repository root unless stated otherwise. The supplied `.venv` already contains the tested Python environment when present.

```powershell
py -3.14 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
if (!(Test-Path .env)) { Copy-Item .env.example .env }
.venv\Scripts\python.exe scripts/configure_local_database.py --migrate-existing
```

Install frontend dependencies from the `frontend` directory:

```powershell
npm.cmd ci
npm.cmd run build
```

Open separate terminals at the repository root and run:

```powershell
.\scripts\start_backend.ps1
```

```powershell
.\scripts\start_worker.ps1
```

```powershell
.\scripts\start_frontend.ps1
```

Open `http://127.0.0.1:5173` during development, or `http://127.0.0.1:8000` to use the built frontend without Vite. Create the first administrator through the local setup screen; there is no default password. API documentation is served at `http://127.0.0.1:8000/docs`. The worker must be running for queued quantum inference and experiments.

For a single-command launch after installation and frontend build, run `.\scripts\start_local.ps1`. It starts the API and worker, waits for the API to respond, then opens the application in your default browser. Running it again opens the existing healthy application. Use `-NoFrontend` to skip opening the browser.

Correct username and password still sign in directly. Optional [verified email recovery](docs/ACCOUNT_RECOVERY.md) is available from Settings after configuring the Gmail sender with `.venv\Scripts\python.exe scripts/configure_email.py`. This asks only for the sender email and hidden Google App Password; the secure connection settings and username are automatic. Use `--method smtp` for manual STARTTLS setup. Wrong credentials offer recovery through the address already verified for that account.

Do not overwrite an existing `.env` when upgrading. Accounts and result bytes use local PostgreSQL. A retained `data/quantum_security_operations.db` is migration evidence, not a production fallback. See the local storage guide for backups and drive placement. Validation commands:

```powershell
.venv\Scripts\python.exe -m pytest tests -q -p no:cacheprovider
.venv\Scripts\python.exe scripts/verify_source_integrity.py --output data/validation/source_integrity.json
```

The source integrity check reads large original datasets and can take longer than application startup. The latest check passes Classical and Hybrid inventories but cannot verify Pure Quantum because `artifacts/pure_quantum/source_manifest.json` is missing. Earlier baseline discrepancies remain documented in [the investigation](docs/pure_quantum_integrity_investigation.json); no baseline has been silently replaced. Test fixtures use temporary databases and retain explicit test provenance. Browser QA uses `data/ui_validation.db`; the main database contains no QA accounts or simulated telemetry.

## Interactive 3D workspace

Meaningful architecture, topology, circuit and execution views use interactive WebGL 2 models. Scientific tables, reports, logs and confusion matrices remain 2D within layered panels. Drag to rotate, use the view controls to zoom/reset/fullscreen, or focus the view and use Left/Right, plus/minus and Home. Pause each model locally or use **Reduce motion** for the whole application; the operating system preference is also respected.

The three labs have distinct processor/orbital models. Hardware scenes represent stored device identities and their reported connection states; network scenes use recorded flow endpoints and connections. Decorative page models are labeled **Illustrative model** and do not represent telemetry or quantum states. Recorded circuits offer optional 3D inspection alongside their original diagrams. Confusion matrices preserve exact values in a clear 2D heatmap.

The renderer loads when a view approaches the viewport, suspends animation offscreen or in hidden tabs, and disposes graphics resources when a view is removed. Browsers without WebGL 2 receive an explicit fallback with the application controls still available. Forms, tables and navigation remain accessible HTML within the shared depth, lighting and surface design. See [3D workspace validation](docs/3D_WORKSPACE.md).

## Run a laboratory experiment

Open **Classical AI studio**, **Pure quantum lab**, or **Hybrid quantum lab**, then choose **Run experiment**, confirm local compute, and **Start Experiment**. Each lab uses the same live execution view. Mandatory pre-run validation must pass before starting. Pure Quantum executes application phases 1–27; only phases 28 and 29 (Drive export and ZIP download) are disabled. Notebook heading labels are preserved even where their numbering differs from execution order. **Phase graph** keeps the source-defined flow steps. **Experiment runs** retains run history, logs, outputs and downloadable manifests.

The interface derives phases and statuses from the backend; it does not invent results or progress percentages. Both themes include layered depth effects, an observed-endpoint constellation and a **Reduce motion** control next to the theme selector.

## Documentation

- [Architecture](ARCHITECTURE.md), [Security](SECURITY.md), [Deployment](DEPLOYMENT.md), [Troubleshooting](TROUBLESHOOTING.md)
- [Model integration](MODEL_INTEGRATION.md), [Quantum runtime](QUANTUM_RUNTIME.md), [Experiment Studio](EXPERIMENT_STUDIO.md)
- [Realtime setup](docs/REALTIME_SETUP.md), [Hardware integration](docs/HARDWARE_INTEGRATION.md), [Universal hardware connections](docs/UNIVERSAL_HARDWARE.md)
- [Notifications](NOTIFICATIONS.md), [Mobile/PWA](MOBILE_PWA.md), [AI Copilot](AI_COPILOT.md)
- [Database](DATABASE.md), [SQLiteStudio](SQLITE_STUDIO.md), [SQL queries](docs/sqlite_queries.md)
- [Execution and visual upgrade validation](docs/execution_validation_report.md), [Earlier validation evidence](docs/validation_report.md), [Runtime blockers](docs/runtime_blockers.md)

This edition has no demonstrated multi-node/HA throughput claim. Archived experiment accuracy, local simulation and fixture tests are kept distinct from operational evidence.
