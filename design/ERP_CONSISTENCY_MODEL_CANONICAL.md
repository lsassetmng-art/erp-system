# ERP CONSISTENCY MODEL (CANONICAL)

Purpose
- Define consistency guarantees for ERP (offline + event-driven).

Local (offline)
- SQLite operations are ACID within the device.
- Outbox is append-only and represents pending intent.

Server (online/after sync)
- Each domain apply is ACID (single domain transaction).
- Cross-domain effects are EVENTUALLY CONSISTENT.

Consistency patterns
1) ACID inside a domain
2) Eventual consistency across domains (DOMAIN_EVENT choreography)
3) Outbox pattern for reliable delivery
4) Compensation (not rollback) for cross-domain failures

Cross-domain transaction (ASCII)

Domain A commit (ACID)
   |
   v
DOMAIN_EVENT
   |
   v
Domain B command/apply (ACID)
   |
   v
DOMAIN_EVENT
