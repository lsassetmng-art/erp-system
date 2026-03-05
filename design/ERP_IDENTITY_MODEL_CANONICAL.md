# ERP IDENTITY MODEL (CANONICAL)

Purpose
- Define ID rules for all ERP objects.

IDs
- command_id (uuid)
- event_id (uuid)
- aggregate_id (uuid or business key mapped to uuid)
- approval_request_id (uuid)
- saga_id (uuid)
- tenant/company_id (uuid if multi-company)

Rules
- Prefer UUID for globally unique identifiers.
- Business numbers (invoice_no, order_no) are separate from IDs.
- event_id is immutable and unique.
- idempotency_key is unique per command request.

Mapping (ASCII)
business_number -> (lookup) -> aggregate_id
aggregate_id -> events (event_id list)
