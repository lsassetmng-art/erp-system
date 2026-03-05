# ============================================================
# ERP EVENT REGISTRY DESIGN
# Civilization Event Platform
# ============================================================

purpose:
Central registry for all ERP domain events.
Dispatcher uses this registry to route events.

------------------------------------------------------------
TABLE: civilization.event_registry
------------------------------------------------------------

column | type | description
------ | ---- | -----------
event_type | text | event name
event_version | int | version number
domain | text | sales / accounting / inventory etc
target_world | text | erp / persona / life
apply_endpoint | text | edge function endpoint
retry_policy | text | retry / dead
is_enabled | boolean | event active flag
created_at | timestamptz | creation time

------------------------------------------------------------
PRIMARY KEY
------------------------------------------------------------

(event_type, event_version)

------------------------------------------------------------
EXAMPLE EVENTS
------------------------------------------------------------

event_type | domain | description
---------- | ------ | -----------
order_created | sales | order created
invoice_issued | accounting | invoice issued
payment_received | accounting | payment completed
inventory_reserved | inventory | stock reserved
customer_registered | crm | new customer
employee_hired | hr | employee created

------------------------------------------------------------
DISPATCH FLOW
------------------------------------------------------------

1 event created
2 event stored in outbox
3 dispatcher reads event_registry
4 dispatcher routes to target world
5 apply endpoint executes

------------------------------------------------------------
TARGET WORLDS
------------------------------------------------------------

erp
persona
life
streaming
analytics

------------------------------------------------------------
RETRY POLICY
------------------------------------------------------------

retry
dead
manual_review

------------------------------------------------------------
SECURITY
------------------------------------------------------------

events must contain

schema_hash
signature
key_id

verified before apply

------------------------------------------------------------
END
------------------------------------------------------------
