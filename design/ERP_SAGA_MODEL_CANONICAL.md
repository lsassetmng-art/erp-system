# ERP SAGA MODEL (CANONICAL)

Purpose
- Define cross-domain workflows without cross-domain mutation.

Rule
- Each domain commits ACID locally.
- Cross-domain outcomes are eventually consistent.
- Use compensating actions instead of rollback.

Example Saga: Sales -> Inventory -> Accounting

sales.order_confirmed (event)
   |
   v
inventory.reserve_stock (command)
   |
   +--> success => inventory.stock_reserved (event)
   |                  |
   |                  v
   |            accounting.create_revenue_candidate (command)
   |
   +--> fail => sales.release_order (command) OR sales.cancel_order (command)

Compensation examples
- inventory reservation failed => cancel order or mark as backorder
- accounting posting failed => keep journal_candidate + operator intervention

Saga state tracking (optional)
- saga_id
- saga_type
- status
- current_step
- last_error
