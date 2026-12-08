# Database

**Current production storage: remote PostgreSQL.** Follow [Remote SQL setup and migration](docs/REMOTE_SQL.md). SQLite is used only by isolated test fixtures and the read-only legacy migration tool. The application no longer creates or uses a production local database.

The notes below document the legacy schema for migration and audit reference.

The local database is a real SQLite file: `data/quantum_security_operations.db`. SQLAlchemy owns transactions and models; Alembic owns schema creation. API and worker processes must use the same `QSO_DATABASE_URL`.

```powershell
.venv\Scripts\python.exe -m backend.database.init
```

Each SQLite connection enables `foreign_keys=ON`, WAL journal mode and a 30-second busy timeout. The database includes normalized identity/RBAC/session tables; devices, heartbeats and hardware metrics; capture sessions, flows and ordered features; separate Classical, Pure Quantum and Hybrid Quantum predictions plus quantum links and consensus; incidents, events, evidence, assignments and comments; alerts and per-user notification/delivery/preferences; model artifacts and metrics; parent/child experiment and phase outputs; hunts, recommendations, Copilot, reports, settings, jobs, events and audit/system logs.

One flow links all predictions and consensus. An incident can collect multiple flow evidence links. Notifications reference alerts and recipient rows rather than storing one shared read flag. Manual test runs/results remain traceable to their original user, features and pipeline results. Source provenance stays with the originating records.

Migration `0003_account_recovery` adds `recovery_emails` (one verified address per user, unique across accounts) and `email_challenges` (hashed single-use codes and restricted reset tokens, expiry, attempt and delivery state). It does not rewrite existing users, passwords, sessions, roles or scientific data. Notification email preferences are separate from verified recovery identities.

Use the SQLite backup API while the application is online:

```powershell
.venv\Scripts\python.exe scripts/backup_database.py
```

The script creates a new timestamped database, runs integrity and foreign-key checks, and refuses to overwrite existing files. Do not copy only the main `.db` while WAL transactions are active. Backups contain the same sensitive evidence and authentication state as the original database and need equivalent protection.

For restoration, stop both API and worker, preserve the current database and its WAL/SHM files as a recoverable set, validate the backup with SQLite integrity checks, and place the backup at the configured database path. Do not combine a backup database with stale WAL/SHM files from another database. Restart the API and worker after migration/version compatibility is confirmed.

PostgreSQL is a design target through SQLAlchemy, not a tested deployment claim. The current initial migration creates the declared schema; future schema changes require new versioned migrations and backup/restore verification.
