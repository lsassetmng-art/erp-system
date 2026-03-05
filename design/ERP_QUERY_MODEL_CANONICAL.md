# ERP QUERY MODEL (CANONICAL)

Purpose
- Define the read side (CQRS) that powers dashboards and lists.
- Separate from write side (commands/aggregates).

Principles
- Read models are denormalized for UI speed.
- Read models can be rebuilt from events.
- Read models are versioned.

Core query views (examples)
- sales.dashboard_v1
- sales.order_list_v1
- inventory.stock_summary_v1
- accounting.journal_list_v1
- accounting.financial_statements_v1
- approval.inbox_v1
- hr.employee_list_v1
- project.status_v1

Data sources (ASCII)
DOMAIN_EVENT
   |
   v
Projection Builder
   |
   v
Query Views (read tables / materialized views)
   |
   v
UI / Reports

Offline note
- Mobile may keep local projections for speed, but server is canonical after sync.
