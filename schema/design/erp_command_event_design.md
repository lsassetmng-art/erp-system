
============================================================

ERP COMMAND + EVENT DESIGN

Architecture Specification

============================================================

ERP Philosophy

ERP is the real-world execution system.

Civilization is a fictional world.

ERP must remain independent.

Civilization may send requests and receive summarized results.

---

COMMAND ARCHITECTURE

All ERP operations are executed as commands.

Command Flow

Android
↓
SQLite outbox_command
↓
sync_worker
↓
ERP API
↓
server_outbox_command
↓
command_handler
↓
domain_apply

---

COMMAND STRUCTURE

Command JSON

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

---

COMMAND DOMAINS

SALES

sales.customer.create
sales.customer.update

sales.order.create
sales.order.update
sales.order.cancel

sales.invoice.create
sales.invoice.issue
sales.invoice.cancel

---

INVENTORY

inventory.product.create
inventory.product.update

inventory.stock.in
inventory.stock.out
inventory.stock.move

inventory.adjustment.create

---

PURCHASE

purchase.supplier.create

purchase.order.create
purchase.order.approve
purchase.order.cancel

---

ACCOUNTING

accounting.journal.create
accounting.journal.post

accounting.payment.receive
accounting.payment.send

---

HR

hr.employee.create
hr.employee.update

hr.expense.request
hr.expense.approve

---

COMMAND HANDLER

server_outbox_command
↓
command_worker
↓
domain_handler
↓
domain_tables

Each command must be:

idempotent
transactional
auditable

---

DOMAIN APPLY

Example

sales.order.create

Payload

{
"customer_id": "uuid",
"items": [
{
"product_id": "uuid",
"quantity": 2,
"unit_price": 100
}
]
}

Process

create order
create order_items
calculate total

---

DOMAIN EVENT MODEL

After domain_apply, events are generated.

domain_event

event_id
domain
event_type
event_version
payload
occurred_at

---

EVENT TYPES

SALES

sales_order_created
sales_invoice_issued

---

INVENTORY

inventory_stock_changed
inventory_product_created

---

ACCOUNTING

accounting_journal_posted
payment_received

---

HR

employee_created
expense_submitted

---

EVENT FLOW

command_handler
↓
domain tables
↓
domain_event

---

EVENT BRIDGE

domain_event
↓
event_bridge
↓
interface_event

---

INTERFACE EVENT

Events shared with Civilization.

Examples

erp_sales_result
erp_employee_performance
erp_revenue_report

---

ERP → CIVILIZATION RELATION

Civilization → ERP

expense_request
employee_dispatch
business_card_registration

---

ERP → Civilization

sales_result
employee_performance
revenue_event

---

AI EMPLOYEE RELATION

ERP performance data can update AI employee evaluation.

Example

sales_result
↓
civilization
↓
ai_employee_score

---

ERP EVENT FLOW SUMMARY

Android
↓
SQLite outbox
↓
ERP command
↓
domain_apply
↓
domain_event
↓
event_bridge
↓
interface_event

---

END

