# Open the database in SQLiteStudio

1. Start SQLiteStudio and choose **Database → Add a database**.
2. Select `data/quantum_security_operations.db` in this repository and keep database type SQLite 3.
3. Open the database and refresh the table list after migrations.
4. Use **Tools → Open SQL editor** and select this database.
5. Run the read-only checks and joins in [docs/sqlite_queries.md](docs/sqlite_queries.md).

The file is genuine SQLite, not JSON named `.db`. WAL and SHM files may appear next to it while the app is running. SQLiteStudio uses its own connection: run `PRAGMA foreign_keys = ON;` before deliberate writes, and prefer read-only inspection while the application is active. Do not manually edit sessions, credentials, model paths or audit hashes.

`PRAGMA integrity_check;` should return `ok`; `PRAGMA foreign_key_check;` should return no rows. `SELECT version_num FROM alembic_version;` shows the applied migration. The exact table list comes from `sqlite_master` rather than a separate cache.

Create an online-consistent backup with `scripts/backup_database.py`. A direct file copy of an active WAL database can omit committed work. Tests use separate temporary databases; application data is not seeded with fake traffic or physical devices.
