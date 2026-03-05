
============================================================

ERP COMPLETE ARCHITECTURE (CURRENT BASELINE)

Scope : ERP internal architecture

Note  : Civilization is external system

============================================================

ERP ROLE

ERP is a real-world execution system.

Civilization is a fictional world.

ERP operates independently.

Civilization may send requests and receive results.

---

ARCHITECTURE

Android SQLite
↓
outbox_command
↓
sync_worker
↓
ERP API
↓
server_outbox_command
↓
domain_apply
↓
domain tables
↓
domain_event
↓
event_bridge
↓
interface_event

---

ERP CORE

tenant
user_account
role
permission
user_role

---

ERP WORKFLOW

workflow_definition
workflow_step
workflow_instance
workflow_action

---

ERP DOMAIN MODULES

sales
purchase
inventory
accounting
hr
crm
project
asset
quality
legal

---

SALES

sales_customer
sales_order
sales_order_item
sales_invoice

---

INVENTORY

inventory_product
inventory_stock
inventory_movement

---

ACCOUNTING

accounting_account
accounting_journal
accounting_entry

---

ERP OUTBOX (SERVER)

server_outbox_command

command_id
tenant_id
domain
command_type
payload
status
retry_count
created_at

---

ERP SYNC STATE

outbox_sync_state

device_id
last_synced_sequence
last_sync_at
sync_status

---

DOMAIN EVENT

domain_event

event_id
domain
event_type
event_version
payload
occurred_at

---

EVENT REGISTRY

domain_event_registry

event_type
event_version
schema_hash
description
created_at

---

ERP INTEGRATION

interface_event

event_id
source_os
target_os
event_type
event_version
schema_hash
signature
payload
created_at

---

ERP AUDIT

audit_log
system_event
integration_log

---

EVENT FLOW

Android SQLite
↓
outbox_command
↓
sync_worker
↓
server_outbox_command
↓
domain_apply
↓
domain_event
↓
event_bridge
↓
interface_event

---

CIVILIZATION RELATION

Civilization → ERP

Requests

expense_request
employee_dispatch
business_card_register

ERP → Civilization

Results

sales_result
employee_performance
revenue_event

---

END

