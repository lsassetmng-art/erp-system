
============================================================

ERP ARCHITECTURE FINAL

ERP最終アーキテクチャ

============================================================

version: 1.0
status: canonical

---

1 ERP 全体構造

External Systems
↓
Command API
↓
Command Handler
↓
Domain Layer
↓
Database
↓
Domain Event
↓
Integration Layer

---

2 ERP内部レイヤ

Layer 1
Business Flow

Layer 2
Domain Model

Layer 3
Command Model

Layer 4
Event Model

Layer 5
Database Schema

---

3 Commandフロー

Client
↓
SQLite Outbox
↓
Sync Worker
↓
ERP Command API
↓
Command Handler
↓
Domain Logic
↓
Database

---

4 Domain Layer

Sales Domain
Inventory Domain
Accounting Domain
Purchase Domain
Workflow Domain
HR Domain
Expense Domain
Audit Domain

---

5 Domain → Database

Sales
├ sales_customer
├ sales_order
├ sales_order_item
└ sales_invoice

Inventory
├ inventory_product
├ inventory_stock
└ inventory_movement

Accounting
├ accounting_account
├ accounting_journal
└ accounting_entry

Purchase
├ purchase_supplier
└ purchase_order

Workflow
├ workflow_definition
├ workflow_instance
└ workflow_action

Audit
├ audit_log
└ system_event

---

6 Event Layer

Command Success
↓
domain_event
↓
event_registry
↓
integration_layer

---

7 Integration Boundary

ERP
↓
interface_event
↓
External Systems

---

8 Offline Safety

Android

outbox_command
↓
sync_worker
↓
ERP server_outbox_command
↓
apply_worker

---

9 Truth Model

System of Record

ERP Database

Event Layer

Audit + Integration

---

10 ERP設計まとめ

Business Flow
↓
Domain Model
↓
Command
↓
Database
↓
Event
↓
Integration

---

END

============================================================

