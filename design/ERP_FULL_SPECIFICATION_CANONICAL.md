# ERP FULL SPECIFICATION (CANONICAL)

Architecture:

UI
 ↓
Command
 ↓
Domain Service
 ↓
Aggregate
 ↓
Repository
 ↓
Database
 ↓
DOMAIN_EVENT

Runtime:

SQLite
 ↓
Outbox
 ↓
Supabase
 ↓
Event Dispatch
