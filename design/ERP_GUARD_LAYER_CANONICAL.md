# ERP GUARD LAYER (CANONICAL)

Guard Layer prevents invalid state mutation.

Flow

Command
  │
  ▼
Guard Layer
  │
  ▼
Domain Service

Example rules

inventory stock cannot be negative

journal cannot be modified after posting

high value transactions require approval

financial records cannot be deleted
