# ERP DATA RETENTION POLICY (CANONICAL)

Purpose
- Define how long to keep each data class.
- Maintain audit/compliance requirements.

Principles
- Financial records: non-destructive (append-only), long retention.
- Audit logs: tamper-evident, retention aligned with compliance.
- PII: minimize, protect, and retain only as required.

Recommended retention (baseline)
- Accounting posted journals: permanent (or >= 10 years)
- Invoices / tax evidence: >= 10 years (jurisdiction dependent)
- Approval logs: >= 7 years
- Command/event logs: >= 3-7 years (depending on storage strategy)
- Security logs: >= 1-3 years
- Operational metrics: >= 6-12 months (rollups kept longer)
- Temporary sync artifacts: <= 30-90 days

Deletion rule
- Prefer logical archive / anonymization over deletion.
- If deletion is required:
  - record deletion event + reason + actor + timestamp
