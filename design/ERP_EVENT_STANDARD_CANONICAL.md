# ERP EVENT STANDARD (CANONICAL)

All system integrations use events.

Event structure

event_id
event_type
event_version
schema_hash
signature
occurred_at
payload

Event categories

DOMAIN_EVENT
INTERFACE_EVENT

Event flow

ERP
 │
 ▼
DOMAIN_EVENT
 │
 ▼
Event Bridge
 │
 ▼
INTERFACE_EVENT
 │
 ▼
External System
