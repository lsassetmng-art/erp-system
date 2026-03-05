# ERP COMPLETE SYSTEM MAP

ERP Architecture Overview

                 ┌─────────────────────────┐
                 │     CIVILIZATION OS     │
                 │  (Virtual Civilization) │
                 └────────────┬────────────┘
                              │
                              │ AI Employees Dispatch
                              ▼
                     ┌────────────────┐
                     │   Event Bridge │
                     └───────┬────────┘
                             │
                             │ INTERFACE_EVENT
                             ▼

┌───────────────────────────────────────────────────────┐
│                         ERP                           │
│                (Enterprise System)                    │
│                                                       │
│   UI / Mobile App                                     │
│        │                                              │
│        ▼                                              │
│   Command Layer                                       │
│        │                                              │
│        ▼                                              │
│   Domain Services                                     │
│        │                                              │
│        ▼                                              │
│   Aggregates                                          │
│        │                                              │
│        ▼                                              │
│   Repository                                          │
│        │                                              │
│        ▼                                              │
│   PostgreSQL (Supabase)                               │
│        │                                              │
│        ▼                                              │
│   DOMAIN_EVENT                                        │
│        │                                              │
│        ▼                                              │
│   Projection / Query Models                           │
│        │                                              │
│        ▼                                              │
│   Reporting / Dashboard                               │
│                                                       │
└───────────────────────────────────────────────────────┘

Offline Runtime

SQLite
  │
  ▼
Outbox
  │
  ▼
Sync Worker
  │
  ▼
Supabase ERP

Principles

ERP is independent from Civilization.
Integration occurs through INTERFACE_EVENT.
