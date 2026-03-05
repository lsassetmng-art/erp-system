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
