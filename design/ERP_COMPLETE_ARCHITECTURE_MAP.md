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
