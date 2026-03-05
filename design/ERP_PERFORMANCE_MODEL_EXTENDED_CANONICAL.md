# ERP PERFORMANCE MODEL (EXTENDED CANONICAL)

Purpose
- Define performance strategy for event-driven offline ERP.

Focus areas
1) DB indexes per domain
2) Projection rebuild cost
3) Sync throughput
4) Batch processing for events

Tactics
- Use indexes for primary query paths.
- Keep projections denormalized.
- Batch event processing where safe.
- Use pagination for large lists (orders, journals).

Performance monitoring
- slow query log
- projection rebuild time
- event dispatch latency
- mobile sync throughput
