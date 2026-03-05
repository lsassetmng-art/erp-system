# ERP RUNTIME EXECUTION MODEL (CANONICAL)

Mobile Client
   ↓
Offline Database
   ↓
Local Command Handler
   ↓
Sync Layer
   ↓
Edge Functions
   ↓
ERP Database
   ↓
Event Dispatcher
   ↓
Projection Workers
   ↓
Reporting / Analytics

------------------------------------------------------------

RUNTIME COMPONENTS

Client Layer
- Mobile UI
- Offline storage

Application Layer
- Command handlers
- Validation

Infrastructure Layer
- Event outbox
- Dispatcher
- Sync engine

Data Layer
- PostgreSQL
- Ledger tables
- Audit tables

------------------------------------------------------------

FAILURE HANDLING

Retry
Dead-letter queue
Manual intervention

END
