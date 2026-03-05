# ERP TIME MODEL (CANONICAL)

Purpose
- Avoid confusion among business time vs system time.

Time types
1) occurred_at (event time)
2) created_at (record creation time)
3) posted_at (accounting business time)
4) client_generated_at (device time)
5) applied_at (server apply time)

Rules
- occurred_at is set by the producer of the event.
- applied_at is set by server at commit.
- financial period uses posted_at + fiscal calendar.
- device time drift must not break correctness; server uses applied_at for ordering when needed.

Accounting periods (ASCII)
fiscal_year -> periods -> invoice_period
