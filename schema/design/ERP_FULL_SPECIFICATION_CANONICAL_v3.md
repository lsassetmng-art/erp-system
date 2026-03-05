# ============================================================
# ERP FULL SPECIFICATION - CANONICAL v3
# owner: Boss
# status: CANONICAL
# ============================================================

============================================================
SECTION 1 ARCHITECTURE
============================================================

Execution path:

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

============================================================
SECTION 2 DOMAIN MODEL
============================================================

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

============================================================
SECTION 3 DOMAIN INTERACTION
============================================================

sales → inventory
sales → accounting

purchase → inventory
purchase → accounting

inventory → accounting

hr → accounting

approval → all domains

============================================================
SECTION 4 BUSINESS FLOWS
============================================================

Sales:

quote
→ order
→ shipment
→ invoice
→ revenue recognition

Purchase:

purchase request
→ purchase order
→ goods receipt
→ invoice
→ payment

Inventory:

stock entry
→ movement
→ valuation

Accounting:

journal candidate
→ journal draft
→ journal posted

============================================================
SECTION 5 COMMAND MODEL
============================================================

Commands mutate state.

Examples:

CreateOrder
ApprovePurchase
RegisterInventoryMovement
PostJournal

============================================================
SECTION 6 EVENT MODEL
============================================================

DOMAIN_EVENT examples

sales.order_created
inventory.stock_moved
accounting.journal_posted

INTERFACE_EVENT examples

erp.employee_performance_recorded
erp.project_completed

============================================================
SECTION 7 STATE MACHINES
============================================================

Order

draft
→ confirmed
→ shipped
→ invoiced
→ closed

Purchase

requested
→ approved
→ ordered
→ received
→ closed

Journal

candidate
→ draft
→ posted

============================================================
SECTION 8 PERMISSION MODEL
============================================================

Roles

sales_staff
accountant
inventory_manager
hr_manager
admin

Approval required for sensitive operations.

============================================================
SECTION 9 GUARD LAYER
============================================================

Rules:

no journal edit after posting
no negative inventory
approval required for high value

============================================================
SECTION 10 SYNC PROTOCOL
============================================================

Offline-first architecture.

SQLite
 ↓
Outbox
 ↓
Supabase
 ↓
Event dispatch

============================================================
SECTION 11 INTEGRATION CONTRACT
============================================================

ERP communicates externally via INTERFACE_EVENT.

Required fields:

event_id
event_type
event_version
schema_hash
signature

============================================================
SECTION 12 OPERATIONS
============================================================

monitor event queue
monitor retry queue
monitor sync latency

============================================================
SECTION 13 DATA GOVERNANCE
============================================================

accounting is financial truth source.

audit trail mandatory.

============================================================
SECTION 14 DATABASE MODEL
============================================================

schema = domain

============================================================
SECTION 15 RUNTIME MODEL
============================================================

runtime stack

SQLite
Outbox
Supabase
Event dispatcher

============================================================
END
============================================================
