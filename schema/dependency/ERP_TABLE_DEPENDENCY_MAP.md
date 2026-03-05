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
