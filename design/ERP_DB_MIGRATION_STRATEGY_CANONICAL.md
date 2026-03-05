# ERP DB MIGRATION STRATEGY (CANONICAL)

============================================================
PURPOSE
============================================================

Define safe database evolution rules for ERP.

ERP contains hundreds of tables across multiple domains.
Database changes must be controlled and traceable.

Migration guarantees:

- schema evolution safety
- backward compatibility
- audit trace
- zero data loss


============================================================
MIGRATION PRINCIPLES
============================================================

1. Never break production schema directly.

2. All schema changes must use migration scripts.

3. Migrations are immutable.

4. Migrations must be versioned.

5. Rollback must be possible.


============================================================
MIGRATION DIRECTORY STRUCTURE
============================================================

erp-system/
 └ schema
     └ migrations
         001_init_schema.sql
         002_add_sales_tables.sql
         003_inventory_adjustment.sql
         ...


============================================================
MIGRATION VERSION RULE
============================================================

Sequential numbering.

Example:

001
002
003

or timestamp based

20260305_01
20260305_02


============================================================
SAFE CHANGE TYPES
============================================================

Allowed migrations:

add table
add column
add index
add constraint

These are backward compatible.


============================================================
CONTROLLED CHANGE TYPES
============================================================

Require careful rollout:

rename column
rename table
modify data type
drop column

Procedure:

1. create new column
2. backfill data
3. update application
4. remove old column


============================================================
FORBIDDEN CHANGES
============================================================

Direct destructive change:

DROP TABLE
DROP COLUMN (without migration)
ALTER PRIMARY KEY
Changing accounting tables without approval


============================================================
FINANCIAL DATA PROTECTION
============================================================

Tables under accounting domain are immutable.

Examples:

accounting.journal
accounting.ledger

Rules:

No update
No delete

Only reversal entries allowed.


============================================================
MIGRATION EXECUTION FLOW
============================================================

Developer
 ↓
Migration script created
 ↓
Review
 ↓
Staging migration
 ↓
Production migration


============================================================
ROLLBACK STRATEGY
============================================================

Rollback types:

1. automatic rollback
2. manual rollback
3. data recovery

Migration scripts should include:

down migration (optional)


============================================================
AUDIT TRAIL
============================================================

All migrations logged.

Table:

system.schema_migration_log

Fields:

migration_id
executed_at
executed_by
checksum


============================================================
OFFLINE CLIENT COMPATIBILITY
============================================================

ERP uses offline SQLite.

Migration must maintain compatibility with:

mobile clients
edge nodes
sync layer

Version negotiation required.


============================================================
LONG TERM EVOLUTION
============================================================

ERP schema evolves with business.

Migration strategy ensures:

stable core tables
safe domain expansion
controlled schema growth


END OF ERP DB MIGRATION STRATEGY
