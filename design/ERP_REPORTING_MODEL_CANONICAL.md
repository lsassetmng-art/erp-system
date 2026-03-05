# ERP REPORTING MODEL (CANONICAL)

Purpose
- Define official enterprise reports and how they are produced.

Principles
- Financial truth source is accounting domain (posted journals).
- Reports are reproducible and auditable.
- Report definitions are versioned.

Core financial reports
- Profit & Loss (P/L)
- Balance Sheet (B/S)
- Cash Flow (C/F)
- Trial Balance
- Aging (AR/AP)

Operational reports
- sales.pipeline
- inventory.valuation
- purchase.spend
- manufacturing.yield
- project.budget_vs_actual

Production flow (ASCII)
Posted Journals / Domain Tables
   |
   v
Reporting Queries (versioned)
   |
   v
Report Output (PDF/CSV/UI)

Audit
- Every report run can be logged with:
  - report_type, report_version, parameters, generated_at, generated_by
