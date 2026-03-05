# ERP OFFLINE SYNC PROTOCOL (CANONICAL)

Offline execution model:

Android UI
   │
   ▼
Local Command
   │
   ▼
SQLite Transaction
   │
   ▼
Outbox Table
   │
   ▼
Sync Worker
   │
   ▼
Supabase API
   │
   ▼
Postgres Apply
   │
   ▼
DOMAIN_EVENT

Retry policy

attempt 0  immediate
attempt 1  30s
attempt 2  2m
attempt 3  10m
attempt 4  30m
attempt 5+ 1h


Idempotency

Each command contains:

idempotency_key
command_type
aggregate_id
