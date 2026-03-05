# ERP COMPLETE SYSTEM MAP (CANONICAL)

Purpose
Complete architecture overview of the ERP system.

------------------------------------------------------------
SYSTEM ARCHITECTURE
------------------------------------------------------------

             ┌───────────────────────────┐
             │       CIVILIZATION OS     │
             │   (Virtual Civilization)  │
             └──────────────┬────────────┘
                            │
                            │ AI Employees Dispatch
                            ▼

                     ┌───────────────┐
                     │  Event Bridge │
                     └───────┬───────┘
                             │
                             │ INTERFACE_EVENT
                             ▼


┌──────────────────────────────────────────────────────────────┐
│                          ERP SYSTEM                          │
│                                                              │
│   Android UI                                                 │
│        │                                                     │
│        ▼                                                     │
│   Command Layer                                              │
│        │                                                     │
│        ▼                                                     │
│   Guard Layer                                                │
│        │                                                     │
│        ▼                                                     │
│   Domain Service                                             │
│        │                                                     │
│        ▼                                                     │
│   Aggregate                                                  │
│        │                                                     │
│        ▼                                                     │
│   Repository                                                 │
│        │                                                     │
│        ▼                                                     │
│   PostgreSQL (Supabase)                                      │
│        │                                                     │
│        ▼                                                     │
│   DOMAIN_EVENT                                               │
│        │                                                     │
│        ▼                                                     │
│   Projection / Query Model                                   │
│        │                                                     │
│        ▼                                                     │
│   Dashboard / Reporting                                      │
│                                                              │
└──────────────────────────────────────────────────────────────┘


------------------------------------------------------------
OFFLINE RUNTIME
------------------------------------------------------------

SQLite
   │
   ▼
Command
   │
   ▼
Local Transaction
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase ERP


------------------------------------------------------------
ARCHITECTURE PRINCIPLES
------------------------------------------------------------

ERP is independent from Civilization.

Integration occurs only through INTERFACE_EVENT.

Command → Domain → Event → Projection

Offline-first enterprise ERP architecture.

