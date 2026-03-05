# ============================================================
# ERP DOMAIN FLOW (CANONICAL)
# ============================================================

This document defines the business flows for all ERP domains.

ERP flows represent enterprise operational processes.

------------------------------------------------------------
SALES
------------------------------------------------------------

lead
 → opportunity
 → quote
 → order
 → shipment
 → invoice
 → revenue_recognition

------------------------------------------------------------
PURCHASE
------------------------------------------------------------

purchase_request
 → approval
 → purchase_order
 → goods_receipt
 → invoice_matching
 → payment

------------------------------------------------------------
INVENTORY
------------------------------------------------------------

item_creation
 → stock_entry
 → stock_movement
 → stock_adjustment
 → stock_valuation

------------------------------------------------------------
ACCOUNTING
------------------------------------------------------------

journal_candidate
 → journal_draft
 → journal_post
 → ledger_update
 → financial_statement

------------------------------------------------------------
FINANCE
------------------------------------------------------------

budget
 → allocation
 → expense
 → cash_flow
 → financial_planning

------------------------------------------------------------
HR
------------------------------------------------------------

candidate
 → hiring
 → employee
 → payroll
 → evaluation
 → promotion

------------------------------------------------------------
MANUFACTURING
------------------------------------------------------------

product_design
 → bill_of_material
 → production_order
 → work_execution
 → product_completion

------------------------------------------------------------
CRM
------------------------------------------------------------

lead
 → contact
 → opportunity
 → contract
 → relationship_management

------------------------------------------------------------
APPROVAL
------------------------------------------------------------

request
 → approval
 → execution
 → audit_log

------------------------------------------------------------
PLANNING
------------------------------------------------------------

demand_forecast
 → production_plan
 → resource_plan

------------------------------------------------------------
STRATEGY
------------------------------------------------------------

market_analysis
 → strategy_definition
 → execution_tracking

------------------------------------------------------------
PROJECT
------------------------------------------------------------

project_create
 → planning
 → task_execution
 → milestone
 → completion

------------------------------------------------------------
ASSET
------------------------------------------------------------

asset_registration
 → depreciation
 → maintenance
 → disposal

------------------------------------------------------------
QUALITY
------------------------------------------------------------

quality_plan
 → inspection
 → defect
 → corrective_action

------------------------------------------------------------
LEGAL
------------------------------------------------------------

contract_draft
 → contract_review
 → contract_execution
 → compliance_check

------------------------------------------------------------
FLOW PRINCIPLES
------------------------------------------------------------

All flows produce DOMAIN_EVENT.

Financial flows must end in accounting.

All flows must be auditable.
