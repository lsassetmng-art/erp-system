
============================================================

ERP TABLE DESIGN (CURRENT BASELINE)

Status: CURRENT

Scope : ERP internal tables based on implemented architecture

============================================================

Structure

ERP CORE
ERP WORKFLOW
ERP DOMAIN
ERP OUTBOX
ERP EVENT
ERP INTEGRATION
ERP AUDIT

---

ERP CORE

tenant

tenant_id (uuid)
tenant_name (text)
created_at (timestamp)

user_account

user_id (uuid)
tenant_id (uuid)
email (text)
display_name (text)
status (text)
created_at (timestamp)

role

role_id (uuid)
tenant_id (uuid)
role_name (text)

permission

permission_id (uuid)
permission_key (text)
description (text)

user_role

user_id (uuid)
role_id (uuid)
assigned_at (timestamp)

---

ERP WORKFLOW

workflow_definition

workflow_id (uuid)
domain (text)
name (text)
version (int)

workflow_step

step_id (uuid)
workflow_id (uuid)
step_order (int)
role_required (text)

workflow_instance

instance_id (uuid)
workflow_id (uuid)
entity_id (uuid)
status (text)
created_at (timestamp)

workflow_action

action_id (uuid)
instance_id (uuid)
step_id (uuid)
actor_id (uuid)
decision (text)
created_at (timestamp)

---

ERP DOMAIN : SALES

sales_customer

customer_id (uuid)
tenant_id (uuid)
customer_name (text)
email (text)
phone (text)
created_at (timestamp)

sales_order

order_id (uuid)
tenant_id (uuid)
customer_id (uuid)
order_date (date)
status (text)
total_amount (numeric)

sales_order_item

item_id (uuid)
order_id (uuid)
product_id (uuid)
quantity (numeric)
unit_price (numeric)

sales_invoice

invoice_id (uuid)
order_id (uuid)
issued_at (timestamp)
total_amount (numeric)
status (text)

---

ERP DOMAIN : INVENTORY

inventory_product

product_id (uuid)
tenant_id (uuid)
product_name (text)
sku (text)
created_at (timestamp)

inventory_stock

product_id (uuid)
warehouse_id (uuid)
quantity (numeric)
updated_at (timestamp)

inventory_movement

movement_id (uuid)
product_id (uuid)
movement_type (text)
quantity (numeric)
created_at (timestamp)

---

ERP DOMAIN : ACCOUNTING

accounting_account

account_id (uuid)
tenant_id (uuid)
account_code (text)
account_name (text)

accounting_journal

journal_id (uuid)
tenant_id (uuid)
journal_type (text)
created_at (timestamp)

accounting_entry

entry_id (uuid)
journal_id (uuid)
account_id (uuid)
debit (numeric)
credit (numeric)
created_at (timestamp)

---

ERP OUTBOX (SERVER SIDE)

server_outbox_command

command_id (uuid)
tenant_id (uuid)
domain (text)
command_type (text)
payload (jsonb)
status (text)
retry_count (int)
created_at (timestamp)

---

ERP DOMAIN EVENT

domain_event

event_id (uuid)
domain (text)
event_type (text)
event_version (int)
payload (jsonb)
occurred_at (timestamp)

---

ERP INTEGRATION EVENT

interface_event

event_id (uuid)
source_os (text)
target_os (text)
event_type (text)
event_version (int)
schema_hash (text)
signature (text)
payload (jsonb)
created_at (timestamp)

---

ERP AUDIT

audit_log

audit_id (uuid)
tenant_id (uuid)
user_id (uuid)
action (text)
entity_type (text)
entity_id (uuid)
created_at (timestamp)

system_event

event_id (uuid)
event_type (text)
payload (jsonb)
created_at (timestamp)

integration_log

log_id (uuid)
event_id (uuid)
status (text)
message (text)
created_at (timestamp)

---

ERP EVENT FLOW

Android SQLite Outbox
↓
server_outbox_command
↓
domain apply
↓
domain_event
↓
event_bridge
↓
interface_event

---

END

