# ERP PERFORMANCE MODEL (CANONICAL)

Purpose
Define scalability and performance strategy.

============================================================
PERFORMANCE ARCHITECTURE
============================================================

Command path

UI
 │
 ▼
Command
 │
 ▼
Domain
 │
 ▼
DB write


Query path

Projection
 │
 ▼
Query model
 │
 ▼
Dashboard


============================================================
PERFORMANCE STRATEGY
============================================================

CQRS separation

Write model optimized for consistency

Read model optimized for speed


============================================================
SCALING MODEL
============================================================

Horizontal scaling

Edge workers
Dispatcher workers
Query nodes


============================================================
PERFORMANCE TARGETS
============================================================

Command latency < 200ms

Query latency < 100ms

Event dispatch < 1s


============================================================
INDEX STRATEGY
============================================================

Primary keys

Domain indexes

Projection indexes


============================================================
PERFORMANCE PRINCIPLE
============================================================

Write once
Read many

Event-driven projection

