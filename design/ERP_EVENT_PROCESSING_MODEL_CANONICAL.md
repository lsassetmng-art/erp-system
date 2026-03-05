# ERP EVENT PROCESSING MODEL (CANONICAL)

Purpose
- Define how DOMAIN_EVENT and INTERFACE_EVENT are processed reliably.

Principles
- Events are append-only and immutable.
- Processing is idempotent.
- Retry is safe; permanent failures go to dead-letter.
- Ordering is best-effort per aggregate_id; global ordering is not required.

Pipeline (ASCII)

DOMAIN_EVENT
   |
   v
Dispatcher / Worker
   |
   +--> Verify (schema_hash/signature when needed)
   |
   +--> Deduplicate (event_id)
   |
   +--> Apply projection / trigger next command
   |
   +--> Mark processed
   |
   +--> On failure:
         - transient => retry/backoff
         - permanent => DEAD (dead-letter)

Retry policy (recommended)
attempt 0: immediate
attempt 1: 30s
attempt 2: 2m
attempt 3: 10m
attempt 4: 30m
attempt 5+: 1h

Dead-letter
- Record last_error, stage, attempts, timestamp
- Notify operators
- Provide reprocess command (manual)
