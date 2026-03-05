# ERP DATA LIFECYCLE (CANONICAL)

Purpose
Define the lifecycle of ERP data from command execution
to reporting and analytics.

============================================================
DATA LIFECYCLE OVERVIEW
============================================================

User / AI Employee
        │
        ▼
   UI Interaction
        │
        ▼
      Command
        │
        ▼
    Guard Layer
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
      Database
        │
        ▼
    DOMAIN_EVENT
        │
        ▼
       Outbox
        │
        ▼
    Event Dispatcher
        │
        ▼
      Projection
        │
        ▼
     Query Model
        │
        ▼
  Dashboard / Report


============================================================
OFFLINE DATA LIFECYCLE
============================================================

Android UI
    │
    ▼
Command
    │
    ▼
SQLite Transaction
    │
    ▼
Local Domain Event
    │
    ▼
Local Outbox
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
    │
    ▼
Dashboard


============================================================
EVENT PROPAGATION MODEL
============================================================

Command
   │
   ▼
Domain Mutation
   │
   ▼
DOMAIN_EVENT
   │
   ▼
Event Outbox
   │
   ▼
Dispatcher
   │
   ├── Projection Update
   │
   ├── Integration Event
   │
   └── Analytics Event


============================================================
DATA OWNERSHIP PRINCIPLE
============================================================

Domain owns its data.

Rules:

Domain mutation must occur only through commands.

Cross-domain data mutation is prohibited.

Domains communicate through events.


============================================================
ERP DATA FLOW SUMMARY
============================================================

Command → Domain → Event → Projection → Query


============================================================
ERP DESIGN PRINCIPLE
============================================================

ERP is an event-driven system.

Data lifecycle is immutable once events are recorded.

Financial records cannot be rewritten.


