# ERP RUNTIME MODEL (CANONICAL)

ERP runtime architecture:

Android UI
 ↓
SQLite
 ↓
Outbox
 ↓
Supabase PostgreSQL
 ↓
Event Dispatcher

Characteristics:

- Offline-first
- Event-driven
- Idempotent command execution
- Outbox pattern for reliable sync

Local runtime:

- commands stored locally
- events generated locally
- sync retries automatically

Server runtime:

- validate commands
- apply domain logic
- emit DOMAIN_EVENT
