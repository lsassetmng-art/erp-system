# ERP EVENT REGISTRY (CANONICAL)

Purpose
Central registry of all ERP DOMAIN_EVENT and INTERFACE_EVENT.

============================================================
EVENT PRINCIPLES
============================================================

Event is immutable.

Event structure

event_id
event_type
event_version
occurred_at
aggregate_id
payload
schema_hash
signature

Event naming

domain.entity_action

Example

sales.order_created
inventory.stock_moved
accounting.journal_posted

============================================================
SALES EVENTS
============================================================

sales.quote_created
sales.quote_issued
sales.quote_expired

sales.order_created
sales.order_confirmed
sales.order_cancelled
sales.shipment_registered

sales.invoice_issued
sales.invoice_voided
sales.credit_note_applied


============================================================
PURCHASE EVENTS
============================================================

purchase.request_created
purchase.request_submitted

purchase.order_issued
purchase.order_cancelled
purchase.order_amended

purchase.supplier_invoice_registered
purchase.supplier_invoice_matched


============================================================
INVENTORY EVENTS
============================================================

inventory.item_created
inventory.item_updated
inventory.item_retired

inventory.stock_reserved
inventory.reservation_released
inventory.stock_adjusted

inventory.stock_movement_created
inventory.stock_moved
inventory.stock_movement_cancelled


============================================================
ACCOUNTING EVENTS
============================================================

accounting.journal_candidate_created
accounting.journal_drafted
accounting.journal_posted
accounting.journal_reversed

accounting.account_created
accounting.account_disabled

accounting.period_opened
accounting.period_closed

accounting.revenue_schedule_created
accounting.revenue_recognized


============================================================
FINANCE EVENTS
============================================================

finance.payment_initiated
finance.payment_approved
finance.payment_executed
finance.payment_cancelled

finance.bank_account_registered
finance.reconciled


============================================================
HR EVENTS
============================================================

hr.employee_created
hr.employee_assigned
hr.role_changed
hr.employee_deactivated

hr.payroll_run_created
hr.payroll_run_approved


============================================================
MANUFACTURING EVENTS
============================================================

manufacturing.bom_created
manufacturing.bom_activated
manufacturing.bom_revised

manufacturing.work_order_created
manufacturing.work_order_started
manufacturing.production_reported
manufacturing.work_order_completed


============================================================
CRM EVENTS
============================================================

crm.customer_created
crm.customer_updated
crm.customer_deactivated

crm.opportunity_created
crm.stage_moved
crm.opportunity_won
crm.opportunity_lost


============================================================
APPROVAL EVENTS
============================================================

approval.requested
approval.approved
approval.rejected
approval.escalated
approval.cancelled


============================================================
PROJECT EVENTS
============================================================

project.project_created
project.task_added
project.cost_recorded
project.project_closed


============================================================
ASSET EVENTS
============================================================

asset.asset_registered
asset.depreciation_started
asset.maintenance_recorded
asset.asset_retired


============================================================
QUALITY EVENTS
============================================================

quality.inspection_created
quality.result_recorded
quality.inspection_finalized

quality.nonconformance_created
quality.action_assigned
quality.nonconformance_closed


============================================================
LEGAL EVENTS
============================================================

legal.contract_drafted
legal.contract_signed
legal.contract_amended
legal.contract_terminated

legal.case_opened
legal.evidence_added
legal.case_closed


============================================================
INTERFACE EVENTS (ERP → EXTERNAL)
============================================================

erp.employee_performance_recorded
erp.project_completed
erp.sales_result_recorded

Used by

Civilization OS
AI Employees
External analytics


============================================================
EVENT VERSIONING RULE
============================================================

event_version starts at 1

Breaking change requires version increment.

Example

sales.order_created.v1
sales.order_created.v2


============================================================
EVENT OWNERSHIP
============================================================

Domain owns its events.

Only Aggregate Root emits events.


