
============================================================

ERP BUSINESS FLOW CANONICAL

ERP業務フロー設計 正本

============================================================

version: 1.0
status: canonical
scope: ERP Core
integration: CivilizationOS

---

1 ERP 全体構造

ERPは以下のドメインで構成される

Customer
Sales
Inventory
Purchase
Accounting
HR
Workflow
Audit
Integration

---

2 ERPメインフロー

ERPの中心フロー

Customer
↓
Sales
↓
Inventory
↓
Shipment
↓
Invoice
↓
Payment
↓
Accounting

---

3 Salesフロー

顧客 → 受注 → 出荷 → 請求

customer
↓
sales_order
↓
sales_order_item
↓
shipment
↓
invoice

Command

sales_order.create
sales_order.confirm
shipment.create
invoice.issue

Event

sales_order_created
shipment_created
invoice_issued

---

4 Inventoryフロー

商品 → 在庫 → 引当 → 移動

product
↓
stock
↓
stock_reservation
↓
stock_movement

Command

inventory.reserve
inventory.release
inventory.adjust

Event

stock_reserved
stock_released
stock_moved

---

5 Purchaseフロー

仕入先 → 発注 → 入庫 → 請求

supplier
↓
purchase_order
↓
goods_receipt
↓
supplier_invoice

Command

purchase_order.create
goods_receipt.register

Event

purchase_order_created
goods_received

---

6 Accountingフロー

請求 → 仕訳 → 台帳

invoice
↓
journal
↓
journal_entry
↓
ledger

Command

journal.post
payment.register

Event

journal_posted
payment_received

---

7 Expenseフロー（Civilization連携）

Civilization
↓
expense_request
↓
workflow_approval
↓
erp_expense
↓
accounting_journal

Command

expense.submit
expense.approve
expense.reject

Event

expense_requested
expense_approved
expense_rejected

---

8 Workflowフロー

申請
↓
承認
↓
処理

workflow_request
↓
workflow_step
↓
workflow_result

---

9 ERP → Civilization イベント連携

ERP内部

domain_event
↓
event_bridge
↓
interface_event

Civilization

business.event
AI社員評価
文明シミュレーション

---

10 ERPイベント設計

ERPイベントは以下構造

domain_event

event_id
domain
event_type
payload
occurred_at

---

11 ERP同期設計（Outbox）

ERPはオフライン対応

command
↓
local_outbox
↓
sync_worker
↓
erp_database

---

12 ERP設計レイヤ

Layer1
Business Flow

Layer2
Domain Model

Layer3
Command Model

Layer4
Event Model

Layer5
Database Schema

---

13 Civilization連携ポイント

Civilization → ERP

expense_request
travel_request
business_application

ERP → Civilization

sales_result
ai_employee_score
business_event

---

14 ERP設計完成図

Business Flow
↓
Domain Model
↓
Command
↓
Event
↓
Database

---

END

============================================================

