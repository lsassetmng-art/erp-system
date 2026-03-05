# ERP CORE TABLE SET (CURRENT-FIRST CANONICAL)

Purpose
Define the minimal ERP table set based on the current system state.
Existing tables are prioritized over theoretical design.

------------------------------------------------------------
Event Infrastructure
------------------------------------------------------------

domain_event
event_outbox
command_log

Purpose

Event-driven backbone
cross-domain communication
reliable processing

------------------------------------------------------------
Governance Infrastructure
------------------------------------------------------------

approval_request
approval_log
audit_event
system_control

Purpose

approval workflow
audit trail
system configuration

------------------------------------------------------------
Sales Domain
------------------------------------------------------------

sales.order
sales.order_line
sales.quote

Purpose

customer order lifecycle

------------------------------------------------------------
Inventory Domain
------------------------------------------------------------

inventory.stock
inventory.stock_movement
inventory.warehouse

Purpose

stock tracking
warehouse management

------------------------------------------------------------
Purchase Domain
------------------------------------------------------------

purchase.purchase_request
purchase.purchase_order
purchase.goods_receipt

Purpose

procurement workflow

------------------------------------------------------------
Accounting Domain
------------------------------------------------------------

accounting.journal_candidate
accounting.journal_draft
accounting.journal
accounting.ledger

Purpose

financial transaction recording
financial truth source

------------------------------------------------------------
HR Domain
------------------------------------------------------------

hr.employee
hr.assignment
hr.payroll_candidate

Purpose

employee management
AI employee integration

------------------------------------------------------------
AI Integration
------------------------------------------------------------

ai.ai_agent
ai.ai_decision_log
ai.ai_notification_event

Purpose

AI employees
decision logs
notifications

------------------------------------------------------------
ERP Core Table Count

approx 20–25 tables

This set is the minimal operational ERP core.

