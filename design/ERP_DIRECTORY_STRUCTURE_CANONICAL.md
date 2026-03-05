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
