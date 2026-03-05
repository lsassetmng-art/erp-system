# ERP FULL DOMAIN MAP (CANONICAL)

Purpose
Complete domain interaction overview for ERP.

------------------------------------------------------------
ERP DOMAIN MAP
------------------------------------------------------------

                        ┌──────────────┐
                        │   STRATEGY   │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
                        │   PLANNING   │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
                        │ MANUFACTURING│
                        └──────┬───────┘
                               │
                               ▼

        ┌──────────────┐      ┌──────────────┐
        │     CRM      │ ---> │    SALES     │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               │                     ▼
               │               ┌──────────────┐
               │               │  INVENTORY   │
               │               └──────┬───────┘
               │                     │
               ▼                     ▼
        ┌──────────────┐      ┌──────────────┐
        │   PROJECT    │      │   PURCHASE   │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               ▼                     ▼

        ┌──────────────┐      ┌──────────────┐
        │    ASSET     │      │   QUALITY    │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               ▼                     ▼

        ┌────────────────────────────────────┐
        │             ACCOUNTING             │
        └────────────────────────────────────┘

                       ▲
                       │
                ┌──────────────┐
                │      HR      │
                └──────────────┘


------------------------------------------------------------
Domain Dependency Summary
------------------------------------------------------------

sales        -> inventory -> accounting
purchase     -> inventory -> accounting
inventory    -> accounting
hr           -> accounting

crm          -> sales
project      -> accounting
manufacturing-> inventory
quality      -> manufacturing
asset        -> accounting
planning     -> manufacturing
strategy     -> planning

approval     -> all domains (authorization only)

------------------------------------------------------------
Architecture Principle
------------------------------------------------------------

Cross-domain mutation is prohibited.

Domains communicate through DOMAIN_EVENT.

------------------------------------------------------------
Domain = Database Schema
------------------------------------------------------------

sales
purchase
inventory
accounting
finance
hr
manufacturing
crm
approval
planning
strategy
project
asset
quality
legal

