# ====================================================
# ERP DOMAIN MAP CANONICAL
# ====================================================

ERP Domain Relationship

----------------------------------------------------
Core Flow
----------------------------------------------------

Customer
   ↓
Sales
   ↓
Inventory
   ↓
Accounting

----------------------------------------------------
Support Domains
----------------------------------------------------

Purchase → Inventory

Workflow → Approval

Audit → Logging

Integration → External Systems

----------------------------------------------------
Access Layer
----------------------------------------------------

Human UI
AI Employees
External Integration

   ↓

Command API

   ↓

ERP Domains

----------------------------------------------------
ERP Domains
----------------------------------------------------

Sales
Inventory
Accounting
Purchase
Workflow
Audit
Integration

----------------------------------------------------
Event System
----------------------------------------------------

Domain Event
Interface Event
Event Bridge

----------------------------------------------------
Architecture Overview
----------------------------------------------------

Human UI
AI Employees
External System

   ↓

Command Layer

   ↓

ERP Domain Layer

   ↓

Database

   ↓

Event System

