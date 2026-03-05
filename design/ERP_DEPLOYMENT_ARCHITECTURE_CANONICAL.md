# ERP DEPLOYMENT ARCHITECTURE (CANONICAL)

Purpose
Define how ERP is deployed and operated across clients, runtime workers,
and Supabase PostgreSQL.

============================================================
DEPLOYMENT TOPOLOGY
============================================================

                ┌─────────────────────────────────────┐
                │            CIVILIZATION OS           │
                │ (Virtual) / AI Employees / Apps      │
                └──────────────────┬───────────────────┘
                                   │
                                   │ INTERFACE_EVENT
                                   ▼
                          ┌──────────────────┐
                          │   EVENT BRIDGE   │
                          │ (contract gate)  │
                          └────────┬─────────┘
                                   │
                                   ▼

┌────────────────────────────────────────────────────────────────────┐
│                             SUPABASE                               │
│                                                                    │
│   ┌───────────────────────────┐      ┌───────────────────────────┐ │
│   │  Postgres (ERP DB)         │      │   Edge Functions          │ │
│   │  - Domain Schemas          │      │  - ingest_command         │ │
│   │  - domain_event            │      │  - dispatch_events        │ │
│   │  - event_outbox            │      │  - projection_builder     │ │
│   │  - audit / approval        │      │  - audit_notify           │ │
│   └─────────────┬─────────────┘      └─────────────┬─────────────┘ │
│                 │                                   │               │
│                 │ SQL TX                             │ HTTP / RPC   │
│                 ▼                                   ▼               │
│          ┌──────────────────┐               ┌──────────────────┐    │
│          │   Dispatcher      │               │   Projection      │    │
│          │  (cron/worker)    │               │  (worker/jobs)    │    │
│          └────────┬─────────┘               └────────┬─────────┘    │
│                   │                                   │              │
│                   ▼                                   ▼              │
│          DOMAIN_EVENT consumed                   Query Models / Views │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘


============================================================
CLIENT DEPLOYMENT (OFFLINE-FIRST)
============================================================

Android Device
  ┌──────────────────────────────────────────────────────────┐
  │ App UI                                                    │
  │  - sales/purchase/inventory/accounting/hR screens          │
  │                                                          │
  │ Local Runtime                                             │
  │  - SQLite (local truth while offline)                      │
  │  - Local Command Log (optional)                            │
  │  - Local Outbox (append-only)                              │
  │  - Sync Worker (retry/backoff)                             │
  └───────────────┬──────────────────────────────────────────┘
                  │
                  │ HTTPS (authenticated)
                  ▼
             Supabase Edge / RPC
                  │
                  ▼
             Postgres apply (atomic)
                  │
                  ▼
             DOMAIN_EVENT


============================================================
RUNTIME ROLES
============================================================

Edge Functions
- ingest_command: validate + enqueue/apply command
- dispatch_events: claim outbox -> verify -> apply handlers
- projection_builder: build query models
- audit_notify: notify on important events

Database
- domain schemas store operational state
- domain_event stores immutable events
- event_outbox stores pending dispatch
- audit tables store immutable audit records

Android
- executes commands locally when offline
- guarantees eventual sync via outbox


============================================================
SECURITY BOUNDARY
============================================================

- Clients never write DB directly (only via Edge/RPC).
- Service tokens are restricted (server-side only).
- Event bridge validates INTERFACE_EVENT contract.
- Accounting tables are append-only, guarded.

============================================================
OBSERVABILITY
============================================================

Must monitor
- outbox depth
- dispatch retry counts
- projection lag
- sync latency
- audit anomaly alerts

============================================================
FAILURE HANDLING (DEPLOYMENT VIEW)
============================================================

- Client offline: local outbox accumulates, sync later
- Edge outage: client retries, no data loss
- Dispatcher outage: outbox remains pending, retry cron
- Projection outage: rebuild from events

