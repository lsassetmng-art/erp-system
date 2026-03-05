# ERP APPROVAL MODEL (CANONICAL)

Approval is a dedicated domain.

Approval does NOT mutate other domains.
It authorizes commands.

Flow:

Domain Action Requested
        │
        ▼
Approval Request Created
        │
        ▼
Policy Evaluation
        │
        ▼
Approver Decision

approved ──► domain command allowed

rejected ──► domain command denied


Example policies

High value transaction
   sales_manager
   accounting_manager

Journal reversal
   accounting_manager

Vendor creation
   procurement_lead
   legal
