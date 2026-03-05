# ERP AGGREGATE MODEL (CANONICAL / IDEAL TARGET)
status: CANONICAL
owner: Boss
basis: ideal target model (not limited to current tables)
rule: Domain = Schema

============================================================
0. AGGREGATE PRINCIPLES
============================================================

Aggregate = unit of consistency (invariants).
Aggregate Root = the only entry point for mutation.

Rules
- Commands mutate only Aggregate Root.
- Non-root entities are modified only through Root methods.
- Cross-domain mutation is prohibited.
- Cross-domain collaboration happens via DOMAIN_EVENT.
- Accounting truth is append-only: corrections create new entries.

Repository rule
- Repository loads/saves aggregates (not raw rows).
- One repository per aggregate root.

Event rule
- Root emits DOMAIN_EVENT after successful mutation.
- Events are immutable and versioned.

Locking rule
- Optimistic concurrency on Aggregate Root (version).
- Conflict => retry from latest state.

============================================================
1. SALES DOMAIN (sales)
============================================================

Aggregate: Quote
- Root: Quote
- Entities: QuoteLine
- Invariants
  - Quote must have at least one line to be issued
  - Currency fixed per Quote
- Typical commands
  - CreateQuote, AddQuoteLine, IssueQuote, ExpireQuote
- Events
  - sales.quote_created, sales.quote_issued, sales.quote_expired

Aggregate: Order
- Root: Order
- Entities: OrderLine, ShippingInfo
- Value objects: Money, Address, Tax, Discount
- Invariants
  - Order total = sum(lines) - discounts + tax
  - Cannot ship before confirmed
  - Cannot close before invoiced (or cancelled)
- Typical commands
  - CreateOrder, ConfirmOrder, CancelOrder, RegisterShipment
- Events
  - sales.order_created, sales.order_confirmed, sales.order_cancelled, sales.shipment_registered

Aggregate: Invoice
- Root: Invoice
- Entities: InvoiceLine
- Invariants
  - Invoice references exactly one Order (or one BillingGroup rule)
  - Invoice cannot be modified after issued (append-only adjustments)
- Typical commands
  - IssueInvoice, VoidInvoice (creates reversal), ApplyCreditNote
- Events
  - sales.invoice_issued, sales.invoice_voided, sales.credit_note_applied

============================================================
2. PURCHASE DOMAIN (purchase)
============================================================

Aggregate: PurchaseRequest
- Root: PurchaseRequest
- Entities: PurchaseRequestLine
- Invariants
  - Approval required above thresholds
  - Must be approved before converting to PO
- Commands
  - CreatePurchaseRequest, SubmitPurchaseRequest, ApprovePurchaseRequest, RejectPurchaseRequest
- Events
  - purchase.request_created, purchase.request_submitted, approval.approved, approval.rejected

Aggregate: PurchaseOrder
- Root: PurchaseOrder
- Entities: PurchaseOrderLine, SupplierRef
- Invariants
  - PO must reference approved request (policy-dependent)
  - Cannot receive before issued
- Commands
  - IssuePurchaseOrder, CancelPurchaseOrder, AmendPurchaseOrder (versioned)
- Events
  - purchase.order_issued, purchase.order_cancelled, purchase.order_amended

Aggregate: SupplierInvoice
- Root: SupplierInvoice
- Entities: SupplierInvoiceLine
- Invariants
  - 3-way match policy: PO + Receipt + Invoice (configurable)
- Commands
  - RegisterSupplierInvoice, MatchSupplierInvoice, ApprovePayment
- Events
  - purchase.supplier_invoice_registered, purchase.supplier_invoice_matched, finance.payment_approved

============================================================
3. INVENTORY DOMAIN (inventory)
============================================================

Aggregate: Item (Catalog)
- Root: Item
- Entities: ItemUom, ItemAttribute
- Invariants
  - SKU unique
- Commands
  - CreateItem, UpdateItemAttributes, RetireItem
- Events
  - inventory.item_created, inventory.item_updated, inventory.item_retired

Aggregate: Stock
- Root: Stock (by item_id + location_id)
- Entities: StockLot (optional), Reservation (optional)
- Invariants
  - On-hand cannot go negative unless policy allows
  - Reservation cannot exceed available
- Commands
  - ReserveStock, ReleaseReservation, AdjustStock
- Events
  - inventory.stock_reserved, inventory.reservation_released, inventory.stock_adjusted

Aggregate: StockMovement
- Root: StockMovement
- Entities: MovementLine
- Invariants
  - Movement is balanced (from/to)
  - Posted movement is immutable
- Commands
  - CreateStockMovement, PostStockMovement, CancelStockMovement
- Events
  - inventory.stock_movement_created, inventory.stock_moved, inventory.stock_movement_cancelled

Aggregate: Warehouse
- Root: Warehouse
- Entities: Location, Bin
- Invariants
  - Location hierarchy valid
- Commands
  - CreateWarehouse, AddLocation, DeactivateLocation
- Events
  - inventory.warehouse_created, inventory.location_added, inventory.location_deactivated

============================================================
4. ACCOUNTING DOMAIN (accounting)
============================================================

Aggregate: Journal
- Root: Journal
- Entities: JournalLine
- Invariants
  - Debit sum == Credit sum
  - Posted journal immutable (reversal via new journal)
- Commands
  - CreateJournalCandidate, DraftJournal, PostJournal, ReverseJournal
- Events
  - accounting.journal_candidate_created, accounting.journal_drafted, accounting.journal_posted, accounting.journal_reversed

Aggregate: ChartOfAccounts
- Root: Account
- Entities: none or AccountAlias
- Invariants
  - Account code unique
  - Account type consistent
- Commands
  - CreateAccount, DisableAccount, AddAlias
- Events
  - accounting.account_created, accounting.account_disabled, accounting.account_alias_added

Aggregate: FinancialPeriod
- Root: Period
- Entities: none
- Invariants
  - Closed period cannot accept postings
- Commands
  - OpenPeriod, ClosePeriod, ReopenPeriod (restricted)
- Events
  - accounting.period_opened, accounting.period_closed, accounting.period_reopened

Aggregate: RevenueRecognition
- Root: RevenueSchedule
- Entities: RevenueScheduleLine
- Invariants
  - Recognized <= Total
- Commands
  - CreateRevenueSchedule, RecognizeRevenue, AdjustSchedule
- Events
  - accounting.revenue_schedule_created, accounting.revenue_recognized, accounting.revenue_schedule_adjusted

============================================================
5. FINANCE DOMAIN (finance)
============================================================

Aggregate: Payment
- Root: Payment
- Entities: PaymentLine
- Invariants
  - Payment must reference approved payable
  - Cannot settle more than remaining amount
- Commands
  - InitiatePayment, ApprovePayment, ExecutePayment, CancelPayment
- Events
  - finance.payment_initiated, finance.payment_approved, finance.payment_executed, finance.payment_cancelled

Aggregate: CashAccount
- Root: CashAccount
- Entities: BankAccountRef
- Invariants
  - Balance derived from ledger (or reconciled snapshots)
- Commands
  - RegisterBankAccount, Reconcile, FreezeAccount
- Events
  - finance.bank_account_registered, finance.reconciled, finance.account_frozen

============================================================
6. HR DOMAIN (hr)
============================================================

Aggregate: Employee
- Root: Employee
- Entities: Assignment, Skill, RoleBinding
- Invariants
  - Active assignment <= 1 primary per time
- Commands
  - CreateEmployee, AssignEmployee, ChangeRole, DeactivateEmployee
- Events
  - hr.employee_created, hr.employee_assigned, hr.role_changed, hr.employee_deactivated

Aggregate: Payroll
- Root: PayrollRun
- Entities: PayrollLine
- Invariants
  - Approved payroll immutable
- Commands
  - CreatePayrollRun, ApprovePayrollRun, ExportPayroll
- Events
  - hr.payroll_run_created, hr.payroll_run_approved, hr.payroll_exported

============================================================
7. MANUFACTURING DOMAIN (manufacturing)
============================================================

Aggregate: BOM
- Root: BOM
- Entities: BOMLine
- Invariants
  - Active BOM has valid components
- Commands
  - CreateBOM, ActivateBOM, ReviseBOM
- Events
  - manufacturing.bom_created, manufacturing.bom_activated, manufacturing.bom_revised

Aggregate: WorkOrder
- Root: WorkOrder
- Entities: Operation, Consumption, Production
- Invariants
  - Cannot complete without produced quantity
- Commands
  - CreateWorkOrder, StartWorkOrder, ReportProduction, CompleteWorkOrder, CancelWorkOrder
- Events
  - manufacturing.work_order_created, manufacturing.work_order_started, manufacturing.production_reported, manufacturing.work_order_completed

============================================================
8. CRM DOMAIN (crm)
============================================================

Aggregate: Customer
- Root: Customer
- Entities: Contact, AddressBook
- Invariants
  - Customer code unique (if used)
- Commands
  - CreateCustomer, UpdateCustomer, DeactivateCustomer
- Events
  - crm.customer_created, crm.customer_updated, crm.customer_deactivated

Aggregate: Opportunity
- Root: Opportunity
- Entities: StageHistory
- Invariants
  - Stage transitions follow rules
- Commands
  - CreateOpportunity, MoveStage, CloseWon, CloseLost
- Events
  - crm.opportunity_created, crm.stage_moved, crm.opportunity_won, crm.opportunity_lost

============================================================
9. APPROVAL DOMAIN (approval)
============================================================

Aggregate: ApprovalRequest
- Root: ApprovalRequest
- Entities: ApprovalStep, DecisionLog
- Invariants
  - Decision must match workflow policy
  - Final decision immutable
- Commands
  - RequestApproval, Approve, Reject, Escalate, CancelApproval
- Events
  - approval.requested, approval.approved, approval.rejected, approval.escalated, approval.cancelled

Note
- Approval authorizes actions; domains still apply their own commands.
- Approval does not directly mutate other domains.

============================================================
10. PLANNING DOMAIN (planning)
============================================================

Aggregate: DemandPlan
- Root: DemandPlan
- Entities: DemandLine
- Invariants
  - Frozen plan cannot be modified
- Commands
  - CreateDemandPlan, FreezeDemandPlan, ReviseDemandPlan
- Events
  - planning.demand_plan_created, planning.demand_plan_frozen, planning.demand_plan_revised

Aggregate: SupplyPlan
- Root: SupplyPlan
- Entities: SupplyLine
- Invariants
  - Supply references feasible sources
- Commands
  - CreateSupplyPlan, FreezeSupplyPlan, ReviseSupplyPlan
- Events
  - planning.supply_plan_created, planning.supply_plan_frozen, planning.supply_plan_revised

============================================================
11. STRATEGY DOMAIN (strategy)
============================================================

Aggregate: KPI
- Root: KPI
- Entities: Target, Measurement
- Invariants
  - KPI code unique
- Commands
  - CreateKPI, SetTarget, RecordMeasurement
- Events
  - strategy.kpi_created, strategy.target_set, strategy.measurement_recorded

Aggregate: Initiative
- Root: Initiative
- Entities: Milestone
- Invariants
  - Initiative has owner + timeframe
- Commands
  - CreateInitiative, UpdateMilestone, CloseInitiative
- Events
  - strategy.initiative_created, strategy.milestone_updated, strategy.initiative_closed

============================================================
12. PROJECT DOMAIN (project)
============================================================

Aggregate: Project
- Root: Project
- Entities: Task, Budget, CostEntry
- Invariants
  - Closed project immutable (except reporting)
- Commands
  - CreateProject, AddTask, RecordCost, CloseProject
- Events
  - project.project_created, project.task_added, project.cost_recorded, project.project_closed

============================================================
13. ASSET DOMAIN (asset)
============================================================

Aggregate: FixedAsset
- Root: FixedAsset
- Entities: DepreciationSchedule, MaintenanceRecord
- Invariants
  - Depreciation entries append-only
- Commands
  - RegisterAsset, StartDepreciation, RecordMaintenance, RetireAsset
- Events
  - asset.asset_registered, asset.depreciation_started, asset.maintenance_recorded, asset.asset_retired

============================================================
14. QUALITY DOMAIN (quality)
============================================================

Aggregate: Inspection
- Root: Inspection
- Entities: InspectionLine
- Invariants
  - Result cannot be changed after finalized
- Commands
  - CreateInspection, RecordResult, FinalizeInspection
- Events
  - quality.inspection_created, quality.result_recorded, quality.inspection_finalized

Aggregate: Nonconformance
- Root: Nonconformance
- Entities: CorrectiveAction
- Invariants
  - Closed nonconformance immutable
- Commands
  - CreateNonconformance, AssignAction, CloseNonconformance
- Events
  - quality.nonconformance_created, quality.action_assigned, quality.nonconformance_closed

============================================================
15. LEGAL DOMAIN (legal)
============================================================

Aggregate: Contract
- Root: Contract
- Entities: Clause, AttachmentRef
- Invariants
  - Signed contract immutable; amendments create new version
- Commands
  - DraftContract, SignContract, AmendContract, TerminateContract
- Events
  - legal.contract_drafted, legal.contract_signed, legal.contract_amended, legal.contract_terminated

Aggregate: ComplianceCase
- Root: ComplianceCase
- Entities: Evidence, Decision
- Invariants
  - Closed case immutable
- Commands
  - OpenCase, AddEvidence, CloseCase
- Events
  - legal.case_opened, legal.evidence_added, legal.case_closed

============================================================
16. AGGREGATE INDEX (QUICK LIST)
============================================================

sales: Quote, Order, Invoice
purchase: PurchaseRequest, PurchaseOrder, SupplierInvoice
inventory: Item, Stock, StockMovement, Warehouse
accounting: Journal, ChartOfAccounts, FinancialPeriod, RevenueRecognition
finance: Payment, CashAccount
hr: Employee, PayrollRun
manufacturing: BOM, WorkOrder
crm: Customer, Opportunity
approval: ApprovalRequest
planning: DemandPlan, SupplyPlan
strategy: KPI, Initiative
project: Project
asset: FixedAsset
quality: Inspection, Nonconformance
legal: Contract, ComplianceCase

