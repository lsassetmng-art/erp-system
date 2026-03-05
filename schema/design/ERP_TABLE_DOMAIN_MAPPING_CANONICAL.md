# ============================================================
# ERP TABLE DOMAIN MAPPING
# ============================================================

Rule:

Domain = Schema

Table naming:

domain.entity

------------------------------------------------------------
SALES
------------------------------------------------------------

sales.customer
sales.quote
sales.order
sales.order_line
sales.shipment
sales.invoice

------------------------------------------------------------
PURCHASE
------------------------------------------------------------

purchase.vendor
purchase.purchase_request
purchase.purchase_order
purchase.purchase_order_line
purchase.goods_receipt
purchase.vendor_invoice

------------------------------------------------------------
INVENTORY
------------------------------------------------------------

inventory.item
inventory.warehouse
inventory.stock
inventory.stock_movement
inventory.stock_adjustment

------------------------------------------------------------
ACCOUNTING
------------------------------------------------------------

accounting.journal_candidate
accounting.journal_draft
accounting.journal
accounting.journal_line
accounting.invoice_period
accounting.revenue_recognition_candidate

------------------------------------------------------------
FINANCE
------------------------------------------------------------

finance.budget
finance.budget_allocation
finance.cash_flow
finance.expense

------------------------------------------------------------
HR
------------------------------------------------------------

hr.employee
hr.department
hr.payroll
hr.evaluation

------------------------------------------------------------
MANUFACTURING
------------------------------------------------------------

manufacturing.product
manufacturing.bill_of_material
manufacturing.production_order
manufacturing.work_operation

------------------------------------------------------------
CRM
------------------------------------------------------------

crm.customer
crm.contact
crm.lead
crm.opportunity

------------------------------------------------------------
APPROVAL
------------------------------------------------------------

approval.approval_request
approval.approval_step
approval.approval_log

------------------------------------------------------------
PLANNING
------------------------------------------------------------

planning.plan
planning.plan_item

------------------------------------------------------------
STRATEGY
------------------------------------------------------------

strategy.strategy
strategy.strategy_metric

------------------------------------------------------------
PROJECT
------------------------------------------------------------

project.project
project.task
project.milestone

------------------------------------------------------------
ASSET
------------------------------------------------------------

asset.asset
asset.asset_depreciation
asset.maintenance_record

------------------------------------------------------------
QUALITY
------------------------------------------------------------

quality.inspection
quality.defect
quality.corrective_action

------------------------------------------------------------
LEGAL
------------------------------------------------------------

legal.contract
legal.contract_revision
legal.compliance_check

------------------------------------------------------------
MAPPING PRINCIPLES
------------------------------------------------------------

Existing tables are preserved.

Missing tables may be created following domain.entity rule.

Cross-domain relations should be minimized.

Financial data must be stored in accounting domain.
