# ERP API CONTRACT (CANONICAL)

Scope
- ERP server endpoints used by mobile sync and admin tools.
- Transport can be Edge Functions, RPC, or REST, but contract is stable.

Principle
- Command ingestion is idempotent.
- Query endpoints are read-only.
- External systems integrate only through INTERFACE_EVENT.

1) Command Ingest (write)
Endpoint concept
- POST /command/ingest

Request (minimum)
- idempotency_key
- command_type
- command_version
- aggregate_type
- aggregate_id (optional on create)
- payload_json
- client_generated_at
- device_id (optional)

Response
- server_command_id
- applied_at
- resulting_event_ids
- status (APPLIED / DUPLICATE / REJECTED)
- error_code (when rejected)

2) Query (read)
Endpoint concept
- GET /query/{view}

Rules
- Queries never mutate state.
- Views are versioned (query_version).

3) Event Fetch (optional)
Endpoint concept
- GET /event/since/{cursor}

Purpose
- Device catches up on server-side events for projections.

Error standard
- Use ERP_ERROR_CODE_STANDARD_CANONICAL.md
