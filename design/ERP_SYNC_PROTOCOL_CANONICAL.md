# ============================================================
# ERP SYNC PROTOCOL CANONICAL
# Offline First (SQLite Outbox) → ERP (PostgreSQL)
# ============================================================

version: 1.0
status: canonical
truth: ERP PostgreSQL is the system of record

------------------------------------------------------------
0. GOAL
------------------------------------------------------------

Guarantee that offline operations are never lost and never applied twice.

Guarantees:
- Idempotency (no double-apply)
- Per-device ordering (no out-of-order apply)
- Safe retry (network flakiness OK)
- Recoverability (resume after crash)

------------------------------------------------------------
1. TERMINOLOGY
------------------------------------------------------------

Client Outbox (SQLite):
- outbox_command: queue of commands created offline

Server Inbox / Command Log (PostgreSQL):
- server_command_log (or server_outbox_command): received commands + status

Server Sync State:
- server_outbox_sync_state: last applied sequence per (tenant_id, device_id)

Domain Apply:
- command_handler applies to domain tables inside a DB transaction
- domain_event appended in same transaction

------------------------------------------------------------
2. REQUIRED KEYS (MUST)
------------------------------------------------------------

2.1 Idempotency Key
- command_id (UUID) globally unique

2.2 Ordering Key (per device)
- (tenant_id, device_id, sequence_no) strictly increasing by 1

Client MUST generate:
- stable device_id
- sequence_no monotonic per device
- command_id unique per command

------------------------------------------------------------
3. CLIENT OUTBOX STATE MACHINE (SQLite)
------------------------------------------------------------

Statuses:
- PENDING   : created locally, not sent
- SENDING   : in-flight request
- SENT      : server accepted (received/queued/applied)
- FAILED    : transient failure (retry later)
- DEAD      : permanent failure (manual review)

Rules:
- Only PENDING/FAILED can be retried
- Keep payload immutable after creation (append-only)

------------------------------------------------------------
4. SERVER SIDE STATE MACHINE
------------------------------------------------------------

server_command_log.status:
- RECEIVED  : stored, awaiting apply
- APPLIED   : domain applied successfully (terminal)
- REJECTED  : validation/permission failed (terminal)
- FAILED    : retryable server error (transient)
- DEAD      : permanent failure (terminal)

sync_state:
- server_outbox_sync_state.last_sequence_no = last successfully APPLIED sequence for that device

------------------------------------------------------------
5. SYNC API CONTRACT (RECOMMENDED)
------------------------------------------------------------

Endpoint: POST /sync/commands

Payload (batch allowed):
[
  {
    command_id,
    tenant_id,
    actor_type,
    actor_id,
    device_id,
    sequence_no,
    domain,
    command_type,
    payload,
    requested_at
  },
  ...
]

Response:
- per command:
  - status: ACCEPTED/APPLIED/ALREADY_APPLIED/WAIT_MISSING_SEQUENCE/REJECTED/FAILED/DEAD
  - server_time
  - expected_next_sequence (optional)
  - error_code (optional)

------------------------------------------------------------
6. SERVER APPLY ALGORITHM (CANONICAL)
------------------------------------------------------------

For each command C in increasing (sequence_no):

Step 1: Authentication/Authorization/Validation (Guard Layer)
- If fail -> REJECTED (no state change)

Step 2: Idempotency check (by command_id)
- If exists and APPLIED -> return ALREADY_APPLIED
- If exists and terminal (REJECTED/DEAD) -> return same terminal result
- Else continue

Step 3: Sequence gate
- Read last_sequence_no from server_outbox_sync_state for (tenant_id, device_id)
- expected = last_sequence_no + 1

Cases:
A) C.sequence_no == expected
  -> apply transaction:
     - insert server_command_log row (or mark RECEIVED)
     - apply domain state
     - append domain_event
     - mark server_command_log APPLIED
     - update server_outbox_sync_state.last_sequence_no = C.sequence_no
  -> return APPLIED

B) C.sequence_no <= last_sequence_no
  -> duplicate/outdated:
     - if command_id already APPLIED -> ALREADY_APPLIED
     - else store as RECEIVED but do not apply (optional)
  -> return ALREADY_APPLIED or DUPLICATE_IGNORED

C) C.sequence_no > expected
  -> missing command(s) detected:
     - store command as RECEIVED (optional)
     - do not apply
  -> return WAIT_MISSING_SEQUENCE with expected

Step 4: Retry policy
- FAILED: server error (timeouts, transient DB error)
- DEAD: invalid signature (if used), malformed irrecoverable payload, unknown command_type

------------------------------------------------------------
7. RECOVERY / RESUME
------------------------------------------------------------

Client recovery:
- On reconnect, fetch expected_next_sequence from server (optional)
- Resend from earliest non-SENT command (PENDING/FAILED)
- Always send in sequence order

Server recovery:
- server_outbox_sync_state is the authoritative cursor
- A command may be RECEIVED but not APPLIED:
  - apply worker can re-scan RECEIVED where sequence == expected

------------------------------------------------------------
8. CONFLICT RULES
------------------------------------------------------------

No cross-device ordering guarantee. Ordering is only per device.

If multiple devices can act on same business entity:
- enforce domain-level concurrency rules (e.g., version check)
- or gate via workflow approvals

------------------------------------------------------------
9. OBSERVABILITY (MUST)
------------------------------------------------------------

Log per command:
- command_id, device_id, sequence_no
- actor_type, actor_id
- result status and reason_code
- latency_ms
- affected entity ids (optional)

Dashboards:
- FAILED/DEAD counts
- per-device lag (current sequence - last_sequence_no)
- retry rates

------------------------------------------------------------
10. SECURITY NOTES (MUST)
------------------------------------------------------------

- Do not accept direct table writes from clients.
- All writes must go through Guard Layer.
- Apply is transactional; domain_event appended in same transaction.
- Approvals required for high-risk commands.

------------------------------------------------------------
END
------------------------------------------------------------
