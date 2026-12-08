# Troubleshooting

| Symptom | Check |
|---|---|
| Frontend cannot connect | API at `127.0.0.1:8000`, frontend proxy/configuration, matching host/origins; start from repository root |
| Setup refused remotely | First administrator setup requires local loopback; initialize locally before exposing a configured deployment |
| 401 after a prior login | Session expired/revoked or user inactive; sign in again |
| 403 on writes | User permission, session CSRF token and allowed Origin; changing UI visibility does not grant access |
| Quantum result stays pending | Worker process and its database URL; inspect durable jobs and system health |
| Pure Quantum unavailable | Check current lab preflight and worker status. Execution includes original phases 1–27; only application phases 28 and 29 are disabled. Inference readiness is separate from experiment execution. |
| Feature contract mismatch | Exact required names/order, numeric finite values, raw versus selected-scaled input; captured feature semantics are unverified |
| Artifact integrity failure | Preserve the unexpected file and compare with trusted original manifest; do not overwrite the manifest to silence the failure |
| Pickle/Qiskit reload error | Use the tested pinned environment and preserved model artifacts; arbitrary version substitution is unverified |
| No traffic or devices | No observations are seeded. Start an explicitly authorized capture or credentialed device heartbeat |
| Capture permission/interface error | Verify interface discovery and host Npcap/libpcap permissions; see REALTIME_SETUP.md |
| Device offline | Valid current credential, enabled adapter, reachable API and recent successful heartbeat; identity is reported, not fabricated |
| No push/email received | Opt-in, subscription/address, VAPID/SMTP configuration, worker and recorded delivery error |
| SQLite locked | Long writer transaction or another application editing the database; avoid manual writes and inspect worker/API state |
| Source phase failed | Read preserved stderr/stdout and dependency manifest; full source training can exceed available memory/time |
| Classical run blocked while copying a present dataset | Windows long-path I/O is handled by the application and source runner. Restart the updated API and worker, then explicitly start a new run; the old failed run remains in audit history. Do not rename or modify the research folders. |
| Copilot returns only source extracts | Check the reported provider error and local model installation. Select Public web for a public topic, or Platform records only for private workspace questions. Network or model failures are displayed; they do not manufacture an answer. |
| Serial, MQTT or BLE missing | Install the current application requirements and restart the API/worker. Use the discovered OS port, actual broker/topic, or documented GATT characteristic; registration requires a real received sample. |
| PWA or voice missing | Browser/OS support, HTTPS/localhost context, explicit permissions and visible fallback |

Run the appropriate focused tests after a change. Use `scripts/backup_database.py` before schema or environment upgrades, and retain original source hashes. The detailed validation report separates verified paths from unsupported providers and physical hardware.
