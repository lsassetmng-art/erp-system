# ERP IMPLEMENTATION ROADMAP

Purpose
Move ERP from design phase to production implementation.

------------------------------------------------------------
Phase 1 — Core Database
------------------------------------------------------------

Create core schemas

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

Create system tables

domain_event
event_outbox
command_log
approval_request
audit_event
system_control

Goal
Event foundation + governance foundation.

------------------------------------------------------------
Phase 2 — Domain Core
------------------------------------------------------------

Implement minimal aggregates.

sales

order
order_line
quote

inventory

stock
stock_movement
warehouse

accounting

journal_candidate
journal_draft
journal
ledger

Goal
Minimal operational business logic.

------------------------------------------------------------
Phase 3 — Command Engine
------------------------------------------------------------

Execution flow

Command
 ↓
Guard
 ↓
Domain Service
 ↓
Aggregate
 ↓
Repository
 ↓
DOMAIN_EVENT

Tables

command_log
domain_event

Goal
Safe mutation engine.

------------------------------------------------------------
Phase 4 — Event Engine
------------------------------------------------------------

Processing

DOMAIN_EVENT
 ↓
dispatcher
 ↓
handler

Examples

sales.order_confirmed
inventory.stock_reserved
accounting.journal_posted

Goal
Cross-domain communication.

------------------------------------------------------------
Phase 5 — Projection Layer
------------------------------------------------------------

Build read models.

Examples

sales_dashboard
inventory_summary
financial_summary
approval_inbox

Flow

DOMAIN_EVENT
 ↓
projection_builder
 ↓
query_views

Goal
Fast UI and reporting.

------------------------------------------------------------
Phase 6 — Offline Runtime
------------------------------------------------------------

Mobile runtime

SQLite
 ↓
Command
 ↓
Local Commit
 ↓
Outbox
 ↓
Sync Worker
 ↓
Supabase ERP

Goal
Offline-safe ERP.

------------------------------------------------------------
Phase 7 — Integration
------------------------------------------------------------

External integration

Civilization
AI Employees
External systems

Communication

INTERFACE_EVENT

Goal
External interoperability.

------------------------------------------------------------
Implementation Order
------------------------------------------------------------

1 Core DB
2 Command Engine
3 Domain Tables
4 Event Dispatch
5 Projection
6 Mobile Sync
7 Integration

------------------------------------------------------------
Target Architecture
------------------------------------------------------------

Android
  │
SQLite
  │
Outbox
  │
Supabase
  │
Command Engine
  │
Domain
  │
Event
  │
Projection

ERP becomes an offline-first event-driven enterprise system.

