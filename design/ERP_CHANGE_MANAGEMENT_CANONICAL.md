# ERP CHANGE MANAGEMENT (CANONICAL)

Purpose
- Control changes to schema, commands, events, and APIs safely.

Change types
1) DB schema change
2) Command change
3) Event evolution
4) API contract change
5) Policy / approval change

Process (ASCII)

Proposal
  |
  v
Design update (canonical docs)
  |
  v
Implementation (additive)
  |
  v
Migration plan (compat window)
  |
  v
Deploy (staging -> prod)
  |
  v
Monitor (errors/latency)
  |
  v
Finalize (deprecate old versions)

Hard rules
- Additive changes preferred
- No destructive updates for financial records
- Any breaking change requires explicit version bump and rollout plan
