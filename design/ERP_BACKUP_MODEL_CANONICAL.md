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
