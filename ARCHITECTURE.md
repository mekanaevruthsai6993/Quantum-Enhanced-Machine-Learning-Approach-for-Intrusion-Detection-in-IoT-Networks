# Architecture

The browser uses a versioned FastAPI API for persisted history and a WebSocket event stream for updates. SQLite is the common source of truth for authentication, observations, predictions, incidents, notifications, research jobs and audits. A separate worker executes queued quantum inference, experiment subprocesses and configured notification deliveries.

```mermaid
flowchart LR
    Browser[React web and PWA] --> API[FastAPI /api/v1]
    Edge[Authorized capture and credentialed devices] --> API
    API --> DB[(SQLite WAL)]
    API --> C[Classical inference]
    C --> DB
    DB --> Worker[Background worker]
    Worker --> P[Pure Quantum: explicit unavailable result]
    Worker --> H[Independent Hybrid Quantum inference]
    P --> DB
    H --> DB
    Worker --> Research[Isolated copied source runs]
    Research --> DB
    DB --> Events[Persisted realtime events]
    Events --> Browser
    DB --> Fusion[Consensus and incident correlation]
    Fusion --> Notify[In-app and configured external delivery]
```

`backend/api` owns request boundaries and permissions; `backend/services` owns inference, consensus, catalog, investigation and notification behavior. `backend/database` owns normalized SQLAlchemy models and Alembic schema creation. `backend/auth` manages hashed credentials, sessions and RBAC. `workers/` processes durable jobs. Capture/device tooling stays independent of the browser.

Every observation has one flow ID and source mode. Independent engine result rows and a consensus row point back to it. Correlated incidents retain flow evidence; alerts and per-user notifications retain the incident link. Model decisions do not establish verified ground truth. Operational counters exclude manual/synthetic/replay records.

Original source folders are accessed read-only. Deployment models are loaded only from approved, integrity-checked artifacts. Experiment subprocesses use isolated directories and preserve logs and generated files. Original scripts are trusted research code, not sandboxed arbitrary uploads.

SQLite WAL supports this local edition's reader/writer pattern. A durable job queue and event table survive browser disconnects. They are not a distributed message broker or a guarantee of unlimited throughput. PostgreSQL portability follows SQLAlchemy types but requires a separate deployment verification.
