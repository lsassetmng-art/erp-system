# ====================================================
# ERP INTEGRATION CONTRACT
# ====================================================

Purpose
ERP外部システムとの連携仕様

External Architecture

Civilization OS
↓
Event Bridge
↓
AI Employees
↓
ERP

Interface Table

interface_event

Columns

event_id
event_type
source_system
payload
status
created_at

Example Events

ai.employee.expense_submit
ai.employee.travel_request
ai.employee.customer_create
ai.employee.sales_lead_create

Processing Flow

interface_event
↓
command
↓
domain
↓
domain_event
↓
accounting / inventory / sales

Idempotency

event_id must be unique

Error Handling

status

pending
processing
done
error

Retry

error events may be retried
