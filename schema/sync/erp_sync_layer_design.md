
============================================================

ERP SYNC LAYER DESIGN

Android SQLite → ERP DB

MoneySelfManager Synchronization Architecture

============================================================

Goal

Offline safe ERP operation.

Android commands are stored locally and synchronized later.

---

LOCAL SQLITE TABLE

outbox_command

command_id (uuid)
sequence_no (bigint)
domain (text)
command_type (text)
payload (json)
status (text)
retry_count (int)
created_at (timestamp)

status

PENDING
SENDING
SENT
FAILED

---

ERP SERVER TABLE

server_outbox_command

command_id (uuid)
tenant_id (uuid)
domain (text)
command_type (text)
payload (jsonb)
status (text)
retry_count (int)
created_at (timestamp)

status

RECEIVED
APPLIED
FAILED

---

SYNC STATE TABLE

outbox_sync_state

device_id (uuid)
last_synced_sequence (bigint)
last_sync_at (timestamp)
sync_status (text)

sync_status

IDLE
RUNNING
FAILED

---

SYNC FLOW

Android SQLite

outbox_command
↓
sync_worker
↓
ERP API
↓
server_outbox_command
↓
domain_apply

---

RETRY RULE

max_retry = 5

retry_backoff

1 -> immediate
2 -> 30 sec
3 -> 120 sec
4 -> 10 min
5 -> 30 min

---

DUPLICATE PREVENTION

command_id must be globally unique.

ERP must reject duplicate command_id.

---

ORDER GUARANTEE

sequence_no ensures strict order execution.

Commands must be processed in sequence order.

---

FAILURE RECOVERY

If sync fails

status = FAILED
retry_count += 1

Worker will retry based on retry policy.

---

FINAL FLOW

Android SQLite
↓
outbox_command
↓
sync_worker
↓
ERP server_outbox_command
↓
domain_apply
↓
domain_event
↓
event_bridge
↓
interface_event

---

END

