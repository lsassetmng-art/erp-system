# ERP DATA FLOW (CANONICAL)

Principle:
- Domain = Schema
- Event Driven
- Offline First

Architecture Flow:

Android UI
   │
   ▼
Command
   │
   ▼
Domain Service
   │
   ▼
Aggregate
   │
   ▼
Repository
   │
   ▼
SQLite (offline)
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase Edge
   │
   ▼
Postgres
   │
   ▼
Domain Tables
   │
   ▼
DOMAIN_EVENT

External communication:

ERP
  │
  ▼
INTERFACE_EVENT
