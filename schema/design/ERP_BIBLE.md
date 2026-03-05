
# ============================================================
# ERP DATABASE STRUCTURE VISUALIZATION
# ============================================================

# ERP DATABASE STRUCTURE VISUALIZATION

## DOMAIN MAP

sales  
purchase  
inventory  
accounting  
finance  
hr  
manufacturing  
crm  
approval  
planning  
strategy  
project  
asset  
quality  
legal  


## DOMAIN INTERACTION

sales → inventory → accounting  
purchase → inventory → accounting  
inventory → accounting  
hr → accounting  
approval → all domains  


## CORE ER STRUCTURE

\`\`\`mermaid
erDiagram

CUSTOMER ||--o{ ORDER : places
ORDER ||--o{ ORDER_LINE : contains
ORDER ||--o{ SHIPMENT : ships
ORDER ||--o{ INVOICE : generates

VENDOR ||--o{ PURCHASE_ORDER : receives
PURCHASE_ORDER ||--o{ PURCHASE_ORDER_LINE : contains
PURCHASE_ORDER ||--o{ GOODS_RECEIPT : results

ITEM ||--o{ STOCK : tracked
STOCK ||--o{ STOCK_MOVEMENT : changes

JOURNAL ||--o{ JOURNAL_LINE : contains

EMPLOYEE ||--o{ PAYROLL : receives

PROJECT ||--o{ TASK : contains
PROJECT ||--o{ MILESTONE : tracks

ASSET ||--o{ MAINTENANCE_RECORD : serviced
\`\`\`

## STRUCTURE PRINCIPLES

Domain = Schema  
Entity = Table  
Relationship = Foreign Key  

Cross-domain dependencies minimized.

============================================================
ERP DATA FLOW
============================================================
# ERP DATA FLOW (CANONICAL)

Principle:
- Domain = Schema
- Event Driven
- Offline First

Architecture Flow:

Android UI
   │
   ▼
Command
   │
   ▼
Domain Service
   │
   ▼
Aggregate
   │
   ▼
Repository
   │
   ▼
SQLite (offline)
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase Edge
   │
   ▼
Postgres
   │
   ▼
Domain Tables
   │
   ▼
DOMAIN_EVENT

External communication:

ERP
  │
  ▼
INTERFACE_EVENT

============================================================
ERP STATE MACHINE
============================================================
# ERP STATE MACHINE (CANONICAL)

Order lifecycle

draft
  │
  ▼
confirmed
  │
  ▼
shipped
  │
  ▼
invoiced
  │
  ▼
closed

Cancel paths

draft ──► cancelled
confirmed ──► cancelled


Purchase lifecycle

requested
  │
  ▼
approved
  │
  ▼
ordered
  │
  ▼
received
  │
  ▼
closed


Journal lifecycle

candidate
  │
  ▼
draft
  │
  ▼
posted

============================================================
ERP APPROVAL MODEL
============================================================
# ERP APPROVAL MODEL (CANONICAL)

Approval is a dedicated domain.

Approval does NOT mutate other domains.
It authorizes commands.

Flow:

Domain Action Requested
        │
        ▼
Approval Request Created
        │
        ▼
Policy Evaluation
        │
        ▼
Approver Decision

approved ──► domain command allowed

rejected ──► domain command denied


Example policies

High value transaction
   sales_manager
   accounting_manager

Journal reversal
   accounting_manager

Vendor creation
   procurement_lead
   legal

============================================================
ERP OFFLINE SYNC PROTOCOL
============================================================
# ERP OFFLINE SYNC PROTOCOL (CANONICAL)

Offline execution model:

Android UI
   │
   ▼
Local Command
   │
   ▼
SQLite Transaction
   │
   ▼
Outbox Table
   │
   ▼
Sync Worker
   │
   ▼
Supabase API
   │
   ▼
Postgres Apply
   │
   ▼
DOMAIN_EVENT

Retry policy

attempt 0  immediate
attempt 1  30s
attempt 2  2m
attempt 3  10m
attempt 4  30m
attempt 5+ 1h


Idempotency

Each command contains:

idempotency_key
command_type
aggregate_id

============================================================
ERP TABLE DEPENDENCY MAP
============================================================
# ERP TABLE DEPENDENCY MAP (CANONICAL)

Purpose

Visualize database relationships between tables.

Principles

Domain = Schema
Entity = Table
Relationship = Foreign Key


Example structure

CUSTOMER
   │
   ▼
ORDER
   │
   ▼
ORDER_LINE


VENDOR
   │
   ▼
PURCHASE_ORDER
   │
   ▼
GOODS_RECEIPT


ITEM
   │
   ▼
STOCK
   │
   ▼
STOCK_MOVEMENT


ACCOUNTING

JOURNAL
   │
   ▼
JOURNAL_LINE


HR

EMPLOYEE
   │
   ▼
PAYROLL


PROJECT

PROJECT
   │
   ▼
TASK

============================================================
ERP COMPLETE ARCHITECTURE MAP
============================================================
# ERP COMPLETE ARCHITECTURE MAP (CANONICAL)

ERP is an independent enterprise system.

Civilization system may dispatch AI Employees to ERP,
but ERP operates under its own domain rules.

------------------------------------------------------------
1. SYSTEM POSITION
------------------------------------------------------------

            Civilization System
                   │
                   │  INTERFACE_EVENT
                   ▼
              ERP SYSTEM


------------------------------------------------------------
2. ERP LAYER ARCHITECTURE
------------------------------------------------------------

Android UI
   │
   ▼
Command Layer
   │
   ▼
Domain Service
   │
   ▼
Aggregate
   │
   ▼
Repository
   │
   ▼
SQLite Database (offline runtime)
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase Edge API
   │
   ▼
Postgres Database
   │
   ▼
Domain Tables
   │
   ▼
DOMAIN_EVENT


------------------------------------------------------------
3. ERP DOMAIN STRUCTURE
------------------------------------------------------------

sales
purchase
inventory
accounting
finance
hr
manufacturing
crm
approval
planning
strategy
project
asset
quality
legal


------------------------------------------------------------
4. DOMAIN EVENT FLOW
------------------------------------------------------------

sales
   │
   ▼
inventory
   │
   ▼
accounting


purchase
   │
   ▼
inventory
   │
   ▼
accounting


hr
   │
   ▼
accounting


approval
   │
   ▼
all domains


------------------------------------------------------------
5. ERP DATA STRUCTURE
------------------------------------------------------------

Schema = Domain

Example

sales.orders
sales.order_lines

inventory.stock
inventory.stock_movement

accounting.journal
accounting.journal_line

hr.employee
hr.payroll


------------------------------------------------------------
6. ERP OFFLINE EXECUTION
------------------------------------------------------------

Android UI
   │
   ▼
Local Command
   │
   ▼
SQLite Transaction
   │
   ▼
Outbox
   │
   ▼
Sync Worker
   │
   ▼
Supabase
   │
   ▼
Postgres Apply


------------------------------------------------------------
7. ERP INTEGRATION RULE
------------------------------------------------------------

ERP communicates externally ONLY via events.

ERP
  │
  ▼
INTERFACE_EVENT
  │
  ▼
External Systems


------------------------------------------------------------
END OF ERP COMPLETE ARCHITECTURE MAP
------------------------------------------------------------

============================================================
ERP EVENT STANDARD
============================================================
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

============================================================
ERP GUARD LAYER
============================================================
# ERP GUARD LAYER (CANONICAL)

Guard Layer prevents invalid state mutation.

Flow

Command
  │
  ▼
Guard Layer
  │
  ▼
Domain Service

Example rules

inventory stock cannot be negative

journal cannot be modified after posting

high value transactions require approval

financial records cannot be deleted

============================================================
ERP AUDIT MODEL
============================================================
# ERP AUDIT MODEL (CANONICAL)

All operations must be auditable.

Audit logs

command_log
event_log
approval_log
security_log

Audit structure

audit_id
actor_id
action_type
target_object
timestamp
payload

Audit requirements

logs are append only

logs cannot be deleted

============================================================
ERP SECURITY MODEL
============================================================
# ERP SECURITY MODEL (CANONICAL)

Security is based on RBAC.

Roles

sales_staff
inventory_manager
accountant
hr_manager
admin

Permission flow

User
 │
 ▼
Role
 │
 ▼
Permission
 │
 ▼
Command execution

Security principles

least privilege

role separation

audit trail required

============================================================
ERP OPERATION RUNBOOK
============================================================
# ERP OPERATION RUNBOOK (CANONICAL)

System monitoring

event queue health

retry queue size

sync latency

database health

Failure handling

retry failed commands

move permanent failures to dead queue

notify administrators

Operational flow

System Event
  │
  ▼
Monitoring
  │
  ▼
Alert
  │
  ▼
Investigation
  │
  ▼
Resolution

============================================================
ERP FAILURE MODEL
============================================================
# ERP FAILURE MODEL (CANONICAL)

Failure handling model

Command
   │
   ▼
Apply
   │
   ├─ success
   │
   ▼
complete

   └─ failure
        │
        ▼
      retry
        │
        ├─ success
        │
        ▼
      complete

        └─ failure
             │
             ▼
         dead queue

Failure strategy

retry transient errors
store permanent failures
manual recovery possible

============================================================
ERP ERROR CODE STANDARD
============================================================
# ERP ERROR CODE STANDARD (CANONICAL)

Error codes unify system responses.

Format

ERP-[DOMAIN]-[NUMBER]

Examples

ERP-INV-001  negative stock
ERP-ACC-001  journal locked
ERP-APP-001  approval required
ERP-SYS-001  internal error

Purpose

consistent error handling
better monitoring
simpler debugging

============================================================
ERP CONFIGURATION MODEL
============================================================
# ERP CONFIGURATION MODEL (CANONICAL)

System configuration parameters.

Examples

currency
tax_rule
fiscal_year
approval_threshold

Configuration flow

Admin UI
   │
   ▼
Configuration Service
   │
   ▼
Configuration Table
   │
   ▼
Runtime usage

Configuration must be versioned.

============================================================
ERP PERFORMANCE MODEL
============================================================
# ERP PERFORMANCE MODEL (CANONICAL)

Performance considerations

Database indexing
query optimization
event processing speed
sync latency

Performance structure

Command
   │
   ▼
Domain Logic
   │
   ▼
Database Access
   │
   ▼
Indexed Query

Monitoring

event queue size
sync latency
database load

============================================================
ERP RECOVERY MODEL
============================================================
# ERP RECOVERY MODEL (CANONICAL)

Disaster recovery strategy.

Backup flow

Postgres
   │
   ▼
Daily Backup
   │
   ▼
Secure Storage

Recovery flow

Backup
   │
   ▼
Restore Database
   │
   ▼
Rebuild Event State
   │
   ▼
System Restart

Goals

minimal downtime
data consistency
fast restoration

============================================================
ERP MASTER INDEX
============================================================
# ERP MASTER INDEX (CANONICAL)

Purpose
- Single navigation entry for all ERP canonical documents.
- Prevent confusion and misplacement.

Index (Top)

1. Architecture
   - ERP_PRINCIPLES_CANONICAL.md
   - ERP_MASTER_STRUCTURE_CANONICAL.md
   - ERP_FULL_SPECIFICATION_CANONICAL.md
   - ERP_COMPLETE_ARCHITECTURE_MAP.md

2. Domain
   - ERP_DOMAIN_MODEL_CANONICAL.md
   - ERP_DOMAIN_INTERACTION_MAP.md
   - ERP_DOMAIN_FLOW_CANONICAL.md
   - ERP_AGGREGATE_MODEL_CANONICAL.md

3. Application (Command/Event)
   - ERP_COMMAND_REGISTRY_CANONICAL.md
   - ERP_EVENT_CATALOG_CANONICAL.md
   - ERP_COMMAND_MODEL_CANONICAL.md (optional future)
   - ERP_EVENT_STANDARD_CANONICAL.md

4. Runtime (Offline/Sync)
   - ERP_DATA_FLOW_CANONICAL.md
   - ERP_STATE_MACHINE_CANONICAL.md
   - ERP_APPROVAL_MODEL_CANONICAL.md
   - ERP_OFFLINE_SYNC_PROTOCOL_CANONICAL.md

5. Database
   - ERP_TABLE_MODEL_CANONICAL.md
   - ERP_TABLE_DOMAIN_MAPPING_CANONICAL.md
   - ERP_TABLE_DEPENDENCY_MAP.md
   - ERP_DB_STRUCTURE_VISUALIZATION.md (optional)

6. Governance / Security / Audit
   - ERP_GUARD_LAYER_CANONICAL.md
   - ERP_AUDIT_MODEL_CANONICAL.md
   - ERP_SECURITY_MODEL_CANONICAL.md
   - ERP_OPERATION_RUNBOOK_CANONICAL.md

7. Platform / Reliability
   - ERP_FAILURE_MODEL_CANONICAL.md
   - ERP_ERROR_CODE_STANDARD_CANONICAL.md
   - ERP_CONFIGURATION_MODEL_CANONICAL.md
   - ERP_PERFORMANCE_MODEL_CANONICAL.md
   - ERP_RECOVERY_MODEL_CANONICAL.md

8. Deployment / API / Query / Reporting (remaining layer)
   - ERP_DIRECTORY_STRUCTURE_CANONICAL.md
   - ERP_API_CONTRACT_CANONICAL.md
   - ERP_QUERY_MODEL_CANONICAL.md
   - ERP_REPORTING_MODEL_CANONICAL.md
   - ERP_DATA_RETENTION_POLICY_CANONICAL.md
   - ERP_DEPLOYMENT_MODEL_CANONICAL.md

Rule
- Canonical docs live in erp-system/design (design) or erp-system/schema/** (db).
- ERP_BIBLE.md is an aggregated read-only view.

============================================================
ERP DIRECTORY STRUCTURE
============================================================
# ERP DIRECTORY STRUCTURE (CANONICAL)

Goal
- Prevent confusion about where docs, schemas, runtime, and code live.

Recommended repository layout (ASCII)

erp-system
 ├ design
 │   - Canonical design documents (architecture/domain/runtime/governance)
 │
 ├ schema
 │   ├ design
 │   │   - DB-related canonical docs (table model/mapping/bible)
 │   ├ dependency
 │   │   - FK dependency artifacts (csv/dot/svg + index doc)
 │   ├ ddl
 │   │   - generated schema dumps / migrations
 │   └ diagram
 │       - visualization artifacts (md/html/svg)
 │
 ├ android
 │   - Mobile app (offline runtime, UI, sqlite, sync worker)
 │
 ├ edge
 │   - Supabase Edge Functions (ingest/apply/dispatch)
 │
 ├ contracts
 │   - API/Event contracts, schema_hash versions, compatibility notes
 │
 └ runbook
     - operational procedures, incident notes, SOPs

Placement rules
- Anything "DB structure" => schema/**
- Anything "system architecture / domain / runtime" => design/
- Anything "how to run/operate" => runbook/ (or design doc pointing there)

============================================================
ERP API CONTRACT
============================================================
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

============================================================
ERP QUERY MODEL
============================================================
# ERP QUERY MODEL (CANONICAL)

Purpose
- Define the read side (CQRS) that powers dashboards and lists.
- Separate from write side (commands/aggregates).

Principles
- Read models are denormalized for UI speed.
- Read models can be rebuilt from events.
- Read models are versioned.

Core query views (examples)
- sales.dashboard_v1
- sales.order_list_v1
- inventory.stock_summary_v1
- accounting.journal_list_v1
- accounting.financial_statements_v1
- approval.inbox_v1
- hr.employee_list_v1
- project.status_v1

Data sources (ASCII)
DOMAIN_EVENT
   |
   v
Projection Builder
   |
   v
Query Views (read tables / materialized views)
   |
   v
UI / Reports

Offline note
- Mobile may keep local projections for speed, but server is canonical after sync.

============================================================
ERP REPORTING MODEL
============================================================
# ERP REPORTING MODEL (CANONICAL)

Purpose
- Define official enterprise reports and how they are produced.

Principles
- Financial truth source is accounting domain (posted journals).
- Reports are reproducible and auditable.
- Report definitions are versioned.

Core financial reports
- Profit & Loss (P/L)
- Balance Sheet (B/S)
- Cash Flow (C/F)
- Trial Balance
- Aging (AR/AP)

Operational reports
- sales.pipeline
- inventory.valuation
- purchase.spend
- manufacturing.yield
- project.budget_vs_actual

Production flow (ASCII)
Posted Journals / Domain Tables
   |
   v
Reporting Queries (versioned)
   |
   v
Report Output (PDF/CSV/UI)

Audit
- Every report run can be logged with:
  - report_type, report_version, parameters, generated_at, generated_by

============================================================
ERP DATA RETENTION POLICY
============================================================
# ERP DATA RETENTION POLICY (CANONICAL)

Purpose
- Define how long to keep each data class.
- Maintain audit/compliance requirements.

Principles
- Financial records: non-destructive (append-only), long retention.
- Audit logs: tamper-evident, retention aligned with compliance.
- PII: minimize, protect, and retain only as required.

Recommended retention (baseline)
- Accounting posted journals: permanent (or >= 10 years)
- Invoices / tax evidence: >= 10 years (jurisdiction dependent)
- Approval logs: >= 7 years
- Command/event logs: >= 3-7 years (depending on storage strategy)
- Security logs: >= 1-3 years
- Operational metrics: >= 6-12 months (rollups kept longer)
- Temporary sync artifacts: <= 30-90 days

Deletion rule
- Prefer logical archive / anonymization over deletion.
- If deletion is required:
  - record deletion event + reason + actor + timestamp

============================================================
ERP DEPLOYMENT MODEL
============================================================
# ERP DEPLOYMENT MODEL (CANONICAL)

Scope
- How ERP components are deployed and interact.

Components (ASCII)
Android App
  - UI, SQLite, Outbox, Sync Worker
        |
        v
Supabase Edge / RPC
  - ingest/apply/query
        |
        v
Postgres (Supabase)
  - domain schemas/tables
  - event/outbox tables
        |
        v
Monitoring / Runbook
  - alerts, dashboards, incident SOP

Environments
- dev
- staging
- production

Deployment rules
- DB migrations are additive (no destructive changes by default)
- Event versioning is strict
- Backward compatible API contracts where possible

============================================================
ERP SYSTEM CONTEXT
============================================================
# ERP SYSTEM CONTEXT (CANONICAL)

Purpose
- Define ERP position in the whole ecosystem without confusion.
- ERP is NOT under Civilization. They are parallel systems.

Context (ASCII)

Civilization (virtual)
  |
  |  (dispatch AI Employees, and/or send interface events)
  v
Event Bridge
  |
  v
ERP (real-world enterprise)
  |
  v
INTERFACE_EVENT (outbound only)

Key rules
- ERP is independent.
- External interactions are event-driven only.
- Anything coming from outside becomes an ERP Command in a domain.

============================================================
ERP DEPENDENCY MATRIX
============================================================
# ERP DEPENDENCY MATRIX (CANONICAL)

Purpose
- List allowed domain-to-domain dependencies.
- Prevent accidental cross-domain coupling.

Rule
- Cross-domain mutation is prohibited.
- Dependencies are coordination only (DOMAIN_EVENT -> command in target domain).

Allowed dependencies (ASCII)

sales      -> inventory -> accounting
purchase   -> inventory -> accounting
inventory  -> accounting
hr         -> accounting
approval   -> all domains (authorization only)

Prohibited
- sales directly updates inventory tables
- purchase directly updates accounting tables
- any domain directly updates another domain's aggregates

============================================================
ERP DOMAIN BOUNDARY RULE
============================================================
# ERP DOMAIN BOUNDARY RULE (CANONICAL)

Purpose
- Define strict boundary rules for DDD in ERP.

Core rules
1) Domain = Schema
2) A table belongs to exactly one domain schema
3) A command mutates only its own domain state
4) Cross-domain communication is via DOMAIN_EVENT
5) Approval domain authorizes, but does not mutate other domains
6) Accounting is financial truth; no destructive updates

Boundary enforcement (ASCII)

UI -> Command -> Guard -> Domain Service -> Aggregate -> Repo -> Domain Tables
                           |
                           v
                       DOMAIN_EVENT
                           |
                           v
                (subscriber/policy) -> next domain Command

============================================================
ERP CONSISTENCY MODEL
============================================================
# ERP CONSISTENCY MODEL (CANONICAL)

Purpose
- Define consistency guarantees for ERP (offline + event-driven).

Local (offline)
- SQLite operations are ACID within the device.
- Outbox is append-only and represents pending intent.

Server (online/after sync)
- Each domain apply is ACID (single domain transaction).
- Cross-domain effects are EVENTUALLY CONSISTENT.

Consistency patterns
1) ACID inside a domain
2) Eventual consistency across domains (DOMAIN_EVENT choreography)
3) Outbox pattern for reliable delivery
4) Compensation (not rollback) for cross-domain failures

Cross-domain transaction (ASCII)

Domain A commit (ACID)
   |
   v
DOMAIN_EVENT
   |
   v
Domain B command/apply (ACID)
   |
   v
DOMAIN_EVENT

============================================================
ERP VERSIONING MODEL
============================================================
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

============================================================
ERP CHANGE MANAGEMENT
============================================================
# ERP CHANGE MANAGEMENT (CANONICAL)

Purpose
- Control changes to schema, commands, events, and APIs safely.

Change types
1) DB schema change
2) Command change
3) Event evolution
4) API contract change
5) Policy / approval change

Process (ASCII)

Proposal
  |
  v
Design update (canonical docs)
  |
  v
Implementation (additive)
  |
  v
Migration plan (compat window)
  |
  v
Deploy (staging -> prod)
  |
  v
Monitor (errors/latency)
  |
  v
Finalize (deprecate old versions)

Hard rules
- Additive changes preferred
- No destructive updates for financial records
- Any breaking change requires explicit version bump and rollout plan

============================================================
ERP EVENT PROCESSING MODEL
============================================================
# ERP EVENT PROCESSING MODEL (CANONICAL)

Purpose
- Define how DOMAIN_EVENT and INTERFACE_EVENT are processed reliably.

Principles
- Events are append-only and immutable.
- Processing is idempotent.
- Retry is safe; permanent failures go to dead-letter.
- Ordering is best-effort per aggregate_id; global ordering is not required.

Pipeline (ASCII)

DOMAIN_EVENT
   |
   v
Dispatcher / Worker
   |
   +--> Verify (schema_hash/signature when needed)
   |
   +--> Deduplicate (event_id)
   |
   +--> Apply projection / trigger next command
   |
   +--> Mark processed
   |
   +--> On failure:
         - transient => retry/backoff
         - permanent => DEAD (dead-letter)

Retry policy (recommended)
attempt 0: immediate
attempt 1: 30s
attempt 2: 2m
attempt 3: 10m
attempt 4: 30m
attempt 5+: 1h

Dead-letter
- Record last_error, stage, attempts, timestamp
- Notify operators
- Provide reprocess command (manual)

============================================================
ERP SAGA MODEL
============================================================
# ERP SAGA MODEL (CANONICAL)

Purpose
- Define cross-domain workflows without cross-domain mutation.

Rule
- Each domain commits ACID locally.
- Cross-domain outcomes are eventually consistent.
- Use compensating actions instead of rollback.

Example Saga: Sales -> Inventory -> Accounting

sales.order_confirmed (event)
   |
   v
inventory.reserve_stock (command)
   |
   +--> success => inventory.stock_reserved (event)
   |                  |
   |                  v
   |            accounting.create_revenue_candidate (command)
   |
   +--> fail => sales.release_order (command) OR sales.cancel_order (command)

Compensation examples
- inventory reservation failed => cancel order or mark as backorder
- accounting posting failed => keep journal_candidate + operator intervention

Saga state tracking (optional)
- saga_id
- saga_type
- status
- current_step
- last_error

============================================================
ERP PROJECTION MODEL
============================================================
# ERP PROJECTION MODEL (CANONICAL)

Purpose
- Define how read models (query views) are built from events.

Principles
- Projections are derived data.
- Projections can be rebuilt from event history.
- Projection updates are idempotent.

Flow (ASCII)

DOMAIN_EVENT
   |
   v
Projection Builder
   |
   v
Read Model (tables/views/materialized views)
   |
   v
UI / Reports

Rebuild strategy
- truncate projection
- replay events in order (per domain or per aggregate)
- verify counts and checkpoints

Projection versioning
- view_name_v1, view_name_v2
- keep compatibility during migration window

============================================================
ERP IDENTITY MODEL
============================================================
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

============================================================
ERP TIME MODEL
============================================================
# ERP TIME MODEL (CANONICAL)

Purpose
- Avoid confusion among business time vs system time.

Time types
1) occurred_at (event time)
2) created_at (record creation time)
3) posted_at (accounting business time)
4) client_generated_at (device time)
5) applied_at (server apply time)

Rules
- occurred_at is set by the producer of the event.
- applied_at is set by server at commit.
- financial period uses posted_at + fiscal calendar.
- device time drift must not break correctness; server uses applied_at for ordering when needed.

Accounting periods (ASCII)
fiscal_year -> periods -> invoice_period

============================================================
ERP LOCKING MODEL
============================================================
# ERP LOCKING MODEL (CANONICAL)

Purpose
- Define concurrency control for aggregates.

Approach
- Optimistic locking by default.
- Use version column (aggregate_version) or event_version sequence.
- Detect conflict and return consistent error code.

Flow (ASCII)
Read aggregate (version = N)
   |
   v
Apply command -> write aggregate with expected version N
   |
   +--> success => version becomes N+1
   |
   +--> conflict => reject with ERP-SYS-409 (example), client retries

When to use pessimistic locks (rare)
- High contention critical resources (e.g., inventory reservation)
- Must be domain-local and short-lived

============================================================
ERP MIGRATION MODEL
============================================================
# ERP MIGRATION MODEL (CANONICAL)

Purpose
- Evolve DB schema, commands, and events safely.

Principles
- Additive migrations first.
- No destructive updates for financial truth.
- Version bump when breaking changes are unavoidable.

Migration types
1) schema migration (DDL)
2) data migration (backfill)
3) event evolution (new version)
4) projection migration (rebuild)

Process (ASCII)
Design update
  |
  v
Additive DDL
  |
  v
Deploy
  |
  v
Backfill (optional)
  |
  v
Switch reads/writes
  |
  v
Deprecate old fields after window

Rollback strategy
- Prefer forward-fix
- Keep compatibility until stable

============================================================
ERP BACKUP MODEL
============================================================
# ERP BACKUP MODEL (CANONICAL)

Purpose
- Ensure data can be restored reliably.

Backup targets
- Postgres database backups (daily + weekly)
- Event logs (append-only) protected
- Configuration snapshots
- Critical secrets stored separately (not in backups)

Backup flow (ASCII)
Postgres
  |
  v
Daily backup
  |
  v
Secure storage
  |
  v
Retention policy

Restore flow (ASCII)
Backup
  |
  v
Restore DB
  |
  v
Validate integrity
  |
  v
Rebuild projections (if needed)

============================================================
ERP OBSERVABILITY MODEL
============================================================
# ERP OBSERVABILITY MODEL (CANONICAL)

Purpose
- Make ERP diagnosable in production.

Three pillars
1) Logs
2) Metrics
3) Traces

Minimum metrics
- outbox_queue_length
- sync_ack_latency_p50/p95
- domain_event_dispatch_rate
- dead_letter_count
- db_error_rate

Logging rules
- JSON logs (stage, correlation_id, run_id)
- No secrets in logs
- Include error_code for failures

Tracing (optional)
- correlation_id flows through command -> apply -> events -> projections

============================================================
ERP PERFORMANCE MODEL (EXTENDED)
============================================================
# ERP PERFORMANCE MODEL (EXTENDED CANONICAL)

Purpose
- Define performance strategy for event-driven offline ERP.

Focus areas
1) DB indexes per domain
2) Projection rebuild cost
3) Sync throughput
4) Batch processing for events

Tactics
- Use indexes for primary query paths.
- Keep projections denormalized.
- Batch event processing where safe.
- Use pagination for large lists (orders, journals).

Performance monitoring
- slow query log
- projection rebuild time
- event dispatch latency
- mobile sync throughput

============================================================
ERP COMPLETE SYSTEM MAP
============================================================
# ERP COMPLETE SYSTEM MAP

ERP Architecture Overview

                 ┌─────────────────────────┐
                 │     CIVILIZATION OS     │
                 │  (Virtual Civilization) │
                 └────────────┬────────────┘
                              │
                              │ AI Employees Dispatch
                              ▼
                     ┌────────────────┐
                     │   Event Bridge │
                     └───────┬────────┘
                             │
                             │ INTERFACE_EVENT
                             ▼

┌───────────────────────────────────────────────────────┐
│                         ERP                           │
│                (Enterprise System)                    │
│                                                       │
│   UI / Mobile App                                     │
│        │                                              │
│        ▼                                              │
│   Command Layer                                       │
│        │                                              │
│        ▼                                              │
│   Domain Services                                     │
│        │                                              │
│        ▼                                              │
│   Aggregates                                          │
│        │                                              │
│        ▼                                              │
│   Repository                                          │
│        │                                              │
│        ▼                                              │
│   PostgreSQL (Supabase)                               │
│        │                                              │
│        ▼                                              │
│   DOMAIN_EVENT                                        │
│        │                                              │
│        ▼                                              │
│   Projection / Query Models                           │
│        │                                              │
│        ▼                                              │
│   Reporting / Dashboard                               │
│                                                       │
└───────────────────────────────────────────────────────┘

Offline Runtime

SQLite
  │
  ▼
Outbox
  │
  ▼
Sync Worker
  │
  ▼
Supabase ERP

Principles

ERP is independent from Civilization.
Integration occurs through INTERFACE_EVENT.

============================================================
ERP IMPLEMENTATION ROADMAP
============================================================
# ERP IMPLEMENTATION ROADMAP

Purpose
Move ERP from design phase to production implementation.

------------------------------------------------------------
Phase 1 — Core Database
------------------------------------------------------------

Create core schemas

sales
purchase
inventory
accounting
finance
hr
manufacturing
crm
approval
planning
strategy
project
asset
quality
legal

Create system tables

domain_event
event_outbox
command_log
approval_request
audit_event
system_control

Goal
Event foundation + governance foundation.

------------------------------------------------------------
Phase 2 — Domain Core
------------------------------------------------------------

Implement minimal aggregates.

sales

order
order_line
quote

inventory

stock
stock_movement
warehouse

accounting

journal_candidate
journal_draft
journal
ledger

Goal
Minimal operational business logic.

------------------------------------------------------------
Phase 3 — Command Engine
------------------------------------------------------------

Execution flow

Command
 ↓
Guard
 ↓
Domain Service
 ↓
Aggregate
 ↓
Repository
 ↓
DOMAIN_EVENT

Tables

command_log
domain_event

Goal
Safe mutation engine.

------------------------------------------------------------
Phase 4 — Event Engine
------------------------------------------------------------

Processing

DOMAIN_EVENT
 ↓
dispatcher
 ↓
handler

Examples

sales.order_confirmed
inventory.stock_reserved
accounting.journal_posted

Goal
Cross-domain communication.

------------------------------------------------------------
Phase 5 — Projection Layer
------------------------------------------------------------

Build read models.

Examples

sales_dashboard
inventory_summary
financial_summary
approval_inbox

Flow

DOMAIN_EVENT
 ↓
projection_builder
 ↓
query_views

Goal
Fast UI and reporting.

------------------------------------------------------------
Phase 6 — Offline Runtime
------------------------------------------------------------

Mobile runtime

SQLite
 ↓
Command
 ↓
Local Commit
 ↓
Outbox
 ↓
Sync Worker
 ↓
Supabase ERP

Goal
Offline-safe ERP.

------------------------------------------------------------
Phase 7 — Integration
------------------------------------------------------------

External integration

Civilization
AI Employees
External systems

Communication

INTERFACE_EVENT

Goal
External interoperability.

------------------------------------------------------------
Implementation Order
------------------------------------------------------------

1 Core DB
2 Command Engine
3 Domain Tables
4 Event Dispatch
5 Projection
6 Mobile Sync
7 Integration

------------------------------------------------------------
Target Architecture
------------------------------------------------------------

Android
  │
SQLite
  │
Outbox
  │
Supabase
  │
Command Engine
  │
Domain
  │
Event
  │
Projection

ERP becomes an offline-first event-driven enterprise system.


============================================================
ERP CORE TABLE SET (CURRENT FIRST)
============================================================
# ERP CORE TABLE SET (CURRENT-FIRST CANONICAL)

Purpose
Define the minimal ERP table set based on the current system state.
Existing tables are prioritized over theoretical design.

------------------------------------------------------------
Event Infrastructure
------------------------------------------------------------

domain_event
event_outbox
command_log

Purpose

Event-driven backbone
cross-domain communication
reliable processing

------------------------------------------------------------
Governance Infrastructure
------------------------------------------------------------

approval_request
approval_log
audit_event
system_control

Purpose

approval workflow
audit trail
system configuration

------------------------------------------------------------
Sales Domain
------------------------------------------------------------

sales.order
sales.order_line
sales.quote

Purpose

customer order lifecycle

------------------------------------------------------------
Inventory Domain
------------------------------------------------------------

inventory.stock
inventory.stock_movement
inventory.warehouse

Purpose

stock tracking
warehouse management

------------------------------------------------------------
Purchase Domain
------------------------------------------------------------

purchase.purchase_request
purchase.purchase_order
purchase.goods_receipt

Purpose

procurement workflow

------------------------------------------------------------
Accounting Domain
------------------------------------------------------------

accounting.journal_candidate
accounting.journal_draft
accounting.journal
accounting.ledger

Purpose

financial transaction recording
financial truth source

------------------------------------------------------------
HR Domain
------------------------------------------------------------

hr.employee
hr.assignment
hr.payroll_candidate

Purpose

employee management
AI employee integration

------------------------------------------------------------
AI Integration
------------------------------------------------------------

ai.ai_agent
ai.ai_decision_log
ai.ai_notification_event

Purpose

AI employees
decision logs
notifications

------------------------------------------------------------
ERP Core Table Count

approx 20–25 tables

This set is the minimal operational ERP core.


============================================================
ERP DOMAIN TABLE FULL MAPPING
============================================================
# ERP DOMAIN TABLE FULL MAPPING (CURRENT STATE)

Generated from live database.

accounting.account_dictionary
accounting.accounting_candidate
accounting.invoice_period
accounting.journal_candidate
accounting.journal_draft
accounting.paper_send_fee_journal
accounting.revenue_recognition_candidate
accounting.system_control
ai.ai_agent
ai.ai_agent_policy_binding
ai.ai_confidence_state
ai.ai_decision_log
ai.ai_eval_event
ai.ai_notification_event
ai.ai_policy_set
ai.ai_risk_state
ai.approval_request
ai.eval_result
ai.feedback
ai.notify_config
ai.policy
ai.policy_state
analytics.ai_apply_audit
analytics.ai_event
analytics.ai_insight_job
analytics.ai_job
analytics.ai_job_type_master
analytics.ai_kill_switch
analytics.ai_module_manifest
analytics.ai_rate_limit
analytics.audit_ai_feedback
analytics.audit_ai_job
analytics.audit_ai_llm_result
analytics.audit_alert_ai_judgement
analytics.audit_alert_event
analytics.audit_alert_notification
analytics.audit_alert_rule
analytics.fact_metric
analytics.notification_queue
analytics.sla_breach_event
analytics.sla_definition
analytics.sla_escalation_target
approval.ai_improvement_proposal
approval.approver
approval.billing_customer
approval.billing_invoice
approval.billing_payment
approval.company_cost
approval.company_plan
approval.feature_flag
approval.invoice_delivery_log
approval.jsox_control
approval.jsox_evidence_log
approval.lp_copy_i18n
approval.payment_provider
approval.plan_master
approval.policy_activation_log
approval.policy_auto_generated
approval.policy_eval_event
approval.policy_rollout
approval.policy_rollout_log
approval.public_pricing
approval.rework_task
approval.saas_company_map
approval.saas_plan
approval.saas_plan_limit
approval.saas_subscription
approval.saas_usage_daily
approval.saas_usage_monthly
approval.stripe_webhook_event
approval.system_control
audit.approval_log
audit.approval_notify_queue
audit.approval_reason_template
audit.approval_request
audit.audit_event
audit.audit_reason_policy
audit.audit_target_table
audit.audit_trail_db
audit.entity_status_history
audit.event
audit.exec_audit_event
audit.ng_event
audit.notification_channel
audit.notification_delivery_log
audit.ops_audit_log
audit.slack_interaction_log
auth.audit_log_entries
auth.custom_oauth_providers
auth.flow_state
auth.identities
auth.instances
auth.mfa_amr_claims
auth.mfa_challenges
auth.mfa_factors
auth.oauth_authorizations
auth.oauth_client_states
auth.oauth_clients
auth.oauth_consents
auth.one_time_tokens
auth.refresh_tokens
auth.saml_providers
auth.saml_relay_states
auth.schema_migrations
auth.sessions
auth.sso_domains
auth.sso_providers
auth.users
billing.checkout_session
billing.customer_profile
billing.invoice
billing.invoice_line
billing.invoice_send_audit
billing.invoice_send_retry
billing.invoice_template
billing.issuer_profile
ci.escalation_outbox
ci.json_schema_check_log
ci.kill_switch
ci.ops_notification_queue
ci.schema_ai_review_job
ci.schema_change_request
ci.schema_review_prompt_template
ci.schema_review_summary
ci.sla_escalation_policy
ci.slack_approval_audit
ci.slack_interaction_log
compliance.audit_action
compliance.audit_event
compliance.audit_issue
compliance.iso_clause
compliance.iso_standard
core.accounting_period
core.accounts
core.admin_user
core.app_user
core.audit_column_weight
core.audit_entity_pk_map
core.audit_impact_rule
core.audit_trail
core.audit_trail_2025_12
core.audit_trail_2026_01
core.audit_trail_2026_02
core.audit_trail_2026_03
core.audit_trail_2026_04
core.audit_trail_2026_05
core.audit_trail_2026_06
core.audit_trail_2026_07
core.audit_trail_2026_08
core.company
core.company_license
core.company_permission
core.company_users
core.document_sequence
core.entity_attribute_def
core.entity_attribute_value
core.feature_toggle
core.journal_entries
core.journal_lines
core.journal_source_link
core.license_master
core.login_history
core.payment_method
core.payment_term
core.permission_group_permissions
core.permission_groups
core.permissions
core.posting_profile
core.reason_code_master
core.status_history
core.status_master
core.sync_queue
core.system_setting
core.uom
core.uom_conversion
core.user_permissions
cron.job
cron.job_run_details
devops.codegen_artifact
devops.codegen_run
finance.bank_account
finance.bank_statement_header
finance.bank_statement_line
finance.payment
finance.payment_allocation
finance.system_control
govern.approval_action_log
govern.approval_request
govern.decision_policy
governance.ai_actor_registry
governance.anomaly_rule
governance.approval_request
governance.autonomy_config
governance.autonomy_tuning_log
governance.business_rule
governance.business_rule_action
governance.business_rule_condition
governance.contract_header
governance.contract_item_price
governance.decision_log
governance.document_archive
governance.document_category
governance.execution_lock
governance.freeze_state
governance.governance_action_log
governance.ops_event
governance.policy_apply_queue
governance.policy_approval_queue
governance.policy_change_queue
governance.policy_dryrun_result
governance.policy_execution_log
governance.policy_feedback
governance.policy_learning_event
governance.policy_next
governance.role
governance.role_permission
governance.rollback_execution_log
governance.rollback_plan
governance.sla_alert_event
hr.attendance_log
hr.employee
hr.employment_contract
hr.hr_department
hr.hr_position
hr.leave_request
hr.leave_type
hr.payroll_run
hr.payroll_slip
hr.system_control
integration.api_credential
integration.audit_export_queue
integration.external_event
integration.external_system
integration.integration_job
integration.integration_log
integration.integration_outbox
integration.siem_delivery_queue
integration.siem_endpoint
integration.webhook_endpoint
inventory.event
inventory.reflected_event
inventory.system_control
licensing.company_feature
licensing.feature_master
manufacturing.bom_detail
manufacturing.bom_header
manufacturing.manufacturing_cost_snapshot
manufacturing.manufacturing_execution
manufacturing.manufacturing_execution_detail
manufacturing.mps_plan
manufacturing.mps_run
manufacturing.mrp_allocation
manufacturing.mrp_requirement
manufacturing.mrp_run
manufacturing.process_master
manufacturing.routing_header
manufacturing.routing_operation
manufacturing.work_order
manufacturing.yield_metric
master.item
master.shelf
master.storage_location
master.warehouse
media.asset
media.asset_link
net._http_response
net.http_request_queue
notify.ai_event
notify.ai_rule
notify.approval_action_log
notify.approval_request
notify.audit_trail
notify.notification_log
notify.notification_route
notify.notification_rule
notify.notification_template
ops.alert
ops.alert_ack
ops.approval_rule
ops.backup_log
ops.business_event
ops.document_file
ops.document_send_history
ops.document_send_queue
ops.document_type_master
ops.healthcheck_log
ops.job_execution_log
ops.kill_switch
ops.notification_outbox
ops.notify_queue
ops.ops_idempotency
ops.ops_job_queue
ops.ops_job_result
ops.pdf_generate_queue
ops.resend_type_master
ops.run_log
ops.runtime_flag
ops.runtime_health
ops.send_channel_master
ops.send_fee_master
ops.sla_event
ops.sla_metric
ops.sla_rule
ops.sla_violation
planning.reservation_candidate
purchase.purchase_invoice
purchase.purchase_invoice_detail
purchase.purchase_order_detail
purchase.purchase_order_header
purchase.purchase_quotation
purchase.purchase_quotation_detail
purchase.purchase_receipt
purchase.purchase_receipt_detail
purchase.purchase_requisition
purchase.purchase_requisition_detail
purchase.purchase_three_way_match
purchase.supplier_address
purchase.supplier_contact
purchase.supplier_item_price
purchase.supplier_master
purchase.supplier_payment_term
purchase.system_control
realtime.messages
realtime.schema_migrations
realtime.subscription
sales.billing_detail
sales.billing_header
sales.customer
sales.customer_address
sales.customer_contact
sales.customer_payment_term
sales.invoice_pdf
sales.item
sales.item_category
sales.item_price_master
sales.item_uom
sales.order_detail
sales.order_header
sales.price_history
sales.quotation_order_link
sales.return_detail
sales.return_header
sales.sale_event
sales.sales_quotation
sales.sales_quotation_detail
sales.shipping_detail
sales.shipping_header
sales.shipping_revision
sales.system_control
shipping.confirmed_event
shipping.shipment_line
staging.item_register_buffer
staging.item_status_buffer
staging.price_revision_buffer
storage.buckets
storage.buckets_analytics
storage.buckets_vectors
storage.migrations
storage.objects
storage.s3_multipart_uploads
storage.s3_multipart_uploads_parts
storage.vector_indexes
system.action_approval_map
system.ai_agent
system.ai_signal
system.ai_task
system.ai_task_run
system.approval_action_log
system.approval_exec_map
system.approval_finalize_rule
system.approval_flow_def
system.approval_request
system.approval_step_def
system.business_finalize_event
system.business_ops_map
system.db_session
system.exec_command
system.exec_run_request
system.function_def
system.loop_autotune_rule
system.loop_config
system.loop_sla_stat
system.loop_tick_log
system.module_def
system.notification_endpoint
system.notification_subscription
system.operation_log
system.operation_type_def
system.role_def
system.role_screen_permission
system.runtime_killswitch
system.screen_action_map
system.screen_master
system.screen_rule
tenant.company
tenant.company_license
tenant.license_master
vault.secrets
workflow.approval_request
workflow.system_control

Total tables:
400

============================================================
ERP TABLE DEPENDENCY GRAPH
============================================================
# ERP TABLE DEPENDENCY GRAPH (CURRENT STATE)

Foreign key dependency graph generated from database.

auth.refresh_tokens  ->  auth.sessions
auth.identities  ->  auth.users
auth.sessions  ->  auth.users
auth.sessions  ->  auth.oauth_clients
auth.mfa_factors  ->  auth.users
auth.mfa_challenges  ->  auth.mfa_factors
auth.mfa_amr_claims  ->  auth.sessions
auth.sso_domains  ->  auth.sso_providers
auth.saml_providers  ->  auth.sso_providers
auth.saml_relay_states  ->  auth.sso_providers
auth.saml_relay_states  ->  auth.flow_state
auth.one_time_tokens  ->  auth.users
auth.oauth_authorizations  ->  auth.oauth_clients
auth.oauth_authorizations  ->  auth.users
auth.oauth_consents  ->  auth.users
auth.oauth_consents  ->  auth.oauth_clients
storage.objects  ->  storage.buckets
storage.s3_multipart_uploads  ->  storage.buckets
storage.s3_multipart_uploads_parts  ->  storage.buckets
storage.s3_multipart_uploads_parts  ->  storage.s3_multipart_uploads
storage.vector_indexes  ->  storage.buckets_vectors
core.app_user  ->  core.company
core.company_users  ->  core.company
core.company_users  ->  core.app_user
core.company_license  ->  core.company
core.company_license  ->  core.license_master
core.permission_groups  ->  core.company
core.permission_group_permissions  ->  core.permission_groups
core.permission_group_permissions  ->  core.permissions
core.company_permission  ->  core.company
core.user_permissions  ->  core.app_user
core.user_permissions  ->  core.permissions
core.login_history  ->  core.app_user
core.status_history  ->  core.company
core.status_history  ->  core.app_user
core.document_sequence  ->  core.company
core.accounting_period  ->  core.company
core.accounts  ->  core.company
core.journal_entries  ->  core.accounting_period
core.journal_entries  ->  core.company
core.journal_entries  ->  core.app_user
core.journal_lines  ->  core.accounts
core.journal_lines  ->  core.journal_entries
sales.customer  ->  core.company
sales.item_category  ->  core.company
sales.item_category  ->  sales.item_category
sales.sales_quotation  ->  core.app_user
sales.sales_quotation  ->  core.company
sales.sales_quotation  ->  sales.customer
sales.order_header  ->  core.app_user
sales.order_header  ->  core.company
sales.order_header  ->  sales.customer
sales.shipping_header  ->  core.app_user
sales.shipping_header  ->  core.company
sales.shipping_header  ->  sales.order_header
sales.billing_header  ->  core.company
sales.billing_header  ->  sales.customer
sales.billing_header  ->  core.app_user
sales.return_header  ->  core.app_user
sales.return_header  ->  core.company
sales.return_header  ->  sales.shipping_header
sales.return_header  ->  sales.billing_header
sales.invoice_pdf  ->  core.company
sales.invoice_pdf  ->  sales.billing_header
purchase.supplier_master  ->  core.company
purchase.purchase_requisition  ->  core.app_user
purchase.purchase_requisition  ->  core.company
purchase.purchase_quotation  ->  core.company
purchase.purchase_quotation  ->  purchase.supplier_master
purchase.purchase_order_header  ->  core.company
purchase.purchase_order_header  ->  core.app_user
purchase.purchase_order_header  ->  purchase.supplier_master
purchase.purchase_receipt  ->  purchase.purchase_order_header
purchase.purchase_receipt  ->  core.company
purchase.purchase_invoice  ->  purchase.supplier_master
purchase.purchase_invoice  ->  core.company
purchase.purchase_three_way_match  ->  core.company
manufacturing.process_master  ->  core.company
manufacturing.bom_header  ->  core.company
manufacturing.bom_detail  ->  manufacturing.bom_header
manufacturing.routing_operation  ->  manufacturing.process_master
manufacturing.manufacturing_execution  ->  core.company
manufacturing.mps_run  ->  core.company
manufacturing.mrp_run  ->  core.company
manufacturing.manufacturing_cost_snapshot  ->  core.company
manufacturing.yield_metric  ->  core.company
manufacturing.yield_metric  ->  manufacturing.process_master
hr.hr_department  ->  core.company
hr.hr_position  ->  core.company
hr.employee  ->  core.company
hr.employee  ->  hr.hr_department
hr.employee  ->  hr.hr_position
hr.employment_contract  ->  hr.employee
hr.employment_contract  ->  core.company
hr.leave_request  ->  core.company
hr.leave_request  ->  hr.employee
hr.leave_request  ->  hr.leave_type
hr.leave_request  ->  core.app_user
hr.attendance_log  ->  core.company
hr.attendance_log  ->  hr.employee
hr.payroll_run  ->  core.company
hr.payroll_slip  ->  hr.payroll_run
hr.payroll_slip  ->  hr.employee
compliance.iso_clause  ->  compliance.iso_standard
compliance.audit_event  ->  core.company
compliance.audit_event  ->  compliance.iso_standard
compliance.audit_issue  ->  compliance.audit_event
compliance.audit_issue  ->  compliance.iso_clause
compliance.audit_action  ->  compliance.audit_issue
compliance.audit_action  ->  core.app_user
integration.external_system  ->  core.company
integration.api_credential  ->  integration.external_system
integration.integration_job  ->  integration.external_system
integration.integration_log  ->  integration.integration_job
governance.business_rule  ->  core.company
governance.business_rule_condition  ->  governance.business_rule
governance.business_rule_action  ->  governance.business_rule
governance.contract_header  ->  core.company
governance.document_archive  ->  core.company
governance.document_archive  ->  governance.document_category
analytics.fact_metric  ->  core.company
sales.customer_address  ->  sales.customer
sales.customer_contact  ->  sales.customer
purchase.supplier_address  ->  purchase.supplier_master
purchase.supplier_contact  ->  purchase.supplier_master
sales.customer_payment_term  ->  core.payment_method
sales.customer_payment_term  ->  sales.customer
sales.customer_payment_term  ->  core.payment_term
purchase.supplier_payment_term  ->  core.payment_method
purchase.supplier_payment_term  ->  purchase.supplier_master
purchase.supplier_payment_term  ->  core.payment_term
finance.bank_account  ->  core.company
finance.bank_statement_header  ->  finance.bank_account
finance.bank_statement_line  ->  finance.bank_statement_header
finance.payment  ->  core.company
finance.payment  ->  finance.bank_account
finance.payment_allocation  ->  finance.payment
core.uom_conversion  ->  core.uom
core.uom_conversion  ->  core.uom
core.journal_source_link  ->  core.journal_entries
core.posting_profile  ->  core.accounts
core.posting_profile  ->  core.company
core.posting_profile  ->  core.accounts
core.entity_attribute_value  ->  core.entity_attribute_def
integration.siem_delivery_queue  ->  integration.siem_endpoint
analytics.audit_alert_event  ->  analytics.audit_alert_rule
analytics.audit_alert_ai_judgement  ->  analytics.audit_alert_event
analytics.audit_alert_notification  ->  analytics.audit_alert_event
governance.policy_change_queue  ->  analytics.audit_alert_event
analytics.audit_ai_feedback  ->  analytics.audit_alert_ai_judgement
analytics.audit_ai_feedback  ->  analytics.audit_alert_event
analytics.audit_ai_llm_result  ->  analytics.audit_alert_event
analytics.audit_ai_job  ->  analytics.audit_alert_event
audit.approval_log  ->  audit.approval_request
approval.saas_subscription  ->  approval.saas_plan
approval.saas_company_map  ->  approval.saas_subscription
approval.billing_payment  ->  approval.billing_invoice
approval.invoice_delivery_log  ->  approval.billing_invoice
approval.company_plan  ->  approval.plan_master
billing.invoice_line  ->  billing.invoice
billing.checkout_session  ->  billing.invoice
tenant.company_license  ->  tenant.license_master
tenant.company_license  ->  tenant.company
devops.codegen_artifact  ->  devops.codegen_run
ops.send_fee_master  ->  ops.resend_type_master
ops.send_fee_master  ->  ops.document_type_master
ops.document_send_history  ->  ops.resend_type_master
ops.document_send_history  ->  ops.send_channel_master
ops.document_send_history  ->  ops.document_type_master
ops.document_file  ->  ops.document_type_master
accounting.paper_send_fee_journal  ->  ops.document_send_history
system.function_def  ->  system.module_def
system.role_screen_permission  ->  system.screen_master
system.role_screen_permission  ->  system.role_def
system.operation_log  ->  system.role_def
system.operation_log  ->  system.operation_type_def
system.operation_log  ->  system.screen_master
system.operation_log  ->  system.db_session
system.business_ops_map  ->  ops.document_type_master
system.approval_step_def  ->  system.approval_flow_def
system.action_approval_map  ->  system.approval_flow_def
system.approval_action_log  ->  system.approval_request
ops.ops_job_result  ->  ops.ops_job_queue
ops.ops_job_result  ->  ops.ops_job_queue
media.asset_link  ->  media.asset
system.loop_config  ->  system.exec_command
system.exec_run_request  ->  system.exec_command
system.approval_exec_map  ->  system.exec_command
system.ai_task  ->  system.ai_agent
system.ai_task_run  ->  system.ai_task
system.notification_subscription  ->  system.notification_endpoint
notify.approval_action_log  ->  notify.approval_request
notify.ai_event  ->  notify.ai_rule
ai.ai_agent_policy_binding  ->  ai.ai_policy_set
licensing.company_feature  ->  licensing.feature_master
ops.alert_ack  ->  ops.alert
govern.approval_action_log  ->  govern.approval_request
accounting.invoice_period  ->  billing.invoice_line
accounting.revenue_recognition_candidate  ->  accounting.invoice_period
accounting.journal_candidate  ->  accounting.invoice_period
master.storage_location  ->  master.warehouse
master.shelf  ->  master.storage_location
shipping.shipment_line  ->  audit.approval_request
inventory.reflected_event  ->  shipping.shipment_line

Total FK relations:
204

============================================================
ERP FULL DOMAIN MAP
============================================================
# ERP FULL DOMAIN MAP (CANONICAL)

Purpose
Complete domain interaction overview for ERP.

------------------------------------------------------------
ERP DOMAIN MAP
------------------------------------------------------------

                        ┌──────────────┐
                        │   STRATEGY   │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
                        │   PLANNING   │
                        └──────┬───────┘
                               │
                               ▼
                        ┌──────────────┐
                        │ MANUFACTURING│
                        └──────┬───────┘
                               │
                               ▼

        ┌──────────────┐      ┌──────────────┐
        │     CRM      │ ---> │    SALES     │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               │                     ▼
               │               ┌──────────────┐
               │               │  INVENTORY   │
               │               └──────┬───────┘
               │                     │
               ▼                     ▼
        ┌──────────────┐      ┌──────────────┐
        │   PROJECT    │      │   PURCHASE   │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               ▼                     ▼

        ┌──────────────┐      ┌──────────────┐
        │    ASSET     │      │   QUALITY    │
        └──────┬───────┘      └──────┬───────┘
               │                     │
               ▼                     ▼

        ┌────────────────────────────────────┐
        │             ACCOUNTING             │
        └────────────────────────────────────┘

                       ▲
                       │
                ┌──────────────┐
                │      HR      │
                └──────────────┘


------------------------------------------------------------
Domain Dependency Summary
------------------------------------------------------------

sales        -> inventory -> accounting
purchase     -> inventory -> accounting
inventory    -> accounting
hr           -> accounting

crm          -> sales
project      -> accounting
manufacturing-> inventory
quality      -> manufacturing
asset        -> accounting
planning     -> manufacturing
strategy     -> planning

approval     -> all domains (authorization only)

------------------------------------------------------------
Architecture Principle
------------------------------------------------------------

Cross-domain mutation is prohibited.

Domains communicate through DOMAIN_EVENT.

------------------------------------------------------------
Domain = Database Schema
------------------------------------------------------------

sales
purchase
inventory
accounting
finance
hr
manufacturing
crm
approval
planning
strategy
project
asset
quality
legal


============================================================
ERP CATEGORY MODEL (CANONICAL)
============================================================

# ERP CATEGORY MODEL (CANONICAL)
status: CANONICAL
scope: ERP
principle: UI/Command/Domain/Eventの全設計物を「カテゴリ」で一貫整理する

## 1. 目的
- 設計書・実装・DB・イベントを、同じ「分類軸」で追跡可能にする
- 境界（Domain=Schema）を保ったまま、可視化と検索性を最大化する

## 2. カテゴリ定義（正本）
ERPの全アーティファクトは、必ず1つのカテゴリに属する（複数禁止）。

- CORE: 原則 / 全体構造 / 共通契約
- DOMAIN: ドメイン仕様（sales等、業務意味の仕様）
- COMMAND: コマンド仕様（変更要求）
- EVENT: イベント標準 / カタログ / 契約
- FLOW: 業務フロー（Sales Flow等）
- STATE: ステートマシン（注文状態など）
- DATA: テーブル/マスタ/参照/依存
- WORKFLOW: 承認・申請・決裁
- INTEGRATION: 境界・I/F・Event Bridge契約
- RUNTIME: オフライン/Outbox/Sync/Edge
- GOVERNANCE: 監査/ガード/運用/セキュリティ
- RECOVERY: 障害回復/BCP/復旧手順
- PERFORMANCE: 性能/容量/スロットリング

## 3. 命名・配置規約（現状優先）
- ファイル名: ERP_<CATEGORY>_<SUBJECT>_CANONICAL.md を推奨（既存は維持）
- 保存場所:
  - 既存: $HOME/erp-system/schema/design/ （設計書の保管庫）
  - Bible: $HOME/erp-system/design/ERP_BIBLE.md （統合本）

## 4. 参照ルール
- 仕様の最終決定は ERP_BIBLE.md が正
- 個別設計書は「原本」だが、矛盾時は Bible の記述が優先（更新して整合させる）

## 5. 最低メタデータ（必須）
各設計書の先頭に以下を置く:
- status
- scope
- owner
- dependencies（必要なら）


============================================================
ERP STATUS MODEL (CANONICAL)
============================================================

# ERP STATUS MODEL (CANONICAL)
status: CANONICAL
scope: ERP
goal: 全ドメイン共通の「状態」という言語を統一する

## 1. 状態の階層
ERPにおける「状態」は3階層で管理する。

(1) Aggregate State（業務状態）
(2) Command Processing State（処理状態）
(3) Sync/Outbox State（同期状態）

## 2. Aggregate State（例：代表）
### sales.order
draft -> confirmed -> shipped -> invoiced -> closed -> (optional) canceled

### purchase.request
requested -> approved -> ordered -> received -> closed -> (optional) rejected

### accounting.journal
candidate -> draft -> posted -> (optional) reversed

## 3. Command Processing State
- accepted: UIで受付、ローカル確定前
- committed_local: SQLiteに確定
- enqueued_outbox: outbox投入済み
- synced_remote: Supabase反映済み
- failed_retryable: 一時失敗（再送対象）
- failed_terminal: 終端失敗（要手動介入）

## 4. Sync/Outbox State（正本）
- PENDING
- IN_PROGRESS
- DONE
- DEAD

### 遷移
PENDING -> IN_PROGRESS -> DONE
PENDING -> IN_PROGRESS -> PENDING（retry/backoff）
PENDING -> IN_PROGRESS -> DEAD（非再送）

## 5. 状態遷移の禁止事項
- posted の journal を更新する mutation は禁止（reversed を使う）
- closed の order に shipment/invoice を追加する mutation は禁止（再オープンは新規フロー）

## 6. ASCII 状態図（Outbox）
PENDING
  |
  v
IN_PROGRESS ---retry---> PENDING
  |
  +----success----> DONE
  |
  +----terminal---> DEAD


============================================================
ERP ORGANIZATION MODEL (CANONICAL)
============================================================

# ERP ORGANIZATION MODEL (CANONICAL)
status: CANONICAL
scope: ERP
note: 人間ユーザーもUIを使う。AI社員は「外部から成果/申請を持ち込む存在」であり、ERP配下ではない。

## 1. 主体（Actor）
- Human User: ERP UI を直接操作する
- ERP Service Account: バッチ/内部処理
- AI Employee (external): INTERFACE_EVENT を通じて成果・申請を流し込む（ERPの内部主体ではない）

## 2. 組織階層（標準）
Company
  -> Division
      -> Department
          -> Team
              -> Person

## 3. 権限設計の原則
- 権限は Role Based（役割） + Scope（対象範囲）で決める
- 重要操作は approval ドメインにより追加ガードされる

## 4. 標準ロール（例）
- sales_staff
- sales_manager
- purchaser
- inventory_manager
- accountant
- finance_manager
- hr_manager
- legal_reviewer
- admin

## 5. 承認ライン（概念）
Requestor -> Approver -> (optional) Final Approver

## 6. AI Employee の扱い（誤解回避の正本）
- AI Employee は Civilization 側の主体
- ERPへは「申請」または「成果値」をイベントとして送る
- ERPは受け取ったINTERFACE_EVENTを、approval/各ドメインの正規フローに載せるだけ


============================================================
ERP ACCOUNTING MODEL (CANONICAL)
============================================================

# ERP ACCOUNTING MODEL (CANONICAL)
status: CANONICAL
scope: accounting + finance
truth_source: accounting

## 1. 会計の基本方針
- 仕訳（journal）を真実の一次ソースとする
- 仕訳は immutable（修正禁止）。訂正は reversal（逆仕訳）で行う
- 売上認識は revenue_recognition_candidate -> posted の二段階で確定

## 2. 主要エンティティ（概念）
- ChartOfAccounts（勘定科目）
- JournalCandidate（候補）
- JournalDraft（下書き）
- JournalEntry（確定/posted）
- Invoice / Payment（補助元帳）
- Period（会計期間）
- Closing（締め）

## 3. 代表フロー（ASCII）
[Sales] -> invoice_issued
          |
          v
  revenue_recognition_candidate
          |
          v
 journal_candidate -> journal_draft -> journal_posted
          |
          v
  financial_statements

## 4. ガード（必須）
- posted後の更新禁止
- 期間締め後の過去期更新禁止（調整仕訳のみ別フロー）
- 金額の符号規約統一（debit/credit）

## 5. イベント（例）
accounting.journal_candidate_created
accounting.journal_draft_created
accounting.journal_posted
finance.payment_executed


============================================================
ERP MASTER DATA MODEL (CANONICAL)
============================================================

# ERP MASTER DATA MODEL (CANONICAL)
status: CANONICAL
scope: cross-domain

## 1. マスタの分類
- Party Master: customer / supplier / employee
- Product Master: item / sku / category / price_rule
- Org Master: company / department / cost_center
- Accounting Master: chart_of_accounts / tax_rule
- Asset Master: fixed_asset / location

## 2. マスタの原則
- 参照は多ドメインから可能
- 更新（mutation）は「所有ドメイン」だけが行う
- 他ドメインは DOMAIN_EVENT を購読してローカル参照用投影を作る（将来対応）

## 3. 所有ドメイン（正本）
- customer: crm
- supplier: purchase
- employee/org: hr
- product/sku: inventory（または manufacturing、最終はERP側の設計で確定）
- chart_of_accounts: accounting
- fixed_asset: asset

## 4. マスタ同期の最小要件
- id は不変
- code は変更可能（履歴保持）
- effective_from / effective_to を推奨（時点参照）


============================================================
ERP WORKFLOW MODEL (CANONICAL)
============================================================

# ERP WORKFLOW MODEL (CANONICAL)
status: CANONICAL
scope: approval + cross-domain

## 1. 目的
- 高リスク操作を、必ず承認チェーンに通す
- AI/人間の起票を同一の承認モデルで扱う

## 2. 申請の種類（例）
- expense_claim（旅費交通費）
- vendor_registration（取引先登録）
- high_value_purchase（高額購買）
- journal_posting（重要仕訳）
- master_data_change（マスタ変更）

## 3. ステート（正本）
draft -> submitted -> approved -> applied -> closed
                 \-> rejected -> closed

## 4. ASCII 図
[Requestor]
   |
   v
 draft -> submitted -----> approved -----> applied -----> closed
            |                |
            +----rejected----+----(reject)-> closed

## 5. 境界
- approval は「各ドメインの代わりに更新しない」
- approval の責務は “許可” と “監査ログ”
- 実更新は各ドメインが command を受けて実行（approved の証跡を検証）


============================================================
ERP INTEGRATION BOUNDARY (CANONICAL)
============================================================

# ERP INTEGRATION BOUNDARY (CANONICAL)
status: CANONICAL
scope: ERP external integration
critical: 誤解防止（Civilizationは配下ではない / ERPも配下ではない）

## 1. 並列システム原則
- Civilization（仮想文明）と ERP（現実企業システム）は並列
- 従属関係は持たない

## 2. 連携はイベントのみ
許可される経路（正本）:

Civilization (AI Employees / business apps)
  -> Event Bridge
     -> ERP (INTERFACE_EVENT intake)
        -> approval / domain flows

ERP -> Civilization も INTERFACE_EVENT のみ（必要時）

## 3. 禁止事項
- 直接DB接続での相互更新
- cross-domain mutation の外部版（外部が domain state を直更新）
- 署名・schema_hash・version 不備のイベント受理

## 4. インターフェースイベント最小必須
- event_id
- event_type
- event_version
- schema_hash
- signature
- occurred_at
- payload

## 5. 誤解回避ラベル（文書内統一表記）
- Civilization Business Schema = “文明側アプリ置き場”
- ERP Business Data = “ERP domains (sales/purchase/...)”
※ “business=ERPデータ” は禁止表現


============================================================
ERP DATA LIFECYCLE (CANONICAL)
============================================================

# ERP DATA LIFECYCLE (CANONICAL)
status: CANONICAL
scope: ERP data governance

## 1. ライフサイクル段階
Create -> Validate -> Approve(optional) -> Post/Apply -> Archive -> (Legal Hold) -> Purge(optional)

## 2. データ種別ごとの原則
- financial records: 原則 purge しない（法令/監査）
- personal data: 保持期間を定義し purge 可能（法令順守）
- logs/events: 改ざん禁止、保持期間は別途定義

## 3. オフラインデータ
- SQLiteは「実行と一時保管」
- 正本は Supabase PostgreSQL 側（ただし offline-first の整合を優先）
- outbox が DONE になるまで “未同期” として扱う

## 4. ASCII 図（データ循環）
UI/Command
  -> SQLite commit
     -> Outbox (PENDING->DONE)
        -> Supabase (domain tables)
           -> DOMAIN_EVENT
              -> (optional) INTERFACE_EVENT


============================================================
ERP DISASTER RECOVERY MODEL (CANONICAL)
============================================================

# ERP DISASTER RECOVERY MODEL (CANONICAL)
status: CANONICAL
scope: ERP runtime + sync
priority: 現状優先（オフラインSQLiteを最優先に守る）

## 1. 想定障害
- 端末故障（SQLite喪失）
- ネットワーク断（長期）
- Supabase障害（DB/Edge）
- 二重送信/整合崩れ

## 2. 基本方針
- offline-first: ローカルの作業を失わない
- outbox で再送可能にする
- 不整合は “再計算/再同期” できる形で保管する

## 3. 復旧手順（最小）
### A) 端末は生きている（一般）
1) outbox の PENDING / IN_PROGRESS を確認
2) ネット復帰後、再送（backoff付き）
3) DONE を確認
4) remote 反映を監査ログで確認

### B) 端末喪失（最悪）
1) 直近バックアップから SQLite を復元（推奨: 定期export）
2) outbox を再送
3) 409（重複）を “成功” 扱い（冪等）
4) 差分監査（帳票/仕訳）

## 4. ASCII 図（障害点と復旧）
[UI] -> [SQLite] -> [Outbox] -> [Network] -> [Supabase]
          ^           ^
          |           |
      backup/restore  retry/backoff

## 5. 終端失敗（DEAD）の扱い
- DEAD は自動復旧しない
- last_error を起点に手動対応
- 手動で replay する場合は “新イベント” として再起票（監査のため）

