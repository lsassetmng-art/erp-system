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
