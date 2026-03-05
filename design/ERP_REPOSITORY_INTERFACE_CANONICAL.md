# ERP REPOSITORY INTERFACE (CANONICAL)

Purpose
Define repository layer between Domain and Database.

============================================================
ROLE OF REPOSITORY
============================================================

Repository abstracts database access.

Domain logic must not directly access database.

Domain interacts only with repository interfaces.


============================================================
ARCHITECTURE POSITION
============================================================

Domain
   │
   ▼
Repository Interface
   │
   ▼
Repository Implementation
   │
   ▼
Database


============================================================
REPOSITORY TYPES
============================================================

OrderRepository
InventoryRepository
JournalRepository
EmployeeRepository
AssetRepository


============================================================
REPOSITORY OPERATIONS
============================================================

Save(entity)

FindById(id)

FindByCondition(condition)

Delete(id)


============================================================
DDD PRINCIPLE
============================================================

Repository returns aggregates.

Repository must not return raw database rows.


============================================================
ERP IMPLEMENTATION MODEL
============================================================

Domain Layer
   │
   ▼
Repository Interface

Infrastructure Layer
   │
   ▼
PostgreSQL Repository

Android Runtime
   │
   ▼
SQLite Repository


============================================================
OFFLINE SUPPORT
============================================================

Android

Domain
   │
   ▼
SQLite Repository
   │
   ▼
Local Transaction
   │
   ▼
Outbox


============================================================
REPOSITORY RULES
============================================================

Repository must not contain business logic.

Repository responsibility:

Persistence only.

