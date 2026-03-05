# ERP LOCKING MODEL (CANONICAL)

Purpose
- Define concurrency control for aggregates.

Approach
- Optimistic locking by default.
- Use version column (aggregate_version) or event_version sequence.
- Detect conflict and return consistent error code.

Flow (ASCII)
Read aggregate (version = N)
   |
   v
Apply command -> write aggregate with expected version N
   |
   +--> success => version becomes N+1
   |
   +--> conflict => reject with ERP-SYS-409 (example), client retries

When to use pessimistic locks (rare)
- High contention critical resources (e.g., inventory reservation)
- Must be domain-local and short-lived
