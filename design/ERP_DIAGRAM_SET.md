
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

