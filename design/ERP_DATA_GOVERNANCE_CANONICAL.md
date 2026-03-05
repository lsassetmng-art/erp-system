# ====================================================
# ERP DATA GOVERNANCE CANONICAL
# ====================================================

Purpose
ERPデータ統治ルール

----------------------------------
Data Ownership
----------------------------------

sales_customer
owner: sales department

sales_order
owner: sales department

inventory_product
owner: logistics department

inventory_stock
owner: logistics department

accounting_journal
owner: finance department

accounting_entry
owner: finance department

audit_log
owner: internal audit

----------------------------------
Source of Truth
----------------------------------

Customer master → ERP

Product master → ERP

Inventory quantity → ERP

Accounting ledger → ERP

Employee data → HR system

----------------------------------
Data Lifecycle
----------------------------------

sales_order

draft
↓
confirmed
↓
shipped
↓
invoiced
↓
paid

----------------------------------
Data Retention
----------------------------------

invoice → 10 years

journal → 10 years

audit_log → permanent

----------------------------------
Audit Compliance
----------------------------------

All accounting records immutable

Audit logs append only

Financial transactions must be traceable
