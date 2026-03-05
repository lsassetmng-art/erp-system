# ERP DEPLOYMENT MODEL (CANONICAL)

Scope
- How ERP components are deployed and interact.

Components (ASCII)
Android App
  - UI, SQLite, Outbox, Sync Worker
        |
        v
Supabase Edge / RPC
  - ingest/apply/query
        |
        v
Postgres (Supabase)
  - domain schemas/tables
  - event/outbox tables
        |
        v
Monitoring / Runbook
  - alerts, dashboards, incident SOP

Environments
- dev
- staging
- production

Deployment rules
- DB migrations are additive (no destructive changes by default)
- Event versioning is strict
- Backward compatible API contracts where possible
