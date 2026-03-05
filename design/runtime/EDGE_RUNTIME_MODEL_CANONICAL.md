# ============================================================
# EDGE RUNTIME MODEL CANONICAL (ERP)
# Supabase Edge Functions execution model / safety / ops
# ============================================================

version: 1.0
status: canonical
scope: ERP system only (real world)
note: Civilization OS is parallel; this doc does not redefine worlds/schemas.

------------------------------------------------------------
0. PURPOSE
------------------------------------------------------------

Define the execution model for ERP Edge Functions:
- invocation paths (HTTP / Cron / internal)
- authentication & authorization gates
- runtime constraints (timeouts, memory, concurrency)
- idempotency / retry safety
- observability (structured logs, correlation ids)
- deployment & versioning rules
- failure taxonomy and handling

This model is mandatory for:
- Command API (Guard Layer)
- Sync endpoint
- Event bridge adapters (interface_event)
- Operational utilities (runbook endpoints)

------------------------------------------------------------
1. EDGE FUNCTION TYPES (ERP)
------------------------------------------------------------

A) Public HTTP (Human UI)
- requires user auth
- strict permission gate
- read/write depending on endpoint

B) Internal HTTP (Service / AI / Integration)
- requires internal token or service identity
- strict scope + rate/budget gates

C) Scheduled (Cron)
- periodic tasks (retries, compactions, scanners)
- must be safe if invoked multiple times

D) DB-triggered (Optional)
- generally avoided; prefer explicit outbox claim + worker

------------------------------------------------------------
2. INVOCATION PATHS
------------------------------------------------------------

2.1 Human UI
Client -> HTTPS -> Edge Function -> (Guard Layer) -> DB -> domain_event

2.2 Offline Sync
Client outbox batch -> HTTPS -> Edge Sync -> server_command_log + apply -> advance sync_state

2.3 Integration Input
External / Bridge -> HTTPS -> Edge Ingest -> interface_event -> convert to command -> apply

2.4 Cron Worker
Cron -> Edge Worker -> claim pending -> apply -> mark done / schedule retry

------------------------------------------------------------
3. IDENTITY & SECURITY MODEL
------------------------------------------------------------

3.1 Identity classes
- human: authenticated user session
- service: internal service principal
- integration: trusted bridge identity
- cron: scheduled job identity (must be treated as internal)

3.2 Mandatory gates (fail-closed)
- Authentication Gate: resolve identity (or reject)
- Authorization Gate: permission check (ERP_PERMISSION_MODEL_CANONICAL.md)
- Scope Gate (AI/integration): allowed commands/domains/amount thresholds
- Rate/Budget Gate (AI): prevent burst or excessive impact
- Validation Gate: schema + business validation before mutation

3.3 Token handling
- Never log tokens.
- Internal token required for internal-only endpoints.
- If identity cannot be determined: reject.

------------------------------------------------------------
4. RUNTIME CONSTRAINTS (EDGE)
------------------------------------------------------------

Edge runtime constraints vary, but design assumes:
- short-lived request handlers
- limited memory/CPU
- no long blocking loops in request path

Rules:
- heavy work: use claim+worker pattern
- keep request < "fast response" budget (goal: seconds, not minutes)
- external calls must have strict timeouts and retries bounded

------------------------------------------------------------
5. DATA ACCESS MODEL
------------------------------------------------------------

Edge -> DB access rules:
- writes MUST go through Command/Guard path
- do not allow direct table mutations from UI/AI bypassing command gates
- domain_event append happens in same DB transaction as state change

Recommended DB primitives:
- RPC for claim/apply markers
- server_command_log (idempotency record)
- server_outbox_sync_state (per-device cursor)
- domain_event / interface_event (integration boundary)

------------------------------------------------------------
6. IDEMPOTENCY & RETRY SAFETY
------------------------------------------------------------

6.1 Request idempotency
- require command_id for every write command
- if command_id already applied -> return ALREADY_APPLIED (or stable 409 policy)

6.2 Per-device ordering (offline sync)
- enforce (tenant_id, device_id, sequence_no) strict ordering
- missing sequence -> WAIT_MISSING_SEQUENCE

6.3 Retries
- network retries are expected
- handler must be idempotent
- Cron jobs must be safe if executed multiple times

------------------------------------------------------------
7. OBSERVABILITY (MANDATORY)
------------------------------------------------------------

7.1 Correlation
- request_id: per HTTP request
- run_id: per worker loop / cron execution
- command_id: per business operation (global)

7.2 Structured logs (JSON)
Include:
- ts, level, stage
- request_id/run_id
- actor_type/actor_id (safe)
- command_id, device_id, sequence_no
- result status, reason_code
- latency_ms

7.3 Error hygiene
- do not log secrets
- log safe summaries of payload (hash or key fields)

------------------------------------------------------------
8. FAILURE TAXONOMY & HANDLING
------------------------------------------------------------

Classification:
- REJECTED: validation/permission/scope violation (client fix needed)
- FAILED: transient (timeout, temporary db contention) -> retry allowed
- DEAD: permanent (unknown command_type, corrupted input, compromised identity) -> no retry

Return/record:
- stable status codes + reason_code
- server_command_log/domain_event mark consistent with taxonomy

------------------------------------------------------------
9. DEPLOYMENT & VERSIONING
------------------------------------------------------------

9.1 Function naming
- stable names for stable APIs (sync, command, ingest)
- new behavior: additive versioning if breaking change

9.2 Contract versioning
- command_type and event_type are versioned (event_version if used)
- schema changes: additive first, avoid breaking existing clients

9.3 Rollback rules
- keep previous function deployable
- avoid DB migrations that cannot roll back unless approved

------------------------------------------------------------
10. OPERATIONAL RUNBOOK HOOKS
------------------------------------------------------------

Edge endpoints should support ops:
- health check (no secrets)
- metrics snapshot (counts of failed/dead)
- manual re-run endpoints (internal only)
- dead-letter inspection (internal only)

------------------------------------------------------------
11. NON-GOALS
------------------------------------------------------------

- This doc does not define Civilization OS runtime.
- This doc does not redefine business schema ownership across projects.
- This doc does not replace DB DDL review policy.

------------------------------------------------------------
END
------------------------------------------------------------
