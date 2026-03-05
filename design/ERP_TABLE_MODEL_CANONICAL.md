# ERP TABLE MODEL (CANONICAL)

Database structure follows Domain Driven Design.

Rule:

Domain = Schema

Examples:

sales.order
sales.order_line

purchase.purchase_order
purchase.purchase_order_line

inventory.stock
inventory.stock_movement

accounting.journal
accounting.journal_line

hr.employee

project.project

Rules:

- Each table belongs to exactly one domain
- Cross-domain foreign keys discouraged
- Cross-domain communication must occur via events
