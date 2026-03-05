# ERP FAILURE RECOVERY MODEL (CANONICAL)

Purpose
Define recovery strategy for system failures.

============================================================
FAILURE RECOVERY FLOW
============================================================

User / AI
   │
   ▼
Command Execution
   │
   ▼
SQLite Local Commit
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase PostgreSQL
   │
   ▼
DOMAIN_EVENT
   │
   ▼
Dispatcher
   │
   ▼
Projection


============================================================
FAILURE SCENARIOS
============================================================

1 Network failure

SQLite
   │
   ▼
Outbox queue
   │
   ▼
Retry until success


2 Server failure

Event stored
Retry dispatcher


3 Dispatcher failure

Event remains pending
Retry scheduler


4 Projection failure

Projection rebuild


============================================================
RECOVERY PRINCIPLES
============================================================

Commands are atomic

Events are immutable

Outbox guarantees delivery

Retry is automatic

Financial data cannot be lost


============================================================
ERP RESILIENCE MODEL
============================================================

Command safety
Event durability
Outbox retry
Projection rebuild

