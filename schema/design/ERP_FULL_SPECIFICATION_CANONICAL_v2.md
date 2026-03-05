# ============================================================
# ERP FULL SPECIFICATION - CANONICAL v2
# ============================================================
status: CANONICAL
owner: Boss
scope: Enterprise ERP (independent system)
structure_basis: Civilization Domain Alignment

============================================================
SECTION 1 — ARCHITECTURE
============================================================

ERP is an independent enterprise system.

Interaction with Civilization occurs only through INTERFACE_EVENT.

Structure:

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

Offline runtime:

SQLite
 ↓
Outbox
 ↓
Supabase
 ↓
DOMAIN_EVENT

============================================================
SECTION 2 — DOMAIN MODEL
============================================================

ERP Domains:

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

Rule:

Domain = Database Schema

Each domain maps to exactly one database schema.

============================================================
SECTION 3 — DOMAIN INTERACTION RULES
============================================================

Allowed interactions:

sales → inventory
sales → accounting

purchase → inventory
purchase → accounting

inventory → accounting

hr → accounting

approval → all domains

Cross-domain mutation is prohibited.

Domains communicate through DOMAIN_EVENT.

============================================================
SECTION 4 — BUSINESS FLOW MODEL
============================================================

Sales Flow:

quote
 → order
 → shipment
 → invoice
 → revenue recognition

Purchase Flow:

purchase request
 → purchase order
 → goods receipt
 → invoice matching
 → payment

Inventory Flow:

stock entry
 → stock movement
 → stock valuation

Accounting Flow:

journal candidate
 → journal draft
 → journal posting
 → financial statements

============================================================
SECTION 5 — COMMAND MODEL
============================================================

Commands mutate domain state.

Example:

CreateOrder
ApprovePurchaseRequest
PostJournal
RegisterInventoryMovement

Command Flow:

UI
 ↓
Command
 ↓
Domain Service
 ↓
Aggregate
 ↓
Repository

============================================================
SECTION 6 — EVENT MODEL
============================================================

Event Types:

DOMAIN_EVENT
INTERFACE_EVENT

DOMAIN_EVENT examples:

sales.order_created
purchase.order_issued
inventory.stock_moved
accounting.journal_posted

INTERFACE_EVENT examples:

erp.employee_performance_recorded
erp.project_completed

============================================================
SECTION 7 — STATE MACHINE
============================================================

Order State:

draft
 → confirmed
 → shipped
 → invoiced
 → closed

Purchase State:

requested
 → approved
 → ordered
 → received
 → closed

Journal State:

candidate
 → draft
 → posted

============================================================
SECTION 8 — PERMISSION MODEL
============================================================

Role based access.

Roles:

sales_staff
accountant
hr_manager
inventory_manager
admin

Approval domain controls cross-role actions.

============================================================
SECTION 9 — GUARD LAYER
============================================================

Guard rules prevent invalid state mutation.

Examples:

journal cannot be modified after posting
inventory movement cannot produce negative stock
approval required for high-value transactions

============================================================
SECTION 10 — SYNC PROTOCOL
============================================================

Offline-first protocol.

Local SQLite stores commands and events.

Outbox pattern ensures reliable sync.

Sequence:

command executed
 ↓
local commit
 ↓
outbox enqueue
 ↓
sync to Supabase

============================================================
SECTION 11 — INTEGRATION CONTRACT
============================================================

ERP communicates externally only through events.

ERP → Civilization:

INTERFACE_EVENT

Required fields:

event_id
event_type
event_version
schema_hash
signature

============================================================
SECTION 12 — OPERATIONS
============================================================

Monitoring:

event queue health
retry queue
sync latency

Audit:

all commands logged
all events immutable

============================================================
SECTION 13 — DATA GOVERNANCE
============================================================

Financial truth source:

accounting domain

Audit trail mandatory.

No destructive updates allowed for financial records.

============================================================
SECTION 14 — DATABASE MODEL
============================================================

Schema = Domain

schemas:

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

Tables belong to exactly one schema.

============================================================
SECTION 15 — RUNTIME MODEL
============================================================

ERP Runtime:

SQLite (local execution)
 ↓
Outbox
 ↓
Supabase PostgreSQL
 ↓
Event Dispatch

Goal:

offline-safe enterprise ERP.

============================================================
SECTION 16 — DOMAIN RESPONSIBILITIES
============================================================

sales

customer order lifecycle
quotation
order management
shipment coordination
invoice trigger

purchase

supplier procurement
purchase request
purchase order
supplier invoice matching

inventory

stock management
warehouse movement
stock valuation
inventory adjustment

accounting

journal management
financial reporting
ledger integrity
revenue recognition

finance

cash management
payment execution
budget control

hr

employee management
payroll coordination
employee evaluation

manufacturing

production planning
work order management
material consumption

crm

customer lifecycle
lead management
sales opportunity tracking

approval

enterprise approval workflow
policy enforcement
multi-step authorization

planning

forecast planning
resource planning
capacity planning

strategy

enterprise strategy planning
performance KPI monitoring

project

project planning
project resource tracking

asset

fixed asset management
depreciation tracking

quality

quality inspection
nonconformance tracking

legal

contract management
compliance records


============================================================
SECTION 17 — AGGREGATE MODEL
============================================================

Aggregate is the transactional consistency boundary.

Each aggregate is owned by one domain.

Examples:

sales.order
sales.customer

purchase.purchase_order
purchase.supplier

inventory.stock_item
inventory.stock_movement

accounting.journal_entry
accounting.ledger_account

hr.employee

project.project

Aggregate rules:

aggregate owns its entities
aggregate controls invariant
aggregate emits DOMAIN_EVENT


============================================================
SECTION 18 — EVENT STANDARD
============================================================

DOMAIN_EVENT structure:

event_id
event_type
event_version
aggregate_type
aggregate_id
occurred_at
payload
schema_hash
signature

Rules:

events are immutable
events are append-only
events never updated

Event naming:

domain.aggregate_event

Examples:

sales.order_created
sales.order_confirmed
inventory.stock_adjusted
accounting.journal_posted


============================================================
SECTION 19 — TABLE MODEL
============================================================

Tables follow aggregate ownership.

Pattern:

domain.aggregate

Examples:

sales.order
sales.order_line

purchase.purchase_order
purchase.purchase_order_line

inventory.stock
inventory.stock_movement

accounting.journal
accounting.journal_line

Rules:

table belongs to one domain
cross-domain foreign keys discouraged
cross-domain references must be event-driven


============================================================
SECTION 20 — DOMAIN INTERFACE CONTRACT
============================================================

Domains interact through events.

Direct mutation across domains is prohibited.

Example:

sales.order_confirmed
→ inventory.reserve_stock
→ accounting.create_revenue_candidate

purchase.receipt_registered
→ inventory.stock_added
→ accounting.create_liability


============================================================
SECTION 21 — FAILURE MODEL
============================================================

ERP must tolerate network failures.

Failure classes:

local command failure
sync failure
dispatch failure
external integration failure

Recovery rules:

commands are retryable
events are idempotent
outbox ensures at-least-once delivery

Event replay must reconstruct system state.


============================================================
END EXTENSION
============================================================
============================================================
END OF ERP FULL SPECIFICATION v2
============================================================
