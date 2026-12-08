# Project constraints

The original research roots are `Classical Machine Learning/`, `Pure Quantum/`, and `Hybrid Quantum/`. Treat their entire contents as read-only, including datasets, virtual environments, generated results and archives. Never rename these folders. Audit evidence is in `docs/*_audit.json`; run `scripts/verify_source_integrity.py` after integration changes.

Application code lives outside those roots. Source execution uses byte-preserving copies in `data/runs/<run-id>/workspace`. Do not run original source scripts with a working directory that could write into an original root. Do not train during inference or automatically retry interrupted training jobs.

Never create synthetic data labeled REALTIME. Tests use temporary databases and MANUAL_TEST, CSV_ANALYSIS, PCAP_REPLAY or explicit fixture provenance. Preserve exact feature order, original class, score type and source mode. Do not infer a live model-compatible feature contract merely from matching column names.

The local database is `data/quantum_security_operations.db`. Browser QA uses `data/ui_validation.db`. Keep the main database free of test accounts and simulated telemetry. No default administrator credentials are committed.

Run backend tests using `.venv/Scripts/python.exe -m pytest tests -q -p no:cacheprovider` on Windows and build the frontend with `npm run build` in `frontend/`. Windows sandbox ACLs can block pytest-owned temporary folders; report the environment issue accurately and use an approved test invocation if needed.
