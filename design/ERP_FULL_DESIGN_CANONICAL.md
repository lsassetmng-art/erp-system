# ====================================================
# ERP FULL DESIGN CANONICAL
# ====================================================


----------------------------------------------------
SOURCE: ERP_CANONICAL_MASTER.md
----------------------------------------------------

# ============================================================
# ERP CANONICAL MASTER
# ERP 完全設計 正本（現状ベース）
# ============================================================
version: 1.0
status: canonical
scope: erp-system (real world)
rule: ERP is independent. Integration is optional boundary.
note: Android SQLite Outbox is the offline source of command intents.

------------------------------------------------------------
0. WORLD MODEL (ERP SIDE)
------------------------------------------------------------

- ERP is the real-world execution system.
- Civilization is a fictional world external to ERP.
- ERP does not depend on Civilization.
- Civilization may request ERP actions (through its own approval gate).
- ERP may emit summarized results via a boundary (future-ready).
- ERP internal truth is ERP DB (not SQLite outbox).

------------------------------------------------------------
1. ERP LAYERS (Top-Down)
------------------------------------------------------------

Layer 1: Business Flow
Layer 2: Domain Model (Bounded Contexts)
Layer 3: Command Model (Write API)
Layer 4: Event Model (Trace + Integration-ready)
Layer 5: Database Schema (Tables)

------------------------------------------------------------
2. BUSINESS FLOW (CANONICAL)
------------------------------------------------------------

Main flow:

Customer
  ↓
Sales Order
  ↓
Inventory Allocation / Movement
  ↓
Shipment
  ↓
Invoice
  ↓
Payment
  ↓
Accounting Journal

Auxiliary flows:
- Purchase (Supplier → PO → Receipt → Supplier Invoice)
- Expense (Request → Approval → Accounting)
- HR (Employee lifecycle)
- Workflow (Approval engine)
- Audit (Immutable logs)
- Integration (Boundary events)

------------------------------------------------------------
3. DOMAIN MODEL (BOUNDED CONTEXTS)
------------------------------------------------------------

3.1 Core Domains
- Sales
- Inventory
- Accounting
- Purchase

3.2 Supporting Domains
- Workflow (approval)
- HR
- Expense
- Audit
- Integration (boundary)

------------------------------------------------------------
4. DOMAIN ENTITIES (MINIMUM SET)
------------------------------------------------------------

Sales:
- Customer
- SalesOrder
- SalesOrderItem
- Invoice
- Shipment (optional, can be later)

Inventory:
- Product
- Stock
- StockMovement
- StockReservation (optional)

Accounting:
- Account
- Journal
- JournalEntry
- Ledger (optional; can be view-based)

Purchase:
- Supplier
- PurchaseOrder
- GoodsReceipt (optional)
- SupplierInvoice (optional)

Workflow:
- WorkflowDefinition
- WorkflowStep
- WorkflowInstance
- WorkflowAction

Audit:
- AuditLog
- SystemEvent
- IntegrationLog

Integration:
- InterfaceEvent (future-ready)

------------------------------------------------------------
5. COMMAND MODEL (WRITE API CANONICAL)
------------------------------------------------------------

5.1 Command Envelope (common)
{
  "command_id": "uuid",
  "tenant_id": "uuid",
  "device_id": "uuid",
  "sequence_no": 1,
  "domain": "sales",
  "command_type": "sales.order.create",
  "payload": {},
  "created_at": "timestamp"
}

5.2 Command Sources
- Android SQLite outbox_command (offline durable)
- Sync worker sends to ERP API
- ERP stores to server_outbox_command (idempotent)

5.3 Command Processing Rules
- Idempotency key: command_id (global unique)
- Ordering: (tenant_id, device_id, sequence_no) strict per device
- Transactional apply: domain tables + events in one TX
- Retry safe: FAILED with backoff; DEAD for permanent failure

5.4 Command List (minimum)
Sales:
- sales.customer.create
- sales.customer.update
- sales.order.create
- sales.order.update
- sales.order.cancel
- sales.invoice.issue
- sales.invoice.cancel

Inventory:
- inventory.product.create
- inventory.product.update
- inventory.stock.in
- inventory.stock.out
- inventory.stock.move
- inventory.adjustment.create

Purchase:
- purchase.supplier.create
- purchase.order.create
- purchase.order.approve
- purchase.order.cancel
- purchase.receipt.register

Accounting:
- accounting.journal.create
- accounting.journal.post
- accounting.payment.receive
- accounting.payment.send

Workflow:
- workflow.instance.create
- workflow.action.approve
- workflow.action.reject

Expense:
- expense.submit
- expense.approve
- expense.reject

HR:
- hr.employee.create
- hr.employee.update

------------------------------------------------------------
6. OUTBOX + SYNC (OFFLINE SAFETY)
------------------------------------------------------------

6.1 Android SQLite (client)
- outbox_command: command queue (PENDING/SENDING/SENT/FAILED)

6.2 ERP Server (server-side)
- server_outbox_command: received commands (RECEIVED/APPLIED/FAILED/DEAD)
- outbox_sync_state: per device progress (last_applied_sequence)

6.3 Sync Strategy
- client retries are safe (idempotent insert by command_id)
- server applies in strict per-device sequence
- missing sequence waits (prevents out-of-order apply)

------------------------------------------------------------
7. EVENT MODEL (ERP INTERNAL + FUTURE BOUNDARY)
------------------------------------------------------------

7.1 Domain Event (internal)
- Produced after successful apply
- Used for audit, analytics, future integration
- NOTE: domain_event table may not exist yet; it is part of the event layer implementation.

Canonical domain event fields:
- event_id (uuid)
- tenant_id (uuid)
- domain (text)
- event_type (text)
- event_version (int)
- payload (jsonb)
- occurred_at (timestamptz)
- source_command_id (uuid)

7.2 Event Types (minimum)
Sales:
- sales.order.created
- sales.order.cancelled
- sales.invoice.issued
- sales.invoice.cancelled

Inventory:
- inventory.stock.in
- inventory.stock.out
- inventory.stock.moved
- inventory.stock.adjusted

Accounting:
- accounting.journal.posted
- accounting.payment.received
- accounting.payment.sent

Workflow:
- workflow.approved
- workflow.rejected

Expense:
- expense.submitted
- expense.approved
- expense.rejected

HR:
- hr.employee.created
- hr.employee.updated

7.3 Event Registry (recommended)
- domain_event_registry(event_type, event_version, schema_hash, description)
Purpose:
- schema governance
- compatibility
- audit trace

7.4 Integration Boundary (future-ready)
domain_event
  ↓
event_bridge
  ↓
interface_event

Interface events are summarized results safe to share externally.

------------------------------------------------------------
8. DATABASE SCHEMA (TABLE CATEGORIES)
------------------------------------------------------------

8.1 Core
- tenant
- user_account
- role
- permission
- user_role

8.2 Workflow
- workflow_definition
- workflow_step
- workflow_instance
- workflow_action

8.3 Sales
- sales_customer
- sales_order
- sales_order_item
- sales_invoice
- sales_shipment (optional)

8.4 Inventory
- inventory_product
- inventory_stock
- inventory_movement
- inventory_reservation (optional)

8.5 Accounting
- accounting_account
- accounting_journal
- accounting_entry
- accounting_ledger (optional/view)

8.6 Purchase
- purchase_supplier
- purchase_order
- purchase_receipt (optional)
- purchase_supplier_invoice (optional)

8.7 Outbox/Sync (server)
- server_outbox_command
- outbox_sync_state

8.8 Events (implementation phase)
- domain_event
- domain_event_registry
- interface_event (boundary)

8.9 Audit
- audit_log
- system_event
- integration_log

------------------------------------------------------------
9. IMPLEMENTATION ORDER (SAFE)
------------------------------------------------------------

Step 1: Confirm DB tables (current)
Step 2: Server outbox tables + sync state
Step 3: Command handler worker
Step 4: Minimal domain apply (Sales/Inventory/Accounting)
Step 5: Add domain_event + registry
Step 6: Add event_bridge + interface_event (optional)

------------------------------------------------------------
10. REVIEW RULE
------------------------------------------------------------

- DB/DDL changes require Sato (DB担当) review before apply.

------------------------------------------------------------
END
------------------------------------------------------------

------------------------------------------------------------
11 ERP DESIGN RULES (CRITICAL)
------------------------------------------------------------

These rules protect ERP integrity and prevent cross-domain corruption.

------------------------------------------------------------
11.1 DOMAIN BOUNDARY
------------------------------------------------------------

Each domain owns its own data and logic.

Sales Domain
- owns: sales_order, sales_order_item, sales_invoice

Inventory Domain
- owns: inventory_product, inventory_stock, inventory_movement

Accounting Domain
- owns: accounting_account, accounting_journal, accounting_entry

Purchase Domain
- owns: purchase_supplier, purchase_order

Workflow Domain
- owns: workflow_definition, workflow_instance, workflow_action

Audit Domain
- owns: audit_log, system_event

RULE:
A domain must NOT directly modify another domain's tables.

Example (correct):

Sales
↓
inventory.reserve (command)

Example (incorrect):

Sales updating inventory_stock directly.

------------------------------------------------------------
11.2 SOURCE OF TRUTH
------------------------------------------------------------

ERP Database is the single source of truth.

Client SQLite Outbox:
- temporary queue only
- never considered authoritative

Server ERP DB:
- canonical state
- final truth

------------------------------------------------------------
11.3 TRANSACTION BOUNDARY
------------------------------------------------------------

Commands must execute inside a single transaction.

Example:

sales.order.create transaction:

- insert sales_order
- insert sales_order_item
- insert domain_event

commit

Domain events are written in the same transaction as the state change.

------------------------------------------------------------
11.4 COMMAND RESPONSIBILITY
------------------------------------------------------------

Each command belongs to exactly one domain.

Examples:

sales.order.create
→ handled by Sales Domain

inventory.stock.adjust
→ handled by Inventory Domain

accounting.journal.post
→ handled by Accounting Domain

Domains must not process commands owned by other domains.

------------------------------------------------------------
11.5 EVENT RESPONSIBILITY
------------------------------------------------------------

Events describe what happened.

Events must NOT be used to mutate state across domains directly.

Correct:

Sales emits:

sales_order_created

Inventory may react through a command:

inventory.reserve

Incorrect:

Inventory directly updates state because of event.

------------------------------------------------------------
11.6 INTEGRATION BOUNDARY
------------------------------------------------------------

ERP internal events:

domain_event

External integration events:

interface_event

Flow:

domain_event
↓
event_bridge
↓
interface_event

Only interface_event may leave ERP.

------------------------------------------------------------
11.7 SYNC BOUNDARY (OFFLINE SAFETY)
------------------------------------------------------------

Client:

Android
↓
SQLite outbox_command

Server:

server_outbox_command
↓
command_handler
↓
ERP database

Rules:

- command_id must be globally unique
- sequence_no must be ordered per device
- commands must be idempotent

Retry must never corrupt state.

------------------------------------------------------------
11.8 DESIGN PRINCIPLE SUMMARY
------------------------------------------------------------

ERP stability depends on these invariants:

1 Domain isolation
2 Single source of truth
3 Transactional state changes
4 Explicit command ownership
5 Events as facts, not state mutation
6 Strict integration boundary
7 Safe offline synchronization

------------------------------------------------------------
END ERP DESIGN RULES
------------------------------------------------------------


----------------------------------------------------
SOURCE: ERP_ARCHITECTURE_FINAL.md
----------------------------------------------------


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


----------------------------------------------------
SOURCE: ERP_BUSINESS_FLOW_CANONICAL.md
----------------------------------------------------


============================================================

ERP BUSINESS FLOW CANONICAL

ERP業務フロー設計 正本

============================================================

version: 1.0
status: canonical
scope: ERP Core
integration: CivilizationOS

---

1 ERP 全体構造

ERPは以下のドメインで構成される

Customer
Sales
Inventory
Purchase
Accounting
HR
Workflow
Audit
Integration

---

2 ERPメインフロー

ERPの中心フロー

Customer
↓
Sales
↓
Inventory
↓
Shipment
↓
Invoice
↓
Payment
↓
Accounting

---

3 Salesフロー

顧客 → 受注 → 出荷 → 請求

customer
↓
sales_order
↓
sales_order_item
↓
shipment
↓
invoice

Command

sales_order.create
sales_order.confirm
shipment.create
invoice.issue

Event

sales_order_created
shipment_created
invoice_issued

---

4 Inventoryフロー

商品 → 在庫 → 引当 → 移動

product
↓
stock
↓
stock_reservation
↓
stock_movement

Command

inventory.reserve
inventory.release
inventory.adjust

Event

stock_reserved
stock_released
stock_moved

---

5 Purchaseフロー

仕入先 → 発注 → 入庫 → 請求

supplier
↓
purchase_order
↓
goods_receipt
↓
supplier_invoice

Command

purchase_order.create
goods_receipt.register

Event

purchase_order_created
goods_received

---

6 Accountingフロー

請求 → 仕訳 → 台帳

invoice
↓
journal
↓
journal_entry
↓
ledger

Command

journal.post
payment.register

Event

journal_posted
payment_received

---

7 Expenseフロー（Civilization連携）

Civilization
↓
expense_request
↓
workflow_approval
↓
erp_expense
↓
accounting_journal

Command

expense.submit
expense.approve
expense.reject

Event

expense_requested
expense_approved
expense_rejected

---

8 Workflowフロー

申請
↓
承認
↓
処理

workflow_request
↓
workflow_step
↓
workflow_result

---

9 ERP → Civilization イベント連携

ERP内部

domain_event
↓
event_bridge
↓
interface_event

Civilization

business.event
AI社員評価
文明シミュレーション

---

10 ERPイベント設計

ERPイベントは以下構造

domain_event

event_id
domain
event_type
payload
occurred_at

---

11 ERP同期設計（Outbox）

ERPはオフライン対応

command
↓
local_outbox
↓
sync_worker
↓
erp_database

---

12 ERP設計レイヤ

Layer1
Business Flow

Layer2
Domain Model

Layer3
Command Model

Layer4
Event Model

Layer5
Database Schema

---

13 Civilization連携ポイント

Civilization → ERP

expense_request
travel_request
business_application

ERP → Civilization

sales_result
ai_employee_score
business_event

---

14 ERP設計完成図

Business Flow
↓
Domain Model
↓
Command
↓
Event
↓
Database

---

END

============================================================


----------------------------------------------------
SOURCE: ERP_DIAGRAM_SET.md
----------------------------------------------------


============================================================

ERP DIAGRAM SET

ERP設計図セット

============================================================

status: canonical

---

1 BUSINESS FLOW

Customer
↓
Sales Order
↓
Inventory Allocation
↓
Shipment
↓
Invoice
↓
Payment
↓
Accounting Journal

---

2 DOMAIN MAP

Sales
↓
Inventory
↓
Accounting

Purchase
↓
Inventory

Workflow
↓
Sales
Workflow
↓
Expense

Audit
↑
All Domains

---

3 DOMAIN OWNERSHIP

Sales Domain owns:

sales_customer
sales_order
sales_order_item
sales_invoice

Inventory Domain owns:

inventory_product
inventory_stock
inventory_movement

Accounting Domain owns:

accounting_account
accounting_journal
accounting_entry

Purchase Domain owns:

purchase_supplier
purchase_order

Workflow Domain owns:

workflow_definition
workflow_instance
workflow_action

Audit Domain owns:

audit_log
system_event

---

4 COMMAND FLOW

Android Client
↓
SQLite outbox_command
↓
Sync Worker
↓
ERP Command API
↓
server_outbox_command
↓
Command Handler
↓
Domain Logic
↓
Database

---

5 EVENT FLOW

Command Success
↓
domain_event
↓
event_bridge
↓
interface_event
↓
External Systems

---

6 ERP ARCHITECTURE

Client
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

END

============================================================


----------------------------------------------------
SOURCE: ERP_ER_DIAGRAM.md
----------------------------------------------------

# ERP ER DIAGRAM

Example Relationships

sales_order --> sales_customer
sales_order_item --> sales_order
sales_invoice --> sales_order

inventory_stock --> inventory_product
inventory_movement --> inventory_product

accounting_entry --> accounting_journal
accounting_entry --> accounting_account

----------------------------------------------------
SOURCE: ERP_STATE_MACHINE_CANONICAL.md
----------------------------------------------------

# ERP STATE MACHINE

Sales Order

draft → confirmed → shipped → invoiced → paid

cancel allowed before shipped

----------------------------------------------------
SOURCE: ERP_PERMISSION_MODEL_CANONICAL.md
----------------------------------------------------

# ERP PERMISSION MODEL

Roles

ADMIN
SALES_CLERK
INVENTORY_CLERK
ACCOUNTANT
FINANCE_MANAGER
APPROVER
AUDITOR

----------------------------------------------------
SOURCE: ERP_DESIGN_INDEX.md
----------------------------------------------------

# ERP DESIGN INDEX

ERP_ER_DIAGRAM.md
ERP_STATE_MACHINE_CANONICAL.md
ERP_PERMISSION_MODEL_CANONICAL.md
