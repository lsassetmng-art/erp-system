# ERP OBSERVABILITY MODEL (CANONICAL)

Purpose
- Make ERP diagnosable in production.

Three pillars
1) Logs
2) Metrics
3) Traces

Minimum metrics
- outbox_queue_length
- sync_ack_latency_p50/p95
- domain_event_dispatch_rate
- dead_letter_count
- db_error_rate

Logging rules
- JSON logs (stage, correlation_id, run_id)
- No secrets in logs
- Include error_code for failures

Tracing (optional)
- correlation_id flows through command -> apply -> events -> projections
