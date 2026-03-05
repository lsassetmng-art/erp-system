# ERP STATE MACHINE (CANONICAL)

Order lifecycle

draft
  │
  ▼
confirmed
  │
  ▼
shipped
  │
  ▼
invoiced
  │
  ▼
closed

Cancel paths

draft ──► cancelled
confirmed ──► cancelled


Purchase lifecycle

requested
  │
  ▼
approved
  │
  ▼
ordered
  │
  ▼
received
  │
  ▼
closed


Journal lifecycle

candidate
  │
  ▼
draft
  │
  ▼
posted
