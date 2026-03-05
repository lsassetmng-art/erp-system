# ============================================================
# ERP COMMAND HANDLER DESIGN (CURRENT BASELINE)
# Status: CURRENT
# Purpose: Offline-safe command processing (SQLite → ERP DB)
# ============================================================

## 0. Summary

ERP is a real-world execution system.
Android performs offline work and stores commands in SQLite outbox.
ERP server receives commands into `server_outbox_command`,
then applies them to domain tables and emits `domain_event`.

Key goals:
- No offline work loss
- Exactly-once effect (idempotent)
- Strict per-device ordering (sequence)
- Safe retries
- Auditable

------------------------------------------------------------
## 1. Components

### 1.1 Android (client)
- SQLite `outbox_command` stores user operations (commands)
- `sync_worker` sends commands to ERP API

### 1.2 ERP server (DB + API)
- `server_outbox_command` (server-side command inbox/outbox)
- `domain_apply` (command execution)
- `domain_event` (domain events emitted after apply)

### 1.3 Integration (optional future)
- `event_bridge` converts `domain_event` → `interface_event`
  for Civilization / AI employee results linkage.

------------------------------------------------------------
## 2. Tables (ERP server-side)

### 2.1 server_outbox_command (required)
Fields (minimum):
- command_id (uuid)            : global unique idempotency key
- tenant_id (uuid)
- device_id (uuid)             : origin device
- sequence_no (bigint)         : per-device strict order
- domain (text)                : sales / inventory / accounting / etc
- command_type (text)          : e.g., sales.order.create
- payload (jsonb)
- status (text)                : RECEIVED | APPLIED | FAILED | DEAD
- retry_count (int)
- last_error (text)
- received_at (timestamptz)
- applied_at (timestamptz)

Constraints:
- UNIQUE(command_id)
- UNIQUE(tenant_id, device_id, sequence_no)

Indexes:
- (tenant_id, status, received_at)
- (tenant_id, device_id, sequence_no)

### 2.2 outbox_sync_state (recommended)
- tenant_id (uuid)
- device_id (uuid)
- last_accepted_sequence (bigint)
- last_applied_sequence (bigint)
- last_sync_at (timestamptz)

Purpose:
- resync safety
- progress tracking

### 2.3 domain_event (required)
- event_id (uuid)
- tenant_id (uuid)
- domain (text)
- event_type (text)
- event_version (int)
- payload (jsonb)
- occurred_at (timestamptz)
- source_command_id (uuid)  : link to command_id (traceability)

Constraints:
- UNIQUE(source_command_id, event_type, event_version) (recommended)

------------------------------------------------------------
## 3. API Contract (ERP endpoint)

### 3.1 POST /commands (batch allowed)
Input array items:
- command_id
- tenant_id
- device_id
- sequence_no
- domain
- command_type
- payload
- created_at (client)

Server actions:
1) Validate (tenant/device/domain/command_type)
2) Insert into `server_outbox_command` if not exists
   - on conflict(command_id) do nothing (idempotent)
3) Return per-item status: ACCEPTED | DUPLICATE | REJECTED

Important:
- ACCEPTED only means stored, not applied.

### 3.2 Error handling
- validation errors: REJECTED (no retry by client)
- transient errors: client retries; duplicates are safe.

------------------------------------------------------------
## 4. Command Processing (server worker)

### 4.1 Polling loop
Select commands:
- status = RECEIVED or FAILED with retry_count < max_retry
Order:
- by (tenant_id, device_id, sequence_no) to preserve per-device order

### 4.2 Strict ordering rule (per device)
A command can be applied only if:
- sequence_no == outbox_sync_state.last_applied_sequence + 1
If missing, wait (prevents out-of-order apply).

### 4.3 Apply procedure
For each command:
1) Begin TX
2) Validate again (domain rules / referential constraints)
3) Execute domain apply (domain tables update/insert)
4) Insert `domain_event` with source_command_id=command_id
5) Update `server_outbox_command` status=APPLIED
6) Update `outbox_sync_state.last_applied_sequence`
7) Commit

### 4.4 Retry policy
Statuses:
- FAILED: transient / domain temporary issue (retry)
- DEAD: permanent failure (invalid payload, forbidden operation)

Backoff:
- attempt 1: immediate
- 2: 30s
- 3: 120s
- 4: 10m
- 5: 30m
(max_retry=5)

------------------------------------------------------------
## 5. Idempotency & Exactly-once effect

Rules:
- command_id unique ensures the command is stored once
- domain_apply must be idempotent under same command_id
- domain_event uses source_command_id to avoid duplicate event emission

If the worker crashes after domain tables updated but before status update:
- Use transactional apply to ensure atomicity.

------------------------------------------------------------
## 6. Observability / Audit

Recommended:
- audit_log records:
  - command received
  - command applied
  - command failed (with error)
- link logs by:
  tenant_id, device_id, command_id, trace_id (optional)

------------------------------------------------------------
## 7. Security

- Authenticate device/user
- Tenant isolation
- Validate command_type allowlist per role
- Never execute unknown domain/command_type
- Reject payload that violates schema

------------------------------------------------------------
## 8. Future: event_bridge (ERP results → Civilization)

`domain_event` is internal.
`event_bridge` selects a subset and converts to `interface_event`.

Use cases:
- AI employee performance score update
- aggregated results (not raw ERP truth)

------------------------------------------------------------
END
------------------------------------------------------------
