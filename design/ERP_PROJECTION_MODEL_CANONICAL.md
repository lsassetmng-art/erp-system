# ERP PROJECTION MODEL (CANONICAL)

Purpose
- Define how read models (query views) are built from events.

Principles
- Projections are derived data.
- Projections can be rebuilt from event history.
- Projection updates are idempotent.

Flow (ASCII)

DOMAIN_EVENT
   |
   v
Projection Builder
   |
   v
Read Model (tables/views/materialized views)
   |
   v
UI / Reports

Rebuild strategy
- truncate projection
- replay events in order (per domain or per aggregate)
- verify counts and checkpoints

Projection versioning
- view_name_v1, view_name_v2
- keep compatibility during migration window
