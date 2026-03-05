# ERP FAILURE MODEL (CANONICAL)

Failure handling model

Command
   │
   ▼
Apply
   │
   ├─ success
   │
   ▼
complete

   └─ failure
        │
        ▼
      retry
        │
        ├─ success
        │
        ▼
      complete

        └─ failure
             │
             ▼
         dead queue

Failure strategy

retry transient errors
store permanent failures
manual recovery possible
