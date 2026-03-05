                             ?column?                              
-------------------------------------------------------------------
 CREATE TABLE accounting.account_dictionary (                     +
   account_type text,                                             +
   note text,                                                     +
   is_active boolean,                                             +
   account_code text,                                             +
   created_by text,                                               +
   created_at timestamp with time zone,                           +
   account_name text,                                             +
   account_dictionary_id uuid                                     +
 );                                                               +
 
 CREATE TABLE accounting.accounting_candidate (                   +
   company_id uuid,                                               +
   amount numeric,                                                +
   status text,                                                   +
   created_at timestamp with time zone,                           +
   source_ref text,                                               +
   currency text,                                                 +
   accounting_candidate_id uuid                                   +
 );                                                               +
 
 CREATE TABLE accounting.invoice_period (                         +
   period_from date,                                              +
   amount numeric,                                                +
   note text,                                                     +
   created_at timestamp with time zone,                           +
   invoice_period_id uuid,                                        +
   invoice_line_id uuid,                                          +
   created_by text,                                               +
   period_to date,                                                +
   period_type text                                               +
 );                                                               +
 
 CREATE TABLE accounting.journal_candidate (                      +
   journal_candidate_id uuid,                                     +
   amount numeric,                                                +
   debit_account text,                                            +
   revenue_bucket text,                                           +
   note text,                                                     +
   created_by text,                                               +
   created_at timestamp with time zone,                           +
   invoice_period_id uuid,                                        +
   credit_account text                                            +
 );                                                               +
 
 CREATE TABLE accounting.journal_draft (                          +
   note text,                                                     +
   source_view text,                                              +
   draft_type text,                                               +
   source_event_id text,                                          +
   source_domain text,                                            +
   generated_at timestamp with time zone,                         +
   company_id uuid,                                               +
   amount numeric,                                                +
   journal_draft_id uuid,                                         +
   occurred_at timestamp with time zone,                          +
   status text,                                                   +
   currency text                                                  +
 );                                                               +
 
 CREATE TABLE accounting.paper_send_fee_journal (                 +
   created_at timestamp with time zone,                           +
   description text,                                              +
   send_history_id bigint,                                        +
   document_type_code text,                                       +
   currency_code text,                                            +
   journal_date date,                                             +
   account_code text,                                             +
   journal_id bigint,                                             +
   fee_amount numeric                                             +
 );                                                               +
 
 CREATE TABLE accounting.revenue_recognition_candidate (          +
   invoice_period_id uuid,                                        +
   target_fiscal_month character,                                 +
   revenue_recognition_candidate_id uuid,                         +
   note text,                                                     +
   created_at timestamp with time zone,                           +
   revenue_bucket text,                                           +
   created_by text                                                +
 );                                                               +
 
 CREATE TABLE accounting.system_control (                         +
   updated_at timestamp with time zone,                           +
   control_key text,                                              +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE accounting.v_paper_send_fee_posting (               +
   currency_code text,                                            +
   company_id uuid,                                               +
   document_type_code text,                                       +
   send_history_id bigint,                                        +
   fee_amount numeric,                                            +
   source_created_at timestamp with time zone                     +
 );                                                               +
 
 CREATE TABLE ai.ai_agent (                                       +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   ai_name text,                                                  +
   is_active boolean,                                             +
   version text                                                   +
 );                                                               +
 
 CREATE TABLE ai.ai_agent_policy_binding (                        +
   ai_name text,                                                  +
   is_active boolean,                                             +
   company_id uuid,                                               +
   policy_set_id bigint,                                          +
   created_at timestamp with time zone,                           +
   effective_from timestamp with time zone                        +
 );                                                               +
 
 CREATE TABLE ai.ai_confidence_state (                            +
   ai_name text,                                                  +
   company_id uuid,                                               +
   confidence numeric,                                            +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ai.ai_decision_log (                                +
   mode USER-DEFINED,                                             +
   risk_after numeric,                                            +
   company_id uuid,                                               +
   decision_id uuid,                                              +
   exit_code integer,                                             +
   confidence_after numeric,                                      +
   risk_before numeric,                                           +
   confidence_before numeric,                                     +
   created_at timestamp with time zone,                           +
   result USER-DEFINED,                                           +
   ai_name text                                                   +
 );                                                               +
 
 CREATE TABLE ai.ai_eval_event (                                  +
   entity_id text,                                                +
   eval_event_id bigint,                                          +
   actual_label text,                                             +
   predicted_label text,                                          +
   entity_type text,                                              +
   payload jsonb,                                                 +
   note text,                                                     +
   company_id uuid,                                               +
   ai_name text,                                                  +
   occurred_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE ai.ai_notification_event (                          +
   created_at timestamp with time zone,                           +
   notification_id bigint,                                        +
   status text,                                                   +
   last_http_status integer,                                      +
   payload_normalized jsonb,                                      +
   channel_type text,                                             +
   quarantined_at timestamp with time zone,                       +
   retry_count integer,                                           +
   locked_at timestamp with time zone,                            +
   company_id uuid,                                               +
   ai_name text,                                                  +
   requires_approval boolean,                                     +
   last_error text,                                               +
   locked_by text,                                                +
   event_type text,                                               +
   next_retry_at timestamp with time zone,                        +
   sent_at timestamp with time zone,                              +
   payload jsonb,                                                 +
   quarantine_reason text                                         +
 );                                                               +
 
 CREATE TABLE ai.ai_policy_set (                                  +
   is_active boolean,                                             +
   policy_set_id bigint,                                          +
   company_id uuid,                                               +
   policy_json jsonb,                                             +
   policy_yaml text,                                              +
   created_at timestamp with time zone,                           +
   name text                                                      +
 );                                                               +
 
 CREATE TABLE ai.ai_risk_state (                                  +
   updated_at timestamp with time zone,                           +
   company_id uuid,                                               +
   risk numeric,                                                  +
   ai_name text                                                   +
 );                                                               +
 
 CREATE TABLE ai.approval_request (                               +
   decided_by uuid,                                               +
   approval_id uuid,                                              +
   company_id uuid,                                               +
   requested_at timestamp with time zone,                         +
   status USER-DEFINED,                                           +
   decided_at timestamp with time zone,                           +
   ai_name text                                                   +
 );                                                               +
 
 CREATE TABLE ai.eval_result (                                    +
   eval_id bigint,                                                +
   run_id text,                                                   +
   score numeric,                                                 +
   verdict text,                                                  +
   policy_key text,                                               +
   detail jsonb,                                                  +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ai.feedback (                                       +
   created_at timestamp with time zone,                           +
   detail jsonb,                                                  +
   feedback_id bigint,                                            +
   run_id text,                                                   +
   verdict text,                                                  +
   message text,                                                  +
   policy_key text                                                +
 );                                                               +
 
 CREATE TABLE ai.notify_config (                                  +
   value jsonb,                                                   +
   key text,                                                      +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ai.policy (                                         +
   self_improvable boolean,                                       +
   updated_at timestamp with time zone,                           +
   is_active boolean,                                             +
   policy_key text,                                               +
   policy_yaml text,                                              +
   version integer,                                               +
   policy_id bigint                                               +
 );                                                               +
 
 CREATE TABLE ai.policy_state (                                   +
   metric text,                                                   +
   policy_set_id bigint,                                          +
   weight numeric,                                                +
   ai_name text,                                                  +
   reason text,                                                   +
   last_seen_at timestamp with time zone,                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ai.v_confidence_risk_history (                      +
   ai_name text,                                                  +
   created_at timestamp with time zone,                           +
   confidence numeric,                                            +
   company_id uuid,                                               +
   risk numeric                                                   +
 );                                                               +
 
 CREATE TABLE ai.v_effective_policy (                             +
   policy_set_id bigint,                                          +
   effective_from timestamp with time zone,                       +
   policy_yaml text,                                              +
   policy_json jsonb,                                             +
   ai_name text,                                                  +
   company_id uuid,                                               +
   name text                                                      +
 );                                                               +
 
 CREATE TABLE ai.v_eval_metrics (                                 +
   recall_ng numeric,                                             +
   fp bigint,                                                     +
   tp bigint,                                                     +
   company_id uuid,                                               +
   bucket_day timestamp with time zone,                           +
   precision_ng numeric,                                          +
   fn bigint,                                                     +
   tn bigint,                                                     +
   total bigint,                                                  +
   ai_name text                                                   +
 );                                                               +
 
 CREATE TABLE ai.v_sla_dashboard (                                +
   ng_streak_5 bigint,                                            +
   total_runs bigint,                                             +
   quarantined integer,                                           +
   bucket timestamp with time zone,                               +
   company_id uuid,                                               +
   ai_name text,                                                  +
   ng_count bigint,                                               +
   ng_rate numeric                                                +
 );                                                               +
 
 CREATE TABLE ai.v_sla_summary (                                  +
   bucket timestamp with time zone,                               +
   total_runs bigint,                                             +
   ng_count bigint,                                               +
   ai_name text,                                                  +
   company_id uuid,                                               +
   ng_rate numeric                                                +
 );                                                               +
 
 CREATE TABLE analytics.ai_apply_audit (                          +
   created_at timestamp with time zone,                           +
   job_id uuid,                                                   +
   before_state jsonb,                                            +
   after_state jsonb,                                             +
   audit_id uuid,                                                 +
   company_id uuid,                                               +
   action_type text,                                              +
   applied_by text                                                +
 );                                                               +
 
 CREATE TABLE analytics.ai_event (                                +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   ai_event_id bigint,                                            +
   status text,                                                   +
   payload jsonb,                                                 +
   is_active boolean,                                             +
   source_id bigint,                                              +
   swept_at timestamp with time zone,                             +
   source_table text,                                             +
   event_type text,                                               +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE analytics.ai_insight_job (                          +
   created_at timestamp with time zone,                           +
   summary_type text,                                             +
   is_applied boolean,                                            +
   proposed_action jsonb,                                         +
   processed_at timestamp with time zone,                         +
   applied_at timestamp with time zone,                           +
   context jsonb,                                                 +
   job_id uuid,                                                   +
   confidence numeric,                                            +
   target_key text,                                               +
   insight_type text,                                             +
   rollback_of uuid,                                              +
   status text,                                                   +
   result_ja text,                                                +
   company_id uuid,                                               +
   applied_by text                                                +
 );                                                               +
 
 CREATE TABLE analytics.ai_job (                                  +
   params jsonb,                                                  +
   requires_approval boolean,                                     +
   last_error text,                                               +
   job_type text,                                                 +
   status text,                                                   +
   created_at timestamp with time zone,                           +
   finished_at timestamp with time zone,                          +
   company_id uuid,                                               +
   ai_job_id bigint,                                              +
   decided_by text,                                               +
   started_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE analytics.ai_job_type_master (                      +
   created_at timestamp with time zone,                           +
   default_requires_approval boolean,                             +
   is_enabled boolean,                                            +
   job_type text,                                                 +
   description text,                                              +
   updated_at timestamp with time zone,                           +
   risk_level text                                                +
 );                                                               +
 
 CREATE TABLE analytics.ai_kill_switch (                          +
   is_enabled boolean,                                            +
   updated_at timestamp with time zone,                           +
   scope text                                                     +
 );                                                               +
 
 CREATE TABLE analytics.ai_module_manifest (                      +
   updated_at timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   scope text,                                                    +
   module_name text,                                              +
   summary text                                                   +
 );                                                               +
 
 CREATE TABLE analytics.ai_rate_limit (                           +
   max_per_min integer,                                           +
   cooldown_sec integer,                                          +
   job_type text,                                                 +
   last_failed_at timestamp with time zone                        +
 );                                                               +
 
 CREATE TABLE analytics.audit_ai_feedback (                       +
   judgement_id bigint,                                           +
   created_at timestamp with time zone,                           +
   comment text,                                                  +
   alert_event_id bigint,                                         +
   feedback_type text,                                            +
   feedback_id bigint                                             +
 );                                                               +
 
 CREATE TABLE analytics.audit_ai_job (                            +
   retry_count integer,                                           +
   last_error text,                                               +
   status text,                                                   +
   created_at timestamp with time zone,                           +
   job_id bigint,                                                 +
   finished_at timestamp with time zone,                          +
   alert_event_id bigint,                                         +
   started_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE analytics.audit_ai_llm_result (                     +
   llm_result_id bigint,                                          +
   alert_event_id bigint,                                         +
   created_at timestamp with time zone,                           +
   model_name text,                                               +
   judgement_json jsonb                                           +
 );                                                               +
 
 CREATE TABLE analytics.audit_alert_ai_judgement (                +
   decided_by text,                                               +
   alert_event_id bigint,                                         +
   judgement_reason text,                                         +
   created_at timestamp with time zone,                           +
   judgement_id bigint,                                           +
   confidence numeric,                                            +
   is_anomaly boolean                                             +
 );                                                               +
 
 CREATE TABLE analytics.audit_alert_event (                       +
   window_end timestamp with time zone,                           +
   company_id uuid,                                               +
   matched_count integer,                                         +
   rule_id bigint,                                                +
   severity integer,                                              +
   created_at timestamp with time zone,                           +
   alert_event_id bigint,                                         +
   window_start timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE analytics.audit_alert_notification (                +
   sent_at timestamp with time zone,                              +
   status text,                                                   +
   alert_event_id bigint,                                         +
   destination text,                                              +
   channel_type text,                                             +
   notification_id bigint,                                        +
   retry_count integer,                                           +
   created_at timestamp with time zone,                           +
   last_error text                                                +
 );                                                               +
 
 CREATE TABLE analytics.audit_alert_rule (                        +
   window_seconds integer,                                        +
   table_name_like text,                                          +
   rule_id bigint,                                                +
   severity_cap integer,                                          +
   threshold_count integer,                                       +
   rule_name text,                                                +
   severity_base integer,                                         +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   is_enabled boolean,                                            +
   actions ARRAY                                                  +
 );                                                               +
 
 CREATE TABLE analytics.fact_metric (                             +
   entity_id text,                                                +
   entity_type text,                                              +
   fact_id bigint,                                                +
   metric_value numeric,                                          +
   metric_code text,                                              +
   metric_date date,                                              +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.notification_queue (                      +
   notification_id bigint,                                        +
   status text,                                                   +
   company_id uuid,                                               +
   payload jsonb,                                                 +
   last_error text,                                               +
   sent_at timestamp with time zone,                              +
   created_at timestamp with time zone,                           +
   destination text,                                              +
   channel text                                                   +
 );                                                               +
 
 CREATE TABLE analytics.sla_breach_event (                        +
   created_at timestamp with time zone,                           +
   domain text,                                                   +
   breach_id uuid,                                                +
   threshold_seconds integer,                                     +
   p90_seconds integer,                                           +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE analytics.sla_definition (                          +
   domain text,                                                   +
   severity text,                                                 +
   threshold_seconds integer                                      +
 );                                                               +
 
 CREATE TABLE analytics.sla_escalation_target (                   +
   destination text,                                              +
   channel_type text,                                             +
   domain text,                                                   +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE analytics.v_accounting_daily_summary (              +
   day date,                                                      +
   company_id uuid,                                               +
   event_cnt bigint,                                              +
   total_quantity numeric                                         +
 );                                                               +
 
 CREATE TABLE analytics.v_accounting_event_read (                 +
   shipment_line_id uuid,                                         +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   event_id uuid,                                                 +
   event_type text,                                               +
   event_at timestamp with time zone,                             +
   company_id uuid,                                               +
   quantity numeric                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_accounting_journal_draft_read (         +
   domain text,                                                   +
   approval_status text,                                          +
   detected_at timestamp with time zone,                          +
   draft_journal_type text,                                       +
   source_request_id uuid,                                        +
   severity text,                                                 +
   entity_type text,                                              +
   draft_status text,                                             +
   entity_id text,                                                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_accounting_journal_kpi_daily (          +
   day date,                                                      +
   draft_cnt bigint,                                              +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_accounting_pending_candidate (          +
   company_id uuid,                                               +
   event_at timestamp with time zone,                             +
   item_id uuid,                                                  +
   note text,                                                     +
   candidate_id uuid,                                             +
   quantity numeric,                                              +
   shipment_line_id uuid                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_admin_alert_review (                    +
   window_start timestamp with time zone,                         +
   confidence numeric,                                            +
   proposed_value jsonb,                                          +
   ai_job_status text,                                            +
   policy_status text,                                            +
   decided_by text,                                               +
   window_end timestamp with time zone,                           +
   policy_key text,                                               +
   company_id uuid,                                               +
   policy_change_id bigint,                                       +
   is_anomaly boolean,                                            +
   severity integer,                                              +
   matched_count integer,                                         +
   policy_created_at timestamp with time zone,                    +
   proposed_action text,                                          +
   alert_event_id bigint,                                         +
   judgement_reason text                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_approval_opt_candidate (             +
   domain text,                                                   +
   schema_name text,                                              +
   approved_count bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_feedback_stats (                     +
   feedback_count bigint,                                         +
   false_positive_count bigint,                                   +
   rule_id bigint,                                                +
   false_positive_rate numeric                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_feedback_stats_ext (                 +
   false_positive_count bigint,                                   +
   rule_id bigint,                                                +
   feedback_count bigint,                                         +
   severity integer,                                              +
   true_positive_count bigint,                                    +
   false_positive_rate numeric                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_insight_actionable (                 +
   insight_type text,                                             +
   proposed_action jsonb,                                         +
   created_at timestamp with time zone,                           +
   job_id uuid,                                                   +
   target_key text,                                               +
   company_id uuid,                                               +
   result_ja text                                                 +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_insight_applied (                    +
   applied_by text,                                               +
   insight_type text,                                             +
   after_state jsonb,                                             +
   applied_at timestamp with time zone,                           +
   audit_id uuid,                                                 +
   company_id uuid,                                               +
   before_state jsonb,                                            +
   target_key text,                                               +
   job_id uuid,                                                   +
   action_type text                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_insight_outbox (                     +
   job_id uuid,                                                   +
   processed_at timestamp with time zone,                         +
   created_at timestamp with time zone,                           +
   status text,                                                   +
   company_id uuid,                                               +
   insight_type text,                                             +
   result_ja text,                                                +
   company_code text,                                             +
   target_key text                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_job_stats (                          +
   failed bigint,                                                 +
   pending bigint,                                                +
   job_type text,                                                 +
   done bigint                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_job_type_master (                    +
   job_type text,                                                 +
   description text,                                              +
   default_requires_approval boolean,                             +
   is_enabled boolean,                                            +
   risk_level text,                                               +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_module_manifest (                    +
   updated_at timestamp with time zone,                           +
   scope text,                                                    +
   summary text,                                                  +
   module_name text                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_object_inventory (                   +
   object_name name,                                              +
   object_type text,                                              +
   schema_name name                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_rule_suggest (                       +
   reject_rate numeric,                                           +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_ai_sla_risk (                           +
   p90_seconds double precision,                                  +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_approved_request (             +
   decision_note text,                                            +
   company_id uuid,                                               +
   entity_type text,                                              +
   domain text,                                                   +
   status text,                                                   +
   detected_at timestamp with time zone,                          +
   entity_id text,                                                +
   order_id bigint,                                               +
   request_id uuid,                                               +
   decided_at timestamp with time zone,                           +
   decided_by uuid,                                               +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_backlog (                      +
   pending_count bigint,                                          +
   severity text,                                                 +
   domain text,                                                   +
   max_pending_hours numeric,                                     +
   oldest_detected_at timestamp with time zone,                   +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_dashboard (                    +
   cnt bigint,                                                    +
   company_id uuid,                                               +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_decision_read (                +
   severity text,                                                 +
   entity_id text,                                                +
   status text,                                                   +
   company_id uuid,                                               +
   decided_at timestamp with time zone,                           +
   decided_by uuid,                                               +
   request_id uuid,                                               +
   decision_note text,                                            +
   order_id bigint,                                               +
   domain text,                                                   +
   entity_type text,                                              +
   detected_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_log_read (                     +
   note text,                                                     +
   approval_log_id uuid,                                          +
   actor uuid,                                                    +
   request_id uuid,                                               +
   action text,                                                   +
   acted_at timestamp with time zone                              +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_recommendation_candidate (     +
   suggested_action text,                                         +
   rationale text,                                                +
   recommendation_id uuid,                                        +
   evidence_refs jsonb,                                           +
   severity text,                                                 +
   confidence_band text,                                          +
   company_id uuid,                                               +
   generated_at timestamp with time zone,                         +
   request_id uuid,                                               +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_sla (                          +
   request_id uuid,                                               +
   severity text,                                                 +
   company_id uuid,                                               +
   elapsed_hours numeric,                                         +
   decided_at timestamp with time zone,                           +
   detected_at timestamp with time zone,                          +
   status text,                                                   +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_sla_breach (                   +
   domain text,                                                   +
   detected_at timestamp with time zone,                          +
   request_id uuid,                                               +
   company_id uuid,                                               +
   status text,                                                   +
   severity text,                                                 +
   elapsed_hours numeric,                                         +
   decided_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE analytics.v_approval_trend_daily (                  +
   pending_count bigint,                                          +
   domain text,                                                   +
   rejected_count bigint,                                         +
   day date,                                                      +
   total_requests bigint,                                         +
   company_id uuid,                                               +
   approved_count bigint                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_atp_candidate (                         +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   atp_qty numeric                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_daily_count (                     +
   change_count bigint,                                           +
   company_id uuid,                                               +
   action text,                                                   +
   domain text,                                                   +
   audit_date date                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_daily_summary (                   +
   company_id uuid,                                               +
   cnt bigint,                                                    +
   day date,                                                      +
   action_category text                                           +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_dashboard (                       +
   time_bucket timestamp with time zone,                          +
   entity_type text,                                              +
   max_impact_score numeric,                                      +
   avg_impact_score numeric,                                      +
   company_id uuid,                                               +
   action text,                                                   +
   change_count bigint                                            +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_dashboard_daily (                 +
   avg_impact numeric,                                            +
   change_count bigint,                                           +
   max_impact numeric,                                            +
   company_id uuid,                                               +
   day timestamp with time zone,                                  +
   entity_type text,                                              +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_export (                          +
   entity_type text,                                              +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   entity_id text,                                                +
   audit_trail_id bigint,                                         +
   performed_by uuid,                                             +
   action text,                                                   +
   action_category text,                                          +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_reason_kpi (                      +
   change_count bigint,                                           +
   reason_code text,                                              +
   action text,                                                   +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_summary_report (                  +
   company_id uuid,                                               +
   high_impact_changes bigint,                                    +
   distinct_actors bigint,                                        +
   total_changes bigint,                                          +
   day timestamp with time zone,                                  +
   deletes bigint                                                 +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_table_rank (                      +
   change_count bigint,                                           +
   entity_type text,                                              +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_top_impact (                      +
   audit_trail_id bigint,                                         +
   detail jsonb,                                                  +
   company_id uuid,                                               +
   performed_by uuid,                                             +
   impact_score numeric,                                          +
   action text,                                                   +
   entity_id text,                                                +
   performed_at timestamp with time zone,                         +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_user_activity (                   +
   last_activity timestamp with time zone,                        +
   performed_by uuid,                                             +
   company_id uuid,                                               +
   change_count bigint                                            +
 );                                                               +
 
 CREATE TABLE analytics.v_audit_with_impact (                     +
   entity_id text,                                                +
   performed_by uuid,                                             +
   company_id uuid,                                               +
   entity_type text,                                              +
   impact_score numeric,                                          +
   performed_at timestamp with time zone,                         +
   detail jsonb,                                                  +
   audit_trail_id bigint,                                         +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_billing_event_read (                    +
   company_id uuid,                                               +
   quantity numeric,                                              +
   event_id bigint,                                               +
   created_at timestamp with time zone,                           +
   source_id bigint,                                              +
   event_date timestamp with time zone,                           +
   item_id uuid,                                                  +
   event_type text                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_billing_recommendation_candidate (      +
   severity text,                                                 +
   request_id bigint,                                             +
   company_id uuid,                                               +
   suggested_action text,                                         +
   rationale text,                                                +
   domain text,                                                   +
   recommendation_id uuid,                                        +
   evidence_refs jsonb,                                           +
   confidence_band text,                                          +
   generated_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE analytics.v_domain_sla (                            +
   p50_seconds double precision,                                  +
   p90_seconds double precision,                                  +
   request_count bigint,                                          +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_final_apply_check_summary (             +
   max_elapsed_hours numeric,                                     +
   approved_count bigint,                                         +
   company_id uuid,                                               +
   pending_count bigint,                                          +
   rejected_count bigint                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_final_apply_check_warning (             +
   has_sla_risk boolean,                                          +
   has_pending boolean,                                           +
   no_approved boolean,                                           +
   stop_recommended boolean,                                      +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_human_gate_summary (                    +
   today_approved bigint,                                         +
   today_requests bigint,                                         +
   has_pending boolean,                                           +
   sla_breach_count bigint,                                       +
   pending_count bigint,                                          +
   has_sla_breach boolean,                                        +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_balance_read (                +
   company_id uuid,                                               +
   item_id uuid,                                                  +
   last_event_at timestamp with time zone,                        +
   current_quantity numeric                                       +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_event_read (                  +
   item_id uuid,                                                  +
   source_ref text,                                               +
   event_date timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   quantity numeric,                                              +
   event_id uuid,                                                 +
   company_id uuid,                                               +
   event_type text                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_outflow_trend (               +
   outflow_quantity numeric,                                      +
   period_month timestamp with time zone,                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_recommendation_candidate (    +
   domain text,                                                   +
   severity text,                                                 +
   company_id uuid,                                               +
   request_id uuid,                                               +
   confidence_band text,                                          +
   suggested_action text,                                         +
   recommendation_id uuid,                                        +
   evidence_refs jsonb,                                           +
   generated_at timestamp with time zone,                         +
   rationale text                                                 +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_reflected_event_read (        +
   reflected_event_id uuid,                                       +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   shipment_line_id uuid,                                         +
   reflected_at timestamp with time zone,                         +
   quantity numeric,                                              +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_reflection_kpi_daily (        +
   reflected_cnt bigint,                                          +
   reflected_quantity numeric,                                    +
   company_id uuid,                                               +
   day date                                                       +
 );                                                               +
 
 CREATE TABLE analytics.v_inventory_reflection_pending_read (     +
   company_id uuid,                                               +
   shipped_at timestamp with time zone,                           +
   quantity numeric,                                              +
   created_at timestamp with time zone,                           +
   item_id uuid,                                                  +
   shipment_line_id uuid                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_iso_process_change_report (             +
   company_id uuid,                                               +
   performed_at timestamp with time zone,                         +
   entity_id text,                                                +
   performed_by uuid,                                             +
   action text,                                                   +
   impact_score numeric,                                          +
   detail jsonb,                                                  +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_notify_failure_summary (                +
   newest_created_at timestamp with time zone,                    +
   last_http_status integer,                                      +
   status text,                                                   +
   cnt bigint                                                     +
 );                                                               +
 
 CREATE TABLE analytics.v_notify_health (                         +
   newest_created_at timestamp with time zone,                    +
   status text,                                                   +
   max_retry integer,                                             +
   cnt bigint,                                                    +
   oldest_created_at timestamp with time zone                     +
 );                                                               +
 
 CREATE TABLE analytics.v_notify_queue (                          +
   quarantined_at timestamp with time zone,                       +
   locked_at timestamp with time zone,                            +
   retry_count integer,                                           +
   next_retry_at timestamp with time zone,                        +
   last_http_status integer,                                      +
   notification_id bigint,                                        +
   company_id uuid,                                               +
   event_type text,                                               +
   locked_by text,                                                +
   quarantine_reason text,                                        +
   channel_type text,                                             +
   status text,                                                   +
   created_at timestamp with time zone,                           +
   sent_at timestamp with time zone                               +
 );                                                               +
 
 CREATE TABLE analytics.v_notify_sla (                            +
   cnt bigint,                                                    +
   newest_created_at timestamp with time zone,                    +
   oldest_created_at timestamp with time zone,                    +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_ops_overview (                          +
   rejected_count bigint,                                         +
   pending_count bigint,                                          +
   approved_count bigint,                                         +
   last_decided_at timestamp with time zone,                      +
   domain text,                                                   +
   last_detected_at timestamp with time zone                      +
 );                                                               +
 
 CREATE TABLE analytics.v_profit_summary_draft (                  +
   cost_candidate numeric,                                        +
   company_id uuid,                                               +
   period_month timestamp with time zone,                         +
   revenue_candidate numeric,                                     +
   gross_profit_candidate numeric                                 +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_approval_backlog_read (        +
   pending_count bigint,                                          +
   oldest_detected_at timestamp with time zone,                   +
   severity text,                                                 +
   company_id uuid,                                               +
   max_pending_hours numeric                                      +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_approval_daily_read (          +
   approved_count bigint,                                         +
   company_id uuid,                                               +
   shipping_events bigint,                                        +
   day date,                                                      +
   pending_count bigint,                                          +
   approval_requests bigint,                                      +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_approval_kpi_daily_read (      +
   severity text,                                                 +
   day timestamp with time zone,                                  +
   pending_count bigint,                                          +
   approved_count bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_approval_plan_read (           +
   entity_type text,                                              +
   detected_at timestamp with time zone,                          +
   decided_at timestamp with time zone,                           +
   entity_id text,                                                +
   request_id uuid,                                               +
   order_id bigint,                                               +
   status text,                                                   +
   company_id uuid,                                               +
   decided_by uuid,                                               +
   decision_note text,                                            +
   policy_id text,                                                +
   severity text,                                                 +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_event_read (                   +
   event_id uuid,                                                 +
   created_at timestamp with time zone,                           +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   source_id bigint,                                              +
   event_date date,                                               +
   event_type text,                                               +
   quantity numeric                                               +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_recommendation_candidate (     +
   rationale text,                                                +
   recommendation_id uuid,                                        +
   confidence_band text,                                          +
   request_id uuid,                                               +
   domain text,                                                   +
   generated_at timestamp with time zone,                         +
   company_id uuid,                                               +
   evidence_refs jsonb,                                           +
   severity text,                                                 +
   suggested_action text                                          +
 );                                                               +
 
 CREATE TABLE analytics.v_shipping_shipment_line_read (           +
   item_id uuid,                                                  +
   order_id bigint,                                               +
   quantity numeric,                                              +
   shipment_line_id uuid,                                         +
   approval_request_id uuid,                                      +
   shipped_at timestamp with time zone,                           +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE analytics.v_sox_access_change_report (              +
   entity_id text,                                                +
   action text,                                                   +
   entity_type text,                                              +
   performed_by uuid,                                             +
   performed_at timestamp with time zone,                         +
   impact_score numeric,                                          +
   detail jsonb,                                                  +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_sox_financial_change_report (           +
   impact_score numeric,                                          +
   entity_type text,                                              +
   company_id uuid,                                               +
   performed_by uuid,                                             +
   entity_id text,                                                +
   detail jsonb,                                                  +
   action text,                                                   +
   performed_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE analytics.v_sox_iso_audit_report (                  +
   after_snapshot jsonb,                                          +
   reason_code text,                                              +
   performed_at timestamp with time zone,                         +
   performed_by uuid,                                             +
   entity_type text,                                              +
   impact_score numeric,                                          +
   entity_id text,                                                +
   action text,                                                   +
   before_snapshot jsonb,                                         +
   audit_trail_id bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE analytics.v_stock_balance (                         +
   company_id uuid,                                               +
   item_id uuid,                                                  +
   stock_qty numeric                                              +
 );                                                               +
 
 CREATE TABLE approval.ai_improvement_proposal (                  +
   severity text,                                                 +
   created_at timestamp with time zone,                           +
   proposal_id uuid,                                              +
   policy_id text,                                                +
   ai_suggestion text,                                            +
   sla_minutes numeric,                                           +
   ai_summary text,                                               +
   request_id text                                                +
 );                                                               +
 
 CREATE TABLE approval.approver (                                 +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   user_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE approval.billing_customer (                         +
   stripe_customer_id text,                                       +
   customer_code text,                                            +
   billing_email text                                             +
 );                                                               +
 
 CREATE TABLE approval.billing_invoice (                          +
   created_at timestamp with time zone,                           +
   status text,                                                   +
   amount_yen numeric,                                            +
   customer_code text,                                            +
   ym text,                                                       +
   invoice_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.billing_payment (                          +
   provider_ref text,                                             +
   created_at timestamp with time zone,                           +
   invoice_id uuid,                                               +
   payment_id uuid,                                               +
   provider text,                                                 +
   amount_yen numeric,                                            +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE approval.company_cost (                             +
   cost_per_hour numeric,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.company_plan (                             +
   company_id uuid,                                               +
   started_at timestamp with time zone,                           +
   plan_code text                                                 +
 );                                                               +
 
 CREATE TABLE approval.feature_flag (                             +
   is_enabled boolean,                                            +
   updated_at timestamp with time zone,                           +
   company_id uuid,                                               +
   feature_key text                                               +
 );                                                               +
 
 CREATE TABLE approval.invoice_delivery_log (                     +
   invoice_id uuid,                                               +
   sent_at timestamp with time zone,                              +
   created_at timestamp with time zone,                           +
   status text,                                                   +
   to_email text,                                                 +
   channel text,                                                  +
   last_error text,                                               +
   delivery_id uuid                                               +
 );                                                               +
 
 CREATE TABLE approval.jsox_control (                             +
   frequency text,                                                +
   control_id uuid,                                               +
   control_code text,                                             +
   control_name text,                                             +
   objective text,                                                +
   owner_role text,                                               +
   created_at timestamp with time zone,                           +
   evidence text                                                  +
 );                                                               +
 
 CREATE TABLE approval.jsox_evidence_log (                        +
   created_at timestamp with time zone,                           +
   evidence_ref text,                                             +
   evidence_id uuid,                                              +
   period_from date,                                              +
   period_to date,                                                +
   control_code text,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.lp_copy_i18n (                             +
   text text,                                                     +
   copy_key text,                                                 +
   lang text                                                      +
 );                                                               +
 
 CREATE TABLE approval.payment_provider (                         +
   provider_name text,                                            +
   webhook_hint text,                                             +
   provider_code text                                             +
 );                                                               +
 
 CREATE TABLE approval.plan_master (                              +
   plan_code text,                                                +
   max_requests_per_month integer,                                +
   max_companies integer,                                         +
   max_policies integer                                           +
 );                                                               +
 
 CREATE TABLE approval.policy_activation_log (                    +
   activated_by text,                                             +
   activated_at timestamp with time zone,                         +
   log_id uuid,                                                   +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.policy_auto_generated (                    +
   source_policy_id text,                                         +
   activated boolean,                                             +
   confidence_score numeric,                                      +
   auto_policy_id uuid,                                           +
   created_at timestamp with time zone,                           +
   generated_rule jsonb                                           +
 );                                                               +
 
 CREATE TABLE approval.policy_eval_event (                        +
   created_at timestamp with time zone,                           +
   order_id bigint,                                               +
   outcome text,                                                  +
   company_id uuid,                                               +
   eval_id uuid,                                                  +
   auto_policy_id uuid,                                           +
   entity_id text                                                 +
 );                                                               +
 
 CREATE TABLE approval.policy_rollout (                           +
   updated_at timestamp with time zone,                           +
   rollout_percent integer,                                       +
   company_id uuid,                                               +
   min_confidence numeric,                                        +
   auto_policy_id uuid,                                           +
   max_error_rate numeric,                                        +
   status text,                                                   +
   min_samples integer,                                           +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE approval.policy_rollout_log (                       +
   from_percent integer,                                          +
   created_at timestamp with time zone,                           +
   reason text,                                                   +
   action text,                                                   +
   auto_policy_id uuid,                                           +
   to_percent integer,                                            +
   log_id uuid                                                    +
 );                                                               +
 
 CREATE TABLE approval.public_pricing (                           +
   plan_code text,                                                +
   description text,                                              +
   plan_name text,                                                +
   monthly_yen numeric,                                           +
   features text                                                  +
 );                                                               +
 
 CREATE TABLE approval.rework_task (                              +
   entity_id text,                                                +
   auto_policy_id uuid,                                           +
   reason text,                                                   +
   closed_at timestamp with time zone,                            +
   created_at timestamp with time zone,                           +
   order_id bigint,                                               +
   status text,                                                   +
   task_id uuid,                                                  +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.saas_company_map (                         +
   subscription_id uuid,                                          +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.saas_plan (                                +
   monthly_yen numeric,                                           +
   features jsonb,                                                +
   plan_code text,                                                +
   plan_name text                                                 +
 );                                                               +
 
 CREATE TABLE approval.saas_plan_limit (                          +
   price_yen_mo numeric,                                          +
   max_users integer,                                             +
   max_companies integer,                                         +
   max_approvals_mo integer,                                      +
   plan_code text                                                 +
 );                                                               +
 
 CREATE TABLE approval.saas_subscription (                        +
   started_at timestamp with time zone,                           +
   plan_code text,                                                +
   subscription_id uuid,                                          +
   status text,                                                   +
   company_id uuid,                                               +
   ended_at timestamp with time zone                              +
 );                                                               +
 
 CREATE TABLE approval.saas_usage_daily (                         +
   rollbacks integer,                                             +
   auto_approves integer,                                         +
   day date,                                                      +
   approvals integer,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.saas_usage_monthly (                       +
   ym text,                                                       +
   subscription_id uuid,                                          +
   approvals_count integer                                        +
 );                                                               +
 
 CREATE TABLE approval.stripe_webhook_event (                     +
   id uuid,                                                       +
   event_id text,                                                 +
   payload jsonb,                                                 +
   event_type text,                                               +
   process_status text,                                           +
   last_error text,                                               +
   processed_at timestamp with time zone,                         +
   received_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE approval.system_control (                           +
   control_key text,                                              +
   updated_at timestamp with time zone,                           +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE approval.v_ai_override_audit_report (               +
   ai_decided_at timestamp with time zone,                        +
   policy_id text,                                                +
   request_id uuid,                                               +
   company_id uuid,                                               +
   order_id bigint,                                               +
   overridden_at timestamp with time zone,                        +
   override_reason text,                                          +
   overridden_by uuid,                                            +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.v_ai_rule_applicable_order (               +
   request_id uuid,                                               +
   rollout_percent integer,                                       +
   auto_policy_id uuid,                                           +
   order_id bigint,                                               +
   entity_id text,                                                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_ai_saas_enabled (                        +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_approval_audit (                         +
   severity text,                                                 +
   company_id uuid,                                               +
   policy_id text,                                                +
   actor uuid,                                                    +
   action text,                                                   +
   domain text,                                                   +
   detected_at timestamp with time zone,                          +
   entity_id text,                                                +
   note text,                                                     +
   entity_type text,                                              +
   request_id uuid,                                               +
   decided_at timestamp with time zone,                           +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE approval.v_approval_result_event (                  +
   order_id bigint,                                               +
   severity text,                                                 +
   entity_id text,                                                +
   request_id uuid,                                               +
   decided_at timestamp with time zone,                           +
   company_id uuid,                                               +
   entity_type text,                                              +
   status text,                                                   +
   policy_id text,                                                +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE approval.v_approval_sla_kpi (                       +
   severity text,                                                 +
   policy_id text,                                                +
   request_id uuid,                                               +
   status text,                                                   +
   sla_minutes numeric,                                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_audit_action_classified (                +
   action_type text,                                              +
   entity_id text,                                                +
   performed_at timestamp with time zone,                         +
   performed_by uuid                                              +
 );                                                               +
 
 CREATE TABLE approval.v_audit_report_export (                    +
   overridden_at timestamp with time zone,                        +
   override_reason text,                                          +
   overridden_by uuid,                                            +
   order_id bigint,                                               +
   policy_id text,                                                +
   company_id uuid,                                               +
   auto_policy_id uuid,                                           +
   request_id uuid,                                               +
   ai_decided_at timestamp with time zone                         +
 );                                                               +
 
 CREATE TABLE approval.v_auto_policy_activate (                   +
   confidence_score numeric,                                      +
   auto_policy_id uuid,                                           +
   source_policy_id text,                                         +
   generated_rule jsonb                                           +
 );                                                               +
 
 CREATE TABLE approval.v_autopilot_company_enabled (              +
   company_id uuid,                                               +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.v_autopilot_recommendation (               +
   savings_minutes_total numeric,                                 +
   error_rate_7d numeric,                                         +
   min_samples integer,                                           +
   company_id uuid,                                               +
   auto_policy_id uuid,                                           +
   status text,                                                   +
   max_error_rate numeric,                                        +
   recommended_action text,                                       +
   rollout_percent integer,                                       +
   samples_7d bigint                                              +
 );                                                               +
 
 CREATE TABLE approval.v_bad_candidate (                          +
   detected_at timestamp with time zone,                          +
   order_id bigint,                                               +
   entity_id text,                                                +
   company_id uuid,                                               +
   status_code text,                                              +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.v_bad_candidate_all (                      +
   entity_id text,                                                +
   bad_reason text,                                               +
   auto_policy_id uuid,                                           +
   order_id bigint,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_bad_candidate_audit (                    +
   entity_id text,                                                +
   bad_reason text,                                               +
   order_id bigint,                                               +
   company_id uuid,                                               +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.v_bad_candidate_audit_strict (             +
   order_id bigint,                                               +
   company_id uuid,                                               +
   auto_policy_id uuid,                                           +
   severity_escalated text,                                       +
   entity_id text,                                                +
   bad_reason text                                                +
 );                                                               +
 
 CREATE TABLE approval.v_bad_candidate_extended (                 +
   entity_id text,                                                +
   bad_reason text,                                               +
   order_id bigint,                                               +
   auto_policy_id uuid,                                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_bottleneck_policy (                      +
   severity text,                                                 +
   request_count bigint,                                          +
   policy_id text,                                                +
   avg_sla_minutes numeric,                                       +
   max_sla_minutes numeric                                        +
 );                                                               +
 
 CREATE TABLE approval.v_daily_quality_report (                   +
   total bigint,                                                  +
   avg_sla_minutes numeric,                                       +
   policy_id text,                                                +
   day timestamp with time zone,                                  +
   severity text,                                                 +
   bad_count bigint                                               +
 );                                                               +
 
 CREATE TABLE approval.v_exec_dashboard (                         +
   month date,                                                    +
   avg_sla_minutes numeric,                                       +
   saved_minutes numeric,                                         +
   approved_count bigint,                                         +
   company_id uuid,                                               +
   saved_yen numeric                                              +
 );                                                               +
 
 CREATE TABLE approval.v_exec_dashboard_yoy (                     +
   approved_count_yoy_diff bigint,                                +
   company_id uuid,                                               +
   avg_sla_minutes numeric,                                       +
   approved_count bigint,                                         +
   avg_sla_minutes_prev_year numeric,                             +
   avg_sla_minutes_yoy_diff numeric,                              +
   approved_count_prev_year bigint,                               +
   month date                                                     +
 );                                                               +
 
 CREATE TABLE approval.v_feature_enabled_company (                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_invoice_for_payment (                    +
   amount_yen numeric,                                            +
   status text,                                                   +
   customer_code text,                                            +
   invoice_id uuid,                                               +
   ym text                                                        +
 );                                                               +
 
 CREATE TABLE approval.v_jsox_control_matrix (                    +
   owner_role text,                                               +
   last_evidence_at timestamp with time zone,                     +
   control_code text,                                             +
   objective text,                                                +
   control_name text,                                             +
   evidence text,                                                 +
   frequency text                                                 +
 );                                                               +
 
 CREATE TABLE approval.v_layer2_active_policies (                 +
   source_policy_id text,                                         +
   generated_rule jsonb,                                          +
   auto_policy_id uuid                                            +
 );                                                               +
 
 CREATE TABLE approval.v_monthly_request_count (                  +
   request_count bigint,                                          +
   month timestamp with time zone,                                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_monthly_roi_report (                     +
   policy_id text,                                                +
   savings_yen numeric,                                           +
   month timestamp with time zone,                                +
   savings_minutes numeric,                                       +
   company_id uuid,                                               +
   cost_per_hour numeric                                          +
 );                                                               +
 
 CREATE TABLE approval.v_payment_status (                         +
   ym text,                                                       +
   customer_code text,                                            +
   invoice_id uuid,                                               +
   payment_status text,                                           +
   amount_yen numeric                                             +
 );                                                               +
 
 CREATE TABLE approval.v_pending_approval_ui (                    +
   order_id bigint,                                               +
   order_no text,                                                 +
   reason text,                                                   +
   request_id uuid,                                               +
   company_id uuid,                                               +
   detected_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE approval.v_pmloop_restart_target (                  +
   decided_at timestamp with time zone,                           +
   company_id uuid,                                               +
   order_id bigint,                                               +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_policy_ab_test (                         +
   policy_id text,                                                +
   avg_sla_after numeric,                                         +
   avg_sla_before numeric                                         +
 );                                                               +
 
 CREATE TABLE approval.v_policy_eval_7d (                         +
   auto_policy_id uuid,                                           +
   error_rate numeric,                                            +
   samples bigint                                                 +
 );                                                               +
 
 CREATE TABLE approval.v_policy_eval_auto_ok (                    +
   auto_policy_id uuid,                                           +
   entity_id text,                                                +
   company_id uuid,                                               +
   order_id bigint,                                               +
   request_id uuid,                                               +
   outcome text                                                   +
 );                                                               +
 
 CREATE TABLE approval.v_policy_roi (                             +
   after_count bigint,                                            +
   avg_sla_before numeric,                                        +
   samples_7d bigint,                                             +
   policy_id text,                                                +
   auto_policy_id uuid,                                           +
   savings_minutes_total numeric,                                 +
   error_rate_7d numeric,                                         +
   avg_sla_after numeric                                          +
 );                                                               +
 
 CREATE TABLE approval.v_policy_roi_yen (                         +
   auto_policy_id uuid,                                           +
   savings_yen numeric,                                           +
   cost_per_hour numeric,                                         +
   savings_minutes_total numeric,                                 +
   policy_id text                                                 +
 );                                                               +
 
 CREATE TABLE approval.v_public_pricing_export (                  +
   features text,                                                 +
   plan_code text,                                                +
   plan_name text,                                                +
   description text,                                              +
   monthly_yen numeric                                            +
 );                                                               +
 
 CREATE TABLE approval.v_roi_report_export (                      +
   company_id uuid,                                               +
   savings_yen numeric,                                           +
   cost_per_hour numeric,                                         +
   month timestamp with time zone,                                +
   savings_minutes numeric,                                       +
   policy_id text                                                 +
 );                                                               +
 
 CREATE TABLE approval.v_saas_kpi_company (                       +
   rollbacks bigint,                                              +
   company_id uuid,                                               +
   auto_approves bigint,                                          +
   month date,                                                    +
   approvals bigint                                               +
 );                                                               +
 
 CREATE TABLE approval.v_saas_limit_status (                      +
   subscription_id uuid,                                          +
   used_companies bigint,                                         +
   used_approvals integer,                                        +
   plan_code text,                                                +
   max_approvals_mo integer,                                      +
   max_companies integer                                          +
 );                                                               +
 
 CREATE TABLE approval.v_severity_escalation_target (             +
   order_id bigint,                                               +
   bad_reason text,                                               +
   company_id uuid,                                               +
   auto_policy_id uuid,                                           +
   severity_escalated text                                        +
 );                                                               +
 
 CREATE TABLE approval.v_sla_distribution_monthly (               +
   month date,                                                    +
   cnt bigint,                                                    +
   sla_bin text,                                                  +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE approval.v_sla_escalation (                         +
   policy_id text,                                                +
   request_id uuid,                                               +
   company_id uuid,                                               +
   sla_minutes numeric,                                           +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE audit.approval_log (                                +
   actor uuid,                                                    +
   note text,                                                     +
   approval_log_id uuid,                                          +
   action text,                                                   +
   approval_request_id uuid,                                      +
   acted_at timestamp with time zone                              +
 );                                                               +
 
 CREATE TABLE audit.approval_notify_queue (                       +
   last_error text,                                               +
   sent_at timestamp with time zone,                              +
   notify_id uuid,                                                +
   created_at timestamp with time zone,                           +
   request_id uuid,                                               +
   retry_count integer,                                           +
   payload jsonb,                                                 +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE audit.approval_reason_template (                    +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   domain text,                                                   +
   template_id uuid,                                              +
   template_ja text                                               +
 );                                                               +
 
 CREATE TABLE audit.approval_request (                            +
   order_id bigint,                                               +
   decided_at timestamp with time zone,                           +
   entity_type text,                                              +
   policy_id text,                                                +
   severity text,                                                 +
   decided_by uuid,                                               +
   request_id uuid,                                               +
   detected_at timestamp with time zone,                          +
   entity_id text,                                                +
   company_id uuid,                                               +
   domain text,                                                   +
   status text,                                                   +
   reason text,                                                   +
   decision_note text                                             +
 );                                                               +
 
 CREATE TABLE audit.audit_event (                                 +
   occurred_at timestamp with time zone,                          +
   task_name text,                                                +
   company_id uuid,                                               +
   approved_at timestamp with time zone,                          +
   context jsonb,                                                 +
   approval_required boolean,                                     +
   audit_scope text,                                              +
   recorded_at timestamp with time zone,                          +
   reason_code text,                                              +
   audit_event_id bigint,                                         +
   event_key text,                                                +
   approved_by uuid,                                              +
   severity text,                                                 +
   business_domain text                                           +
 );                                                               +
 
 CREATE TABLE audit.audit_reason_policy (                         +
   description text,                                              +
   approval_required boolean,                                     +
   reason_code text,                                              +
   quarantine_on_fail boolean,                                    +
   default_severity text,                                         +
   auto_fix_allowed boolean                                       +
 );                                                               +
 
 CREATE TABLE audit.audit_target_table (                          +
   is_enabled boolean,                                            +
   table_name text,                                               +
   table_schema text,                                             +
   decided_at timestamp with time zone,                           +
   audit_level text,                                              +
   audited_columns jsonb,                                         +
   decided_by text,                                               +
   reason text                                                    +
 );                                                               +
 
 CREATE TABLE audit.audit_trail_db (                              +
   occurred_at timestamp with time zone,                          +
   request_id uuid,                                               +
   action text,                                                   +
   company_id uuid,                                               +
   row_after jsonb,                                               +
   changed_columns jsonb,                                         +
   table_name text,                                               +
   table_schema text,                                             +
   actor text,                                                    +
   pk jsonb,                                                      +
   txid bigint,                                                   +
   audit_trail_db_id bigint,                                      +
   row_before jsonb                                               +
 );                                                               +
 
 CREATE TABLE audit.entity_status_history (                       +
   status_history_id bigint,                                      +
   changed_at timestamp with time zone,                           +
   reason text,                                                   +
   changed_by uuid,                                               +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   entity_type text,                                              +
   entity_id bigint,                                              +
   company_id uuid,                                               +
   status_name text                                               +
 );                                                               +
 
 CREATE TABLE audit.event (                                       +
   audit_event_id bigint,                                         +
   detail jsonb,                                                  +
   actor text,                                                    +
   severity text,                                                 +
   company_id uuid,                                               +
   event_type text,                                               +
   created_at timestamp with time zone,                           +
   ref_id text                                                    +
 );                                                               +
 
 CREATE TABLE audit.exec_audit_event (                            +
   created_at timestamp with time zone,                           +
   detail jsonb,                                                  +
   request_id bigint,                                             +
   created_by uuid,                                               +
   audit_event_id bigint,                                         +
   event_type text                                                +
 );                                                               +
 
 CREATE TABLE audit.ng_event (                                    +
   reason_code text,                                              +
   event_key text,                                                +
   approved_by uuid,                                              +
   occurred_at timestamp with time zone,                          +
   company_id uuid,                                               +
   phase text,                                                    +
   task_name text,                                                +
   severity text,                                                 +
   approval_required boolean,                                     +
   quarantined boolean,                                           +
   audit_scope text,                                              +
   retry_count integer,                                           +
   ng_event_id bigint,                                            +
   business_domain text,                                          +
   auto_fixed boolean,                                            +
   approved_at timestamp with time zone,                          +
   context jsonb                                                  +
 );                                                               +
 
 CREATE TABLE audit.notification_channel (                        +
   channel_id uuid,                                               +
   created_at timestamp with time zone,                           +
   destination text,                                              +
   channel_type text,                                             +
   is_enabled boolean                                             +
 );                                                               +
 
 CREATE TABLE audit.notification_delivery_log (                   +
   notification_id bigint,                                        +
   response_body jsonb,                                           +
   request_body jsonb,                                            +
   created_at timestamp with time zone,                           +
   channel_type text,                                             +
   response_http_status integer,                                  +
   delivery_log_id bigint                                         +
 );                                                               +
 
 CREATE TABLE audit.ops_audit_log (                               +
   audit_id bigint,                                               +
   event_type text,                                               +
   job_id bigint,                                                 +
   logged_at timestamp with time zone,                            +
   detail jsonb                                                   +
 );                                                               +
 
 CREATE TABLE audit.slack_interaction_log (                       +
   created_at timestamp with time zone,                           +
   actor text,                                                    +
   payload jsonb,                                                 +
   interaction_id uuid,                                           +
   request_id uuid,                                               +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE audit.v_audit_target_suggestions (                  +
   has_money boolean,                                             +
   has_status boolean,                                            +
   score bigint,                                                  +
   table_schema name,                                             +
   table_name name,                                               +
   suggested_level text,                                          +
   has_qty boolean,                                               +
   has_company_id boolean,                                        +
   fk_count bigint                                                +
 );                                                               +
 
 CREATE TABLE audit.v_external_audit_events (                     +
   severity text,                                                 +
   business_domain text,                                          +
   occurred_at timestamp with time zone,                          +
   quarantined text,                                              +
   approval_required boolean,                                     +
   event_key text,                                                +
   approved boolean,                                              +
   auto_fixed text,                                               +
   reason_code text                                               +
 );                                                               +
 
 CREATE TABLE audit.v_external_audit_kpi_by_industry (            +
   business_domain text,                                          +
   severity text,                                                 +
   quarantined_count bigint,                                      +
   approved_count bigint,                                         +
   event_count bigint,                                            +
   last_occurred_at timestamp with time zone                      +
 );                                                               +
 
 CREATE TABLE audit.v_external_audit_kpi_monthly_trend (          +
   event_count bigint,                                            +
   month timestamp with time zone,                                +
   approved_count bigint,                                         +
   business_domain text,                                          +
   severity text,                                                 +
   quarantined_count bigint                                       +
 );                                                               +
 
 CREATE TABLE audit.v_external_audit_kpi_summary (                +
   last_occurred_at timestamp with time zone,                     +
   event_count bigint,                                            +
   approved_count bigint,                                         +
   business_domain text,                                          +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE audit.v_external_audit_kpi_weekly_trend (           +
   severity text,                                                 +
   quarantined_count bigint,                                      +
   business_domain text,                                          +
   event_count bigint,                                            +
   week timestamp with time zone,                                 +
   approved_count bigint                                          +
 );                                                               +
 
 CREATE TABLE audit.v_recent_events (                             +
   severity text,                                                 +
   event_type text,                                               +
   detail jsonb,                                                  +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   ref_id text,                                                   +
   actor text,                                                    +
   audit_event_id bigint                                          +
 );                                                               +
 
 CREATE TABLE auth.audit_log_entries (                            +
   ip_address character varying,                                  +
   created_at timestamp with time zone,                           +
   payload json,                                                  +
   instance_id uuid,                                              +
   id uuid                                                        +
 );                                                               +
 
 CREATE TABLE auth.custom_oauth_providers (                       +
   pkce_enabled boolean,                                          +
   discovery_url text,                                            +
   identifier text,                                               +
   client_id text,                                                +
   authorization_params jsonb,                                    +
   skip_nonce_check boolean,                                      +
   issuer text,                                                   +
   discovery_cached_at timestamp with time zone,                  +
   client_secret text,                                            +
   acceptable_client_ids ARRAY,                                   +
   token_url text,                                                +
   id uuid,                                                       +
   name text,                                                     +
   userinfo_url text,                                             +
   created_at timestamp with time zone,                           +
   cached_discovery jsonb,                                        +
   jwks_uri text,                                                 +
   enabled boolean,                                               +
   scopes ARRAY,                                                  +
   attribute_mapping jsonb,                                       +
   updated_at timestamp with time zone,                           +
   provider_type text,                                            +
   email_optional boolean,                                        +
   authorization_url text                                         +
 );                                                               +
 
 CREATE TABLE auth.flow_state (                                   +
   oauth_client_state_id uuid,                                    +
   created_at timestamp with time zone,                           +
   provider_refresh_token text,                                   +
   email_optional boolean,                                        +
   updated_at timestamp with time zone,                           +
   authentication_method text,                                    +
   provider_type text,                                            +
   auth_code_issued_at timestamp with time zone,                  +
   code_challenge text,                                           +
   auth_code text,                                                +
   linking_target_id uuid,                                        +
   code_challenge_method USER-DEFINED,                            +
   id uuid,                                                       +
   referrer text,                                                 +
   user_id uuid,                                                  +
   invite_token text,                                             +
   provider_access_token text                                     +
 );                                                               +
 
 CREATE TABLE auth.identities (                                   +
   identity_data jsonb,                                           +
   last_sign_in_at timestamp with time zone,                      +
   provider text,                                                 +
   email text,                                                    +
   created_at timestamp with time zone,                           +
   user_id uuid,                                                  +
   id uuid,                                                       +
   provider_id text,                                              +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE auth.instances (                                    +
   created_at timestamp with time zone,                           +
   raw_base_config text,                                          +
   uuid uuid,                                                     +
   id uuid,                                                       +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE auth.mfa_amr_claims (                               +
   authentication_method text,                                    +
   id uuid,                                                       +
   session_id uuid,                                               +
   updated_at timestamp with time zone,                           +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE auth.mfa_challenges (                               +
   otp_code text,                                                 +
   factor_id uuid,                                                +
   id uuid,                                                       +
   ip_address inet,                                               +
   verified_at timestamp with time zone,                          +
   web_authn_session_data jsonb,                                  +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE auth.mfa_factors (                                  +
   last_challenged_at timestamp with time zone,                   +
   id uuid,                                                       +
   user_id uuid,                                                  +
   web_authn_credential jsonb,                                    +
   friendly_name text,                                            +
   updated_at timestamp with time zone,                           +
   phone text,                                                    +
   created_at timestamp with time zone,                           +
   last_webauthn_challenge_data jsonb,                            +
   factor_type USER-DEFINED,                                      +
   web_authn_aaguid uuid,                                         +
   status USER-DEFINED,                                           +
   secret text                                                    +
 );                                                               +
 
 CREATE TABLE auth.oauth_authorizations (                         +
   nonce text,                                                    +
   status USER-DEFINED,                                           +
   approved_at timestamp with time zone,                          +
   authorization_id text,                                         +
   resource text,                                                 +
   id uuid,                                                       +
   state text,                                                    +
   code_challenge text,                                           +
   redirect_uri text,                                             +
   code_challenge_method USER-DEFINED,                            +
   response_type USER-DEFINED,                                    +
   authorization_code text,                                       +
   scope text,                                                    +
   expires_at timestamp with time zone,                           +
   user_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   client_id uuid                                                 +
 );                                                               +
 
 CREATE TABLE auth.oauth_client_states (                          +
   id uuid,                                                       +
   created_at timestamp with time zone,                           +
   provider_type text,                                            +
   code_verifier text                                             +
 );                                                               +
 
 CREATE TABLE auth.oauth_clients (                                +
   client_uri text,                                               +
   logo_uri text,                                                 +
   updated_at timestamp with time zone,                           +
   client_type USER-DEFINED,                                      +
   created_at timestamp with time zone,                           +
   client_secret_hash text,                                       +
   grant_types text,                                              +
   deleted_at timestamp with time zone,                           +
   redirect_uris text,                                            +
   registration_type USER-DEFINED,                                +
   client_name text,                                              +
   token_endpoint_auth_method text,                               +
   id uuid                                                        +
 );                                                               +
 
 CREATE TABLE auth.oauth_consents (                               +
   granted_at timestamp with time zone,                           +
   id uuid,                                                       +
   client_id uuid,                                                +
   user_id uuid,                                                  +
   revoked_at timestamp with time zone,                           +
   scopes text                                                    +
 );                                                               +
 
 CREATE TABLE auth.one_time_tokens (                              +
   id uuid,                                                       +
   relates_to text,                                               +
   user_id uuid,                                                  +
   token_hash text,                                               +
   created_at timestamp without time zone,                        +
   updated_at timestamp without time zone,                        +
   token_type USER-DEFINED                                        +
 );                                                               +
 
 CREATE TABLE auth.refresh_tokens (                               +
   instance_id uuid,                                              +
   updated_at timestamp with time zone,                           +
   id bigint,                                                     +
   parent character varying,                                      +
   created_at timestamp with time zone,                           +
   session_id uuid,                                               +
   revoked boolean,                                               +
   token character varying,                                       +
   user_id character varying                                      +
 );                                                               +
 
 CREATE TABLE auth.saml_providers (                               +
   name_id_format text,                                           +
   metadata_url text,                                             +
   id uuid,                                                       +
   metadata_xml text,                                             +
   sso_provider_id uuid,                                          +
   attribute_mapping jsonb,                                       +
   created_at timestamp with time zone,                           +
   updated_at timestamp with time zone,                           +
   entity_id text                                                 +
 );                                                               +
 
 CREATE TABLE auth.saml_relay_states (                            +
   updated_at timestamp with time zone,                           +
   request_id text,                                               +
   created_at timestamp with time zone,                           +
   sso_provider_id uuid,                                          +
   id uuid,                                                       +
   redirect_to text,                                              +
   for_email text,                                                +
   flow_state_id uuid                                             +
 );                                                               +
 
 CREATE TABLE auth.schema_migrations (                            +
   version character varying                                      +
 );                                                               +
 
 CREATE TABLE auth.sessions (                                     +
   user_id uuid,                                                  +
   refreshed_at timestamp without time zone,                      +
   ip inet,                                                       +
   refresh_token_hmac_key text,                                   +
   aal USER-DEFINED,                                              +
   id uuid,                                                       +
   user_agent text,                                               +
   tag text,                                                      +
   not_after timestamp with time zone,                            +
   updated_at timestamp with time zone,                           +
   refresh_token_counter bigint,                                  +
   created_at timestamp with time zone,                           +
   scopes text,                                                   +
   factor_id uuid,                                                +
   oauth_client_id uuid                                           +
 );                                                               +
 
 CREATE TABLE auth.sso_domains (                                  +
   sso_provider_id uuid,                                          +
   id uuid,                                                       +
   updated_at timestamp with time zone,                           +
   domain text,                                                   +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE auth.sso_providers (                                +
   updated_at timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   resource_id text,                                              +
   disabled boolean,                                              +
   id uuid                                                        +
 );                                                               +
 
 CREATE TABLE auth.users (                                        +
   reauthentication_token character varying,                      +
   recovery_token character varying,                              +
   email_confirmed_at timestamp with time zone,                   +
   deleted_at timestamp with time zone,                           +
   reauthentication_sent_at timestamp with time zone,             +
   confirmed_at timestamp with time zone,                         +
   phone_change_token character varying,                          +
   phone text,                                                    +
   id uuid,                                                       +
   email_change_token_current character varying,                  +
   recovery_sent_at timestamp with time zone,                     +
   created_at timestamp with time zone,                           +
   phone_change text,                                             +
   is_super_admin boolean,                                        +
   is_sso_user boolean,                                           +
   updated_at timestamp with time zone,                           +
   invited_at timestamp with time zone,                           +
   confirmation_token character varying,                          +
   email_change_token_new character varying,                      +
   email_change_sent_at timestamp with time zone,                 +
   email_change_confirm_status smallint,                          +
   email_change character varying,                                +
   last_sign_in_at timestamp with time zone,                      +
   aud character varying,                                         +
   encrypted_password character varying,                          +
   is_anonymous boolean,                                          +
   role character varying,                                        +
   raw_user_meta_data jsonb,                                      +
   phone_change_sent_at timestamp with time zone,                 +
   banned_until timestamp with time zone,                         +
   instance_id uuid,                                              +
   raw_app_meta_data jsonb,                                       +
   email character varying,                                       +
   phone_confirmed_at timestamp with time zone,                   +
   confirmation_sent_at timestamp with time zone                  +
 );                                                               +
 
 CREATE TABLE billing.checkout_session (                          +
   stripe_session_id text,                                        +
   checkout_id uuid,                                              +
   provider text,                                                 +
   customer_code text,                                            +
   status text,                                                   +
   stripe_url text,                                               +
   invoice_id uuid,                                               +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   last_error text                                                +
 );                                                               +
 
 CREATE TABLE billing.customer_profile (                          +
   updated_at timestamp with time zone,                           +
   customer_email text,                                           +
   customer_address1 text,                                        +
   customer_code text,                                            +
   customer_tel text,                                             +
   customer_address2 text,                                        +
   customer_postal_code text,                                     +
   customer_name text                                             +
 );                                                               +
 
 CREATE TABLE billing.invoice (                                   +
   created_at timestamp with time zone,                           +
   due_date date,                                                 +
   status text,                                                   +
   currency text,                                                 +
   pdf_url text,                                                  +
   company_id uuid,                                               +
   subtotal_amount numeric,                                       +
   billing_month date,                                            +
   tax_rate numeric,                                              +
   tax_amount numeric,                                            +
   total_amount numeric,                                          +
   invoice_id uuid,                                               +
   customer_code text                                             +
 );                                                               +
 
 CREATE TABLE billing.invoice_line (                              +
   invoice_line_id uuid,                                          +
   quantity integer,                                              +
   description text,                                              +
   unit_price numeric,                                            +
   amount numeric,                                                +
   tax_category text,                                             +
   invoice_id uuid                                                +
 );                                                               +
 
 CREATE TABLE billing.invoice_send_audit (                        +
   attempt_no integer,                                            +
   audit_id uuid,                                                 +
   requested_at timestamp with time zone,                         +
   error_message text,                                            +
   invoice_id uuid,                                               +
   channel text,                                                  +
   status text,                                                   +
   processed_at timestamp with time zone,                         +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE billing.invoice_send_retry (                        +
   last_error text,                                               +
   created_at timestamp with time zone,                           +
   retry_count integer,                                           +
   invoice_id uuid,                                               +
   next_retry_at timestamp with time zone,                        +
   company_id uuid,                                               +
   status text,                                                   +
   retry_id uuid                                                  +
 );                                                               +
 
 CREATE TABLE billing.invoice_template (                          +
   html_template text,                                            +
   template_code text,                                            +
   updated_at timestamp with time zone,                           +
   locale text                                                    +
 );                                                               +
 
 CREATE TABLE billing.issuer_profile (                            +
   issuer_email text,                                             +
   issuer_name text,                                              +
   issuer_address1 text,                                          +
   bank_account_name text,                                        +
   bank_account_type text,                                        +
   issuer_postal_code text,                                       +
   bank_branch text,                                              +
   bank_name text,                                                +
   updated_at timestamp with time zone,                           +
   company_id uuid,                                               +
   issuer_tel text,                                               +
   issuer_reg_no text,                                            +
   issuer_address2 text,                                          +
   bank_account_no text                                           +
 );                                                               +
 
 CREATE TABLE billing.v_invoice_render_data (                     +
   lines_text text,                                               +
   status text,                                                   +
   company_id uuid,                                               +
   billing_month date,                                            +
   invoice_id uuid,                                               +
   currency text,                                                 +
   total_amount numeric                                           +
 );                                                               +
 
 CREATE TABLE billing.v_invoice_render_data_ext (                 +
   issuer_reg_no text,                                            +
   issuer_address1 text,                                          +
   issuer_address2 text,                                          +
   issuer_full_address text,                                      +
   issuer_name text,                                              +
   issuer_email text,                                             +
   status text,                                                   +
   company_id uuid,                                               +
   issuer_postal_code text,                                       +
   issuer_tel text,                                               +
   lines_text text,                                               +
   render_generated_at timestamp with time zone,                  +
   bank_account_type text,                                        +
   billing_month date,                                            +
   bank_branch text,                                              +
   bank_name text,                                                +
   total_amount numeric,                                          +
   invoice_id uuid,                                               +
   currency text,                                                 +
   bank_account_no text,                                          +
   bank_account_name text                                         +
 );                                                               +
 
 CREATE TABLE ci.escalation_outbox (                              +
   request_id uuid,                                               +
   status text,                                                   +
   sent_at timestamp with time zone,                              +
   retry_count integer,                                           +
   last_error text,                                               +
   created_at timestamp with time zone,                           +
   outbox_id uuid,                                                +
   payload jsonb                                                  +
 );                                                               +
 
 CREATE TABLE ci.json_schema_check_log (                          +
   status text,                                                   +
   schema_name text,                                              +
   check_id uuid,                                                 +
   checked_at timestamp with time zone,                           +
   check_scope text,                                              +
   diff_summary text                                              +
 );                                                               +
 
 CREATE TABLE ci.kill_switch (                                    +
   updated_at timestamp with time zone,                           +
   reason text,                                                   +
   switch_name text,                                              +
   is_enabled boolean                                             +
 );                                                               +
 
 CREATE TABLE ci.ops_notification_queue (                         +
   error text,                                                    +
   payload jsonb,                                                 +
   created_at timestamp with time zone,                           +
   destination text,                                              +
   notification_id uuid,                                          +
   sent_at timestamp with time zone,                              +
   status text,                                                   +
   channel text                                                   +
 );                                                               +
 
 CREATE TABLE ci.schema_ai_review_job (                           +
   prompt text,                                                   +
   response text,                                                 +
   job_id uuid,                                                   +
   created_at timestamp with time zone,                           +
   status text,                                                   +
   updated_at timestamp with time zone,                           +
   error text,                                                    +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ci.schema_change_request (                          +
   domain text,                                                   +
   diff_summary text,                                             +
   company_id uuid,                                               +
   reviewed_at timestamp with time zone,                          +
   review_summary text,                                           +
   requested_at timestamp with time zone,                         +
   approved_at timestamp with time zone,                          +
   request_id uuid,                                               +
   review_summary_ja text,                                        +
   schema_name text,                                              +
   status text,                                                   +
   requested_by text,                                             +
   review_status text,                                            +
   approved_by text                                               +
 );                                                               +
 
 CREATE TABLE ci.schema_review_prompt_template (                  +
   is_enabled boolean,                                            +
   template_id uuid,                                              +
   schema_name text,                                              +
   prompt_prefix text,                                            +
   domain text,                                                   +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ci.schema_review_summary (                          +
   summary_ja text,                                               +
   generated_at timestamp with time zone,                         +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ci.sla_escalation_policy (                          +
   is_enabled boolean,                                            +
   domain text,                                                   +
   updated_at timestamp with time zone,                           +
   policy_id uuid,                                                +
   severity text,                                                 +
   threshold_min integer                                          +
 );                                                               +
 
 CREATE TABLE ci.slack_approval_audit (                           +
   action text,                                                   +
   source text,                                                   +
   audit_id uuid,                                                 +
   created_at timestamp with time zone,                           +
   actor text,                                                    +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ci.slack_interaction_log (                          +
   actor text,                                                    +
   created_at timestamp with time zone,                           +
   payload jsonb,                                                 +
   action text,                                                   +
   request_id uuid,                                               +
   interaction_id uuid                                            +
 );                                                               +
 
 CREATE TABLE ci.v_admin_all_requests (                           +
   requested_by text,                                             +
   review_status text,                                            +
   domain text,                                                   +
   schema_name text,                                              +
   request_id uuid,                                               +
   approved_by text,                                              +
   status text,                                                   +
   approved_at timestamp with time zone,                          +
   requested_at timestamp with time zone,                         +
   review_summary_ja text                                         +
 );                                                               +
 
 CREATE TABLE ci.v_android_pending (                              +
   requested_at timestamp with time zone,                         +
   requested_by text,                                             +
   domain text,                                                   +
   schema_name text,                                              +
   review_summary_ja text,                                        +
   review_status text,                                            +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ci.v_edge_deploy_allowed (                          +
   deploy_allowed boolean                                         +
 );                                                               +
 
 CREATE TABLE ci.v_kill_switch (                                  +
   switch_name text,                                              +
   updated_at timestamp with time zone,                           +
   is_enabled boolean,                                            +
   reason text                                                    +
 );                                                               +
 
 CREATE TABLE ci.v_ops_dashboard (                                +
   kill_switch_reason text,                                       +
   approved_by text,                                              +
   request_id uuid,                                               +
   schema_name text,                                              +
   review_summary text,                                           +
   p50_seconds_to_approve double precision,                       +
   requested_at timestamp with time zone,                         +
   edge_deploy_enabled boolean,                                   +
   p50_seconds_to_review double precision,                        +
   requested_by text,                                             +
   status text,                                                   +
   approved_at timestamp with time zone,                          +
   review_status text                                             +
 );                                                               +
 
 CREATE TABLE ci.v_pending_with_ui_link (                         +
   requested_at timestamp with time zone,                         +
   ui_path text,                                                  +
   request_id uuid,                                               +
   schema_name text,                                              +
   domain text,                                                   +
   requested_by text,                                             +
   review_summary_ja text                                         +
 );                                                               +
 
 CREATE TABLE ci.v_schema_change_approvable (                     +
   requested_by text,                                             +
   request_id uuid,                                               +
   reviewed_at timestamp with time zone,                          +
   schema_name text,                                              +
   status text,                                                   +
   requested_at timestamp with time zone,                         +
   edge_deploy_enabled boolean,                                   +
   diff_summary text,                                             +
   review_summary text,                                           +
   approved_by text,                                              +
   approved_at timestamp with time zone,                          +
   review_status text                                             +
 );                                                               +
 
 CREATE TABLE ci.v_schema_change_sla (                            +
   review_status text,                                            +
   status text,                                                   +
   schema_name text,                                              +
   p50_seconds_to_review double precision,                        +
   change_count bigint,                                           +
   p50_seconds_to_approve double precision,                       +
   p90_seconds_to_approve double precision,                       +
   last_requested_at timestamp with time zone                     +
 );                                                               +
 
 CREATE TABLE ci.v_schema_change_sla_30d (                        +
   status text,                                                   +
   p50_seconds_to_approve double precision,                       +
   p50_seconds_to_review double precision,                        +
   review_status text,                                            +
   schema_name text,                                              +
   p90_seconds_to_approve double precision,                       +
   last_requested_at timestamp with time zone,                    +
   change_count bigint                                            +
 );                                                               +
 
 CREATE TABLE ci.v_sla_overdue_requests (                         +
   threshold_min integer,                                         +
   diff_summary text,                                             +
   requested_at timestamp with time zone,                         +
   domain text,                                                   +
   overdue_by interval,                                           +
   requested_by text,                                             +
   request_id uuid,                                               +
   severity text,                                                 +
   schema_name text                                               +
 );                                                               +
 
 CREATE TABLE compliance.audit_action (                           +
   status_code text,                                              +
   due_date date,                                                 +
   action_plan text,                                              +
   owner_id uuid,                                                 +
   created_at timestamp with time zone,                           +
   audit_issue_id bigint,                                         +
   audit_action_id bigint                                         +
 );                                                               +
 
 CREATE TABLE compliance.audit_event (                            +
   audit_event_id bigint,                                         +
   audit_type text,                                               +
   created_at timestamp with time zone,                           +
   audit_date date,                                               +
   iso_standard_id bigint,                                        +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE compliance.audit_issue (                            +
   severity text,                                                 +
   audit_issue_id bigint,                                         +
   description text,                                              +
   created_at timestamp with time zone,                           +
   iso_clause_id bigint,                                          +
   audit_event_id bigint                                          +
 );                                                               +
 
 CREATE TABLE compliance.iso_clause (                             +
   iso_clause_id bigint,                                          +
   iso_standard_id bigint,                                        +
   clause_code text,                                              +
   clause_name text                                               +
 );                                                               +
 
 CREATE TABLE compliance.iso_standard (                           +
   iso_standard_id bigint,                                        +
   iso_name text,                                                 +
   iso_code text                                                  +
 );                                                               +
 
 CREATE TABLE core.accounting_period (                            +
   is_closed boolean,                                             +
   company_id uuid,                                               +
   period_year integer,                                           +
   period_id bigint,                                              +
   period_month integer,                                          +
   closed_at timestamp with time zone                             +
 );                                                               +
 
 CREATE TABLE core.accounts (                                     +
   account_type text,                                             +
   account_name text,                                             +
   created_at timestamp with time zone,                           +
   account_code text,                                             +
   company_id uuid,                                               +
   is_active boolean,                                             +
   account_id bigint                                              +
 );                                                               +
 
 CREATE TABLE core.admin_user (                                   +
   admin_user_id bigint,                                          +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   user_id uuid,                                                  +
   email text                                                     +
 );                                                               +
 
 CREATE TABLE core.app_user (                                     +
   company_id uuid,                                               +
   user_id uuid,                                                  +
   display_name text,                                             +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   email text                                                     +
 );                                                               +
 
 CREATE TABLE core.audit_column_weight (                          +
   is_active boolean,                                             +
   company_id uuid,                                               +
   weight numeric,                                                +
   entity_type_like text,                                         +
   column_name text,                                              +
   column_weight_id bigint                                        +
 );                                                               +
 
 CREATE TABLE core.audit_entity_pk_map (                          +
   table_name text,                                               +
   schema_name text,                                              +
   pk_column text                                                 +
 );                                                               +
 
 CREATE TABLE core.audit_impact_rule (                            +
   priority integer,                                              +
   company_id uuid,                                               +
   entity_type_like text,                                         +
   action text,                                                   +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   base_weight numeric,                                           +
   rule_id bigint                                                 +
 );                                                               +
 
 CREATE TABLE core.audit_trail (                                  +
   performed_by uuid,                                             +
   company_id uuid,                                               +
   detail jsonb,                                                  +
   action_category text,                                          +
   audit_trail_id bigint,                                         +
   entity_type text,                                              +
   performed_at timestamp with time zone,                         +
   entity_id text,                                                +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2025_12 (                          +
   action_category text,                                          +
   company_id uuid,                                               +
   audit_trail_id bigint,                                         +
   entity_id text,                                                +
   performed_by uuid,                                             +
   entity_type text,                                              +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_01 (                          +
   company_id uuid,                                               +
   performed_by uuid,                                             +
   entity_type text,                                              +
   detail jsonb,                                                  +
   action_category text,                                          +
   audit_trail_id bigint,                                         +
   action text,                                                   +
   performed_at timestamp with time zone,                         +
   entity_id text                                                 +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_02 (                          +
   detail jsonb,                                                  +
   entity_type text,                                              +
   action_category text,                                          +
   performed_by uuid,                                             +
   performed_at timestamp with time zone,                         +
   company_id uuid,                                               +
   entity_id text,                                                +
   audit_trail_id bigint,                                         +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_03 (                          +
   entity_type text,                                              +
   entity_id text,                                                +
   company_id uuid,                                               +
   action_category text,                                          +
   performed_at timestamp with time zone,                         +
   action text,                                                   +
   audit_trail_id bigint,                                         +
   detail jsonb,                                                  +
   performed_by uuid                                              +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_04 (                          +
   action_category text,                                          +
   audit_trail_id bigint,                                         +
   action text,                                                   +
   entity_type text,                                              +
   entity_id text,                                                +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   performed_by uuid,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_05 (                          +
   detail jsonb,                                                  +
   action text,                                                   +
   entity_id text,                                                +
   performed_by uuid,                                             +
   action_category text,                                          +
   performed_at timestamp with time zone,                         +
   entity_type text,                                              +
   audit_trail_id bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_06 (                          +
   entity_type text,                                              +
   performed_at timestamp with time zone,                         +
   action text,                                                   +
   detail jsonb,                                                  +
   action_category text,                                          +
   company_id uuid,                                               +
   audit_trail_id bigint,                                         +
   entity_id text,                                                +
   performed_by uuid                                              +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_07 (                          +
   performed_at timestamp with time zone,                         +
   audit_trail_id bigint,                                         +
   entity_id text,                                                +
   detail jsonb,                                                  +
   action text,                                                   +
   performed_by uuid,                                             +
   entity_type text,                                              +
   company_id uuid,                                               +
   action_category text                                           +
 );                                                               +
 
 CREATE TABLE core.audit_trail_2026_08 (                          +
   performed_by uuid,                                             +
   action text,                                                   +
   performed_at timestamp with time zone,                         +
   audit_trail_id bigint,                                         +
   action_category text,                                          +
   entity_id text,                                                +
   company_id uuid,                                               +
   detail jsonb,                                                  +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE core.company (                                      +
   company_name text,                                             +
   timezone text,                                                 +
   currency_code text,                                            +
   updated_at timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   company_code text,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.company_license (                              +
   company_id uuid,                                               +
   expires_at timestamp with time zone,                           +
   company_license_id bigint,                                     +
   license_code text,                                             +
   is_active boolean,                                             +
   purchased_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE core.company_permission (                           +
   company_id uuid,                                               +
   enabled boolean,                                               +
   permission_code text,                                          +
   company_permission_id bigint,                                  +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE core.company_users (                                +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   company_user_id bigint,                                        +
   user_id uuid,                                                  +
   role_code text                                                 +
 );                                                               +
 
 CREATE TABLE core.document_sequence (                            +
   updated_at timestamp with time zone,                           +
   company_id uuid,                                               +
   doc_type text,                                                 +
   current_no bigint,                                             +
   prefix text,                                                   +
   sequence_id bigint                                             +
 );                                                               +
 
 CREATE TABLE core.entity_attribute_def (                         +
   attribute_def_id bigint,                                       +
   attribute_code text,                                           +
   data_type text,                                                +
   is_active boolean,                                             +
   attribute_name text,                                           +
   entity_type text,                                              +
   is_required boolean                                            +
 );                                                               +
 
 CREATE TABLE core.entity_attribute_value (                       +
   entity_id text,                                                +
   value_number numeric,                                          +
   attribute_def_id bigint,                                       +
   value_text text,                                               +
   entity_type text,                                              +
   created_at timestamp with time zone,                           +
   attribute_value_id bigint,                                     +
   value_boolean boolean,                                         +
   value_date date                                                +
 );                                                               +
 
 CREATE TABLE core.feature_toggle (                               +
   updated_by uuid,                                               +
   updated_at timestamp with time zone,                           +
   feature_key text,                                              +
   is_enabled boolean,                                            +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.journal_entries (                              +
   period_id bigint,                                              +
   journal_date date,                                             +
   description text,                                              +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   created_by uuid,                                               +
   source_type text,                                              +
   source_id text,                                                +
   journal_id bigint                                              +
 );                                                               +
 
 CREATE TABLE core.journal_lines (                                +
   journal_line_id bigint,                                        +
   account_id bigint,                                             +
   journal_id bigint,                                             +
   memo text,                                                     +
   line_no integer,                                               +
   debit_amount numeric,                                          +
   credit_amount numeric                                          +
 );                                                               +
 
 CREATE TABLE core.journal_source_link (                          +
   source_type text,                                              +
   journal_id bigint,                                             +
   created_at timestamp with time zone,                           +
   source_id text,                                                +
   journal_source_link_id bigint                                  +
 );                                                               +
 
 CREATE TABLE core.license_master (                               +
   name text,                                                     +
   code text,                                                     +
   description text,                                              +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE core.login_history (                                +
   user_id uuid,                                                  +
   login_id bigint,                                               +
   user_agent text,                                               +
   ip_addr inet,                                                  +
   logged_in_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE core.payment_method (                               +
   payment_method_code text,                                      +
   is_active boolean,                                             +
   payment_method_name text                                       +
 );                                                               +
 
 CREATE TABLE core.payment_term (                                 +
   is_active boolean,                                             +
   payment_offset_month integer,                                  +
   payment_day integer,                                           +
   payment_term_id bigint,                                        +
   description text,                                              +
   term_name text,                                                +
   closing_day integer,                                           +
   term_code text                                                 +
 );                                                               +
 
 CREATE TABLE core.permission_group_permissions (                 +
   group_id bigint,                                               +
   permission_id bigint                                           +
 );                                                               +
 
 CREATE TABLE core.permission_groups (                            +
   group_code text,                                               +
   created_at timestamp with time zone,                           +
   group_id bigint,                                               +
   company_id uuid,                                               +
   group_name text                                                +
 );                                                               +
 
 CREATE TABLE core.permissions (                                  +
   code text,                                                     +
   created_at timestamp with time zone,                           +
   description text,                                              +
   permission_id bigint,                                          +
   is_active boolean,                                             +
   name text,                                                     +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.posting_profile (                              +
   source_type text,                                              +
   debit_account_id bigint,                                       +
   posting_profile_id bigint,                                     +
   is_active boolean,                                             +
   description text,                                              +
   credit_account_id bigint,                                      +
   profile_code text,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.reason_code_master (                           +
   reason_name text,                                              +
   reason_code text,                                              +
   valid_from date,                                               +
   is_active boolean,                                             +
   target_ops ARRAY,                                              +
   created_at timestamp with time zone,                           +
   valid_to date                                                  +
 );                                                               +
 
 CREATE TABLE core.status_history (                               +
   from_status_code text,                                         +
   to_status_code text,                                           +
   entity_id text,                                                +
   changed_by uuid,                                               +
   entity_type text,                                              +
   company_id uuid,                                               +
   changed_at timestamp with time zone,                           +
   status_history_id bigint,                                      +
   reason text                                                    +
 );                                                               +
 
 CREATE TABLE core.status_master (                                +
   status_name text,                                              +
   entity_type text,                                              +
   status_code text,                                              +
   is_terminal boolean,                                           +
   sort_order integer,                                            +
   status_id bigint                                               +
 );                                                               +
 
 CREATE TABLE core.sync_queue (                                   +
   entity_type text,                                              +
   action text,                                                   +
   company_id uuid,                                               +
   payload jsonb,                                                 +
   last_error text,                                               +
   created_at timestamp with time zone,                           +
   status text,                                                   +
   entity_id text,                                                +
   sync_id bigint,                                                +
   retry_count integer,                                           +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE core.system_setting (                               +
   updated_at timestamp with time zone,                           +
   setting_value jsonb,                                           +
   setting_key text,                                              +
   updated_by uuid,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.uom (                                          +
   uom_code text,                                                 +
   is_active boolean,                                             +
   uom_type text,                                                 +
   uom_name text                                                  +
 );                                                               +
 
 CREATE TABLE core.uom_conversion (                               +
   from_uom_code text,                                            +
   conversion_rate numeric,                                       +
   to_uom_code text                                               +
 );                                                               +
 
 CREATE TABLE core.user_permissions (                             +
   user_id uuid,                                                  +
   permission_id bigint,                                          +
   granted_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE core.v_audit_diff_only (                            +
   performed_at timestamp with time zone,                         +
   audit_trail_id bigint,                                         +
   performed_by uuid,                                             +
   action text,                                                   +
   entity_id text,                                                +
   entity_type text,                                              +
   diff jsonb,                                                    +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE core.v_change_history_all (                         +
   performed_by uuid,                                             +
   entity_id text,                                                +
   action text,                                                   +
   audit_trail_id bigint,                                         +
   company_id uuid,                                               +
   action_category text,                                          +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE cron.job (                                          +
   jobname text,                                                  +
   nodename text,                                                 +
   nodeport integer,                                              +
   database text,                                                 +
   jobid bigint,                                                  +
   schedule text,                                                 +
   command text,                                                  +
   username text,                                                 +
   active boolean                                                 +
 );                                                               +
 
 CREATE TABLE cron.job_run_details (                              +
   status text,                                                   +
   jobid bigint,                                                  +
   start_time timestamp with time zone,                           +
   username text,                                                 +
   end_time timestamp with time zone,                             +
   command text,                                                  +
   runid bigint,                                                  +
   job_pid integer,                                               +
   return_message text,                                           +
   database text                                                  +
 );                                                               +
 
 CREATE TABLE devops.codegen_artifact (                           +
   kind text,                                                     +
   path text,                                                     +
   created_at timestamp with time zone,                           +
   run_id uuid,                                                   +
   artifact_id uuid                                               +
 );                                                               +
 
 CREATE TABLE devops.codegen_run (                                +
   run_id uuid,                                                   +
   generated_at timestamp with time zone,                         +
   input_hash text,                                               +
   status text,                                                   +
   phase text,                                                    +
   note text                                                      +
 );                                                               +
 
 CREATE TABLE extensions.pg_stat_statements (                     +
   stats_since timestamp with time zone,                          +
   local_blks_written bigint,                                     +
   temp_blks_read bigint,                                         +
   wal_records bigint,                                            +
   jit_deform_count bigint,                                       +
   temp_blks_written bigint,                                      +
   mean_exec_time double precision,                               +
   total_plan_time double precision,                              +
   shared_blks_hit bigint,                                        +
   local_blk_read_time double precision,                          +
   max_plan_time double precision,                                +
   shared_blks_written bigint,                                    +
   jit_inlining_count bigint,                                     +
   local_blks_hit bigint,                                         +
   wal_fpi bigint,                                                +
   jit_emission_time double precision,                            +
   shared_blk_read_time double precision,                         +
   mean_plan_time double precision,                               +
   jit_optimization_time double precision,                        +
   rows bigint,                                                   +
   local_blks_read bigint,                                        +
   jit_generation_time double precision,                          +
   minmax_stats_since timestamp with time zone,                   +
   userid oid,                                                    +
   queryid bigint,                                                +
   shared_blk_write_time double precision,                        +
   temp_blk_read_time double precision,                           +
   stddev_plan_time double precision,                             +
   dbid oid,                                                      +
   toplevel boolean,                                              +
   min_exec_time double precision,                                +
   jit_emission_count bigint,                                     +
   min_plan_time double precision,                                +
   jit_functions bigint,                                          +
   jit_deform_time double precision,                              +
   total_exec_time double precision,                              +
   stddev_exec_time double precision,                             +
   local_blk_write_time double precision,                         +
   shared_blks_dirtied bigint,                                    +
   local_blks_dirtied bigint,                                     +
   wal_bytes numeric,                                             +
   max_exec_time double precision,                                +
   temp_blk_write_time double precision,                          +
   plans bigint,                                                  +
   jit_inlining_time double precision,                            +
   jit_optimization_count bigint,                                 +
   shared_blks_read bigint,                                       +
   query text,                                                    +
   calls bigint                                                   +
 );                                                               +
 
 CREATE TABLE extensions.pg_stat_statements_info (                +
   dealloc bigint,                                                +
   stats_reset timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE finance.bank_account (                              +
   account_type text,                                             +
   currency_code text,                                            +
   is_active boolean,                                             +
   account_number text,                                           +
   account_name text,                                             +
   bank_account_id bigint,                                        +
   branch_name text,                                              +
   bank_name text,                                                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE finance.bank_statement_header (                     +
   imported_at timestamp with time zone,                          +
   statement_date date,                                           +
   bank_statement_id bigint,                                      +
   bank_account_id bigint                                         +
 );                                                               +
 
 CREATE TABLE finance.bank_statement_line (                       +
   description text,                                              +
   bank_statement_id bigint,                                      +
   bank_statement_line_id bigint,                                 +
   transaction_date date,                                         +
   credit_amount numeric,                                         +
   debit_amount numeric,                                          +
   balance_amount numeric,                                        +
   line_no integer                                                +
 );                                                               +
 
 CREATE TABLE finance.payment (                                   +
   status_code text,                                              +
   partner_id bigint,                                             +
   bank_account_id bigint,                                        +
   amount numeric,                                                +
   partner_type text,                                             +
   payment_id bigint,                                             +
   created_at timestamp with time zone,                           +
   payment_date date,                                             +
   company_id uuid,                                               +
   payment_type text                                              +
 );                                                               +
 
 CREATE TABLE finance.payment_allocation (                        +
   payment_allocation_id bigint,                                  +
   source_type text,                                              +
   source_id bigint,                                              +
   allocated_at timestamp with time zone,                         +
   payment_id bigint,                                             +
   allocated_amount numeric                                       +
 );                                                               +
 
 CREATE TABLE finance.system_control (                            +
   updated_at timestamp with time zone,                           +
   control_key text,                                              +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE govern.approval_action_log (                        +
   acted_at timestamp with time zone,                             +
   company_id uuid,                                               +
   actor_id uuid,                                                 +
   detail jsonb,                                                  +
   approval_action_log_id uuid,                                   +
   note text,                                                     +
   approval_request_id uuid,                                      +
   action text                                                    +
 );                                                               +
 
 CREATE TABLE govern.approval_request (                           +
   requested_at timestamp with time zone,                         +
   request_type text,                                             +
   payload jsonb,                                                 +
   decided_by uuid,                                               +
   decision_reason text,                                          +
   requested_by uuid,                                             +
   status text,                                                   +
   entity_table text,                                             +
   entity_id text,                                                +
   company_id uuid,                                               +
   approval_request_id uuid,                                      +
   decided_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE govern.decision_policy (                            +
   version integer,                                               +
   updated_by uuid,                                               +
   policy_body text,                                              +
   updated_at timestamp with time zone,                           +
   is_active boolean,                                             +
   policy_key text,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE governance.ai_actor_registry (                      +
   is_active boolean,                                             +
   last_seen_at timestamp with time zone,                         +
   created_at timestamp with time zone,                           +
   actor_type text,                                               +
   actor_name text,                                               +
   actor_id uuid                                                  +
 );                                                               +
 
 CREATE TABLE governance.anomaly_rule (                           +
   rule_id uuid,                                                  +
   rule_key text,                                                 +
   threshold numeric,                                             +
   is_active boolean,                                             +
   window_sec integer,                                            +
   severity text,                                                 +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE governance.approval_request (                       +
   requested_at timestamp with time zone,                         +
   status text,                                                   +
   approval_id bigint,                                            +
   decided_by text,                                               +
   requested_by text,                                             +
   notification_id bigint,                                        +
   decided_at timestamp with time zone,                           +
   company_id uuid,                                               +
   reason text                                                    +
 );                                                               +
 
 CREATE TABLE governance.autonomy_config (                        +
   updated_by text,                                               +
   autonomy_mode text,                                            +
   auto_enqueue_apply boolean,                                    +
   max_risk_score numeric,                                        +
   updated_at timestamp with time zone,                           +
   config_id bigint,                                              +
   min_confidence numeric,                                        +
   require_dryrun_ok boolean                                      +
 );                                                               +
 
 CREATE TABLE governance.autonomy_tuning_log (                    +
   before_max_risk numeric,                                       +
   note text,                                                     +
   tuning_id uuid,                                                +
   after_max_risk numeric,                                        +
   window_failed integer,                                         +
   tuned_at timestamp with time zone,                             +
   before_min_conf numeric,                                       +
   window_applied integer,                                        +
   after_min_conf numeric                                         +
 );                                                               +
 
 CREATE TABLE governance.business_rule (                          +
   rule_type text,                                                +
   business_rule_id bigint,                                       +
   company_id uuid,                                               +
   target_entity text,                                            +
   rule_code text,                                                +
   is_active boolean,                                             +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE governance.business_rule_action (                   +
   rule_action_id bigint,                                         +
   business_rule_id bigint,                                       +
   action_type text,                                              +
   action_value text                                              +
 );                                                               +
 
 CREATE TABLE governance.business_rule_condition (                +
   priority integer,                                              +
   business_rule_id bigint,                                       +
   condition_expr text,                                           +
   rule_condition_id bigint                                       +
 );                                                               +
 
 CREATE TABLE governance.contract_header (                        +
   end_date date,                                                 +
   contract_id bigint,                                            +
   contract_type text,                                            +
   start_date date,                                               +
   partner_id bigint,                                             +
   status_code text,                                              +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   partner_type text                                              +
 );                                                               +
 
 CREATE TABLE governance.contract_item_price (                    +
   created_at timestamp with time zone,                           +
   contract_item_price_id bigint,                                 +
   price numeric,                                                 +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE governance.decision_log (                           +
   reason text,                                                   +
   decided_by text,                                               +
   decided_at timestamp with time zone,                           +
   decision text,                                                 +
   decision_log_id uuid,                                          +
   subject text                                                   +
 );                                                               +
 
 CREATE TABLE governance.document_archive (                       +
   created_at timestamp with time zone,                           +
   document_category_id bigint,                                   +
   file_path text,                                                +
   company_id uuid,                                               +
   related_entity_type text,                                      +
   document_archive_id bigint,                                    +
   related_entity_id text                                         +
 );                                                               +
 
 CREATE TABLE governance.document_category (                      +
   category_name text,                                            +
   category_code text,                                            +
   retention_years integer,                                       +
   document_category_id bigint                                    +
 );                                                               +
 
 CREATE TABLE governance.execution_lock (                         +
   holder text,                                                   +
   acquired_at timestamp with time zone,                          +
   ttl_sec integer,                                               +
   lock_key text                                                  +
 );                                                               +
 
 CREATE TABLE governance.freeze_state (                           +
   enabled boolean,                                               +
   reason text,                                                   +
   updated_by text,                                               +
   freeze_id bigint,                                              +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE governance.governance_action_log (                  +
   at timestamp with time zone,                                   +
   payload jsonb,                                                 +
   ref_type text,                                                 +
   action_id bigint,                                              +
   ref_id bigint,                                                 +
   actor text,                                                    +
   action_type text                                               +
 );                                                               +
 
 CREATE TABLE governance.ops_event (                              +
   event_id uuid,                                                 +
   created_at timestamp with time zone,                           +
   severity text,                                                 +
   message text,                                                  +
   detail jsonb,                                                  +
   event_type text                                                +
 );                                                               +
 
 CREATE TABLE governance.policy_apply_queue (                     +
   status text,                                                   +
   sql_text text,                                                 +
   title text,                                                    +
   confidence numeric,                                            +
   last_error text,                                               +
   executor_hint text,                                            +
   requested_by text,                                             +
   source_policy_change_id bigint,                                +
   requested_at timestamp with time zone,                         +
   apply_id bigint,                                               +
   risk_score numeric,                                            +
   dryrun_status text,                                            +
   applied_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE governance.policy_approval_queue (                  +
   confidence numeric,                                            +
   decided_at timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   dryrun_status text,                                            +
   sql_text text,                                                 +
   policy_change_id bigint,                                       +
   decided_by text,                                               +
   last_error text,                                               +
   applied_apply_id bigint,                                       +
   dryrun_error text,                                             +
   notified_at timestamp with time zone,                          +
   approval_id bigint,                                            +
   dryrun_plan_json jsonb,                                        +
   risk_score numeric,                                            +
   decision_note text,                                            +
   status text,                                                   +
   created_by text,                                               +
   title text                                                     +
 );                                                               +
 
 CREATE TABLE governance.policy_change_queue (                    +
   applied_at timestamp with time zone,                           +
   sql_text text,                                                 +
   status text,                                                   +
   title text,                                                    +
   confidence numeric,                                            +
   policy_change_id bigint,                                       +
   requested_by text,                                             +
   proposed_value jsonb,                                          +
   created_at timestamp with time zone,                           +
   source_alert_event_id bigint,                                  +
   policy_key text,                                               +
   proposed_action text,                                          +
   last_error text,                                               +
   approved_at timestamp with time zone,                          +
   requested_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE governance.policy_dryrun_result (                   +
   last_error text,                                               +
   notes text,                                                    +
   apply_id bigint,                                               +
   status text,                                                   +
   dryrun_id uuid,                                                +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE governance.policy_execution_log (                   +
   status text,                                                   +
   executor text,                                                 +
   source_change_id bigint,                                       +
   exec_id uuid,                                                  +
   title text,                                                    +
   sql_text text,                                                 +
   started_at timestamp with time zone,                           +
   executor_type text,                                            +
   finished_at timestamp with time zone,                          +
   dryrun_status text,                                            +
   apply_id bigint,                                               +
   last_error text,                                               +
   autonomy_mode text                                             +
 );                                                               +
 
 CREATE TABLE governance.policy_feedback (                        +
   actor text,                                                    +
   feedback_id uuid,                                              +
   outcome text,                                                  +
   source_change_id bigint,                                       +
   created_at timestamp with time zone,                           +
   confidence_delta numeric,                                      +
   note text,                                                     +
   risk_delta numeric,                                            +
   apply_id bigint                                                +
 );                                                               +
 
 CREATE TABLE governance.policy_learning_event (                  +
   approval_id bigint,                                            +
   note text,                                                     +
   payload jsonb,                                                 +
   at timestamp with time zone,                                   +
   outcome text,                                                  +
   policy_change_id bigint,                                       +
   confidence numeric,                                            +
   apply_id bigint,                                               +
   learn_id bigint,                                               +
   risk_score numeric                                             +
 );                                                               +
 
 CREATE TABLE governance.policy_next (                            +
   policy_key text,                                               +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   policy_value jsonb                                             +
 );                                                               +
 
 CREATE TABLE governance.role (                                   +
   description text,                                              +
   role_code text,                                                +
   created_at timestamp with time zone,                           +
   role_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE governance.role_permission (                        +
   permission text,                                               +
   role_code text                                                 +
 );                                                               +
 
 CREATE TABLE governance.rollback_execution_log (                 +
   last_error text,                                               +
   status text,                                                   +
   exec_id uuid,                                                  +
   rollback_id uuid,                                              +
   started_at timestamp with time zone,                           +
   finished_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE governance.rollback_plan (                          +
   status text,                                                   +
   title text,                                                    +
   apply_id bigint,                                               +
   rollback_sql text,                                             +
   created_at timestamp with time zone,                           +
   rollback_id uuid,                                              +
   created_by text                                                +
 );                                                               +
 
 CREATE TABLE governance.sla_alert_event (                        +
   snapshot jsonb,                                                +
   alert_id uuid,                                                 +
   alert_type text,                                               +
   created_at timestamp with time zone,                           +
   severity text,                                                 +
   message text                                                   +
 );                                                               +
 
 CREATE TABLE governance.v_foundation_status (                    +
   proposal_pending bigint,                                       +
   apply_pending bigint,                                          +
   is_frozen boolean,                                             +
   ts timestamp with time zone                                    +
 );                                                               +
 
 CREATE TABLE governance.v_kpi_daily (                            +
   approved numeric,                                              +
   failed numeric,                                                +
   day timestamp with time zone,                                  +
   applied numeric,                                               +
   rejected numeric,                                              +
   total numeric                                                  +
 );                                                               +
 
 CREATE TABLE governance.v_ops_dashboard (                        +
   asof timestamp with time zone,                                 +
   pending_approvals bigint,                                      +
   min_confidence numeric,                                        +
   applied_24h bigint,                                            +
   rejected_24h bigint,                                           +
   max_risk_score numeric,                                        +
   total_apply_applied bigint,                                    +
   autonomy_mode text,                                            +
   pending_applies bigint,                                        +
   total_apply_rejected bigint                                    +
 );                                                               +
 
 CREATE TABLE governance.v_policy_yaml_source (                   +
   policy_key text,                                               +
   proposed_value jsonb                                           +
 );                                                               +
 
 CREATE TABLE hr.attendance_log (                                 +
   employee_id bigint,                                            +
   clock_out timestamp with time zone,                            +
   work_date date,                                                +
   clock_in timestamp with time zone,                             +
   work_minutes integer,                                          +
   company_id uuid,                                               +
   attendance_log_id bigint                                       +
 );                                                               +
 
 CREATE TABLE hr.employee (                                       +
   employee_name text,                                            +
   employee_code text,                                            +
   company_id uuid,                                               +
   position_id bigint,                                            +
   employee_id bigint,                                            +
   is_active boolean,                                             +
   department_id bigint,                                          +
   hired_date date                                                +
 );                                                               +
 
 CREATE TABLE hr.employment_contract (                            +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   employment_contract_id bigint,                                 +
   employee_id bigint,                                            +
   employment_type text,                                          +
   start_date date,                                               +
   end_date date,                                                 +
   base_salary numeric                                            +
 );                                                               +
 
 CREATE TABLE hr.hr_department (                                  +
   department_name text,                                          +
   company_id uuid,                                               +
   department_code text,                                          +
   department_id bigint                                           +
 );                                                               +
 
 CREATE TABLE hr.hr_position (                                    +
   position_code text,                                            +
   position_name text,                                            +
   position_id bigint,                                            +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE hr.leave_request (                                  +
   created_at timestamp with time zone,                           +
   leave_type_code text,                                          +
   start_date date,                                               +
   end_date date,                                                 +
   leave_request_id bigint,                                       +
   approved_by uuid,                                              +
   employee_id bigint,                                            +
   company_id uuid,                                               +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE hr.leave_type (                                     +
   leave_type_name text,                                          +
   leave_type_code text                                           +
 );                                                               +
 
 CREATE TABLE hr.payroll_run (                                    +
   company_id uuid,                                               +
   payroll_run_id bigint,                                         +
   pay_month date,                                                +
   status_code text,                                              +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE hr.payroll_slip (                                   +
   created_at timestamp with time zone,                           +
   gross_pay numeric,                                             +
   net_pay numeric,                                               +
   payroll_slip_id bigint,                                        +
   employee_id bigint,                                            +
   payroll_run_id bigint                                          +
 );                                                               +
 
 CREATE TABLE hr.system_control (                                 +
   control_key text,                                              +
   updated_at timestamp with time zone,                           +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE hr.v_change_history (                               +
   audit_trail_id bigint,                                         +
   company_id uuid,                                               +
   action_category text,                                          +
   performed_by uuid,                                             +
   action text,                                                   +
   performed_at timestamp with time zone,                         +
   detail jsonb,                                                  +
   entity_id text,                                                +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE integration.api_credential (                        +
   api_credential_id bigint,                                      +
   auth_type text,                                                +
   external_system_id bigint,                                     +
   credential_ref text,                                           +
   expires_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE integration.audit_export_queue (                    +
   export_id bigint,                                              +
   last_error text,                                               +
   updated_at timestamp with time zone,                           +
   from_time timestamp with time zone,                            +
   status text,                                                   +
   company_id uuid,                                               +
   to_time timestamp with time zone,                              +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE integration.external_event (                        +
   payload jsonb,                                                 +
   created_at timestamp with time zone,                           +
   event_type text,                                               +
   ingest_status text,                                            +
   signature text,                                                +
   event_id uuid,                                                 +
   source text,                                                   +
   signature_verified boolean                                     +
 );                                                               +
 
 CREATE TABLE integration.external_system (                       +
   is_active boolean,                                             +
   system_code text,                                              +
   company_id uuid,                                               +
   system_name text,                                              +
   external_system_id bigint,                                     +
   system_type text                                               +
 );                                                               +
 
 CREATE TABLE integration.integration_job (                       +
   job_type text,                                                 +
   schedule_type text,                                            +
   last_run_at timestamp with time zone,                          +
   external_system_id bigint,                                     +
   last_status text,                                              +
   integration_job_id bigint                                      +
 );                                                               +
 
 CREATE TABLE integration.integration_log (                       +
   executed_at timestamp with time zone,                          +
   status text,                                                   +
   error_message text,                                            +
   integration_log_id bigint,                                     +
   integration_job_id bigint                                      +
 );                                                               +
 
 CREATE TABLE integration.integration_outbox (                    +
   signature_version integer,                                     +
   company_id uuid,                                               +
   payload jsonb,                                                 +
   updated_at timestamp with time zone,                           +
   occurred_at timestamp with time zone,                          +
   signature text,                                                +
   dispatch_attempts integer,                                     +
   created_at timestamp with time zone,                           +
   event_type text,                                               +
   next_retry_at timestamp with time zone,                        +
   event_id uuid,                                                 +
   source text,                                                   +
   dispatch_status text,                                          +
   last_dispatch_error text                                       +
 );                                                               +
 
 CREATE TABLE integration.siem_delivery_queue (                   +
   status text,                                                   +
   retry_count integer,                                           +
   endpoint_id bigint,                                            +
   sent_at timestamp with time zone,                              +
   enqueued_at timestamp with time zone,                          +
   company_id uuid,                                               +
   audit_trail_id bigint,                                         +
   delivery_id bigint,                                            +
   last_error text                                                +
 );                                                               +
 
 CREATE TABLE integration.siem_endpoint (                         +
   auth_ref text,                                                 +
   is_active boolean,                                             +
   endpoint_name text,                                            +
   endpoint_id bigint,                                            +
   endpoint_type text,                                            +
   url text,                                                      +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE integration.v_audit_export_payload (                +
   action_category text,                                          +
   entity_type text,                                              +
   company_id uuid,                                               +
   action text,                                                   +
   detail jsonb,                                                  +
   entity_id text,                                                +
   performed_by uuid,                                             +
   audit_trail_id bigint,                                         +
   performed_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE integration.v_siem_payload (                        +
   audit_trail_id bigint,                                         +
   delivery_id bigint,                                            +
   auth_ref text,                                                 +
   endpoint_id bigint,                                            +
   performed_by uuid,                                             +
   entity_type text,                                              +
   endpoint_type text,                                            +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   impact_score numeric,                                          +
   company_id uuid,                                               +
   entity_id text,                                                +
   action text,                                                   +
   url text                                                       +
 );                                                               +
 
 CREATE TABLE integration.webhook_endpoint (                      +
   destination text,                                              +
   api_url text,                                                  +
   is_active boolean,                                             +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   to_user_id text,                                               +
   webhook_id bigint,                                             +
   channel_type text                                              +
 );                                                               +
 
 CREATE TABLE inventory.event (                                   +
   event_date timestamp with time zone,                           +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   quantity numeric,                                              +
   source_ref text,                                               +
   event_id uuid,                                                 +
   event_type text,                                               +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE inventory.reflected_event (                         +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   quantity numeric,                                              +
   shipment_line_id uuid,                                         +
   reflected_event_id uuid,                                       +
   reflected_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE inventory.system_control (                          +
   control_key text,                                              +
   control_value text,                                            +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE inventory.v_change_history (                        +
   company_id uuid,                                               +
   audit_trail_id bigint,                                         +
   action_category text,                                          +
   entity_id text,                                                +
   detail jsonb,                                                  +
   action text,                                                   +
   performed_at timestamp with time zone,                         +
   entity_type text,                                              +
   performed_by uuid                                              +
 );                                                               +
 
 CREATE TABLE inventory.v_out_event (                             +
   event_date timestamp with time zone,                           +
   item_id uuid,                                                  +
   event_id uuid,                                                 +
   source_ref text,                                               +
   quantity numeric,                                              +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE licensing.company_feature (                         +
   company_id uuid,                                               +
   feature_key text,                                              +
   starts_at timestamp with time zone,                            +
   ends_at timestamp with time zone,                              +
   company_feature_id bigint,                                     +
   enabled boolean,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE licensing.feature_master (                          +
   is_active boolean,                                             +
   feature_name text,                                             +
   feature_key text,                                              +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE manufacturing.bom_detail (                          +
   bom_detail_id bigint,                                          +
   qty_per numeric,                                               +
   component_item_id bigint,                                      +
   bom_id bigint,                                                 +
   created_at timestamp with time zone,                           +
   issue_method text                                              +
 );                                                               +
 
 CREATE TABLE manufacturing.bom_header (                          +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   company_id uuid,                                               +
   version integer,                                               +
   parent_item_id bigint,                                         +
   bom_id bigint                                                  +
 );                                                               +
 
 CREATE TABLE manufacturing.manufacturing_cost_snapshot (         +
   work_order_id bigint,                                          +
   snapshot_at timestamp with time zone,                          +
   manufacturing_cost_snapshot_id bigint,                         +
   company_id uuid,                                               +
   total_cost numeric                                             +
 );                                                               +
 
 CREATE TABLE manufacturing.manufacturing_execution (             +
   company_id uuid,                                               +
   warehouse_id bigint,                                           +
   executed_at timestamp with time zone,                          +
   work_order_id bigint,                                          +
   execution_id bigint,                                           +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE manufacturing.manufacturing_execution_detail (      +
   manufacturing_execution_detail_id bigint,                      +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   execution_id bigint,                                           +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE manufacturing.mps_plan (                            +
   plan_date date,                                                +
   qty numeric,                                                   +
   item_id uuid,                                                  +
   mps_plan_id bigint                                             +
 );                                                               +
 
 CREATE TABLE manufacturing.mps_run (                             +
   run_at timestamp with time zone,                               +
   mps_run_id bigint,                                             +
   company_id uuid,                                               +
   run_type text                                                  +
 );                                                               +
 
 CREATE TABLE manufacturing.mrp_allocation (                      +
   mrp_allocation_id bigint,                                      +
   source_type text,                                              +
   source_id text,                                                +
   qty_allocated numeric,                                         +
   mrp_requirement_id bigint                                      +
 );                                                               +
 
 CREATE TABLE manufacturing.mrp_requirement (                     +
   required_date date,                                            +
   item_id uuid,                                                  +
   mrp_requirement_id bigint,                                     +
   qty numeric                                                    +
 );                                                               +
 
 CREATE TABLE manufacturing.mrp_run (                             +
   run_at timestamp with time zone,                               +
   mrp_run_id bigint,                                             +
   company_id uuid,                                               +
   run_type text                                                  +
 );                                                               +
 
 CREATE TABLE manufacturing.process_master (                      +
   process_name text,                                             +
   company_id uuid,                                               +
   process_id bigint,                                             +
   process_code text                                              +
 );                                                               +
 
 CREATE TABLE manufacturing.routing_header (                      +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   routing_header_id bigint,                                      +
   version text                                                   +
 );                                                               +
 
 CREATE TABLE manufacturing.routing_operation (                   +
   std_time_minutes numeric,                                      +
   routing_operation_id bigint,                                   +
   process_id bigint,                                             +
   operation_no integer,                                          +
   routing_id bigint                                              +
 );                                                               +
 
 CREATE TABLE manufacturing.v_mps_plan (                          +
   mps_plan_id bigint,                                            +
   qty numeric,                                                   +
   item_id uuid,                                                  +
   plan_date date                                                 +
 );                                                               +
 
 CREATE TABLE manufacturing.v_mrp_requirement (                   +
   required_date date,                                            +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   mrp_requirement_id bigint                                      +
 );                                                               +
 
 CREATE TABLE manufacturing.v_work_order (                        +
   status_code text,                                              +
   qty numeric,                                                   +
   work_order_id bigint,                                          +
   created_at timestamp with time zone,                           +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE manufacturing.work_order (                          +
   work_order_id bigint,                                          +
   qty numeric,                                                   +
   status_code text,                                              +
   item_id uuid,                                                  +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE manufacturing.yield_metric (                        +
   company_id uuid,                                               +
   process_id bigint,                                             +
   yield_metric_id bigint,                                        +
   metric_date date,                                              +
   yield_rate numeric                                             +
 );                                                               +
 
 CREATE TABLE master.item (                                       +
   updated_at timestamp with time zone,                           +
   category_s text,                                               +
   item_status text,                                              +
   item_id uuid,                                                  +
   item_type text,                                                +
   item_class text,                                               +
   category_l text,                                               +
   content_name text,                                             +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   category_m text,                                               +
   uom_id text,                                                   +
   item_name text                                                 +
 );                                                               +
 
 CREATE TABLE master.shelf (                                      +
   is_active boolean,                                             +
   display_label text,                                            +
   shelf_id uuid,                                                 +
   code text,                                                     +
   storage_location_id uuid,                                      +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE master.storage_location (                           +
   storage_location_id uuid,                                      +
   is_active boolean,                                             +
   warehouse_id uuid,                                             +
   name text,                                                     +
   code text,                                                     +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE master.warehouse (                                  +
   is_active boolean,                                             +
   code text,                                                     +
   name text,                                                     +
   created_at timestamp with time zone,                           +
   warehouse_id uuid                                              +
 );                                                               +
 
 CREATE TABLE media.asset (                                       +
   created_by uuid,                                               +
   created_at timestamp with time zone,                           +
   sha256 text,                                                   +
   height_px integer,                                             +
   byte_size bigint,                                              +
   note text,                                                     +
   bucket text,                                                   +
   asset_id bigint,                                               +
   object_path text,                                              +
   asset_type text,                                               +
   content_type text,                                             +
   width_px integer,                                              +
   storage_provider text,                                         +
   public_url text                                                +
 );                                                               +
 
 CREATE TABLE media.asset_link (                                  +
   role text,                                                     +
   sort_order integer,                                            +
   entity_table text,                                             +
   entity_id bigint,                                              +
   created_by uuid,                                               +
   is_primary boolean,                                            +
   asset_id bigint,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE net._http_response (                                +
   content text,                                                  +
   status_code integer,                                           +
   created timestamp with time zone,                              +
   id bigint,                                                     +
   content_type text,                                             +
   timed_out boolean,                                             +
   error_msg text,                                                +
   headers jsonb                                                  +
 );                                                               +
 
 CREATE TABLE net.http_request_queue (                            +
   id bigint,                                                     +
   body bytea,                                                    +
   url text,                                                      +
   headers jsonb,                                                 +
   method text,                                                   +
   timeout_milliseconds integer                                   +
 );                                                               +
 
 CREATE TABLE notify.ai_event (                                   +
   detail jsonb,                                                  +
   title text,                                                    +
   ai_event_id bigint,                                            +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   ai_rule_id bigint,                                             +
   status text,                                                   +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE notify.ai_rule (                                    +
   rule jsonb,                                                    +
   ai_rule_id bigint,                                             +
   created_at timestamp with time zone,                           +
   severity text,                                                 +
   is_active boolean,                                             +
   rule_key text,                                                 +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE notify.approval_action_log (                        +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   approval_request_id bigint,                                    +
   action_log_id bigint,                                          +
   action text,                                                   +
   line_user_id text                                              +
 );                                                               +
 
 CREATE TABLE notify.approval_request (                           +
   company_id uuid,                                               +
   title text,                                                    +
   request_type text,                                             +
   detail jsonb,                                                  +
   decided_by_line_user_id text,                                  +
   status text,                                                   +
   decided_at timestamp with time zone,                           +
   approval_request_id bigint,                                    +
   requested_at timestamp with time zone,                         +
   entity_id text                                                 +
 );                                                               +
 
 CREATE TABLE notify.audit_trail (                                +
   action text,                                                   +
   actor text,                                                    +
   company_id uuid,                                               +
   entity_type text,                                              +
   created_at timestamp with time zone,                           +
   entity_id text,                                                +
   audit_id bigint,                                               +
   actor_line_user_id text,                                       +
   detail jsonb                                                   +
 );                                                               +
 
 CREATE TABLE notify.notification_log (                           +
   route_key text,                                                +
   line_user_id text,                                             +
   last_error text,                                               +
   payload jsonb,                                                 +
   status text,                                                   +
   notification_id bigint,                                        +
   sla_violation_id uuid,                                         +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   template_key text,                                             +
   retry_count integer,                                           +
   sent_at timestamp with time zone                               +
 );                                                               +
 
 CREATE TABLE notify.notification_route (                         +
   line_user_id text,                                             +
   is_active boolean,                                             +
   company_id uuid,                                               +
   route_key text,                                                +
   created_at timestamp with time zone,                           +
   route_id bigint                                                +
 );                                                               +
 
 CREATE TABLE notify.notification_rule (                          +
   rule_key text,                                                 +
   created_at timestamp with time zone,                           +
   channel text,                                                  +
   is_active boolean,                                             +
   template_key text,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE notify.notification_template (                      +
   title text,                                                    +
   company_id uuid,                                               +
   template_key text,                                             +
   body text,                                                     +
   template_id bigint,                                            +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   kind text,                                                     +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE notify.v_audit_recent (                             +
   detail jsonb,                                                  +
   action text,                                                   +
   entity_type text,                                              +
   entity_id text,                                                +
   actor_line_user_id text,                                       +
   audit_id bigint,                                               +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   actor text                                                     +
 );                                                               +
 
 CREATE TABLE ops.alert (                                         +
   alert_type text,                                               +
   severity text,                                                 +
   closed_at timestamp with time zone,                            +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   status text,                                                   +
   detail jsonb,                                                  +
   alert_id bigint                                                +
 );                                                               +
 
 CREATE TABLE ops.alert_ack (                                     +
   ack_by text,                                                   +
   ack_at timestamp with time zone,                               +
   alert_id bigint,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ops.approval_rule (                                 +
   rule_id uuid,                                                  +
   domain text,                                                   +
   event_type text,                                               +
   threshold_amount numeric,                                      +
   is_enabled boolean,                                            +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ops.backup_log (                                    +
   status text,                                                   +
   backup_type text,                                              +
   location text,                                                 +
   executed_at timestamp with time zone,                          +
   backup_id uuid                                                 +
 );                                                               +
 
 CREATE TABLE ops.business_event (                                +
   entity_id uuid,                                                +
   currency text,                                                 +
   amount numeric,                                                +
   created_at timestamp with time zone,                           +
   created_by text,                                               +
   domain text,                                                   +
   entity_type text,                                              +
   company_id uuid,                                               +
   event_id uuid,                                                 +
   event_type text                                                +
 );                                                               +
 
 CREATE TABLE ops.document_file (                                 +
   file_path text,                                                +
   document_file_id bigint,                                       +
   generated_by uuid,                                             +
   is_active boolean,                                             +
   document_type_code text,                                       +
   document_id bigint,                                            +
   generated_at timestamp with time zone,                         +
   file_hash text                                                 +
 );                                                               +
 
 CREATE TABLE ops.document_send_history (                         +
   notified_at timestamp with time zone,                          +
   document_type_code text,                                       +
   channel_code text,                                             +
   send_fee_amount numeric,                                       +
   sent_at timestamp with time zone,                              +
   created_by uuid,                                               +
   document_id bigint,                                            +
   company_id uuid,                                               +
   currency_code text,                                            +
   send_status text,                                              +
   created_at timestamp with time zone,                           +
   retry_count integer,                                           +
   send_history_id bigint,                                        +
   resend_type_code text                                          +
 );                                                               +
 
 CREATE TABLE ops.document_send_queue (                           +
   queued_at timestamp with time zone,                            +
   channel_code text,                                             +
   document_type_code text,                                       +
   send_queue_id bigint,                                          +
   business_id bigint,                                            +
   sent_at timestamp with time zone                               +
 );                                                               +
 
 CREATE TABLE ops.document_type_master (                          +
   created_at timestamp with time zone,                           +
   is_external boolean,                                           +
   document_type_code text,                                       +
   is_chargeable_paper boolean,                                   +
   is_active boolean,                                             +
   document_type_name text                                        +
 );                                                               +
 
 CREATE TABLE ops.healthcheck_log (                               +
   run_id text,                                                   +
   error_text text,                                               +
   inet_server_addr inet,                                         +
   healthcheck_id bigint,                                         +
   inet_server_port integer,                                      +
   status text,                                                   +
   db_version text,                                               +
   ssl_on boolean,                                                +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ops.job_execution_log (                             +
   retry_count integer,                                           +
   job_execution_id uuid,                                         +
   ended_at timestamp with time zone,                             +
   detail jsonb,                                                  +
   job_name text,                                                 +
   created_at timestamp with time zone,                           +
   last_error text,                                               +
   status text,                                                   +
   can_retry boolean,                                             +
   company_id uuid,                                               +
   started_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ops.kill_switch (                                   +
   company_id uuid,                                               +
   updated_at timestamp with time zone,                           +
   reason text,                                                   +
   is_on boolean                                                  +
 );                                                               +
 
 CREATE TABLE ops.notification_outbox (                           +
   retry_count integer,                                           +
   created_by uuid,                                               +
   last_error text,                                               +
   title text,                                                    +
   max_retry integer,                                             +
   status text,                                                   +
   channel_code text,                                             +
   created_at timestamp with time zone,                           +
   run_after timestamp with time zone,                            +
   notification_id bigint,                                        +
   body text,                                                     +
   payload jsonb,                                                 +
   sent_at timestamp with time zone,                              +
   message text,                                                  +
   channel_type text,                                             +
   destination text                                               +
 );                                                               +
 
 CREATE TABLE ops.notify_queue (                                  +
   last_error text,                                               +
   next_retry_at timestamp with time zone,                        +
   status text,                                                   +
   sending_started_at timestamp with time zone,                   +
   notify_id bigint,                                              +
   locked_at timestamp with time zone,                            +
   sent_at timestamp with time zone,                              +
   severity text,                                                 +
   channel text,                                                  +
   company_id uuid,                                               +
   dedupe_hash text,                                              +
   title text,                                                    +
   retry_count integer,                                           +
   created_at timestamp with time zone,                           +
   locked_by text,                                                +
   body text                                                      +
 );                                                               +
 
 CREATE TABLE ops.ops_idempotency (                               +
   idempotency_key text,                                          +
   business_table text,                                           +
   job_type text,                                                 +
   business_id bigint,                                            +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ops.ops_job_queue (                                 +
   priority integer,                                              +
   business_id bigint,                                            +
   created_by uuid,                                               +
   status text,                                                   +
   updated_at timestamp with time zone,                           +
   job_id bigint,                                                 +
   retry_count integer,                                           +
   locked_by text,                                                +
   run_after timestamp with time zone,                            +
   job_status text,                                               +
   locked_at timestamp with time zone,                            +
   business_table text,                                           +
   executed_at timestamp with time zone,                          +
   picked_at timestamp with time zone,                            +
   attempts integer,                                              +
   document_type_code text,                                       +
   max_retry integer,                                             +
   last_error text,                                               +
   payload jsonb,                                                 +
   function_code text,                                            +
   max_attempts integer,                                          +
   finished_at timestamp with time zone,                          +
   created_at timestamp with time zone,                           +
   job_type text                                                  +
 );                                                               +
 
 CREATE TABLE ops.ops_job_result (                                +
   completed_at timestamp with time zone,                         +
   finished_at timestamp with time zone,                          +
   result_detail jsonb,                                           +
   status text,                                                   +
   result_payload jsonb,                                          +
   created_at timestamp with time zone,                           +
   job_id bigint,                                                 +
   result_message text,                                           +
   result_status text                                             +
 );                                                               +
 
 CREATE TABLE ops.pdf_generate_queue (                            +
   queued_at timestamp with time zone,                            +
   business_id bigint,                                            +
   function_code text,                                            +
   processed_at timestamp with time zone,                         +
   queue_id bigint,                                               +
   document_type_code text                                        +
 );                                                               +
 
 CREATE TABLE ops.resend_type_master (                            +
   resend_type_code text,                                         +
   is_chargeable_paper boolean,                                   +
   created_at timestamp with time zone,                           +
   resend_type_name text,                                         +
   description text,                                              +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE ops.run_log (                                       +
   created_at timestamp with time zone,                           +
   run_log_id bigint,                                             +
   runner text,                                                   +
   status text,                                                   +
   phase text,                                                    +
   detail jsonb,                                                  +
   run_id text                                                    +
 );                                                               +
 
 CREATE TABLE ops.runtime_flag (                                  +
   flag_value text,                                               +
   updated_at timestamp with time zone,                           +
   flag_key text                                                  +
 );                                                               +
 
 CREATE TABLE ops.runtime_health (                                +
   message text,                                                  +
   status text,                                                   +
   checked_at timestamp with time zone,                           +
   health_id uuid,                                                +
   component text                                                 +
 );                                                               +
 
 CREATE TABLE ops.send_channel_master (                           +
   is_paper boolean,                                              +
   created_at timestamp with time zone,                           +
   channel_name text,                                             +
   is_active boolean,                                             +
   channel_code text                                              +
 );                                                               +
 
 CREATE TABLE ops.send_fee_master (                               +
   fee_id bigint,                                                 +
   document_type_code text,                                       +
   fee_amount numeric,                                            +
   created_at timestamp with time zone,                           +
   currency_code text,                                            +
   resend_type_code text,                                         +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE ops.sla_event (                                     +
   subject_id text,                                               +
   company_id uuid,                                               +
   sla_event_id uuid,                                             +
   occurred_at timestamp with time zone,                          +
   subject_type text,                                             +
   event_type text,                                               +
   detail jsonb                                                   +
 );                                                               +
 
 CREATE TABLE ops.sla_metric (                                    +
   metric_value numeric,                                          +
   company_id uuid,                                               +
   detail jsonb,                                                  +
   metric_id bigint,                                              +
   created_at timestamp with time zone,                           +
   metric_key text                                                +
 );                                                               +
 
 CREATE TABLE ops.sla_rule (                                      +
   subject_type text,                                             +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   threshold integer,                                             +
   rule_key text,                                                 +
   severity text,                                                 +
   window_sec integer,                                            +
   updated_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ops.sla_violation (                                 +
   company_id uuid,                                               +
   window_end timestamp with time zone,                           +
   detected_at timestamp with time zone,                          +
   rule_key text,                                                 +
   window_start timestamp with time zone,                         +
   status text,                                                   +
   severity text,                                                 +
   last_error text,                                               +
   sla_violation_id uuid,                                         +
   resolved_at timestamp with time zone,                          +
   detail jsonb                                                   +
 );                                                               +
 
 CREATE TABLE ops.v_dashboard_send_summary (                      +
   channel_name text,                                             +
   document_type_name text,                                       +
   failed_rate numeric,                                           +
   failed_count bigint,                                           +
   send_count bigint,                                             +
   month text,                                                    +
   total_fee numeric                                              +
 );                                                               +
 
 CREATE TABLE ops.v_dashboard_summary (                           +
   notify_backlog bigint,                                         +
   asof timestamp with time zone,                                 +
   approvals_pending bigint,                                      +
   alerts_open bigint,                                            +
   ai_ng_24h bigint,                                              +
   critical_24h bigint                                            +
 );                                                               +
 
 CREATE TABLE ops.v_dashboard_summary_ext (                       +
   approvals_pending bigint,                                      +
   critical_24h bigint,                                           +
   runs_1h bigint,                                                +
   ai_ng_24h bigint,                                              +
   asof timestamp with time zone                                  +
 );                                                               +
 
 CREATE TABLE ops.v_document_send_fee_calc (                      +
   currency_code text,                                            +
   channel_code text,                                             +
   send_history_id bigint,                                        +
   document_type_code text,                                       +
   company_id uuid,                                               +
   calculated_fee numeric,                                        +
   resend_type_code text                                          +
 );                                                               +
 
 CREATE TABLE ops.v_open_sla_violations (                         +
   window_end timestamp with time zone,                           +
   sla_violation_id uuid,                                         +
   rule_key text,                                                 +
   detail jsonb,                                                  +
   company_id uuid,                                               +
   severity text,                                                 +
   last_error text,                                               +
   status text,                                                   +
   detected_at timestamp with time zone,                          +
   window_start timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_metrics (                             +
   cnt bigint,                                                    +
   oldest_created_at timestamp with time zone,                    +
   job_type text,                                                 +
   newest_created_at timestamp with time zone,                    +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_queue_failed (                        +
   last_error text,                                               +
   executed_at timestamp with time zone,                          +
   business_id bigint,                                            +
   document_type_code text,                                       +
   job_type text,                                                 +
   priority integer,                                              +
   status text,                                                   +
   max_retry integer,                                             +
   updated_at timestamp with time zone,                           +
   business_table text,                                           +
   created_by uuid,                                               +
   max_attempts integer,                                          +
   function_code text,                                            +
   retry_count integer,                                           +
   payload jsonb,                                                 +
   run_after timestamp with time zone,                            +
   locked_at timestamp with time zone,                            +
   attempts integer,                                              +
   job_status text,                                               +
   created_at timestamp with time zone,                           +
   locked_by text,                                                +
   job_id bigint                                                  +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_queue_open (                          +
   created_at timestamp with time zone,                           +
   function_code text,                                            +
   business_id bigint,                                            +
   payload jsonb,                                                 +
   job_id bigint,                                                 +
   job_type text,                                                 +
   document_type_code text,                                       +
   picked_at timestamp with time zone,                            +
   locked_at timestamp with time zone,                            +
   business_table text,                                           +
   priority integer,                                              +
   status text,                                                   +
   retry_count integer,                                           +
   max_retry integer                                              +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_queue_stuck (                         +
   business_table text,                                           +
   last_error text,                                               +
   locked_age interval,                                           +
   max_retry integer,                                             +
   run_after timestamp with time zone,                            +
   max_attempts integer,                                          +
   created_at timestamp with time zone,                           +
   job_id bigint,                                                 +
   document_type_code text,                                       +
   job_type text,                                                 +
   status text,                                                   +
   job_status text,                                               +
   priority integer,                                              +
   retry_count integer,                                           +
   updated_at timestamp with time zone,                           +
   business_id bigint,                                            +
   function_code text,                                            +
   locked_by text,                                                +
   attempts integer,                                              +
   finished_at timestamp with time zone,                          +
   executed_at timestamp with time zone,                          +
   created_by uuid,                                               +
   locked_at timestamp with time zone,                            +
   payload jsonb,                                                 +
   picked_at timestamp with time zone                             +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_queue_summary (                       +
   status text,                                                   +
   oldest_run_after timestamp with time zone,                     +
   job_count bigint,                                              +
   oldest_created_at timestamp with time zone                     +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_recent (                              +
   document_type_code text,                                       +
   result_status text,                                            +
   created_at timestamp with time zone,                           +
   completed_at timestamp with time zone,                         +
   job_type text,                                                 +
   business_table text,                                           +
   function_code text,                                            +
   status text,                                                   +
   updated_at timestamp with time zone,                           +
   business_id bigint,                                            +
   job_id bigint                                                  +
 );                                                               +
 
 CREATE TABLE ops.v_ops_job_result_latest (                       +
   job_id bigint,                                                 +
   created_at timestamp with time zone,                           +
   result_payload jsonb,                                          +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE ops.v_outbox_job_latest (                           +
   last_error text,                                               +
   job_execution_id uuid,                                         +
   status text,                                                   +
   retry_count integer,                                           +
   company_id uuid,                                               +
   ended_at timestamp with time zone,                             +
   job_name text,                                                 +
   detail jsonb,                                                  +
   can_retry boolean,                                             +
   started_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE ops.v_outbox_queue (                                +
   run_after timestamp with time zone,                            +
   title text,                                                    +
   created_at timestamp with time zone,                           +
   sent_at timestamp with time zone,                              +
   retry_count integer,                                           +
   max_retry integer,                                             +
   body text,                                                     +
   channel_type text,                                             +
   status text,                                                   +
   destination text,                                              +
   payload jsonb,                                                 +
   channel_code text,                                             +
   message text,                                                  +
   notification_id bigint,                                        +
   created_by uuid,                                               +
   last_error text                                                +
 );                                                               +
 
 CREATE TABLE ops.v_paper_send_cost_monthly (                     +
   total_fee numeric,                                             +
   month timestamp with time zone,                                +
   document_type_code text,                                       +
   send_count bigint,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE ops.v_recent_healthcheck (                          +
   healthcheck_id bigint,                                         +
   error_text text,                                               +
   created_at timestamp with time zone,                           +
   ssl_on boolean,                                                +
   db_version text,                                               +
   inet_server_port integer,                                      +
   run_id text,                                                   +
   status text,                                                   +
   inet_server_addr inet                                          +
 );                                                               +
 
 CREATE TABLE ops.v_send_failed_alert (                           +
   document_type_code text,                                       +
   created_at timestamp with time zone,                           +
   document_id bigint,                                            +
   send_history_id bigint,                                        +
   resend_type_code text,                                         +
   company_id uuid,                                               +
   channel_code text,                                             +
   retry_count integer                                            +
 );                                                               +
 
 CREATE TABLE ops.v_shipping_package_photos (                     +
   bucket text,                                                   +
   byte_size bigint,                                              +
   sort_order integer,                                            +
   shipping_id bigint,                                            +
   width_px integer,                                              +
   object_path text,                                              +
   content_type text,                                             +
   asset_id bigint,                                               +
   height_px integer,                                             +
   created_at timestamp with time zone,                           +
   public_url text,                                               +
   is_primary boolean                                             +
 );                                                               +
 
 CREATE TABLE ops.v_sla_events (                                  +
   event_type text,                                               +
   detail jsonb,                                                  +
   company_id uuid,                                               +
   subject_type text,                                             +
   subject_id text,                                               +
   occurred_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE planning.reservation_candidate (                    +
   company_id uuid,                                               +
   reserve_qty numeric,                                           +
   reservation_candidate_id uuid,                                 +
   source_ref text,                                               +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE public.accounting_period (                          +
   company_id uuid,                                               +
   period_year integer,                                           +
   period_id bigint,                                              +
   closed_at timestamp with time zone,                            +
   is_closed boolean,                                             +
   period_month integer                                           +
 );                                                               +
 
 CREATE TABLE public.accounts (                                   +
   is_active boolean,                                             +
   account_type text,                                             +
   account_code text,                                             +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   account_id bigint,                                             +
   account_name text                                              +
 );                                                               +
 
 CREATE TABLE public.app_user (                                   +
   created_at timestamp with time zone,                           +
   user_id uuid,                                                  +
   company_id uuid,                                               +
   is_active boolean,                                             +
   email text,                                                    +
   display_name text                                              +
 );                                                               +
 
 CREATE TABLE public.approval_completed_event (                   +
   decided_at timestamp with time zone,                           +
   status text,                                                   +
   request_id uuid,                                               +
   order_id bigint                                                +
 );                                                               +
 
 CREATE TABLE public.approval_request_with_url (                  +
   policy_id text,                                                +
   decided_at timestamp with time zone,                           +
   status text,                                                   +
   company_id uuid,                                               +
   order_id bigint,                                               +
   entity_type text,                                              +
   detected_at timestamp with time zone,                          +
   entity_id text,                                                +
   decided_by uuid,                                               +
   approval_url text,                                             +
   decision_note text,                                            +
   domain text,                                                   +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.attendance_log (                             +
   company_id uuid,                                               +
   work_date date,                                                +
   attendance_log_id bigint,                                      +
   clock_in timestamp with time zone,                             +
   work_minutes integer,                                          +
   employee_id bigint,                                            +
   clock_out timestamp with time zone                             +
 );                                                               +
 
 CREATE TABLE public.audit_trail (                                +
   action text,                                                   +
   action_category text,                                          +
   audit_trail_id bigint,                                         +
   company_id uuid,                                               +
   entity_id text,                                                +
   entity_type text,                                              +
   detail jsonb,                                                  +
   performed_by uuid,                                             +
   performed_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE public.billing_header (                             +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   customer_id bigint,                                            +
   billing_date date,                                             +
   billing_id bigint,                                             +
   billing_no text,                                               +
   status_code text,                                              +
   created_by uuid,                                               +
   total_amount numeric                                           +
 );                                                               +
 
 CREATE TABLE public.company (                                    +
   created_at timestamp with time zone,                           +
   timezone text,                                                 +
   is_active boolean,                                             +
   company_code text,                                             +
   updated_at timestamp with time zone,                           +
   company_name text,                                             +
   company_id uuid,                                               +
   currency_code text                                             +
 );                                                               +
 
 CREATE TABLE public.company_license (                            +
   is_active boolean,                                             +
   expires_at timestamp with time zone,                           +
   purchased_at timestamp with time zone,                         +
   company_license_id bigint,                                     +
   license_code text,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.company_users (                              +
   role_code text,                                                +
   company_id uuid,                                               +
   user_id uuid,                                                  +
   company_user_id bigint,                                        +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.customer (                                   +
   company_id uuid,                                               +
   is_active boolean,                                             +
   customer_id bigint,                                            +
   billing_address text,                                          +
   payment_term text,                                             +
   created_at timestamp with time zone,                           +
   shipping_address text,                                         +
   customer_code text,                                            +
   customer_name text,                                            +
   credit_limit numeric                                           +
 );                                                               +
 
 CREATE TABLE public.document_sequence (                          +
   current_no bigint,                                             +
   sequence_id bigint,                                            +
   doc_type text,                                                 +
   updated_at timestamp with time zone,                           +
   company_id uuid,                                               +
   prefix text                                                    +
 );                                                               +
 
 CREATE TABLE public.employee (                                   +
   employee_code text,                                            +
   is_active boolean,                                             +
   company_id uuid,                                               +
   employee_id bigint,                                            +
   hired_date date,                                               +
   employee_name text,                                            +
   department_id bigint,                                          +
   position_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.employment_contract (                        +
   created_at timestamp with time zone,                           +
   start_date date,                                               +
   employment_contract_id bigint,                                 +
   end_date date,                                                 +
   base_salary numeric,                                           +
   company_id uuid,                                               +
   employee_id bigint,                                            +
   employment_type text                                           +
 );                                                               +
 
 CREATE TABLE public.hr_department (                              +
   department_name text,                                          +
   department_id bigint,                                          +
   department_code text,                                          +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.hr_position (                                +
   position_code text,                                            +
   position_name text,                                            +
   position_id bigint,                                            +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.invoice_pdf (                                +
   company_id uuid,                                               +
   invoice_pdf_id bigint,                                         +
   file_path text,                                                +
   billing_id bigint,                                             +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.item_category (                              +
   parent_category_id bigint,                                     +
   category_code text,                                            +
   item_category_id bigint,                                       +
   company_id uuid,                                               +
   category_name text,                                            +
   category_level integer                                         +
 );                                                               +
 
 CREATE TABLE public.journal_entries (                            +
   source_id text,                                                +
   journal_date date,                                             +
   period_id bigint,                                              +
   company_id uuid,                                               +
   description text,                                              +
   created_by uuid,                                               +
   source_type text,                                              +
   journal_id bigint,                                             +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.journal_lines (                              +
   memo text,                                                     +
   account_id bigint,                                             +
   credit_amount numeric,                                         +
   journal_id bigint,                                             +
   line_no integer,                                               +
   debit_amount numeric,                                          +
   journal_line_id bigint                                         +
 );                                                               +
 
 CREATE TABLE public.leave_request (                              +
   status_code text,                                              +
   created_at timestamp with time zone,                           +
   employee_id bigint,                                            +
   end_date date,                                                 +
   leave_type_code text,                                          +
   company_id uuid,                                               +
   leave_request_id bigint,                                       +
   approved_by uuid,                                              +
   start_date date                                                +
 );                                                               +
 
 CREATE TABLE public.leave_type (                                 +
   leave_type_code text,                                          +
   leave_type_name text                                           +
 );                                                               +
 
 CREATE TABLE public.license_master (                             +
   code text,                                                     +
   is_active boolean,                                             +
   name text,                                                     +
   description text                                               +
 );                                                               +
 
 CREATE TABLE public.login_history (                              +
   user_agent text,                                               +
   logged_in_at timestamp with time zone,                         +
   login_id bigint,                                               +
   ip_addr inet,                                                  +
   user_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE public.manufacturing_cost_snapshot (                +
   company_id uuid,                                               +
   total_cost numeric,                                            +
   snapshot_at timestamp with time zone,                          +
   work_order_id bigint,                                          +
   manufacturing_cost_snapshot_id bigint                          +
 );                                                               +
 
 CREATE TABLE public.manufacturing_execution (                    +
   status_code text,                                              +
   company_id uuid,                                               +
   work_order_id bigint,                                          +
   warehouse_id bigint,                                           +
   execution_id bigint,                                           +
   executed_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE public.mps_run (                                    +
   run_type text,                                                 +
   run_at timestamp with time zone,                               +
   company_id uuid,                                               +
   mps_run_id bigint                                              +
 );                                                               +
 
 CREATE TABLE public.mrp_allocation (                             +
   source_type text,                                              +
   source_id text,                                                +
   mrp_requirement_id bigint,                                     +
   mrp_allocation_id bigint,                                      +
   qty_allocated numeric                                          +
 );                                                               +
 
 CREATE TABLE public.mrp_run (                                    +
   company_id uuid,                                               +
   run_type text,                                                 +
   mrp_run_id bigint,                                             +
   run_at timestamp with time zone                                +
 );                                                               +
 
 CREATE TABLE public.order_header (                               +
   customer_id bigint,                                            +
   remarks text,                                                  +
   status_code text,                                              +
   created_by uuid,                                               +
   order_date date,                                               +
   order_id bigint,                                               +
   order_no text,                                                 +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.payment (                                    +
   payment_date date,                                             +
   partner_type text,                                             +
   partner_id bigint,                                             +
   company_id uuid,                                               +
   payment_id bigint,                                             +
   status_code text,                                              +
   bank_account_id bigint,                                        +
   created_at timestamp with time zone,                           +
   payment_type text,                                             +
   amount numeric                                                 +
 );                                                               +
 
 CREATE TABLE public.payroll_run (                                +
   pay_month date,                                                +
   payroll_run_id bigint,                                         +
   status_code text,                                              +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.payroll_slip (                               +
   payroll_slip_id bigint,                                        +
   payroll_run_id bigint,                                         +
   created_at timestamp with time zone,                           +
   employee_id bigint,                                            +
   gross_pay numeric,                                             +
   net_pay numeric                                                +
 );                                                               +
 
 CREATE TABLE public.permission_groups (                          +
   company_id uuid,                                               +
   group_code text,                                               +
   created_at timestamp with time zone,                           +
   group_name text,                                               +
   group_id bigint                                                +
 );                                                               +
 
 CREATE TABLE public.permissions (                                +
   is_active boolean,                                             +
   permission_id bigint,                                          +
   code text,                                                     +
   created_at timestamp with time zone,                           +
   name text,                                                     +
   company_id uuid,                                               +
   description text                                               +
 );                                                               +
 
 CREATE TABLE public.process_master (                             +
   company_id uuid,                                               +
   process_id bigint,                                             +
   process_name text,                                             +
   process_code text                                              +
 );                                                               +
 
 CREATE TABLE public.purchase_invoice (                           +
   purchase_invoice_id bigint,                                    +
   invoice_no text,                                               +
   supplier_id bigint,                                            +
   invoice_date date,                                             +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   total_amount numeric,                                          +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE public.purchase_order_header (                      +
   company_id uuid,                                               +
   purchase_order_no text,                                        +
   supplier_id bigint,                                            +
   created_at timestamp with time zone,                           +
   order_date date,                                               +
   created_by uuid,                                               +
   status_code text,                                              +
   purchase_order_id bigint                                       +
 );                                                               +
 
 CREATE TABLE public.purchase_quotation (                         +
   quotation_no text,                                             +
   created_at timestamp with time zone,                           +
   purchase_quotation_id bigint,                                  +
   status_code text,                                              +
   supplier_id bigint,                                            +
   company_id uuid,                                               +
   quotation_date date                                            +
 );                                                               +
 
 CREATE TABLE public.purchase_receipt (                           +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   purchase_order_id bigint,                                      +
   receipt_id bigint,                                             +
   company_id uuid,                                               +
   receipt_date date,                                             +
   warehouse_id bigint                                            +
 );                                                               +
 
 CREATE TABLE public.purchase_requisition (                       +
   company_id uuid,                                               +
   requisition_date date,                                         +
   purchase_requisition_id bigint,                                +
   requisition_no text,                                           +
   status_code text,                                              +
   created_at timestamp with time zone,                           +
   requester_id uuid                                              +
 );                                                               +
 
 CREATE TABLE public.purchase_three_way_match (                   +
   matched_at timestamp with time zone,                           +
   status_code text,                                              +
   purchase_order_detail_id bigint,                               +
   company_id uuid,                                               +
   purchase_three_way_match_id bigint,                            +
   purchase_invoice_detail_id bigint,                             +
   receipt_detail_id bigint                                       +
 );                                                               +
 
 CREATE TABLE public.return_header (                              +
   created_by uuid,                                               +
   return_no text,                                                +
   return_date date,                                              +
   company_id uuid,                                               +
   return_id bigint,                                              +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   billing_id bigint                                              +
 );                                                               +
 
 CREATE TABLE public.routing_operation (                          +
   process_id bigint,                                             +
   routing_operation_id bigint,                                   +
   operation_no integer,                                          +
   routing_id bigint,                                             +
   std_time_minutes numeric                                       +
 );                                                               +
 
 CREATE TABLE public.sales_quotation (                            +
   sales_quotation_id bigint,                                     +
   customer_id bigint,                                            +
   created_by uuid,                                               +
   status_code text,                                              +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   quotation_date date,                                           +
   quotation_no text                                              +
 );                                                               +
 
 CREATE TABLE public.shipping_header (                            +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   shipping_fee numeric,                                          +
   order_id bigint,                                               +
   shipping_id bigint,                                            +
   shipping_date date,                                            +
   created_by uuid,                                               +
   shipping_no text,                                              +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE public.status_history (                             +
   from_status_code text,                                         +
   status_history_id bigint,                                      +
   to_status_code text,                                           +
   changed_at timestamp with time zone,                           +
   reason text,                                                   +
   entity_type text,                                              +
   entity_id text,                                                +
   changed_by uuid,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.status_master (                              +
   status_code text,                                              +
   is_terminal boolean,                                           +
   entity_type text,                                              +
   status_name text,                                              +
   status_id bigint,                                              +
   sort_order integer                                             +
 );                                                               +
 
 CREATE TABLE public.supplier_master (                            +
   tax_handling text,                                             +
   supplier_name text,                                            +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   is_active boolean,                                             +
   supplier_code text,                                            +
   supplier_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.sync_queue (                                 +
   entity_type text,                                              +
   created_at timestamp with time zone,                           +
   retry_count integer,                                           +
   company_id uuid,                                               +
   action text,                                                   +
   status text,                                                   +
   entity_id text,                                                +
   payload jsonb,                                                 +
   updated_at timestamp with time zone,                           +
   sync_id bigint,                                                +
   last_error text                                                +
 );                                                               +
 
 CREATE TABLE public.user_permissions (                           +
   permission_id bigint,                                          +
   granted_at timestamp with time zone,                           +
   user_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE public.v_accounting_journal_draft_read (            +
   company_id uuid,                                               +
   journal_draft_id uuid,                                         +
   occurred_at timestamp with time zone,                          +
   generated_at timestamp with time zone,                         +
   amount numeric,                                                +
   currency text,                                                 +
   source_view text,                                              +
   note text,                                                     +
   source_domain text,                                            +
   status text,                                                   +
   draft_type text,                                               +
   source_event_id text                                           +
 );                                                               +
 
 CREATE TABLE public.v_alert_unbilled_shipping (                  +
   shipping_date date,                                            +
   shipping_id bigint,                                            +
   company_id uuid,                                               +
   shipping_no text                                               +
 );                                                               +
 
 CREATE TABLE public.v_ap_accrual_preview (                       +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   event_date timestamp with time zone,                           +
   source_order_detail_id uuid,                                   +
   receipt_qty numeric,                                           +
   source_event_id uuid,                                          +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE public.v_approval_approved_list (                   +
   domain text,                                                   +
   entity_type text,                                              +
   approved_at timestamp with time zone,                          +
   approved_by uuid,                                              +
   company_id uuid,                                               +
   approval_note text,                                            +
   entity_id text,                                                +
   request_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_approval_domain_summary (                  +
   company_id uuid,                                               +
   rejected_count bigint,                                         +
   approved_count bigint,                                         +
   pending_count bigint,                                          +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE public.v_approval_home_summary (                    +
   rejected_count bigint,                                         +
   pending_count bigint,                                          +
   approved_count bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_approval_log (                             +
   approval_log_id uuid,                                          +
   note text,                                                     +
   acted_at timestamp with time zone,                             +
   actor uuid,                                                    +
   action text,                                                   +
   approval_request_id uuid                                       +
 );                                                               +
 
 CREATE TABLE public.v_approval_pending_list (                    +
   decided_at timestamp with time zone,                           +
   domain text,                                                   +
   entity_id text,                                                +
   company_id uuid,                                               +
   decided_by uuid,                                               +
   detected_at timestamp with time zone,                          +
   reason text,                                                   +
   entity_type text,                                              +
   decision_note text,                                            +
   request_id uuid,                                               +
   pending_duration interval                                      +
 );                                                               +
 
 CREATE TABLE public.v_approval_rejected_list (                   +
   rejected_at timestamp with time zone,                          +
   entity_type text,                                              +
   entity_id text,                                                +
   request_id uuid,                                               +
   company_id uuid,                                               +
   rejected_by uuid,                                              +
   rejection_note text,                                           +
   domain text                                                    +
 );                                                               +
 
 CREATE TABLE public.v_approval_request (                         +
   decided_at timestamp with time zone,                           +
   detected_at timestamp with time zone,                          +
   request_id uuid,                                               +
   decided_by uuid,                                               +
   domain text,                                                   +
   reason text,                                                   +
   order_id bigint,                                               +
   entity_id text,                                                +
   decision_note text,                                            +
   severity text,                                                 +
   entity_type text,                                              +
   status text,                                                   +
   policy_id text,                                                +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_approval_status_summary (                  +
   request_count bigint,                                          +
   status text,                                                   +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_approval_summary (                         +
   rejected_count bigint,                                         +
   pending_count bigint,                                          +
   approved_count bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_ar_accrual_preview (                       +
   shipped_qty numeric,                                           +
   created_at timestamp with time zone,                           +
   shipped_date date,                                             +
   item_id uuid,                                                  +
   source_event_id uuid,                                          +
   company_id uuid,                                               +
   shipping_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.v_audit_approval_log_read (                  +
   approval_log_id uuid,                                          +
   acted_at timestamp with time zone,                             +
   actor uuid,                                                    +
   action text,                                                   +
   note text,                                                     +
   approval_request_id uuid                                       +
 );                                                               +
 
 CREATE TABLE public.v_audit_approval_request_read (              +
   reason text,                                                   +
   decided_at timestamp with time zone,                           +
   company_id uuid,                                               +
   decision_note text,                                            +
   entity_id text,                                                +
   status text,                                                   +
   domain text,                                                   +
   order_id bigint,                                               +
   request_id uuid,                                               +
   decided_by uuid,                                               +
   detected_at timestamp with time zone,                          +
   severity text,                                                 +
   policy_id text,                                                +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE public.v_audit_event_read (                         +
   occurred_at timestamp with time zone,                          +
   recorded_at timestamp with time zone,                          +
   approval_required boolean,                                     +
   business_domain text,                                          +
   event_key text,                                                +
   approved_by uuid,                                              +
   approved_at timestamp with time zone,                          +
   audit_scope text,                                              +
   context jsonb,                                                 +
   task_name text,                                                +
   audit_event_id bigint,                                         +
   severity text,                                                 +
   company_id uuid,                                               +
   reason_code text                                               +
 );                                                               +
 
 CREATE TABLE public.v_audit_kpi_summary (                        +
   company_id uuid,                                               +
   auto_fixed_count bigint,                                       +
   severity text,                                                 +
   event_count bigint,                                            +
   audit_scope text,                                              +
   last_occurred_at timestamp with time zone,                     +
   quarantined_count bigint,                                      +
   business_domain text                                           +
 );                                                               +
 
 CREATE TABLE public.v_audit_kpi_weekly (                         +
   event_count bigint,                                            +
   severity text,                                                 +
   week timestamp with time zone,                                 +
   company_id uuid,                                               +
   business_domain text                                           +
 );                                                               +
 
 CREATE TABLE public.v_audit_ng_event_read (                      +
   severity text,                                                 +
   audit_scope text,                                              +
   auto_fixed boolean,                                            +
   business_domain text,                                          +
   occurred_at timestamp with time zone,                          +
   approved_at timestamp with time zone,                          +
   company_id uuid,                                               +
   quarantined boolean,                                           +
   approval_required boolean,                                     +
   ng_event_id bigint,                                            +
   reason_code text,                                              +
   task_name text,                                                +
   phase text,                                                    +
   event_key text,                                                +
   approved_by uuid,                                              +
   retry_count integer,                                           +
   context jsonb                                                  +
 );                                                               +
 
 CREATE TABLE public.v_core_audit_trail (                         +
   performed_at timestamp with time zone,                         +
   detail jsonb,                                                  +
   entity_type text,                                              +
   company_id uuid,                                               +
   performed_by uuid,                                             +
   action text,                                                   +
   audit_trail_id bigint,                                         +
   entity_id text,                                                +
   action_category text                                           +
 );                                                               +
 
 CREATE TABLE public.v_core_company (                             +
   company_id uuid,                                               +
   currency_code text,                                            +
   is_active boolean,                                             +
   updated_at timestamp with time zone,                           +
   timezone text,                                                 +
   company_code text,                                             +
   created_at timestamp with time zone,                           +
   company_name text                                              +
 );                                                               +
 
 CREATE TABLE public.v_core_company_license (                     +
   license_code text,                                             +
   purchased_at timestamp with time zone,                         +
   expires_at timestamp with time zone,                           +
   is_active boolean,                                             +
   company_id uuid,                                               +
   company_license_id bigint                                      +
 );                                                               +
 
 CREATE TABLE public.v_core_company_permission (                  +
   enabled boolean,                                               +
   company_id uuid,                                               +
   company_permission_id bigint,                                  +
   created_at timestamp with time zone,                           +
   permission_code text                                           +
 );                                                               +
 
 CREATE TABLE public.v_core_journal_source_link (                 +
   journal_source_link_id bigint,                                 +
   source_type text,                                              +
   created_at timestamp with time zone,                           +
   source_id text,                                                +
   journal_id bigint                                              +
 );                                                               +
 
 CREATE TABLE public.v_core_payment_term (                        +
   payment_day integer,                                           +
   description text,                                              +
   closing_day integer,                                           +
   term_name text,                                                +
   payment_offset_month integer,                                  +
   payment_term_id bigint,                                        +
   term_code text,                                                +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE public.v_core_posting_profile (                     +
   is_active boolean,                                             +
   posting_profile_id bigint,                                     +
   profile_code text,                                             +
   debit_account_id bigint,                                       +
   company_id uuid,                                               +
   description text,                                              +
   credit_account_id bigint,                                      +
   source_type text                                               +
 );                                                               +
 
 CREATE TABLE public.v_core_status_history (                      +
   entity_id text,                                                +
   to_status_code text,                                           +
   changed_by uuid,                                               +
   from_status_code text,                                         +
   status_history_id bigint,                                      +
   company_id uuid,                                               +
   reason text,                                                   +
   changed_at timestamp with time zone,                           +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE public.v_finance_bank_account (                     +
   account_type text,                                             +
   account_name text,                                             +
   account_number text,                                           +
   branch_name text,                                              +
   bank_name text,                                                +
   currency_code text,                                            +
   is_active boolean,                                             +
   company_id uuid,                                               +
   bank_account_id bigint                                         +
 );                                                               +
 
 CREATE TABLE public.v_finance_bank_statement_line (              +
   bank_statement_id bigint,                                      +
   balance_amount numeric,                                        +
   debit_amount numeric,                                          +
   credit_amount numeric,                                         +
   line_no integer,                                               +
   bank_statement_line_id bigint,                                 +
   description text,                                              +
   transaction_date date                                          +
 );                                                               +
 
 CREATE TABLE public.v_finance_payment (                          +
   amount numeric,                                                +
   status_code text,                                              +
   payment_type text,                                             +
   partner_id bigint,                                             +
   created_at timestamp with time zone,                           +
   partner_type text,                                             +
   company_id uuid,                                               +
   payment_id bigint,                                             +
   payment_date date,                                             +
   bank_account_id bigint                                         +
 );                                                               +
 
 CREATE TABLE public.v_finance_payment_allocation (               +
   payment_id bigint,                                             +
   allocated_at timestamp with time zone,                         +
   source_id bigint,                                              +
   source_type text,                                              +
   allocated_amount numeric,                                      +
   payment_allocation_id bigint                                   +
 );                                                               +
 
 CREATE TABLE public.v_hr_attendance_log (                        +
   clock_in timestamp with time zone,                             +
   clock_out timestamp with time zone,                            +
   employee_id bigint,                                            +
   company_id uuid,                                               +
   work_minutes integer,                                          +
   work_date date,                                                +
   attendance_log_id bigint                                       +
 );                                                               +
 
 CREATE TABLE public.v_hr_employee (                              +
   company_id uuid,                                               +
   employee_id bigint,                                            +
   department_id bigint,                                          +
   employee_name text,                                            +
   is_active boolean,                                             +
   position_id bigint,                                            +
   employee_code text,                                            +
   hired_date date                                                +
 );                                                               +
 
 CREATE TABLE public.v_hr_employment_contract (                   +
   base_salary numeric,                                           +
   start_date date,                                               +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   employment_contract_id bigint,                                 +
   employment_type text,                                          +
   end_date date,                                                 +
   employee_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.v_hr_leave_request (                         +
   created_at timestamp with time zone,                           +
   approved_by uuid,                                              +
   leave_request_id bigint,                                       +
   status_code text,                                              +
   company_id uuid,                                               +
   end_date date,                                                 +
   leave_type_code text,                                          +
   start_date date,                                               +
   employee_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.v_hr_payroll_run (                           +
   payroll_run_id bigint,                                         +
   pay_month date,                                                +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_hr_payroll_slip (                          +
   payroll_run_id bigint,                                         +
   payroll_slip_id bigint,                                        +
   net_pay numeric,                                               +
   gross_pay numeric,                                             +
   employee_id bigint,                                            +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.v_inventory_change_history_read (            +
   detail jsonb,                                                  +
   performed_by uuid,                                             +
   entity_type text,                                              +
   audit_trail_id bigint,                                         +
   action_category text,                                          +
   entity_id text,                                                +
   performed_at timestamp with time zone,                         +
   action text,                                                   +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_inventory_event_read (                     +
   company_id uuid,                                               +
   event_id uuid,                                                 +
   quantity numeric,                                              +
   created_at timestamp with time zone,                           +
   source_ref text,                                               +
   event_type text,                                               +
   item_id uuid,                                                  +
   event_date timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.v_inventory_out_event_read (                 +
   quantity numeric,                                              +
   source_ref text,                                               +
   created_at timestamp with time zone,                           +
   item_id uuid,                                                  +
   event_date timestamp with time zone,                           +
   event_id uuid,                                                 +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_manufacturing_cost_snapshot (+
   snapshot_at timestamp with time zone,                          +
   work_order_id bigint,                                          +
   manufacturing_cost_snapshot_id bigint,                         +
   total_cost numeric,                                            +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_mps_run (                    +
   mps_run_id bigint,                                             +
   run_at timestamp with time zone,                               +
   company_id uuid,                                               +
   run_type text                                                  +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_mrp_allocation (             +
   source_id text,                                                +
   qty_allocated numeric,                                         +
   mrp_allocation_id bigint,                                      +
   mrp_requirement_id bigint,                                     +
   source_type text                                               +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_mrp_run (                    +
   run_at timestamp with time zone,                               +
   mrp_run_id bigint,                                             +
   company_id uuid,                                               +
   run_type text                                                  +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_routing_operation (          +
   routing_id bigint,                                             +
   process_id bigint,                                             +
   routing_operation_id bigint,                                   +
   operation_no integer,                                          +
   std_time_minutes numeric                                       +
 );                                                               +
 
 CREATE TABLE public.v_manufacturing_yield_metric (               +
   metric_date date,                                              +
   company_id uuid,                                               +
   yield_rate numeric,                                            +
   yield_metric_id bigint,                                        +
   process_id bigint                                              +
 );                                                               +
 
 CREATE TABLE public.v_ng_daily_trend (                           +
   event_count bigint,                                            +
   severity text,                                                 +
   company_id uuid,                                               +
   day timestamp with time zone                                   +
 );                                                               +
 
 CREATE TABLE public.v_ng_event (                                 +
   context jsonb,                                                 +
   phase text,                                                    +
   audit_scope text,                                              +
   event_key text,                                                +
   task_name text,                                                +
   reason_code text,                                              +
   auto_fixed boolean,                                            +
   quarantined boolean,                                           +
   occurred_at timestamp with time zone,                          +
   approved_by uuid,                                              +
   ng_event_id bigint,                                            +
   approval_required boolean,                                     +
   approved_at timestamp with time zone,                          +
   company_id uuid,                                               +
   business_domain text,                                          +
   severity text,                                                 +
   retry_count integer                                            +
 );                                                               +
 
 CREATE TABLE public.v_ng_event_list (                            +
   event_key text,                                                +
   retry_count integer,                                           +
   task_name text,                                                +
   approved_at timestamp with time zone,                          +
   ng_event_id bigint,                                            +
   reason_code text,                                              +
   quarantined boolean,                                           +
   audit_scope text,                                              +
   auto_fixed boolean,                                            +
   severity text,                                                 +
   phase text,                                                    +
   company_id uuid,                                               +
   business_domain text,                                          +
   occurred_at timestamp with time zone,                          +
   approval_required boolean                                      +
 );                                                               +
 
 CREATE TABLE public.v_ng_reason_stats (                          +
   company_id uuid,                                               +
   event_count bigint,                                            +
   reason_code text,                                              +
   severity text                                                  +
 );                                                               +
 
 CREATE TABLE public.v_ops_backup_log_read (                      +
   backup_type text,                                              +
   status text,                                                   +
   location text,                                                 +
   backup_id uuid,                                                +
   executed_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE public.v_ops_healthcheck_log_read (                 +
   status text,                                                   +
   ssl_on boolean,                                                +
   created_at timestamp with time zone,                           +
   error_text text,                                               +
   inet_server_addr inet,                                         +
   healthcheck_id bigint,                                         +
   db_version text,                                               +
   inet_server_port integer,                                      +
   run_id text                                                    +
 );                                                               +
 
 CREATE TABLE public.v_ops_job_execution_log_read (               +
   retry_count integer,                                           +
   can_retry boolean,                                             +
   job_execution_id uuid,                                         +
   company_id uuid,                                               +
   started_at timestamp with time zone,                           +
   last_error text,                                               +
   status text,                                                   +
   detail jsonb,                                                  +
   ended_at timestamp with time zone,                             +
   created_at timestamp with time zone,                           +
   job_name text                                                  +
 );                                                               +
 
 CREATE TABLE public.v_ops_run_log_read (                         +
   phase text,                                                    +
   run_id text,                                                   +
   detail jsonb,                                                  +
   runner text,                                                   +
   run_log_id bigint,                                             +
   status text,                                                   +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.v_order_status_list (                        +
   created_at timestamp with time zone,                           +
   invoiced_qty_total numeric,                                    +
   shipped_qty_total numeric,                                     +
   customer_code text,                                            +
   customer_ref bigint,                                           +
   order_no text,                                                 +
   company_id uuid,                                               +
   customer_name text,                                            +
   ordered_qty_total numeric,                                     +
   status text                                                    +
 );                                                               +
 
 CREATE TABLE public.v_policy_update_candidate (                  +
   last_occurred_at timestamp with time zone,                     +
   business_domain text,                                          +
   ng_count bigint,                                               +
   reason_code text,                                              +
   event_key text                                                 +
 );                                                               +
 
 CREATE TABLE public.v_purchase_purchase_invoice (                +
   purchase_invoice_id bigint,                                    +
   invoice_date date,                                             +
   company_id uuid,                                               +
   total_amount numeric,                                          +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   supplier_id bigint,                                            +
   invoice_no text                                                +
 );                                                               +
 
 CREATE TABLE public.v_purchase_purchase_quotation (              +
   quotation_date date,                                           +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   supplier_id bigint,                                            +
   status_code text,                                              +
   quotation_no text,                                             +
   purchase_quotation_id bigint                                   +
 );                                                               +
 
 CREATE TABLE public.v_purchase_purchase_requisition (            +
   status_code text,                                              +
   requester_id uuid,                                             +
   requisition_date date,                                         +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   purchase_requisition_id bigint,                                +
   requisition_no text                                            +
 );                                                               +
 
 CREATE TABLE public.v_purchase_purchase_three_way_match (        +
   purchase_order_detail_id bigint,                               +
   status_code text,                                              +
   receipt_detail_id bigint,                                      +
   company_id uuid,                                               +
   matched_at timestamp with time zone,                           +
   purchase_three_way_match_id bigint,                            +
   purchase_invoice_detail_id bigint                              +
 );                                                               +
 
 CREATE TABLE public.v_purchase_supplier_address (                +
   is_default boolean,                                            +
   supplier_address_id bigint,                                    +
   supplier_id bigint,                                            +
   city text,                                                     +
   address_line2 text,                                            +
   address_line1 text,                                            +
   postal_code text,                                              +
   country_code text,                                             +
   created_at timestamp with time zone,                           +
   prefecture text,                                               +
   address_type text                                              +
 );                                                               +
 
 CREATE TABLE public.v_purchase_supplier_contact (                +
   mobile text,                                                   +
   supplier_contact_id bigint,                                    +
   email text,                                                    +
   department_name text,                                          +
   contact_name text,                                             +
   is_primary boolean,                                            +
   phone text,                                                    +
   is_active boolean,                                             +
   supplier_id bigint,                                            +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE public.v_purchase_supplier_payment_term (           +
   is_active boolean,                                             +
   payment_method_code text,                                      +
   supplier_id bigint,                                            +
   valid_from date,                                               +
   valid_to date,                                                 +
   supplier_payment_term_id bigint,                               +
   payment_term_id bigint                                         +
 );                                                               +
 
 CREATE TABLE public.v_rls_table_status (                         +
   rls_enabled boolean,                                           +
   schema_name name,                                              +
   has_admin_bypass boolean,                                      +
   rls_forced boolean,                                            +
   table_name name,                                               +
   category text,                                                 +
   has_company_id boolean,                                        +
   has_company_policy boolean                                     +
 );                                                               +
 
 CREATE TABLE public.v_sales_billing_detail_read (                +
   item_id uuid,                                                  +
   billing_id bigint,                                             +
   billing_detail_id bigint,                                      +
   qty numeric,                                                   +
   amount numeric                                                 +
 );                                                               +
 
 CREATE TABLE public.v_sales_customer (                           +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   payment_term text,                                             +
   billing_address text,                                          +
   credit_limit numeric,                                          +
   shipping_address text,                                         +
   company_id uuid,                                               +
   customer_id bigint,                                            +
   customer_code text,                                            +
   customer_name text                                             +
 );                                                               +
 
 CREATE TABLE public.v_sales_customer_address (                   +
   created_at timestamp with time zone,                           +
   country_code text,                                             +
   address_line1 text,                                            +
   postal_code text,                                              +
   address_line2 text,                                            +
   customer_id bigint,                                            +
   city text,                                                     +
   is_default boolean,                                            +
   customer_address_id bigint,                                    +
   prefecture text,                                               +
   address_type text                                              +
 );                                                               +
 
 CREATE TABLE public.v_sales_customer_contact (                   +
   customer_contact_id bigint,                                    +
   customer_id bigint,                                            +
   department_name text,                                          +
   phone text,                                                    +
   is_active boolean,                                             +
   email text,                                                    +
   mobile text,                                                   +
   created_at timestamp with time zone,                           +
   is_primary boolean,                                            +
   contact_name text                                              +
 );                                                               +
 
 CREATE TABLE public.v_sales_customer_payment_term (              +
   payment_term_id bigint,                                        +
   is_active boolean,                                             +
   payment_method_code text,                                      +
   valid_from date,                                               +
   customer_payment_term_id bigint,                               +
   valid_to date,                                                 +
   customer_id bigint                                             +
 );                                                               +
 
 CREATE TABLE public.v_sales_invoice_pdf (                        +
   file_path text,                                                +
   invoice_pdf_id bigint,                                         +
   billing_id bigint,                                             +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_sales_item (                               +
   item_code text,                                                +
   item_id uuid,                                                  +
   item_name text                                                 +
 );                                                               +
 
 CREATE TABLE public.v_sales_item_category (                      +
   category_name text,                                            +
   company_id uuid,                                               +
   category_level integer,                                        +
   category_code text,                                            +
   item_category_id bigint,                                       +
   parent_category_id bigint                                      +
 );                                                               +
 
 CREATE TABLE public.v_sales_item_uom (                           +
   item_id uuid,                                                  +
   uom text                                                       +
 );                                                               +
 
 CREATE TABLE public.v_sales_order_detail_read (                  +
   ordered_qty numeric,                                           +
   order_detail_id bigint,                                        +
   item_id uuid,                                                  +
   order_id bigint,                                               +
   shipping_status text,                                          +
   shipped_qty numeric                                            +
 );                                                               +
 
 CREATE TABLE public.v_sales_order_header_read (                  +
   status_code text,                                              +
   remarks text,                                                  +
   created_at timestamp with time zone,                           +
   customer_id bigint,                                            +
   order_id bigint,                                               +
   order_no text,                                                 +
   order_date date,                                               +
   created_by uuid,                                               +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE public.v_sales_sales_quotation (                    +
   sales_quotation_id bigint,                                     +
   quotation_no text,                                             +
   customer_id bigint,                                            +
   created_at timestamp with time zone,                           +
   quotation_date date,                                           +
   company_id uuid,                                               +
   created_by uuid,                                               +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE public.v_sales_shipping_detail_read (               +
   shipping_detail_id uuid,                                       +
   shipping_id bigint,                                            +
   shipped_qty numeric,                                           +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   shipped_date date                                              +
 );                                                               +
 
 CREATE TABLE public.v_stock_out_of_stock_alert (                 +
   shortage_status text,                                          +
   company_id uuid,                                               +
   item_id uuid,                                                  +
   stock_qty numeric                                              +
 );                                                               +
 
 CREATE TABLE public.yield_metric (                               +
   process_id bigint,                                             +
   metric_date date,                                              +
   yield_rate numeric,                                            +
   yield_metric_id bigint,                                        +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE purchase.purchase_invoice (                         +
   supplier_id bigint,                                            +
   status_code text,                                              +
   purchase_invoice_id bigint,                                    +
   company_id uuid,                                               +
   invoice_no text,                                               +
   created_at timestamp with time zone,                           +
   invoice_date date,                                             +
   total_amount numeric                                           +
 );                                                               +
 
 CREATE TABLE purchase.purchase_invoice_detail (                  +
   line_no integer,                                               +
   amount numeric,                                                +
   purchase_invoice_detail_id bigint,                             +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   invoice_id bigint                                              +
 );                                                               +
 
 CREATE TABLE purchase.purchase_order_detail (                    +
   expected_date date,                                            +
   expected_qty numeric,                                          +
   purchase_order_detail_id uuid,                                 +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE purchase.purchase_order_header (                    +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   purchase_order_no text,                                        +
   order_date date,                                               +
   status_code text,                                              +
   purchase_order_id bigint,                                      +
   created_by uuid,                                               +
   supplier_id bigint                                             +
 );                                                               +
 
 CREATE TABLE purchase.purchase_quotation (                       +
   quotation_no text,                                             +
   company_id uuid,                                               +
   supplier_id bigint,                                            +
   quotation_date date,                                           +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   purchase_quotation_id bigint                                   +
 );                                                               +
 
 CREATE TABLE purchase.purchase_quotation_detail (                +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   quotation_id bigint,                                           +
   line_no integer,                                               +
   purchase_quotation_detail_id bigint,                           +
   unit_price numeric                                             +
 );                                                               +
 
 CREATE TABLE purchase.purchase_receipt (                         +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   receipt_id bigint,                                             +
   warehouse_id bigint,                                           +
   receipt_date date,                                             +
   status_code text,                                              +
   purchase_order_id bigint                                       +
 );                                                               +
 
 CREATE TABLE purchase.purchase_receipt_detail (                  +
   company_id uuid,                                               +
   item_id uuid,                                                  +
   source_order_detail_id uuid,                                   +
   receipt_qty numeric,                                           +
   receipt_date timestamp with time zone,                         +
   purchase_receipt_detail_id uuid,                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE purchase.purchase_requisition (                     +
   purchase_requisition_id bigint,                                +
   requester_id uuid,                                             +
   requisition_date date,                                         +
   requisition_no text,                                           +
   company_id uuid,                                               +
   status_code text,                                              +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE purchase.purchase_requisition_detail (              +
   required_date date,                                            +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   requisition_id bigint,                                         +
   line_no integer,                                               +
   purchase_requisition_detail_id bigint                          +
 );                                                               +
 
 CREATE TABLE purchase.purchase_three_way_match (                 +
   matched_at timestamp with time zone,                           +
   company_id uuid,                                               +
   purchase_three_way_match_id bigint,                            +
   receipt_detail_id bigint,                                      +
   status_code text,                                              +
   purchase_order_detail_id bigint,                               +
   purchase_invoice_detail_id bigint                              +
 );                                                               +
 
 CREATE TABLE purchase.supplier_address (                         +
   is_default boolean,                                            +
   country_code text,                                             +
   supplier_id bigint,                                            +
   postal_code text,                                              +
   city text,                                                     +
   address_line2 text,                                            +
   address_type text,                                             +
   created_at timestamp with time zone,                           +
   supplier_address_id bigint,                                    +
   prefecture text,                                               +
   address_line1 text                                             +
 );                                                               +
 
 CREATE TABLE purchase.supplier_contact (                         +
   is_primary boolean,                                            +
   contact_name text,                                             +
   mobile text,                                                   +
   email text,                                                    +
   supplier_id bigint,                                            +
   created_at timestamp with time zone,                           +
   department_name text,                                          +
   supplier_contact_id bigint,                                    +
   phone text,                                                    +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE purchase.supplier_item_price (                      +
   price numeric,                                                 +
   item_id uuid,                                                  +
   supplier_id bigint,                                            +
   supplier_item_price_id bigint                                  +
 );                                                               +
 
 CREATE TABLE purchase.supplier_master (                          +
   is_active boolean,                                             +
   supplier_name text,                                            +
   supplier_code text,                                            +
   tax_handling text,                                             +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   supplier_id bigint                                             +
 );                                                               +
 
 CREATE TABLE purchase.supplier_payment_term (                    +
   payment_term_id bigint,                                        +
   valid_from date,                                               +
   payment_method_code text,                                      +
   supplier_payment_term_id bigint,                               +
   is_active boolean,                                             +
   valid_to date,                                                 +
   supplier_id bigint                                             +
 );                                                               +
 
 CREATE TABLE purchase.system_control (                           +
   updated_at timestamp with time zone,                           +
   control_value text,                                            +
   control_key text                                               +
 );                                                               +
 
 CREATE TABLE purchase.v_change_history (                         +
   audit_trail_id bigint,                                         +
   entity_type text,                                              +
   action_category text,                                          +
   performed_at timestamp with time zone,                         +
   action text,                                                   +
   detail jsonb,                                                  +
   entity_id text,                                                +
   performed_by uuid,                                             +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE purchase.v_purchase_invoice_detail (                +
   amount numeric,                                                +
   purchase_invoice_detail_id bigint,                             +
   invoice_id bigint,                                             +
   qty numeric,                                                   +
   line_no integer,                                               +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE purchase.v_purchase_order_detail (                  +
   purchase_order_detail_id uuid,                                 +
   company_id uuid,                                               +
   expected_qty numeric,                                          +
   created_at timestamp with time zone,                           +
   item_id uuid,                                                  +
   expected_date date                                             +
 );                                                               +
 
 CREATE TABLE purchase.v_purchase_receipt_detail (                +
   created_at timestamp with time zone,                           +
   receipt_qty numeric,                                           +
   item_id uuid,                                                  +
   purchase_receipt_detail_id uuid,                               +
   source_order_detail_id uuid,                                   +
   company_id uuid,                                               +
   receipt_date timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE purchase.v_supplier_item_price (                    +
   supplier_id bigint,                                            +
   item_id uuid,                                                  +
   price numeric,                                                 +
   supplier_item_price_id bigint                                  +
 );                                                               +
 
 CREATE TABLE realtime.messages (                                 +
   extension text,                                                +
   private boolean,                                               +
   payload jsonb,                                                 +
   id uuid,                                                       +
   inserted_at timestamp without time zone,                       +
   topic text,                                                    +
   event text,                                                    +
   updated_at timestamp without time zone                         +
 );                                                               +
 
 CREATE TABLE realtime.schema_migrations (                        +
   inserted_at timestamp without time zone,                       +
   version bigint                                                 +
 );                                                               +
 
 CREATE TABLE realtime.subscription (                             +
   entity regclass,                                               +
   action_filter text,                                            +
   subscription_id uuid,                                          +
   created_at timestamp without time zone,                        +
   id bigint,                                                     +
   claims_role regrole,                                           +
   claims jsonb,                                                  +
   filters ARRAY                                                  +
 );                                                               +
 
 CREATE TABLE sales.billing_detail (                              +
   billing_detail_id bigint,                                      +
   billing_id bigint,                                             +
   qty numeric,                                                   +
   item_id uuid,                                                  +
   amount numeric                                                 +
 );                                                               +
 
 CREATE TABLE sales.billing_header (                              +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   status_code text,                                              +
   billing_id bigint,                                             +
   billing_no text,                                               +
   total_amount numeric,                                          +
   created_by uuid,                                               +
   customer_id bigint,                                            +
   billing_date date,                                             +
   original_billing_id bigint                                     +
 );                                                               +
 
 CREATE TABLE sales.customer (                                    +
   shipping_address text,                                         +
   customer_code text,                                            +
   is_active boolean,                                             +
   customer_id bigint,                                            +
   billing_address text,                                          +
   company_id uuid,                                               +
   payment_term text,                                             +
   credit_limit numeric,                                          +
   customer_name text,                                            +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE sales.customer_address (                            +
   customer_address_id bigint,                                    +
   created_at timestamp with time zone,                           +
   is_default boolean,                                            +
   customer_id bigint,                                            +
   address_line2 text,                                            +
   prefecture text,                                               +
   city text,                                                     +
   address_line1 text,                                            +
   country_code text,                                             +
   postal_code text,                                              +
   address_type text                                              +
 );                                                               +
 
 CREATE TABLE sales.customer_contact (                            +
   department_name text,                                          +
   email text,                                                    +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   phone text,                                                    +
   mobile text,                                                   +
   customer_contact_id bigint,                                    +
   customer_id bigint,                                            +
   is_primary boolean,                                            +
   contact_name text                                              +
 );                                                               +
 
 CREATE TABLE sales.customer_payment_term (                       +
   valid_to date,                                                 +
   customer_id bigint,                                            +
   is_active boolean,                                             +
   payment_method_code text,                                      +
   payment_term_id bigint,                                        +
   valid_from date,                                               +
   customer_payment_term_id bigint                                +
 );                                                               +
 
 CREATE TABLE sales.invoice_pdf (                                 +
   created_at timestamp with time zone,                           +
   file_path text,                                                +
   billing_id bigint,                                             +
   invoice_pdf_id bigint,                                         +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE sales.item (                                        +
   item_id uuid,                                                  +
   item_code text,                                                +
   item_name text,                                                +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE sales.item_category (                               +
   item_category_id bigint,                                       +
   company_id uuid,                                               +
   category_name text,                                            +
   parent_category_id bigint,                                     +
   category_level integer,                                        +
   category_code text                                             +
 );                                                               +
 
 CREATE TABLE sales.item_price_master (                           +
   effective_from date,                                           +
   item_price_master_id bigint,                                   +
   price numeric,                                                 +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE sales.item_uom (                                    +
   uom text,                                                      +
   item_id uuid,                                                  +
   item_uom_id bigint                                             +
 );                                                               +
 
 CREATE TABLE sales.order_detail (                                +
   ordered_qty numeric,                                           +
   order_id bigint,                                               +
   shipped_qty numeric,                                           +
   order_detail_id bigint,                                        +
   shipping_status text,                                          +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE sales.order_header (                                +
   customer_id bigint,                                            +
   status_code text,                                              +
   remarks text,                                                  +
   order_no text,                                                 +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   created_by uuid,                                               +
   order_date date,                                               +
   order_id bigint                                                +
 );                                                               +
 
 CREATE TABLE sales.price_history (                               +
   item_id uuid,                                                  +
   price numeric,                                                 +
   price_history_id uuid,                                         +
   effective_date date,                                           +
   company_id uuid,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE sales.quotation_order_link (                        +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   quotation_order_link_id bigint,                                +
   order_id bigint,                                               +
   converted_at timestamp with time zone,                         +
   converted_by uuid,                                             +
   quotation_id bigint                                            +
 );                                                               +
 
 CREATE TABLE sales.return_detail (                               +
   item_id uuid,                                                  +
   return_detail_id bigint,                                       +
   return_id bigint,                                              +
   qty numeric                                                    +
 );                                                               +
 
 CREATE TABLE sales.return_header (                               +
   created_at timestamp with time zone,                           +
   company_id uuid,                                               +
   billing_id bigint,                                             +
   shipping_id bigint,                                            +
   return_date date,                                              +
   created_by uuid,                                               +
   return_no text,                                                +
   return_id bigint,                                              +
   status_code text                                               +
 );                                                               +
 
 CREATE TABLE sales.sale_event (                                  +
   reason text,                                                   +
   company_id uuid,                                               +
   sale_event_id uuid,                                            +
   sale_event_type text,                                          +
   item_id uuid,                                                  +
   created_at timestamp with time zone,                           +
   event_date timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE sales.sales_quotation (                             +
   quotation_date date,                                           +
   quotation_no text,                                             +
   customer_id bigint,                                            +
   created_at timestamp with time zone,                           +
   created_by uuid,                                               +
   status_code text,                                              +
   company_id uuid,                                               +
   sales_quotation_id bigint                                      +
 );                                                               +
 
 CREATE TABLE sales.sales_quotation_detail (                      +
   sales_quotation_detail_id bigint,                              +
   qty numeric,                                                   +
   unit_price numeric,                                            +
   line_no integer,                                               +
   quotation_id bigint,                                           +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE sales.shipping_detail (                             +
   created_at timestamp with time zone,                           +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   shipping_id bigint,                                            +
   shipped_date date,                                             +
   shipping_detail_id uuid,                                       +
   shipped_qty numeric                                            +
 );                                                               +
 
 CREATE TABLE sales.shipping_header (                             +
   shipping_date date,                                            +
   created_by uuid,                                               +
   company_id uuid,                                               +
   status_code text,                                              +
   shipping_no text,                                              +
   created_at timestamp with time zone,                           +
   shipping_fee numeric,                                          +
   shipping_id bigint,                                            +
   order_id bigint                                                +
 );                                                               +
 
 CREATE TABLE sales.shipping_revision (                           +
   created_at timestamp with time zone,                           +
   shipping_id bigint,                                            +
   before_unit_price numeric,                                     +
   approved_by uuid,                                              +
   revised_at timestamp with time zone,                           +
   revision_no integer,                                           +
   after_qty numeric,                                             +
   shipping_revision_id bigint,                                   +
   revised_by uuid,                                               +
   reason text,                                                   +
   before_qty numeric,                                            +
   after_unit_price numeric,                                      +
   approved_at timestamp with time zone,                          +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE sales.system_control (                              +
   control_key text,                                              +
   updated_at timestamp with time zone,                           +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE sales.v_change_history (                            +
   audit_trail_id bigint,                                         +
   detail jsonb,                                                  +
   performed_at timestamp with time zone,                         +
   company_id uuid,                                               +
   action text,                                                   +
   performed_by uuid,                                             +
   entity_id text,                                                +
   action_category text,                                          +
   entity_type text                                               +
 );                                                               +
 
 CREATE TABLE sales.v_order_detail_shipping_status (              +
   shipped_qty numeric,                                           +
   ordered_qty numeric,                                           +
   item_id uuid,                                                  +
   order_id bigint,                                               +
   shipping_status text,                                          +
   order_detail_id bigint                                         +
 );                                                               +
 
 CREATE TABLE sales.v_order_header_read (                         +
   remarks text,                                                  +
   order_date date,                                               +
   status_code text,                                              +
   company_id uuid,                                               +
   created_by uuid,                                               +
   customer_id bigint,                                            +
   order_no text,                                                 +
   created_at timestamp with time zone,                           +
   order_id bigint                                                +
 );                                                               +
 
 CREATE TABLE sales.v_sales_billing_detail (                      +
   amount numeric,                                                +
   billing_id bigint,                                             +
   billing_detail_id bigint,                                      +
   qty numeric,                                                   +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE sales.v_sales_order_detail (                        +
   shipping_status text,                                          +
   ordered_qty numeric,                                           +
   order_id bigint,                                               +
   shipped_qty numeric,                                           +
   order_detail_id bigint,                                        +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE sales.v_sales_return_detail (                       +
   return_detail_id bigint,                                       +
   item_id uuid,                                                  +
   qty numeric,                                                   +
   return_id bigint                                               +
 );                                                               +
 
 CREATE TABLE sales.v_sales_shipping_detail (                     +
   shipping_detail_id uuid,                                       +
   shipped_qty numeric,                                           +
   company_id uuid,                                               +
   shipped_date date,                                             +
   created_at timestamp with time zone,                           +
   shipping_id bigint,                                            +
   item_id uuid                                                   +
 );                                                               +
 
 CREATE TABLE shipping.confirmed_event (                          +
   confirmed_at timestamp with time zone,                         +
   company_id uuid,                                               +
   quantity numeric,                                              +
   order_id bigint,                                               +
   item_id uuid,                                                  +
   approval_request_id uuid,                                      +
   created_at timestamp with time zone,                           +
   confirmed_event_id uuid                                        +
 );                                                               +
 
 CREATE TABLE shipping.shipment_line (                            +
   company_id uuid,                                               +
   order_id bigint,                                               +
   created_at timestamp with time zone,                           +
   quantity numeric,                                              +
   item_id uuid,                                                  +
   approval_request_id uuid,                                      +
   shipped_at timestamp with time zone,                           +
   shipment_line_id uuid                                          +
 );                                                               +
 
 CREATE TABLE staging.item_register_buffer (                      +
   content_name text,                                             +
   category_s text,                                               +
   company_id uuid,                                               +
   uom_id text,                                                   +
   loaded_at timestamp with time zone,                            +
   item_name text,                                                +
   item_id uuid,                                                  +
   category_l text,                                               +
   category_m text,                                               +
   item_type text,                                                +
   item_class text                                                +
 );                                                               +
 
 CREATE TABLE staging.item_status_buffer (                        +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   loaded_at timestamp with time zone,                            +
   target_status text                                             +
 );                                                               +
 
 CREATE TABLE staging.price_revision_buffer (                     +
   new_price numeric,                                             +
   item_id uuid,                                                  +
   company_id uuid,                                               +
   effective_date date,                                           +
   loaded_at timestamp with time zone                             +
 );                                                               +
 
 CREATE TABLE storage.buckets (                                   +
   owner_id text,                                                 +
   type USER-DEFINED,                                             +
   avif_autodetection boolean,                                    +
   public boolean,                                                +
   created_at timestamp with time zone,                           +
   id text,                                                       +
   updated_at timestamp with time zone,                           +
   allowed_mime_types ARRAY,                                      +
   owner uuid,                                                    +
   file_size_limit bigint,                                        +
   name text                                                      +
 );                                                               +
 
 CREATE TABLE storage.buckets_analytics (                         +
   type USER-DEFINED,                                             +
   created_at timestamp with time zone,                           +
   deleted_at timestamp with time zone,                           +
   updated_at timestamp with time zone,                           +
   format text,                                                   +
   id uuid,                                                       +
   name text                                                      +
 );                                                               +
 
 CREATE TABLE storage.buckets_vectors (                           +
   type USER-DEFINED,                                             +
   id text,                                                       +
   updated_at timestamp with time zone,                           +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE storage.migrations (                                +
   executed_at timestamp without time zone,                       +
   name character varying,                                        +
   id integer,                                                    +
   hash character varying                                         +
 );                                                               +
 
 CREATE TABLE storage.objects (                                   +
   name text,                                                     +
   created_at timestamp with time zone,                           +
   id uuid,                                                       +
   owner_id text,                                                 +
   updated_at timestamp with time zone,                           +
   last_accessed_at timestamp with time zone,                     +
   bucket_id text,                                                +
   user_metadata jsonb,                                           +
   metadata jsonb,                                                +
   path_tokens ARRAY,                                             +
   version text,                                                  +
   owner uuid                                                     +
 );                                                               +
 
 CREATE TABLE storage.s3_multipart_uploads (                      +
   version text,                                                  +
   key text,                                                      +
   bucket_id text,                                                +
   in_progress_size bigint,                                       +
   created_at timestamp with time zone,                           +
   upload_signature text,                                         +
   user_metadata jsonb,                                           +
   id text,                                                       +
   owner_id text                                                  +
 );                                                               +
 
 CREATE TABLE storage.s3_multipart_uploads_parts (                +
   etag text,                                                     +
   upload_id text,                                                +
   version text,                                                  +
   key text,                                                      +
   owner_id text,                                                 +
   part_number integer,                                           +
   id uuid,                                                       +
   created_at timestamp with time zone,                           +
   size bigint,                                                   +
   bucket_id text                                                 +
 );                                                               +
 
 CREATE TABLE storage.vector_indexes (                            +
   metadata_configuration jsonb,                                  +
   bucket_id text,                                                +
   dimension integer,                                             +
   data_type text,                                                +
   updated_at timestamp with time zone,                           +
   distance_metric text,                                          +
   id text,                                                       +
   name text,                                                     +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.action_approval_map (                        +
   function_code text,                                            +
   action_code text,                                              +
   approval_flow_code text                                        +
 );                                                               +
 
 CREATE TABLE system.ai_agent (                                   +
   is_active boolean,                                             +
   agent_code text,                                               +
   agent_role text,                                               +
   agent_name text,                                               +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.ai_signal (                                  +
   signal_type text,                                              +
   payload jsonb,                                                 +
   signal_id bigint,                                              +
   status text,                                                   +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.ai_task (                                    +
   requested_at timestamp with time zone,                         +
   result_json jsonb,                                             +
   priority integer,                                              +
   agent_code text,                                               +
   error_text text,                                               +
   input_json jsonb,                                              +
   status text,                                                   +
   requested_by uuid,                                             +
   started_at timestamp with time zone,                           +
   task_type text,                                                +
   task_id bigint,                                                +
   completed_at timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE system.ai_task_run (                                +
   run_status text,                                               +
   task_id bigint,                                                +
   run_id bigint,                                                 +
   note text,                                                     +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.approval_action_log (                        +
   comment text,                                                  +
   action_at timestamp with time zone,                            +
   action_by uuid,                                                +
   approval_action_id bigint,                                     +
   action text,                                                   +
   approval_request_id bigint,                                    +
   step_no integer                                                +
 );                                                               +
 
 CREATE TABLE system.approval_exec_map (                          +
   worker_tag text,                                               +
   approval_flow_code text,                                       +
   command_code text                                              +
 );                                                               +
 
 CREATE TABLE system.approval_finalize_rule (                     +
   finalize_status text,                                          +
   function_code text                                             +
 );                                                               +
 
 CREATE TABLE system.approval_flow_def (                          +
   is_active boolean,                                             +
   approval_flow_code text,                                       +
   function_code text,                                            +
   module_code text,                                              +
   flow_name text,                                                +
   allow_direct boolean                                           +
 );                                                               +
 
 CREATE TABLE system.approval_request (                           +
   requested_at timestamp with time zone,                         +
   business_id bigint,                                            +
   current_step integer,                                          +
   approval_request_id bigint,                                    +
   approval_flow_code text,                                       +
   business_table text,                                           +
   requested_by uuid,                                             +
   approval_status text,                                          +
   function_code text,                                            +
   approved_at timestamp with time zone                           +
 );                                                               +
 
 CREATE TABLE system.approval_step_def (                          +
   step_name text,                                                +
   approval_flow_code text,                                       +
   step_no integer                                                +
 );                                                               +
 
 CREATE TABLE system.business_finalize_event (                    +
   sends_document boolean,                                        +
   generates_document boolean,                                    +
   requires_approval boolean,                                     +
   function_code text                                             +
 );                                                               +
 
 CREATE TABLE system.business_ops_map (                           +
   auto_send boolean,                                             +
   generate_pdf boolean,                                          +
   document_type_code text,                                       +
   function_code text                                             +
 );                                                               +
 
 CREATE TABLE system.db_session (                                 +
   session_id uuid,                                               +
   ended_by uuid,                                                 +
   user_id uuid,                                                  +
   started_by uuid,                                               +
   ended_at timestamp with time zone,                             +
   client_info text,                                              +
   started_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.exec_command (                               +
   created_at timestamp with time zone,                           +
   template_vars jsonb,                                           +
   is_active boolean,                                             +
   run_as text,                                                   +
   description text,                                              +
   created_by uuid,                                               +
   requires_approval boolean,                                     +
   command_code text,                                             +
   command_kind text,                                             +
   command_text text,                                             +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.exec_run_request (                           +
   priority integer,                                              +
   requested_at timestamp with time zone,                         +
   worker_tag text,                                               +
   picked_by uuid,                                                +
   status text,                                                   +
   rendered_command text,                                         +
   command_code text,                                             +
   completed_at timestamp with time zone,                         +
   requested_by uuid,                                             +
   stdout_text text,                                              +
   exit_code integer,                                             +
   args_json jsonb,                                               +
   stderr_text text,                                              +
   picked_at timestamp with time zone,                            +
   request_id bigint                                              +
 );                                                               +
 
 CREATE TABLE system.function_def (                               +
   function_name text,                                            +
   module_code text,                                              +
   allow_direct boolean,                                          +
   requires_approval boolean,                                     +
   function_code text                                             +
 );                                                               +
 
 CREATE TABLE system.loop_autotune_rule (                         +
   loop_code text,                                                +
   is_active boolean,                                             +
   step_down_sec integer,                                         +
   fail_ratio_threshold numeric,                                  +
   step_up_sec integer,                                           +
   interval_max_sec integer,                                      +
   interval_min_sec integer,                                      +
   rule_id bigint,                                                +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.loop_config (                                +
   loop_code text,                                                +
   next_run_at timestamp with time zone,                          +
   is_enabled boolean,                                            +
   note text,                                                     +
   last_run_at timestamp with time zone,                          +
   command_code text,                                             +
   jitter_sec integer,                                            +
   interval_sec integer,                                          +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.loop_sla_stat (                              +
   fail_count integer,                                            +
   window_end timestamp with time zone,                           +
   tick_count integer,                                            +
   stat_id bigint,                                                +
   loop_code text,                                                +
   computed_at timestamp with time zone,                          +
   window_start timestamp with time zone                          +
 );                                                               +
 
 CREATE TABLE system.loop_tick_log (                              +
   tick_status text,                                              +
   loop_code text,                                                +
   created_at timestamp with time zone,                           +
   tick_id bigint,                                                +
   note text                                                      +
 );                                                               +
 
 CREATE TABLE system.module_def (                                 +
   is_active boolean,                                             +
   module_name text,                                              +
   module_code text                                               +
 );                                                               +
 
 CREATE TABLE system.notification_endpoint (                      +
   channel_type text,                                             +
   created_at timestamp with time zone,                           +
   endpoint_code text,                                            +
   is_active boolean,                                             +
   destination text                                               +
 );                                                               +
 
 CREATE TABLE system.notification_subscription (                  +
   event_type text,                                               +
   endpoint_code text,                                            +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE system.operation_log (                              +
   session_id uuid,                                               +
   role_code text,                                                +
   module_code text,                                              +
   operated_by uuid,                                              +
   function_code text,                                            +
   target_id text,                                                +
   operation_type text,                                           +
   screen_code text,                                              +
   target_table text,                                             +
   operation_log_id bigint,                                       +
   error_message text,                                            +
   operated_at timestamp with time zone,                          +
   operation_status text                                          +
 );                                                               +
 
 CREATE TABLE system.operation_type_def (                         +
   operation_type text,                                           +
   operation_name text                                            +
 );                                                               +
 
 CREATE TABLE system.role_def (                                   +
   role_name text,                                                +
   role_code text,                                                +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE system.role_screen_permission (                     +
   screen_code text,                                              +
   can_approve boolean,                                           +
   can_edit boolean,                                              +
   can_final boolean,                                             +
   can_view boolean,                                              +
   role_code text                                                 +
 );                                                               +
 
 CREATE TABLE system.runtime_killswitch (                         +
   reason text,                                                   +
   key text,                                                      +
   updated_at timestamp with time zone,                           +
   is_enabled boolean                                             +
 );                                                               +
 
 CREATE TABLE system.screen_action_map (                          +
   target_table text,                                             +
   requires_confirmation boolean,                                 +
   requires_approval boolean,                                     +
   action_code text,                                              +
   screen_code text                                               +
 );                                                               +
 
 CREATE TABLE system.screen_master (                              +
   screen_name text,                                              +
   screen_type text,                                              +
   function_code text,                                            +
   sort_order integer,                                            +
   created_at timestamp with time zone,                           +
   module_code text,                                              +
   screen_code text                                               +
 );                                                               +
 
 CREATE TABLE system.screen_rule (                                +
   sort_order integer,                                            +
   screen_type text                                               +
 );                                                               +
 
 CREATE TABLE system.v_business_ops_pipeline (                    +
   document_type_code text,                                       +
   auto_send boolean,                                             +
   sends_document boolean,                                        +
   generate_pdf boolean,                                          +
   generates_document boolean,                                    +
   function_code text                                             +
 );                                                               +
 
 CREATE TABLE system.v_business_ops_ready (                       +
   document_type_code text,                                       +
   generate_pdf boolean,                                          +
   auto_send boolean,                                             +
   function_code text,                                            +
   document_type_name text                                        +
 );                                                               +
 
 CREATE TABLE system.v_exec_commands (                            +
   run_as text,                                                   +
   updated_at timestamp with time zone,                           +
   description text,                                              +
   requires_approval boolean,                                     +
   is_active boolean,                                             +
   command_code text                                              +
 );                                                               +
 
 CREATE TABLE system.v_exec_run_recent (                          +
   status text,                                                   +
   request_id bigint,                                             +
   completed_at timestamp with time zone,                         +
   command_code text,                                             +
   stderr_head text,                                              +
   priority integer,                                              +
   picked_at timestamp with time zone,                            +
   requested_at timestamp with time zone,                         +
   stdout_head text,                                              +
   exit_code integer                                              +
 );                                                               +
 
 CREATE TABLE system.v_loop_configs (                             +
   last_run_at timestamp with time zone,                          +
   is_enabled boolean,                                            +
   loop_code text,                                                +
   jitter_sec integer,                                            +
   command_code text,                                             +
   interval_sec integer,                                          +
   next_run_at timestamp with time zone,                          +
   updated_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE system.v_operation_log_audit (                      +
   target_table text,                                             +
   operation_status text,                                         +
   operated_at timestamp with time zone,                          +
   target_id text,                                                +
   operation_type text,                                           +
   screen_name text,                                              +
   operated_by uuid,                                              +
   module_code text,                                              +
   function_code text,                                            +
   error_message text,                                            +
   role_name text                                                 +
 );                                                               +
 
 CREATE TABLE tenant.company (                                    +
   company_name text,                                             +
   company_code text,                                             +
   is_active boolean,                                             +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE tenant.company_license (                            +
   is_enabled boolean,                                            +
   company_id uuid,                                               +
   granted_at timestamp with time zone,                           +
   license_code text                                              +
 );                                                               +
 
 CREATE TABLE tenant.license_master (                             +
   description text,                                              +
   license_code text,                                             +
   company_id uuid,                                               +
   is_active boolean                                              +
 );                                                               +
 
 CREATE TABLE vault.decrypted_secrets (                           +
   nonce bytea,                                                   +
   description text,                                              +
   name text,                                                     +
   updated_at timestamp with time zone,                           +
   secret text,                                                   +
   decrypted_secret text,                                         +
   key_id uuid,                                                   +
   id uuid,                                                       +
   created_at timestamp with time zone                            +
 );                                                               +
 
 CREATE TABLE vault.secrets (                                     +
   name text,                                                     +
   created_at timestamp with time zone,                           +
   id uuid,                                                       +
   key_id uuid,                                                   +
   nonce bytea,                                                   +
   updated_at timestamp with time zone,                           +
   secret text,                                                   +
   description text                                               +
 );                                                               +
 
 CREATE TABLE workflow.approval_request (                         +
   body text,                                                     +
   ref_entity text,                                               +
   ref_schema text,                                               +
   request_type text,                                             +
   ref_id text,                                                   +
   decision_note text,                                            +
   detail jsonb,                                                  +
   approval_request_id bigint,                                    +
   decided_at timestamp with time zone,                           +
   approved_by text,                                              +
   requested_by text,                                             +
   title text,                                                    +
   status text,                                                   +
   created_at timestamp with time zone,                           +
   company_id uuid                                                +
 );                                                               +
 
 CREATE TABLE workflow.system_control (                           +
   updated_at timestamp with time zone,                           +
   control_key text,                                              +
   control_value text                                             +
 );                                                               +
 
 CREATE TABLE workflow.v_pending_approvals (                      +
   company_id uuid,                                               +
   created_at timestamp with time zone,                           +
   approved_by text,                                              +
   status text,                                                   +
   approval_request_id bigint,                                    +
   detail jsonb,                                                  +
   title text,                                                    +
   request_type text,                                             +
   body text,                                                     +
   ref_entity text,                                               +
   decision_note text,                                            +
   ref_id text,                                                   +
   requested_by text,                                             +
   decided_at timestamp with time zone,                           +
   ref_schema text                                                +
 );                                                               +
 
(723 rows)

