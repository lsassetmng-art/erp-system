# ERP INTEGRATION MODEL (CANONICAL)

ERP is an independent system.

External communication occurs through INTERFACE_EVENT only.

Architecture:

ERP
 ↓
Event Bridge
 ↓
Civilization / Persona systems

Event types:

DOMAIN_EVENT
INTERFACE_EVENT

INTERFACE_EVENT required fields:

event_id
event_type
event_version
occurred_at
payload
schema_hash
signature

Rules:

- Direct mutation across systems prohibited
- All integrations must be event-driven
