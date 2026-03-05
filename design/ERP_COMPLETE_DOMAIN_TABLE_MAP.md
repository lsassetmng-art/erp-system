# ERP COMPLETE DOMAIN TABLE MAP (CANONICAL)

status: CANONICAL  
scope: Full ERP Domain → Table Mapping  

============================================================
ERP DOMAIN STRUCTURE
============================================================

sales
purchase
inventory
manufacturing
accounting
finance
hr
crm
approval
planning
strategy
project
asset
quality
legal
core
workflow
audit
integration

============================================================
DOMAIN → TABLE MAP
============================================================

sales
 - sales_order
 - sales_order_line
 - sales_invoice
 - sales_invoice_line

purchase
 - purchase_order
 - purchase_order_line
 - supplier
 - supplier_invoice

inventory
 - item
 - item_category
 - warehouse
 - location
 - stock_balance
 - stock_movement

manufacturing
 - bom
 - bom_line
 - work_order
 - production_report

accounting
 - chart_of_accounts
 - journal_entry
 - journal_line
 - fiscal_period
 - ledger_balance

finance
 - payment
 - bank_account
 - bank_transaction
 - reconciliation

hr
 - employee
 - employee_assignment
 - payroll_run
 - payroll_line

crm
 - customer
 - contact
 - opportunity

approval
 - approval_request
 - approval_step
 - approval_log

project
 - project
 - project_task
 - project_cost

asset
 - asset
 - asset_depreciation
 - asset_maintenance

quality
 - inspection
 - nonconformance
 - corrective_action

legal
 - contract
 - compliance_case

core
 - company
 - tenant
 - configuration

workflow
 - workflow_instance
 - workflow_step

audit
 - audit_event
 - audit_log

integration
 - event_outbox
 - event_inbox
 - event_dispatch_log

============================================================
RELATION STRUCTURE
============================================================

Domain
  ↓
Aggregate
  ↓
Table
  ↓
Event

Example:

sales
  ↓
sales_order
  ↓
sales.order_created

============================================================
END
============================================================
