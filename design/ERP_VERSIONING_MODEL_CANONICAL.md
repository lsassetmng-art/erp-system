# ERP VERSIONING MODEL (CANONICAL)

Purpose
- Define how ERP evolves safely without breaking clients or integrations.

Versioned artifacts
- command_version
- event_version
- schema_hash (event payload schema)
- api_version
- query_view_version
- report_version

Rules
1) Additive changes first (backward compatible)
2) Never delete/rename fields without version bump
3) Server supports multiple versions during migration window
4) schema_hash identifies the canonical payload schema
5) Signatures cover the payload to prevent tampering

Example (ASCII)

event_type: sales.order_confirmed
event_version: 2
schema_hash: v2
signature: ed25519(payload)
