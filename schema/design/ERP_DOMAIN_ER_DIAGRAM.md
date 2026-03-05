# ==================================================
# ERP DOMAIN ER DIAGRAM
# ==================================================

```mermaid
erDiagram
accounting|account_dictionary|created_at|timestamp with time zone_ {
   
}
accounting|account_dictionary|account_type|text_ {
   
}
accounting|account_dictionary|account_code|text_ {
   
}
accounting|account_dictionary|note|text_ {
   
}
accounting|account_dictionary|account_dictionary_id|uuid_ {
   
}
accounting|account_dictionary|is_active|boolean_ {
   
}
accounting|account_dictionary|account_name|text_ {
   
}
accounting|account_dictionary|created_by|text_ {
   
}
accounting|accounting_candidate|accounting_candidate_id|uuid_ {
   
}
accounting|accounting_candidate|source_ref|text_ {
   
}
accounting|accounting_candidate|amount|numeric_ {
   
}
accounting|accounting_candidate|currency|text_ {
   
}
accounting|accounting_candidate|company_id|uuid_ {
   
}
accounting|accounting_candidate|created_at|timestamp with time zone_ {
   
}
accounting|accounting_candidate|status|text_ {
   
}
accounting|invoice_period|period_type|text_ {
   
}
accounting|invoice_period|created_at|timestamp with time zone_ {
   
}
accounting|invoice_period|period_from|date_ {
   
}
accounting|invoice_period|created_by|text_ {
   
}
accounting|invoice_period|invoice_line_id|uuid_ {
   
}
accounting|invoice_period|period_to|date_ {
   
}
accounting|invoice_period|amount|numeric_ {
   
}
accounting|invoice_period|invoice_period_id|uuid_ {
   
}
accounting|invoice_period|note|text_ {
   
}
accounting|journal_candidate|journal_candidate_id|uuid_ {
   
}
accounting|journal_candidate|created_by|text_ {
   
}
accounting|journal_candidate|revenue_bucket|text_ {
   
}
accounting|journal_candidate|credit_account|text_ {
   
}
accounting|journal_candidate|invoice_period_id|uuid_ {
   
}
accounting|journal_candidate|note|text_ {
   
}
accounting|journal_candidate|created_at|timestamp with time zone_ {
   
}
accounting|journal_candidate|amount|numeric_ {
   
}
accounting|journal_candidate|debit_account|text_ {
   
}
accounting|journal_draft|source_domain|text_ {
   
}
accounting|journal_draft|source_event_id|text_ {
   
}
accounting|journal_draft|source_view|text_ {
   
}
accounting|journal_draft|amount|numeric_ {
   
}
accounting|journal_draft|draft_type|text_ {
   
}
accounting|journal_draft|generated_at|timestamp with time zone_ {
   
}
accounting|journal_draft|occurred_at|timestamp with time zone_ {
   
}
accounting|journal_draft|status|text_ {
   
}
accounting|journal_draft|journal_draft_id|uuid_ {
   
}
accounting|journal_draft|company_id|uuid_ {
   
}
accounting|journal_draft|currency|text_ {
   
}
accounting|journal_draft|note|text_ {
   
}
accounting|paper_send_fee_journal|account_code|text_ {
   
}
accounting|paper_send_fee_journal|document_type_code|text_ {
   
}
accounting|paper_send_fee_journal|created_at|timestamp with time zone_ {
   
}
accounting|paper_send_fee_journal|currency_code|text_ {
   
}
accounting|paper_send_fee_journal|description|text_ {
   
}
accounting|paper_send_fee_journal|journal_date|date_ {
   
}
accounting|paper_send_fee_journal|send_history_id|bigint_ {
   
}
accounting|paper_send_fee_journal|fee_amount|numeric_ {
   
}
accounting|paper_send_fee_journal|journal_id|bigint_ {
   
}
accounting|revenue_recognition_candidate|revenue_bucket|text_ {
   
}
accounting|revenue_recognition_candidate|created_at|timestamp with time zone_ {
   
}
accounting|revenue_recognition_candidate|target_fiscal_month|character_ {
   
}
accounting|revenue_recognition_candidate|revenue_recognition_candidate_id|uuid_ {
   
}
accounting|revenue_recognition_candidate|created_by|text_ {
   
}
accounting|revenue_recognition_candidate|invoice_period_id|uuid_ {
   
}
accounting|revenue_recognition_candidate|note|text_ {
   
}
accounting|system_control|control_key|text_ {
   
}
accounting|system_control|control_value|text_ {
   
}
accounting|system_control|updated_at|timestamp with time zone_ {
   
}
accounting|v_paper_send_fee_posting|send_history_id|bigint_ {
   
}
accounting|v_paper_send_fee_posting|company_id|uuid_ {
   
}
accounting|v_paper_send_fee_posting|source_created_at|timestamp with time zone_ {
   
}
accounting|v_paper_send_fee_posting|fee_amount|numeric_ {
   
}
accounting|v_paper_send_fee_posting|document_type_code|text_ {
   
}
accounting|v_paper_send_fee_posting|currency_code|text_ {
   
}
ai|ai_agent|created_at|timestamp with time zone_ {
   
}
ai|ai_agent|company_id|uuid_ {
   
}
ai|ai_agent|is_active|boolean_ {
   
}
ai|ai_agent|ai_name|text_ {
   
}
ai|ai_agent|version|text_ {
   
}
ai|ai_agent_policy_binding|effective_from|timestamp with time zone_ {
   
}
ai|ai_agent_policy_binding|ai_name|text_ {
   
}
ai|ai_agent_policy_binding|created_at|timestamp with time zone_ {
   
}
ai|ai_agent_policy_binding|is_active|boolean_ {
   
}
ai|ai_agent_policy_binding|policy_set_id|bigint_ {
   
}
ai|ai_agent_policy_binding|company_id|uuid_ {
   
}
ai|ai_confidence_state|confidence|numeric_ {
   
}
ai|ai_confidence_state|ai_name|text_ {
   
}
ai|ai_confidence_state|company_id|uuid_ {
   
}
ai|ai_confidence_state|updated_at|timestamp with time zone_ {
   
}
ai|ai_decision_log|confidence_before|numeric_ {
   
}
ai|ai_decision_log|created_at|timestamp with time zone_ {
   
}
ai|ai_decision_log|exit_code|integer_ {
   
}
ai|ai_decision_log|risk_after|numeric_ {
   
}
ai|ai_decision_log|mode|USER-DEFINED_ {
   
}
ai|ai_decision_log|decision_id|uuid_ {
   
}
ai|ai_decision_log|risk_before|numeric_ {
   
}
ai|ai_decision_log|ai_name|text_ {
   
}
ai|ai_decision_log|confidence_after|numeric_ {
   
}
ai|ai_decision_log|result|USER-DEFINED_ {
   
}
ai|ai_decision_log|company_id|uuid_ {
   
}
ai|ai_eval_event|payload|jsonb_ {
   
}
ai|ai_eval_event|company_id|uuid_ {
   
}
ai|ai_eval_event|ai_name|text_ {
   
}
ai|ai_eval_event|entity_id|text_ {
   
}
ai|ai_eval_event|note|text_ {
   
}
ai|ai_eval_event|entity_type|text_ {
   
}
ai|ai_eval_event|eval_event_id|bigint_ {
   
}
ai|ai_eval_event|predicted_label|text_ {
   
}
ai|ai_eval_event|actual_label|text_ {
   
}
ai|ai_eval_event|occurred_at|timestamp with time zone_ {
   
}
ai|ai_notification_event|payload_normalized|jsonb_ {
   
}
ai|ai_notification_event|last_http_status|integer_ {
   
}
ai|ai_notification_event|next_retry_at|timestamp with time zone_ {
   
}
ai|ai_notification_event|locked_by|text_ {
   
}
ai|ai_notification_event|channel_type|text_ {
   
}
ai|ai_notification_event|ai_name|text_ {
   
}
ai|ai_notification_event|requires_approval|boolean_ {
   
}
ai|ai_notification_event|status|text_ {
   
}
ai|ai_notification_event|payload|jsonb_ {
   
}
ai|ai_notification_event|sent_at|timestamp with time zone_ {
   
}
ai|ai_notification_event|company_id|uuid_ {
   
}
ai|ai_notification_event|retry_count|integer_ {
   
}
ai|ai_notification_event|quarantined_at|timestamp with time zone_ {
   
}
ai|ai_notification_event|last_error|text_ {
   
}
ai|ai_notification_event|created_at|timestamp with time zone_ {
   
}
ai|ai_notification_event|quarantine_reason|text_ {
   
}
ai|ai_notification_event|notification_id|bigint_ {
   
}
ai|ai_notification_event|event_type|text_ {
   
}
ai|ai_notification_event|locked_at|timestamp with time zone_ {
   
}
ai|ai_policy_set|policy_set_id|bigint_ {
   
}
ai|ai_policy_set|created_at|timestamp with time zone_ {
   
}
ai|ai_policy_set|policy_json|jsonb_ {
   
}
ai|ai_policy_set|policy_yaml|text_ {
   
}
ai|ai_policy_set|name|text_ {
   
}
ai|ai_policy_set|company_id|uuid_ {
   
}
ai|ai_policy_set|is_active|boolean_ {
   
}
ai|ai_risk_state|ai_name|text_ {
   
}
ai|ai_risk_state|risk|numeric_ {
   
}
ai|ai_risk_state|updated_at|timestamp with time zone_ {
   
}
ai|ai_risk_state|company_id|uuid_ {
   
}
ai|approval_request|approval_id|uuid_ {
   
}
ai|approval_request|ai_name|text_ {
   
}
ai|approval_request|decided_by|uuid_ {
   
}
ai|approval_request|status|USER-DEFINED_ {
   
}
ai|approval_request|company_id|uuid_ {
   
}
ai|approval_request|decided_at|timestamp with time zone_ {
   
}
ai|approval_request|requested_at|timestamp with time zone_ {
   
}
ai|eval_result|run_id|text_ {
   
}
ai|eval_result|eval_id|bigint_ {
   
}
ai|eval_result|created_at|timestamp with time zone_ {
   
}
ai|eval_result|score|numeric_ {
   
}
ai|eval_result|verdict|text_ {
   
}
ai|eval_result|detail|jsonb_ {
   
}
ai|eval_result|policy_key|text_ {
   
}
ai|feedback|created_at|timestamp with time zone_ {
   
}
ai|feedback|message|text_ {
   
}
ai|feedback|verdict|text_ {
   
}
ai|feedback|feedback_id|bigint_ {
   
}
ai|feedback|detail|jsonb_ {
   
}
ai|feedback|policy_key|text_ {
   
}
ai|feedback|run_id|text_ {
   
}
ai|notify_config|key|text_ {
   
}
ai|notify_config|value|jsonb_ {
   
}
ai|notify_config|updated_at|timestamp with time zone_ {
   
}
ai|policy|version|integer_ {
   
}
ai|policy|policy_yaml|text_ {
   
}
ai|policy|policy_key|text_ {
   
}
ai|policy|policy_id|bigint_ {
   
}
ai|policy|updated_at|timestamp with time zone_ {
   
}
ai|policy|is_active|boolean_ {
   
}
ai|policy|self_improvable|boolean_ {
   
}
ai|policy_state|last_seen_at|timestamp with time zone_ {
   
}
ai|policy_state|reason|text_ {
   
}
ai|policy_state|policy_set_id|bigint_ {
   
}
ai|policy_state|metric|text_ {
   
}
ai|policy_state|weight|numeric_ {
   
}
ai|policy_state|company_id|uuid_ {
   
}
ai|policy_state|ai_name|text_ {
   
}
ai|v_confidence_risk_history|risk|numeric_ {
   
}
ai|v_confidence_risk_history|company_id|uuid_ {
   
}
ai|v_confidence_risk_history|confidence|numeric_ {
   
}
ai|v_confidence_risk_history|created_at|timestamp with time zone_ {
   
}
ai|v_confidence_risk_history|ai_name|text_ {
   
}
ai|v_effective_policy|policy_set_id|bigint_ {
   
}
ai|v_effective_policy|company_id|uuid_ {
   
}
ai|v_effective_policy|effective_from|timestamp with time zone_ {
   
}
ai|v_effective_policy|ai_name|text_ {
   
}
ai|v_effective_policy|policy_json|jsonb_ {
   
}
ai|v_effective_policy|name|text_ {
   
}
ai|v_effective_policy|policy_yaml|text_ {
   
}
ai|v_eval_metrics|company_id|uuid_ {
   
}
ai|v_eval_metrics|ai_name|text_ {
   
}
ai|v_eval_metrics|fp|bigint_ {
   
}
ai|v_eval_metrics|recall_ng|numeric_ {
   
}
ai|v_eval_metrics|total|bigint_ {
   
}
ai|v_eval_metrics|fn|bigint_ {
   
}
ai|v_eval_metrics|tn|bigint_ {
   
}
ai|v_eval_metrics|precision_ng|numeric_ {
   
}
ai|v_eval_metrics|bucket_day|timestamp with time zone_ {
   
}
ai|v_eval_metrics|tp|bigint_ {
   
}
ai|v_sla_dashboard|quarantined|integer_ {
   
}
ai|v_sla_dashboard|total_runs|bigint_ {
   
}
ai|v_sla_dashboard|ng_rate|numeric_ {
   
}
ai|v_sla_dashboard|company_id|uuid_ {
   
}
ai|v_sla_dashboard|ng_count|bigint_ {
   
}
ai|v_sla_dashboard|bucket|timestamp with time zone_ {
   
}
ai|v_sla_dashboard|ng_streak_5|bigint_ {
   
}
ai|v_sla_dashboard|ai_name|text_ {
   
}
ai|v_sla_summary|ai_name|text_ {
   
}
ai|v_sla_summary|ng_rate|numeric_ {
   
}
ai|v_sla_summary|ng_count|bigint_ {
   
}
ai|v_sla_summary|bucket|timestamp with time zone_ {
   
}
ai|v_sla_summary|total_runs|bigint_ {
   
}
ai|v_sla_summary|company_id|uuid_ {
   
}
analytics|ai_apply_audit|created_at|timestamp with time zone_ {
   
}
analytics|ai_apply_audit|before_state|jsonb_ {
   
}
analytics|ai_apply_audit|company_id|uuid_ {
   
}
analytics|ai_apply_audit|job_id|uuid_ {
   
}
analytics|ai_apply_audit|audit_id|uuid_ {
   
}
analytics|ai_apply_audit|action_type|text_ {
   
}
analytics|ai_apply_audit|after_state|jsonb_ {
   
}
analytics|ai_apply_audit|applied_by|text_ {
   
}
analytics|ai_event|source_id|bigint_ {
   
}
analytics|ai_event|created_at|timestamp with time zone_ {
   
}
analytics|ai_event|is_active|boolean_ {
   
}
analytics|ai_event|severity|text_ {
   
}
analytics|ai_event|payload|jsonb_ {
   
}
analytics|ai_event|swept_at|timestamp with time zone_ {
   
}
analytics|ai_event|company_id|uuid_ {
   
}
analytics|ai_event|event_type|text_ {
   
}
analytics|ai_event|status|text_ {
   
}
analytics|ai_event|source_table|text_ {
   
}
analytics|ai_event|ai_event_id|bigint_ {
   
}
analytics|ai_insight_job|status|text_ {
   
}
analytics|ai_insight_job|result_ja|text_ {
   
}
analytics|ai_insight_job|applied_at|timestamp with time zone_ {
   
}
analytics|ai_insight_job|applied_by|text_ {
   
}
analytics|ai_insight_job|company_id|uuid_ {
   
}
analytics|ai_insight_job|proposed_action|jsonb_ {
   
}
analytics|ai_insight_job|is_applied|boolean_ {
   
}
analytics|ai_insight_job|processed_at|timestamp with time zone_ {
   
}
analytics|ai_insight_job|summary_type|text_ {
   
}
analytics|ai_insight_job|rollback_of|uuid_ {
   
}
analytics|ai_insight_job|context|jsonb_ {
   
}
analytics|ai_insight_job|job_id|uuid_ {
   
}
analytics|ai_insight_job|insight_type|text_ {
   
}
analytics|ai_insight_job|target_key|text_ {
   
}
analytics|ai_insight_job|created_at|timestamp with time zone_ {
   
}
analytics|ai_insight_job|confidence|numeric_ {
   
}
analytics|ai_job|company_id|uuid_ {
   
}
analytics|ai_job|job_type|text_ {
   
}
analytics|ai_job|finished_at|timestamp with time zone_ {
   
}
analytics|ai_job|params|jsonb_ {
   
}
analytics|ai_job|requires_approval|boolean_ {
   
}
analytics|ai_job|created_at|timestamp with time zone_ {
   
}
analytics|ai_job|decided_by|text_ {
   
}
analytics|ai_job|ai_job_id|bigint_ {
   
}
analytics|ai_job|status|text_ {
   
}
analytics|ai_job|started_at|timestamp with time zone_ {
   
}
analytics|ai_job|last_error|text_ {
   
}
analytics|ai_job_type_master|job_type|text_ {
   
}
analytics|ai_job_type_master|default_requires_approval|boolean_ {
   
}
analytics|ai_job_type_master|is_enabled|boolean_ {
   
}
analytics|ai_job_type_master|description|text_ {
   
}
analytics|ai_job_type_master|updated_at|timestamp with time zone_ {
   
}
analytics|ai_job_type_master|risk_level|text_ {
   
}
analytics|ai_job_type_master|created_at|timestamp with time zone_ {
   
}
analytics|ai_kill_switch|updated_at|timestamp with time zone_ {
   
}
analytics|ai_kill_switch|is_enabled|boolean_ {
   
}
analytics|ai_kill_switch|scope|text_ {
   
}
analytics|ai_module_manifest|module_name|text_ {
   
}
analytics|ai_module_manifest|summary|text_ {
   
}
analytics|ai_module_manifest|updated_at|timestamp with time zone_ {
   
}
analytics|ai_module_manifest|scope|text_ {
   
}
analytics|ai_module_manifest|created_at|timestamp with time zone_ {
   
}
analytics|ai_rate_limit|cooldown_sec|integer_ {
   
}
analytics|ai_rate_limit|max_per_min|integer_ {
   
}
analytics|ai_rate_limit|last_failed_at|timestamp with time zone_ {
   
}
analytics|ai_rate_limit|job_type|text_ {
   
}
analytics|audit_ai_feedback|comment|text_ {
   
}
analytics|audit_ai_feedback|feedback_type|text_ {
   
}
analytics|audit_ai_feedback|created_at|timestamp with time zone_ {
   
}
analytics|audit_ai_feedback|feedback_id|bigint_ {
   
}
analytics|audit_ai_feedback|judgement_id|bigint_ {
   
}
analytics|audit_ai_feedback|alert_event_id|bigint_ {
   
}
analytics|audit_ai_job|created_at|timestamp with time zone_ {
   
}
analytics|audit_ai_job|finished_at|timestamp with time zone_ {
   
}
analytics|audit_ai_job|started_at|timestamp with time zone_ {
   
}
analytics|audit_ai_job|retry_count|integer_ {
   
}
analytics|audit_ai_job|job_id|bigint_ {
   
}
analytics|audit_ai_job|status|text_ {
   
}
analytics|audit_ai_job|alert_event_id|bigint_ {
   
}
analytics|audit_ai_job|last_error|text_ {
   
}
analytics|audit_ai_llm_result|model_name|text_ {
   
}
analytics|audit_ai_llm_result|alert_event_id|bigint_ {
   
}
analytics|audit_ai_llm_result|created_at|timestamp with time zone_ {
   
}
analytics|audit_ai_llm_result|judgement_json|jsonb_ {
   
}
analytics|audit_ai_llm_result|llm_result_id|bigint_ {
   
}
analytics|audit_alert_ai_judgement|judgement_reason|text_ {
   
}
analytics|audit_alert_ai_judgement|created_at|timestamp with time zone_ {
   
}
analytics|audit_alert_ai_judgement|is_anomaly|boolean_ {
   
}
analytics|audit_alert_ai_judgement|alert_event_id|bigint_ {
   
}
analytics|audit_alert_ai_judgement|judgement_id|bigint_ {
   
}
analytics|audit_alert_ai_judgement|decided_by|text_ {
   
}
analytics|audit_alert_ai_judgement|confidence|numeric_ {
   
}
analytics|audit_alert_event|window_end|timestamp with time zone_ {
   
}
analytics|audit_alert_event|company_id|uuid_ {
   
}
analytics|audit_alert_event|created_at|timestamp with time zone_ {
   
}
analytics|audit_alert_event|matched_count|integer_ {
   
}
analytics|audit_alert_event|window_start|timestamp with time zone_ {
   
}
analytics|audit_alert_event|severity|integer_ {
   
}
analytics|audit_alert_event|rule_id|bigint_ {
   
}
analytics|audit_alert_event|alert_event_id|bigint_ {
   
}
analytics|audit_alert_notification|destination|text_ {
   
}
analytics|audit_alert_notification|alert_event_id|bigint_ {
   
}
analytics|audit_alert_notification|created_at|timestamp with time zone_ {
   
}
analytics|audit_alert_notification|last_error|text_ {
   
}
analytics|audit_alert_notification|channel_type|text_ {
   
}
analytics|audit_alert_notification|notification_id|bigint_ {
   
}
analytics|audit_alert_notification|status|text_ {
   
}
analytics|audit_alert_notification|retry_count|integer_ {
   
}
analytics|audit_alert_notification|sent_at|timestamp with time zone_ {
   
}
analytics|audit_alert_rule|created_at|timestamp with time zone_ {
   
}
analytics|audit_alert_rule|actions|ARRAY_ {
   
}
analytics|audit_alert_rule|severity_base|integer_ {
   
}
analytics|audit_alert_rule|threshold_count|integer_ {
   
}
analytics|audit_alert_rule|table_name_like|text_ {
   
}
analytics|audit_alert_rule|rule_name|text_ {
   
}
analytics|audit_alert_rule|is_enabled|boolean_ {
   
}
analytics|audit_alert_rule|severity_cap|integer_ {
   
}
analytics|audit_alert_rule|window_seconds|integer_ {
   
}
analytics|audit_alert_rule|rule_id|bigint_ {
   
}
analytics|audit_alert_rule|company_id|uuid_ {
   
}
analytics|fact_metric|metric_code|text_ {
   
}
analytics|fact_metric|entity_id|text_ {
   
}
analytics|fact_metric|fact_id|bigint_ {
   
}
analytics|fact_metric|created_at|timestamp with time zone_ {
   
}
analytics|fact_metric|entity_type|text_ {
   
}
analytics|fact_metric|company_id|uuid_ {
   
}
analytics|fact_metric|metric_value|numeric_ {
   
}
analytics|fact_metric|metric_date|date_ {
   
}
analytics|notification_queue|last_error|text_ {
   
}
analytics|notification_queue|company_id|uuid_ {
   
}
analytics|notification_queue|destination|text_ {
   
}
analytics|notification_queue|sent_at|timestamp with time zone_ {
   
}
analytics|notification_queue|status|text_ {
   
}
analytics|notification_queue|notification_id|bigint_ {
   
}
analytics|notification_queue|channel|text_ {
   
}
analytics|notification_queue|created_at|timestamp with time zone_ {
   
}
analytics|notification_queue|payload|jsonb_ {
   
}
analytics|sla_breach_event|breach_id|uuid_ {
   
}
analytics|sla_breach_event|severity|text_ {
   
}
analytics|sla_breach_event|threshold_seconds|integer_ {
   
}
analytics|sla_breach_event|p90_seconds|integer_ {
   
}
analytics|sla_breach_event|domain|text_ {
   
}
analytics|sla_breach_event|created_at|timestamp with time zone_ {
   
}
analytics|sla_definition|threshold_seconds|integer_ {
   
}
analytics|sla_definition|domain|text_ {
   
}
analytics|sla_definition|severity|text_ {
   
}
analytics|sla_escalation_target|severity|text_ {
   
}
analytics|sla_escalation_target|channel_type|text_ {
   
}
analytics|sla_escalation_target|domain|text_ {
   
}
analytics|sla_escalation_target|destination|text_ {
   
}
analytics|v_accounting_daily_summary|company_id|uuid_ {
   
}
analytics|v_accounting_daily_summary|day|date_ {
   
}
analytics|v_accounting_daily_summary|total_quantity|numeric_ {
   
}
analytics|v_accounting_daily_summary|event_cnt|bigint_ {
   
}
analytics|v_accounting_event_read|shipment_line_id|uuid_ {
   
}
analytics|v_accounting_event_read|event_type|text_ {
   
}
analytics|v_accounting_event_read|created_at|timestamp with time zone_ {
   
}
analytics|v_accounting_event_read|item_id|uuid_ {
   
}
analytics|v_accounting_event_read|event_id|uuid_ {
   
}
analytics|v_accounting_event_read|event_at|timestamp with time zone_ {
   
}
analytics|v_accounting_event_read|company_id|uuid_ {
   
}
analytics|v_accounting_event_read|quantity|numeric_ {
   
}
analytics|v_accounting_journal_draft_read|detected_at|timestamp with time zone_ {
   
}
analytics|v_accounting_journal_draft_read|approval_status|text_ {
   
}
analytics|v_accounting_journal_draft_read|company_id|uuid_ {
   
}
analytics|v_accounting_journal_draft_read|domain|text_ {
   
}
analytics|v_accounting_journal_draft_read|draft_journal_type|text_ {
   
}
analytics|v_accounting_journal_draft_read|entity_id|text_ {
   
}
analytics|v_accounting_journal_draft_read|entity_type|text_ {
   
}
analytics|v_accounting_journal_draft_read|source_request_id|uuid_ {
   
}
analytics|v_accounting_journal_draft_read|severity|text_ {
   
}
analytics|v_accounting_journal_draft_read|draft_status|text_ {
   
}
analytics|v_accounting_journal_kpi_daily|draft_cnt|bigint_ {
   
}
analytics|v_accounting_journal_kpi_daily|day|date_ {
   
}
analytics|v_accounting_journal_kpi_daily|company_id|uuid_ {
   
}
analytics|v_accounting_pending_candidate|quantity|numeric_ {
   
}
analytics|v_accounting_pending_candidate|company_id|uuid_ {
   
}
analytics|v_accounting_pending_candidate|candidate_id|uuid_ {
   
}
analytics|v_accounting_pending_candidate|shipment_line_id|uuid_ {
   
}
analytics|v_accounting_pending_candidate|item_id|uuid_ {
   
}
analytics|v_accounting_pending_candidate|event_at|timestamp with time zone_ {
   
}
analytics|v_accounting_pending_candidate|note|text_ {
   
}
analytics|v_admin_alert_review|confidence|numeric_ {
   
}
analytics|v_admin_alert_review|ai_job_status|text_ {
   
}
analytics|v_admin_alert_review|policy_change_id|bigint_ {
   
}
analytics|v_admin_alert_review|policy_key|text_ {
   
}
analytics|v_admin_alert_review|matched_count|integer_ {
   
}
analytics|v_admin_alert_review|severity|integer_ {
   
}
analytics|v_admin_alert_review|proposed_value|jsonb_ {
   
}
analytics|v_admin_alert_review|window_start|timestamp with time zone_ {
   
}
analytics|v_admin_alert_review|policy_created_at|timestamp with time zone_ {
   
}
analytics|v_admin_alert_review|alert_event_id|bigint_ {
   
}
analytics|v_admin_alert_review|judgement_reason|text_ {
   
}
analytics|v_admin_alert_review|proposed_action|text_ {
   
}
analytics|v_admin_alert_review|policy_status|text_ {
   
}
analytics|v_admin_alert_review|company_id|uuid_ {
   
}
analytics|v_admin_alert_review|decided_by|text_ {
   
}
analytics|v_admin_alert_review|is_anomaly|boolean_ {
   
}
analytics|v_admin_alert_review|window_end|timestamp with time zone_ {
   
}
analytics|v_ai_approval_opt_candidate|approved_count|bigint_ {
   
}
analytics|v_ai_approval_opt_candidate|company_id|uuid_ {
   
}
analytics|v_ai_approval_opt_candidate|schema_name|text_ {
   
}
analytics|v_ai_approval_opt_candidate|domain|text_ {
   
}
analytics|v_ai_feedback_stats|false_positive_count|bigint_ {
   
}
analytics|v_ai_feedback_stats|rule_id|bigint_ {
   
}
analytics|v_ai_feedback_stats|false_positive_rate|numeric_ {
   
}
analytics|v_ai_feedback_stats|feedback_count|bigint_ {
   
}
analytics|v_ai_feedback_stats_ext|rule_id|bigint_ {
   
}
analytics|v_ai_feedback_stats_ext|severity|integer_ {
   
}
analytics|v_ai_feedback_stats_ext|false_positive_count|bigint_ {
   
}
analytics|v_ai_feedback_stats_ext|false_positive_rate|numeric_ {
   
}
analytics|v_ai_feedback_stats_ext|feedback_count|bigint_ {
   
}
analytics|v_ai_feedback_stats_ext|true_positive_count|bigint_ {
   
}
analytics|v_ai_insight_actionable|target_key|text_ {
   
}
analytics|v_ai_insight_actionable|result_ja|text_ {
   
}
analytics|v_ai_insight_actionable|company_id|uuid_ {
   
}
analytics|v_ai_insight_actionable|proposed_action|jsonb_ {
   
}
analytics|v_ai_insight_actionable|job_id|uuid_ {
   
}
analytics|v_ai_insight_actionable|created_at|timestamp with time zone_ {
   
}
analytics|v_ai_insight_actionable|insight_type|text_ {
   
}
analytics|v_ai_insight_applied|after_state|jsonb_ {
   
}
analytics|v_ai_insight_applied|insight_type|text_ {
   
}
analytics|v_ai_insight_applied|before_state|jsonb_ {
   
}
analytics|v_ai_insight_applied|job_id|uuid_ {
   
}
analytics|v_ai_insight_applied|audit_id|uuid_ {
   
}
analytics|v_ai_insight_applied|action_type|text_ {
   
}
analytics|v_ai_insight_applied|company_id|uuid_ {
   
}
analytics|v_ai_insight_applied|target_key|text_ {
   
}
analytics|v_ai_insight_applied|applied_by|text_ {
   
}
analytics|v_ai_insight_applied|applied_at|timestamp with time zone_ {
   
}
analytics|v_ai_insight_outbox|job_id|uuid_ {
   
}
analytics|v_ai_insight_outbox|target_key|text_ {
   
}
analytics|v_ai_insight_outbox|status|text_ {
   
}
analytics|v_ai_insight_outbox|insight_type|text_ {
   
}
analytics|v_ai_insight_outbox|company_id|uuid_ {
   
}
analytics|v_ai_insight_outbox|created_at|timestamp with time zone_ {
   
}
analytics|v_ai_insight_outbox|result_ja|text_ {
   
}
analytics|v_ai_insight_outbox|processed_at|timestamp with time zone_ {
   
}
analytics|v_ai_insight_outbox|company_code|text_ {
   
}
analytics|v_ai_job_stats|pending|bigint_ {
   
}
analytics|v_ai_job_stats|done|bigint_ {
   
}
analytics|v_ai_job_stats|job_type|text_ {
   
}
analytics|v_ai_job_stats|failed|bigint_ {
   
}
analytics|v_ai_job_type_master|description|text_ {
   
}
analytics|v_ai_job_type_master|is_enabled|boolean_ {
   
}
analytics|v_ai_job_type_master|updated_at|timestamp with time zone_ {
   
}
analytics|v_ai_job_type_master|risk_level|text_ {
   
}
analytics|v_ai_job_type_master|default_requires_approval|boolean_ {
   
}
analytics|v_ai_job_type_master|job_type|text_ {
   
}
analytics|v_ai_module_manifest|updated_at|timestamp with time zone_ {
   
}
analytics|v_ai_module_manifest|module_name|text_ {
   
}
analytics|v_ai_module_manifest|summary|text_ {
   
}
analytics|v_ai_module_manifest|scope|text_ {
   
}
analytics|v_ai_object_inventory|schema_name|name_ {
   
}
analytics|v_ai_object_inventory|object_name|name_ {
   
}
analytics|v_ai_object_inventory|object_type|text_ {
   
}
analytics|v_ai_rule_suggest|domain|text_ {
   
}
analytics|v_ai_rule_suggest|reject_rate|numeric_ {
   
}
analytics|v_ai_sla_risk|p90_seconds|double precision_ {
   
}
analytics|v_ai_sla_risk|domain|text_ {
   
}
analytics|v_approval_approved_request|decision_note|text_ {
   
}
analytics|v_approval_approved_request|company_id|uuid_ {
   
}
analytics|v_approval_approved_request|request_id|uuid_ {
   
}
analytics|v_approval_approved_request|status|text_ {
   
}
analytics|v_approval_approved_request|decided_at|timestamp with time zone_ {
   
}
analytics|v_approval_approved_request|detected_at|timestamp with time zone_ {
   
}
analytics|v_approval_approved_request|decided_by|uuid_ {
   
}
analytics|v_approval_approved_request|domain|text_ {
   
}
analytics|v_approval_approved_request|entity_id|text_ {
   
}
analytics|v_approval_approved_request|severity|text_ {
   
}
analytics|v_approval_approved_request|entity_type|text_ {
   
}
analytics|v_approval_approved_request|order_id|bigint_ {
   
}
analytics|v_approval_backlog|pending_count|bigint_ {
   
}
analytics|v_approval_backlog|oldest_detected_at|timestamp with time zone_ {
   
}
analytics|v_approval_backlog|company_id|uuid_ {
   
}
analytics|v_approval_backlog|severity|text_ {
   
}
analytics|v_approval_backlog|domain|text_ {
   
}
analytics|v_approval_backlog|max_pending_hours|numeric_ {
   
}
analytics|v_approval_dashboard|cnt|bigint_ {
   
}
analytics|v_approval_dashboard|company_id|uuid_ {
   
}
analytics|v_approval_dashboard|status|text_ {
   
}
analytics|v_approval_decision_read|company_id|uuid_ {
   
}
analytics|v_approval_decision_read|status|text_ {
   
}
analytics|v_approval_decision_read|request_id|uuid_ {
   
}
analytics|v_approval_decision_read|decision_note|text_ {
   
}
analytics|v_approval_decision_read|decided_by|uuid_ {
   
}
analytics|v_approval_decision_read|entity_id|text_ {
   
}
analytics|v_approval_decision_read|detected_at|timestamp with time zone_ {
   
}
analytics|v_approval_decision_read|domain|text_ {
   
}
analytics|v_approval_decision_read|entity_type|text_ {
   
}
analytics|v_approval_decision_read|order_id|bigint_ {
   
}
analytics|v_approval_decision_read|severity|text_ {
   
}
analytics|v_approval_decision_read|decided_at|timestamp with time zone_ {
   
}
analytics|v_approval_log_read|acted_at|timestamp with time zone_ {
   
}
analytics|v_approval_log_read|request_id|uuid_ {
   
}
analytics|v_approval_log_read|actor|uuid_ {
   
}
analytics|v_approval_log_read|approval_log_id|uuid_ {
   
}
analytics|v_approval_log_read|action|text_ {
   
}
analytics|v_approval_log_read|note|text_ {
   
}
analytics|v_approval_recommendation_candidate|rationale|text_ {
   
}
analytics|v_approval_recommendation_candidate|severity|text_ {
   
}
analytics|v_approval_recommendation_candidate|confidence_band|text_ {
   
}
analytics|v_approval_recommendation_candidate|generated_at|timestamp with time zone_ {
   
}
analytics|v_approval_recommendation_candidate|recommendation_id|uuid_ {
   
}
analytics|v_approval_recommendation_candidate|domain|text_ {
   
}
analytics|v_approval_recommendation_candidate|request_id|uuid_ {
   
}
analytics|v_approval_recommendation_candidate|evidence_refs|jsonb_ {
   
}
analytics|v_approval_recommendation_candidate|company_id|uuid_ {
   
}
analytics|v_approval_recommendation_candidate|suggested_action|text_ {
   
}
analytics|v_approval_sla|domain|text_ {
   
}
analytics|v_approval_sla|status|text_ {
   
}
analytics|v_approval_sla|request_id|uuid_ {
   
}
analytics|v_approval_sla|decided_at|timestamp with time zone_ {
   
}
analytics|v_approval_sla|severity|text_ {
   
}
analytics|v_approval_sla|company_id|uuid_ {
   
}
analytics|v_approval_sla|elapsed_hours|numeric_ {
   
}
analytics|v_approval_sla|detected_at|timestamp with time zone_ {
   
}
analytics|v_approval_sla_breach|domain|text_ {
   
}
analytics|v_approval_sla_breach|elapsed_hours|numeric_ {
   
}
analytics|v_approval_sla_breach|severity|text_ {
   
}
analytics|v_approval_sla_breach|detected_at|timestamp with time zone_ {
   
}
analytics|v_approval_sla_breach|decided_at|timestamp with time zone_ {
   
}
analytics|v_approval_sla_breach|company_id|uuid_ {
   
}
analytics|v_approval_sla_breach|status|text_ {
   
}
analytics|v_approval_sla_breach|request_id|uuid_ {
   
}
analytics|v_approval_trend_daily|rejected_count|bigint_ {
   
}
analytics|v_approval_trend_daily|approved_count|bigint_ {
   
}
analytics|v_approval_trend_daily|total_requests|bigint_ {
   
}
analytics|v_approval_trend_daily|pending_count|bigint_ {
   
}
analytics|v_approval_trend_daily|company_id|uuid_ {
   
}
analytics|v_approval_trend_daily|day|date_ {
   
}
analytics|v_approval_trend_daily|domain|text_ {
   
}
analytics|v_atp_candidate|item_id|uuid_ {
   
}
analytics|v_atp_candidate|atp_qty|numeric_ {
   
}
analytics|v_atp_candidate|company_id|uuid_ {
   
}
analytics|v_audit_daily_count|action|text_ {
   
}
analytics|v_audit_daily_count|company_id|uuid_ {
   
}
analytics|v_audit_daily_count|change_count|bigint_ {
   
}
analytics|v_audit_daily_count|domain|text_ {
   
}
analytics|v_audit_daily_count|audit_date|date_ {
   
}
analytics|v_audit_daily_summary|day|date_ {
   
}
analytics|v_audit_daily_summary|cnt|bigint_ {
   
}
analytics|v_audit_daily_summary|action_category|text_ {
   
}
analytics|v_audit_daily_summary|company_id|uuid_ {
   
}
analytics|v_audit_dashboard|entity_type|text_ {
   
}
analytics|v_audit_dashboard|avg_impact_score|numeric_ {
   
}
analytics|v_audit_dashboard|time_bucket|timestamp with time zone_ {
   
}
analytics|v_audit_dashboard|action|text_ {
   
}
analytics|v_audit_dashboard|company_id|uuid_ {
   
}
analytics|v_audit_dashboard|max_impact_score|numeric_ {
   
}
analytics|v_audit_dashboard|change_count|bigint_ {
   
}
analytics|v_audit_dashboard_daily|entity_type|text_ {
   
}
analytics|v_audit_dashboard_daily|action|text_ {
   
}
analytics|v_audit_dashboard_daily|company_id|uuid_ {
   
}
analytics|v_audit_dashboard_daily|max_impact|numeric_ {
   
}
analytics|v_audit_dashboard_daily|day|timestamp with time zone_ {
   
}
analytics|v_audit_dashboard_daily|change_count|bigint_ {
   
}
analytics|v_audit_dashboard_daily|avg_impact|numeric_ {
   
}
analytics|v_audit_export|performed_at|timestamp with time zone_ {
   
}
analytics|v_audit_export|performed_by|uuid_ {
   
}
analytics|v_audit_export|action|text_ {
   
}
analytics|v_audit_export|company_id|uuid_ {
   
}
analytics|v_audit_export|entity_id|text_ {
   
}
analytics|v_audit_export|detail|jsonb_ {
   
}
analytics|v_audit_export|audit_trail_id|bigint_ {
   
}
analytics|v_audit_export|action_category|text_ {
   
}
analytics|v_audit_export|entity_type|text_ {
   
}
analytics|v_audit_reason_kpi|company_id|uuid_ {
   
}
analytics|v_audit_reason_kpi|action|text_ {
   
}
analytics|v_audit_reason_kpi|change_count|bigint_ {
   
}
analytics|v_audit_reason_kpi|reason_code|text_ {
   
}
analytics|v_audit_summary_report|total_changes|bigint_ {
   
}
analytics|v_audit_summary_report|high_impact_changes|bigint_ {
   
}
analytics|v_audit_summary_report|distinct_actors|bigint_ {
   
}
analytics|v_audit_summary_report|deletes|bigint_ {
   
}
analytics|v_audit_summary_report|day|timestamp with time zone_ {
   
}
analytics|v_audit_summary_report|company_id|uuid_ {
   
}
analytics|v_audit_table_rank|entity_type|text_ {
   
}
analytics|v_audit_table_rank|change_count|bigint_ {
   
}
analytics|v_audit_table_rank|company_id|uuid_ {
   
}
analytics|v_audit_top_impact|company_id|uuid_ {
   
}
analytics|v_audit_top_impact|entity_id|text_ {
   
}
analytics|v_audit_top_impact|action|text_ {
   
}
analytics|v_audit_top_impact|entity_type|text_ {
   
}
analytics|v_audit_top_impact|performed_at|timestamp with time zone_ {
   
}
analytics|v_audit_top_impact|performed_by|uuid_ {
   
}
analytics|v_audit_top_impact|audit_trail_id|bigint_ {
   
}
analytics|v_audit_top_impact|detail|jsonb_ {
   
}
analytics|v_audit_top_impact|impact_score|numeric_ {
   
}
analytics|v_audit_user_activity|performed_by|uuid_ {
   
}
analytics|v_audit_user_activity|change_count|bigint_ {
   
}
analytics|v_audit_user_activity|last_activity|timestamp with time zone_ {
   
}
analytics|v_audit_user_activity|company_id|uuid_ {
   
}
analytics|v_audit_with_impact|action|text_ {
   
}
analytics|v_audit_with_impact|company_id|uuid_ {
   
}
analytics|v_audit_with_impact|detail|jsonb_ {
   
}
analytics|v_audit_with_impact|performed_by|uuid_ {
   
}
analytics|v_audit_with_impact|entity_id|text_ {
   
}
analytics|v_audit_with_impact|performed_at|timestamp with time zone_ {
   
}
analytics|v_audit_with_impact|entity_type|text_ {
   
}
analytics|v_audit_with_impact|audit_trail_id|bigint_ {
   
}
analytics|v_audit_with_impact|impact_score|numeric_ {
   
}
analytics|v_billing_event_read|created_at|timestamp with time zone_ {
   
}
analytics|v_billing_event_read|event_id|bigint_ {
   
}
analytics|v_billing_event_read|source_id|bigint_ {
   
}
analytics|v_billing_event_read|item_id|uuid_ {
   
}
analytics|v_billing_event_read|company_id|uuid_ {
   
}
analytics|v_billing_event_read|event_type|text_ {
   
}
analytics|v_billing_event_read|quantity|numeric_ {
   
}
analytics|v_billing_event_read|event_date|timestamp with time zone_ {
   
}
analytics|v_billing_recommendation_candidate|company_id|uuid_ {
   
}
analytics|v_billing_recommendation_candidate|evidence_refs|jsonb_ {
   
}
analytics|v_billing_recommendation_candidate|request_id|bigint_ {
   
}
analytics|v_billing_recommendation_candidate|rationale|text_ {
   
}
analytics|v_billing_recommendation_candidate|domain|text_ {
   
}
analytics|v_billing_recommendation_candidate|confidence_band|text_ {
   
}
analytics|v_billing_recommendation_candidate|generated_at|timestamp with time zone_ {
   
}
analytics|v_billing_recommendation_candidate|severity|text_ {
   
}
analytics|v_billing_recommendation_candidate|recommendation_id|uuid_ {
   
}
analytics|v_billing_recommendation_candidate|suggested_action|text_ {
   
}
analytics|v_domain_sla|p90_seconds|double precision_ {
   
}
analytics|v_domain_sla|domain|text_ {
   
}
analytics|v_domain_sla|p50_seconds|double precision_ {
   
}
analytics|v_domain_sla|request_count|bigint_ {
   
}
analytics|v_final_apply_check_summary|rejected_count|bigint_ {
   
}
analytics|v_final_apply_check_summary|company_id|uuid_ {
   
}
analytics|v_final_apply_check_summary|approved_count|bigint_ {
   
}
analytics|v_final_apply_check_summary|pending_count|bigint_ {
   
}
analytics|v_final_apply_check_summary|max_elapsed_hours|numeric_ {
   
}
analytics|v_final_apply_check_warning|stop_recommended|boolean_ {
   
}
analytics|v_final_apply_check_warning|has_sla_risk|boolean_ {
   
}
analytics|v_final_apply_check_warning|no_approved|boolean_ {
   
}
analytics|v_final_apply_check_warning|company_id|uuid_ {
   
}
analytics|v_final_apply_check_warning|has_pending|boolean_ {
   
}
analytics|v_human_gate_summary|pending_count|bigint_ {
   
}
analytics|v_human_gate_summary|sla_breach_count|bigint_ {
   
}
analytics|v_human_gate_summary|company_id|uuid_ {
   
}
analytics|v_human_gate_summary|today_requests|bigint_ {
   
}
analytics|v_human_gate_summary|has_sla_breach|boolean_ {
   
}
analytics|v_human_gate_summary|today_approved|bigint_ {
   
}
analytics|v_human_gate_summary|has_pending|boolean_ {
   
}
analytics|v_inventory_balance_read|item_id|uuid_ {
   
}
analytics|v_inventory_balance_read|current_quantity|numeric_ {
   
}
analytics|v_inventory_balance_read|last_event_at|timestamp with time zone_ {
   
}
analytics|v_inventory_balance_read|company_id|uuid_ {
   
}
analytics|v_inventory_event_read|company_id|uuid_ {
   
}
analytics|v_inventory_event_read|quantity|numeric_ {
   
}
analytics|v_inventory_event_read|source_ref|text_ {
   
}
analytics|v_inventory_event_read|event_date|timestamp with time zone_ {
   
}
analytics|v_inventory_event_read|item_id|uuid_ {
   
}
analytics|v_inventory_event_read|event_id|uuid_ {
   
}
analytics|v_inventory_event_read|created_at|timestamp with time zone_ {
   
}
analytics|v_inventory_event_read|event_type|text_ {
   
}
analytics|v_inventory_outflow_trend|period_month|timestamp with time zone_ {
   
}
analytics|v_inventory_outflow_trend|outflow_quantity|numeric_ {
   
}
analytics|v_inventory_outflow_trend|company_id|uuid_ {
   
}
analytics|v_inventory_recommendation_candidate|evidence_refs|jsonb_ {
   
}
analytics|v_inventory_recommendation_candidate|severity|text_ {
   
}
analytics|v_inventory_recommendation_candidate|generated_at|timestamp with time zone_ {
   
}
analytics|v_inventory_recommendation_candidate|rationale|text_ {
   
}
analytics|v_inventory_recommendation_candidate|request_id|uuid_ {
   
}
analytics|v_inventory_recommendation_candidate|company_id|uuid_ {
   
}
analytics|v_inventory_recommendation_candidate|confidence_band|text_ {
   
}
analytics|v_inventory_recommendation_candidate|recommendation_id|uuid_ {
   
}
analytics|v_inventory_recommendation_candidate|domain|text_ {
   
}
analytics|v_inventory_recommendation_candidate|suggested_action|text_ {
   
}
analytics|v_inventory_reflected_event_read|reflected_event_id|uuid_ {
   
}
analytics|v_inventory_reflected_event_read|item_id|uuid_ {
   
}
analytics|v_inventory_reflected_event_read|created_at|timestamp with time zone_ {
   
}
analytics|v_inventory_reflected_event_read|shipment_line_id|uuid_ {
   
}
analytics|v_inventory_reflected_event_read|quantity|numeric_ {
   
}
analytics|v_inventory_reflected_event_read|company_id|uuid_ {
   
}
analytics|v_inventory_reflected_event_read|reflected_at|timestamp with time zone_ {
   
}
analytics|v_inventory_reflection_kpi_daily|day|date_ {
   
}
analytics|v_inventory_reflection_kpi_daily|company_id|uuid_ {
   
}
analytics|v_inventory_reflection_kpi_daily|reflected_quantity|numeric_ {
   
}
analytics|v_inventory_reflection_kpi_daily|reflected_cnt|bigint_ {
   
}
analytics|v_inventory_reflection_pending_read|shipped_at|timestamp with time zone_ {
   
}
analytics|v_inventory_reflection_pending_read|item_id|uuid_ {
   
}
analytics|v_inventory_reflection_pending_read|company_id|uuid_ {
   
}
analytics|v_inventory_reflection_pending_read|shipment_line_id|uuid_ {
   
}
analytics|v_inventory_reflection_pending_read|quantity|numeric_ {
   
}
analytics|v_inventory_reflection_pending_read|created_at|timestamp with time zone_ {
   
}
analytics|v_iso_process_change_report|entity_id|text_ {
   
}
analytics|v_iso_process_change_report|company_id|uuid_ {
   
}
analytics|v_iso_process_change_report|performed_at|timestamp with time zone_ {
   
}
analytics|v_iso_process_change_report|impact_score|numeric_ {
   
}
analytics|v_iso_process_change_report|detail|jsonb_ {
   
}
analytics|v_iso_process_change_report|action|text_ {
   
}
analytics|v_iso_process_change_report|entity_type|text_ {
   
}
analytics|v_iso_process_change_report|performed_by|uuid_ {
   
}
analytics|v_notify_failure_summary|cnt|bigint_ {
   
}
analytics|v_notify_failure_summary|last_http_status|integer_ {
   
}
analytics|v_notify_failure_summary|status|text_ {
   
}
analytics|v_notify_failure_summary|newest_created_at|timestamp with time zone_ {
   
}
analytics|v_notify_health|oldest_created_at|timestamp with time zone_ {
   
}
analytics|v_notify_health|newest_created_at|timestamp with time zone_ {
   
}
analytics|v_notify_health|cnt|bigint_ {
   
}
analytics|v_notify_health|status|text_ {
   
}
analytics|v_notify_health|max_retry|integer_ {
   
}
analytics|v_notify_queue|sent_at|timestamp with time zone_ {
   
}
analytics|v_notify_queue|notification_id|bigint_ {
   
}
analytics|v_notify_queue|quarantine_reason|text_ {
   
}
analytics|v_notify_queue|retry_count|integer_ {
   
}
analytics|v_notify_queue|locked_at|timestamp with time zone_ {
   
}
analytics|v_notify_queue|next_retry_at|timestamp with time zone_ {
   
}
analytics|v_notify_queue|company_id|uuid_ {
   
}
analytics|v_notify_queue|locked_by|text_ {
   
}
analytics|v_notify_queue|status|text_ {
   
}
analytics|v_notify_queue|last_http_status|integer_ {
   
}
analytics|v_notify_queue|created_at|timestamp with time zone_ {
   
}
analytics|v_notify_queue|quarantined_at|timestamp with time zone_ {
   
}
analytics|v_notify_queue|event_type|text_ {
   
}
analytics|v_notify_queue|channel_type|text_ {
   
}
analytics|v_notify_sla|newest_created_at|timestamp with time zone_ {
   
}
analytics|v_notify_sla|cnt|bigint_ {
   
}
analytics|v_notify_sla|status|text_ {
   
}
analytics|v_notify_sla|oldest_created_at|timestamp with time zone_ {
   
}
analytics|v_ops_overview|last_decided_at|timestamp with time zone_ {
   
}
analytics|v_ops_overview|pending_count|bigint_ {
   
}
analytics|v_ops_overview|rejected_count|bigint_ {
   
}
analytics|v_ops_overview|last_detected_at|timestamp with time zone_ {
   
}
analytics|v_ops_overview|approved_count|bigint_ {
   
}
analytics|v_ops_overview|domain|text_ {
   
}
analytics|v_profit_summary_draft|company_id|uuid_ {
   
}
analytics|v_profit_summary_draft|revenue_candidate|numeric_ {
   
}
analytics|v_profit_summary_draft|gross_profit_candidate|numeric_ {
   
}
analytics|v_profit_summary_draft|period_month|timestamp with time zone_ {
   
}
analytics|v_profit_summary_draft|cost_candidate|numeric_ {
   
}
analytics|v_shipping_approval_backlog_read|severity|text_ {
   
}
analytics|v_shipping_approval_backlog_read|max_pending_hours|numeric_ {
   
}
analytics|v_shipping_approval_backlog_read|pending_count|bigint_ {
   
}
analytics|v_shipping_approval_backlog_read|company_id|uuid_ {
   
}
analytics|v_shipping_approval_backlog_read|oldest_detected_at|timestamp with time zone_ {
   
}
analytics|v_shipping_approval_daily_read|approved_count|bigint_ {
   
}
analytics|v_shipping_approval_daily_read|company_id|uuid_ {
   
}
analytics|v_shipping_approval_daily_read|approval_requests|bigint_ {
   
}
analytics|v_shipping_approval_daily_read|domain|text_ {
   
}
analytics|v_shipping_approval_daily_read|day|date_ {
   
}
analytics|v_shipping_approval_daily_read|pending_count|bigint_ {
   
}
analytics|v_shipping_approval_daily_read|shipping_events|bigint_ {
   
}
analytics|v_shipping_approval_kpi_daily_read|approved_count|bigint_ {
   
}
analytics|v_shipping_approval_kpi_daily_read|severity|text_ {
   
}
analytics|v_shipping_approval_kpi_daily_read|pending_count|bigint_ {
   
}
analytics|v_shipping_approval_kpi_daily_read|company_id|uuid_ {
   
}
analytics|v_shipping_approval_kpi_daily_read|day|timestamp with time zone_ {
   
}
analytics|v_shipping_approval_plan_read|status|text_ {
   
}
analytics|v_shipping_approval_plan_read|order_id|bigint_ {
   
}
analytics|v_shipping_approval_plan_read|decided_by|uuid_ {
   
}
analytics|v_shipping_approval_plan_read|request_id|uuid_ {
   
}
analytics|v_shipping_approval_plan_read|entity_id|text_ {
   
}
analytics|v_shipping_approval_plan_read|decision_note|text_ {
   
}
analytics|v_shipping_approval_plan_read|policy_id|text_ {
   
}
analytics|v_shipping_approval_plan_read|domain|text_ {
   
}
analytics|v_shipping_approval_plan_read|detected_at|timestamp with time zone_ {
   
}
analytics|v_shipping_approval_plan_read|entity_type|text_ {
   
}
analytics|v_shipping_approval_plan_read|severity|text_ {
   
}
analytics|v_shipping_approval_plan_read|company_id|uuid_ {
   
}
analytics|v_shipping_approval_plan_read|decided_at|timestamp with time zone_ {
   
}
analytics|v_shipping_event_read|item_id|uuid_ {
   
}
analytics|v_shipping_event_read|company_id|uuid_ {
   
}
analytics|v_shipping_event_read|created_at|timestamp with time zone_ {
   
}
analytics|v_shipping_event_read|event_date|date_ {
   
}
analytics|v_shipping_event_read|source_id|bigint_ {
   
}
analytics|v_shipping_event_read|event_type|text_ {
   
}
analytics|v_shipping_event_read|quantity|numeric_ {
   
}
analytics|v_shipping_event_read|event_id|uuid_ {
   
}
analytics|v_shipping_recommendation_candidate|company_id|uuid_ {
   
}
analytics|v_shipping_recommendation_candidate|suggested_action|text_ {
   
}
analytics|v_shipping_recommendation_candidate|generated_at|timestamp with time zone_ {
   
}
analytics|v_shipping_recommendation_candidate|confidence_band|text_ {
   
}
analytics|v_shipping_recommendation_candidate|recommendation_id|uuid_ {
   
}
analytics|v_shipping_recommendation_candidate|severity|text_ {
   
}
analytics|v_shipping_recommendation_candidate|evidence_refs|jsonb_ {
   
}
analytics|v_shipping_recommendation_candidate|rationale|text_ {
   
}
analytics|v_shipping_recommendation_candidate|domain|text_ {
   
}
analytics|v_shipping_recommendation_candidate|request_id|uuid_ {
   
}
analytics|v_shipping_shipment_line_read|item_id|uuid_ {
   
}
analytics|v_shipping_shipment_line_read|approval_request_id|uuid_ {
   
}
analytics|v_shipping_shipment_line_read|created_at|timestamp with time zone_ {
   
}
analytics|v_shipping_shipment_line_read|order_id|bigint_ {
   
}
analytics|v_shipping_shipment_line_read|shipment_line_id|uuid_ {
   
}
analytics|v_shipping_shipment_line_read|quantity|numeric_ {
   
}
analytics|v_shipping_shipment_line_read|company_id|uuid_ {
   
}
analytics|v_shipping_shipment_line_read|shipped_at|timestamp with time zone_ {
   
}
analytics|v_sox_access_change_report|impact_score|numeric_ {
   
}
analytics|v_sox_access_change_report|performed_at|timestamp with time zone_ {
   
}
analytics|v_sox_access_change_report|entity_id|text_ {
   
}
analytics|v_sox_access_change_report|entity_type|text_ {
   
}
analytics|v_sox_access_change_report|company_id|uuid_ {
   
}
analytics|v_sox_access_change_report|detail|jsonb_ {
   
}
analytics|v_sox_access_change_report|action|text_ {
   
}
analytics|v_sox_access_change_report|performed_by|uuid_ {
   
}
analytics|v_sox_financial_change_report|performed_at|timestamp with time zone_ {
   
}
analytics|v_sox_financial_change_report|entity_id|text_ {
   
}
analytics|v_sox_financial_change_report|company_id|uuid_ {
   
}
analytics|v_sox_financial_change_report|action|text_ {
   
}
analytics|v_sox_financial_change_report|impact_score|numeric_ {
   
}
analytics|v_sox_financial_change_report|detail|jsonb_ {
   
}
analytics|v_sox_financial_change_report|entity_type|text_ {
   
}
analytics|v_sox_financial_change_report|performed_by|uuid_ {
   
}
analytics|v_sox_iso_audit_report|performed_at|timestamp with time zone_ {
   
}
analytics|v_sox_iso_audit_report|entity_id|text_ {
   
}
analytics|v_sox_iso_audit_report|reason_code|text_ {
   
}
analytics|v_sox_iso_audit_report|audit_trail_id|bigint_ {
   
}
analytics|v_sox_iso_audit_report|impact_score|numeric_ {
   
}
analytics|v_sox_iso_audit_report|entity_type|text_ {
   
}
analytics|v_sox_iso_audit_report|before_snapshot|jsonb_ {
   
}
analytics|v_sox_iso_audit_report|action|text_ {
   
}
analytics|v_sox_iso_audit_report|company_id|uuid_ {
   
}
analytics|v_sox_iso_audit_report|after_snapshot|jsonb_ {
   
}
analytics|v_sox_iso_audit_report|performed_by|uuid_ {
   
}
analytics|v_stock_balance|stock_qty|numeric_ {
   
}
analytics|v_stock_balance|company_id|uuid_ {
   
}
analytics|v_stock_balance|item_id|uuid_ {
   
}
approval|ai_improvement_proposal|severity|text_ {
   
}
approval|ai_improvement_proposal|ai_suggestion|text_ {
   
}
approval|ai_improvement_proposal|created_at|timestamp with time zone_ {
   
}
approval|ai_improvement_proposal|ai_summary|text_ {
   
}
approval|ai_improvement_proposal|proposal_id|uuid_ {
   
}
approval|ai_improvement_proposal|policy_id|text_ {
   
}
approval|ai_improvement_proposal|request_id|text_ {
   
}
approval|ai_improvement_proposal|sla_minutes|numeric_ {
   
}
approval|approver|user_id|uuid_ {
   
}
approval|approver|company_id|uuid_ {
   
}
approval|approver|created_at|timestamp with time zone_ {
   
}
approval|billing_customer|billing_email|text_ {
   
}
approval|billing_customer|stripe_customer_id|text_ {
   
}
approval|billing_customer|customer_code|text_ {
   
}
approval|billing_invoice|ym|text_ {
   
}
approval|billing_invoice|invoice_id|uuid_ {
   
}
approval|billing_invoice|status|text_ {
   
}
approval|billing_invoice|customer_code|text_ {
   
}
approval|billing_invoice|created_at|timestamp with time zone_ {
   
}
approval|billing_invoice|amount_yen|numeric_ {
   
}
approval|billing_payment|amount_yen|numeric_ {
   
}
approval|billing_payment|provider_ref|text_ {
   
}
approval|billing_payment|status|text_ {
   
}
approval|billing_payment|provider|text_ {
   
}
approval|billing_payment|created_at|timestamp with time zone_ {
   
}
approval|billing_payment|invoice_id|uuid_ {
   
}
approval|billing_payment|payment_id|uuid_ {
   
}
approval|company_cost|company_id|uuid_ {
   
}
approval|company_cost|cost_per_hour|numeric_ {
   
}
approval|company_plan|started_at|timestamp with time zone_ {
   
}
approval|company_plan|plan_code|text_ {
   
}
approval|company_plan|company_id|uuid_ {
   
}
approval|feature_flag|feature_key|text_ {
   
}
approval|feature_flag|updated_at|timestamp with time zone_ {
   
}
approval|feature_flag|company_id|uuid_ {
   
}
approval|feature_flag|is_enabled|boolean_ {
   
}
approval|invoice_delivery_log|sent_at|timestamp with time zone_ {
   
}
approval|invoice_delivery_log|invoice_id|uuid_ {
   
}
approval|invoice_delivery_log|status|text_ {
   
}
approval|invoice_delivery_log|last_error|text_ {
   
}
approval|invoice_delivery_log|channel|text_ {
   
}
approval|invoice_delivery_log|created_at|timestamp with time zone_ {
   
}
approval|invoice_delivery_log|delivery_id|uuid_ {
   
}
approval|invoice_delivery_log|to_email|text_ {
   
}
approval|jsox_control|owner_role|text_ {
   
}
approval|jsox_control|control_name|text_ {
   
}
approval|jsox_control|control_code|text_ {
   
}
approval|jsox_control|objective|text_ {
   
}
approval|jsox_control|evidence|text_ {
   
}
approval|jsox_control|frequency|text_ {
   
}
approval|jsox_control|created_at|timestamp with time zone_ {
   
}
approval|jsox_control|control_id|uuid_ {
   
}
approval|jsox_evidence_log|company_id|uuid_ {
   
}
approval|jsox_evidence_log|period_to|date_ {
   
}
approval|jsox_evidence_log|evidence_ref|text_ {
   
}
approval|jsox_evidence_log|period_from|date_ {
   
}
approval|jsox_evidence_log|evidence_id|uuid_ {
   
}
approval|jsox_evidence_log|control_code|text_ {
   
}
approval|jsox_evidence_log|created_at|timestamp with time zone_ {
   
}
approval|lp_copy_i18n|text|text_ {
   
}
approval|lp_copy_i18n|copy_key|text_ {
   
}
approval|lp_copy_i18n|lang|text_ {
   
}
approval|payment_provider|webhook_hint|text_ {
   
}
approval|payment_provider|provider_name|text_ {
   
}
approval|payment_provider|provider_code|text_ {
   
}
approval|plan_master|max_requests_per_month|integer_ {
   
}
approval|plan_master|max_companies|integer_ {
   
}
approval|plan_master|max_policies|integer_ {
   
}
approval|plan_master|plan_code|text_ {
   
}
approval|policy_activation_log|activated_at|timestamp with time zone_ {
   
}
approval|policy_activation_log|activated_by|text_ {
   
}
approval|policy_activation_log|auto_policy_id|uuid_ {
   
}
approval|policy_activation_log|log_id|uuid_ {
   
}
approval|policy_auto_generated|source_policy_id|text_ {
   
}
approval|policy_auto_generated|auto_policy_id|uuid_ {
   
}
approval|policy_auto_generated|generated_rule|jsonb_ {
   
}
approval|policy_auto_generated|confidence_score|numeric_ {
   
}
approval|policy_auto_generated|activated|boolean_ {
   
}
approval|policy_auto_generated|created_at|timestamp with time zone_ {
   
}
approval|policy_eval_event|entity_id|text_ {
   
}
approval|policy_eval_event|outcome|text_ {
   
}
approval|policy_eval_event|order_id|bigint_ {
   
}
approval|policy_eval_event|created_at|timestamp with time zone_ {
   
}
approval|policy_eval_event|company_id|uuid_ {
   
}
approval|policy_eval_event|eval_id|uuid_ {
   
}
approval|policy_eval_event|auto_policy_id|uuid_ {
   
}
approval|policy_rollout|min_confidence|numeric_ {
   
}
approval|policy_rollout|created_at|timestamp with time zone_ {
   
}
approval|policy_rollout|max_error_rate|numeric_ {
   
}
approval|policy_rollout|rollout_percent|integer_ {
   
}
approval|policy_rollout|status|text_ {
   
}
approval|policy_rollout|min_samples|integer_ {
   
}
approval|policy_rollout|company_id|uuid_ {
   
}
approval|policy_rollout|updated_at|timestamp with time zone_ {
   
}
approval|policy_rollout|auto_policy_id|uuid_ {
   
}
approval|policy_rollout_log|to_percent|integer_ {
   
}
approval|policy_rollout_log|from_percent|integer_ {
   
}
approval|policy_rollout_log|action|text_ {
   
}
approval|policy_rollout_log|log_id|uuid_ {
   
}
approval|policy_rollout_log|auto_policy_id|uuid_ {
   
}
approval|policy_rollout_log|created_at|timestamp with time zone_ {
   
}
approval|policy_rollout_log|reason|text_ {
   
}
approval|public_pricing|monthly_yen|numeric_ {
   
}
approval|public_pricing|description|text_ {
   
}
approval|public_pricing|plan_code|text_ {
   
}
approval|public_pricing|features|text_ {
   
}
approval|public_pricing|plan_name|text_ {
   
}
approval|rework_task|closed_at|timestamp with time zone_ {
   
}
approval|rework_task|status|text_ {
   
}
approval|rework_task|entity_id|text_ {
   
}
approval|rework_task|reason|text_ {
   
}
approval|rework_task|auto_policy_id|uuid_ {
   
}
approval|rework_task|task_id|uuid_ {
   
}
approval|rework_task|created_at|timestamp with time zone_ {
   
}
approval|rework_task|order_id|bigint_ {
   
}
approval|rework_task|company_id|uuid_ {
   
}
approval|saas_company_map|company_id|uuid_ {
   
}
approval|saas_company_map|subscription_id|uuid_ {
   
}
approval|saas_plan|plan_code|text_ {
   
}
approval|saas_plan|monthly_yen|numeric_ {
   
}
approval|saas_plan|plan_name|text_ {
   
}
approval|saas_plan|features|jsonb_ {
   
}
approval|saas_plan_limit|max_users|integer_ {
   
}
approval|saas_plan_limit|max_companies|integer_ {
   
}
approval|saas_plan_limit|price_yen_mo|numeric_ {
   
}
approval|saas_plan_limit|plan_code|text_ {
   
}
approval|saas_plan_limit|max_approvals_mo|integer_ {
   
}
approval|saas_subscription|started_at|timestamp with time zone_ {
   
}
approval|saas_subscription|company_id|uuid_ {
   
}
approval|saas_subscription|status|text_ {
   
}
approval|saas_subscription|subscription_id|uuid_ {
   
}
approval|saas_subscription|plan_code|text_ {
   
}
approval|saas_subscription|ended_at|timestamp with time zone_ {
   
}
approval|saas_usage_daily|day|date_ {
   
}
approval|saas_usage_daily|auto_approves|integer_ {
   
}
approval|saas_usage_daily|approvals|integer_ {
   
}
approval|saas_usage_daily|company_id|uuid_ {
   
}
approval|saas_usage_daily|rollbacks|integer_ {
   
}
approval|saas_usage_monthly|subscription_id|uuid_ {
   
}
approval|saas_usage_monthly|ym|text_ {
   
}
approval|saas_usage_monthly|approvals_count|integer_ {
   
}
approval|stripe_webhook_event|event_type|text_ {
   
}
approval|stripe_webhook_event|received_at|timestamp with time zone_ {
   
}
approval|stripe_webhook_event|process_status|text_ {
   
}
approval|stripe_webhook_event|last_error|text_ {
   
}
approval|stripe_webhook_event|processed_at|timestamp with time zone_ {
   
}
approval|stripe_webhook_event|payload|jsonb_ {
   
}
approval|stripe_webhook_event|id|uuid_ {
   
}
approval|stripe_webhook_event|event_id|text_ {
   
}
approval|system_control|updated_at|timestamp with time zone_ {
   
}
approval|system_control|control_value|text_ {
   
}
approval|system_control|control_key|text_ {
   
}
approval|v_ai_override_audit_report|overridden_by|uuid_ {
   
}
approval|v_ai_override_audit_report|override_reason|text_ {
   
}
approval|v_ai_override_audit_report|request_id|uuid_ {
   
}
approval|v_ai_override_audit_report|order_id|bigint_ {
   
}
approval|v_ai_override_audit_report|policy_id|text_ {
   
}
approval|v_ai_override_audit_report|auto_policy_id|uuid_ {
   
}
approval|v_ai_override_audit_report|company_id|uuid_ {
   
}
approval|v_ai_override_audit_report|ai_decided_at|timestamp with time zone_ {
   
}
approval|v_ai_override_audit_report|overridden_at|timestamp with time zone_ {
   
}
approval|v_ai_rule_applicable_order|entity_id|text_ {
   
}
approval|v_ai_rule_applicable_order|order_id|bigint_ {
   
}
approval|v_ai_rule_applicable_order|company_id|uuid_ {
   
}
approval|v_ai_rule_applicable_order|request_id|uuid_ {
   
}
approval|v_ai_rule_applicable_order|rollout_percent|integer_ {
   
}
approval|v_ai_rule_applicable_order|auto_policy_id|uuid_ {
   
}
approval|v_ai_saas_enabled|company_id|uuid_ {
   
}
approval|v_approval_audit|note|text_ {
   
}
approval|v_approval_audit|company_id|uuid_ {
   
}
approval|v_approval_audit|decided_at|timestamp with time zone_ {
   
}
approval|v_approval_audit|status|text_ {
   
}
approval|v_approval_audit|policy_id|text_ {
   
}
approval|v_approval_audit|action|text_ {
   
}
approval|v_approval_audit|entity_id|text_ {
   
}
approval|v_approval_audit|severity|text_ {
   
}
approval|v_approval_audit|entity_type|text_ {
   
}
approval|v_approval_audit|detected_at|timestamp with time zone_ {
   
}
approval|v_approval_audit|domain|text_ {
   
}
approval|v_approval_audit|request_id|uuid_ {
   
}
approval|v_approval_audit|actor|uuid_ {
   
}
approval|v_approval_result_event|request_id|uuid_ {
   
}
approval|v_approval_result_event|company_id|uuid_ {
   
}
approval|v_approval_result_event|decided_at|timestamp with time zone_ {
   
}
approval|v_approval_result_event|entity_id|text_ {
   
}
approval|v_approval_result_event|status|text_ {
   
}
approval|v_approval_result_event|policy_id|text_ {
   
}
approval|v_approval_result_event|domain|text_ {
   
}
approval|v_approval_result_event|order_id|bigint_ {
   
}
approval|v_approval_result_event|severity|text_ {
   
}
approval|v_approval_result_event|entity_type|text_ {
   
}
approval|v_approval_sla_kpi|sla_minutes|numeric_ {
   
}
approval|v_approval_sla_kpi|status|text_ {
   
}
approval|v_approval_sla_kpi|company_id|uuid_ {
   
}
approval|v_approval_sla_kpi|request_id|uuid_ {
   
}
approval|v_approval_sla_kpi|severity|text_ {
   
}
approval|v_approval_sla_kpi|policy_id|text_ {
   
}
approval|v_audit_action_classified|action_type|text_ {
   
}
approval|v_audit_action_classified|performed_by|uuid_ {
   
}
approval|v_audit_action_classified|entity_id|text_ {
   
}
approval|v_audit_action_classified|performed_at|timestamp with time zone_ {
   
}
approval|v_audit_report_export|policy_id|text_ {
   
}
approval|v_audit_report_export|request_id|uuid_ {
   
}
approval|v_audit_report_export|overridden_at|timestamp with time zone_ {
   
}
approval|v_audit_report_export|company_id|uuid_ {
   
}
approval|v_audit_report_export|order_id|bigint_ {
   
}
approval|v_audit_report_export|override_reason|text_ {
   
}
approval|v_audit_report_export|auto_policy_id|uuid_ {
   
}
approval|v_audit_report_export|overridden_by|uuid_ {
   
}
approval|v_audit_report_export|ai_decided_at|timestamp with time zone_ {
   
}
approval|v_auto_policy_activate|source_policy_id|text_ {
   
}
approval|v_auto_policy_activate|auto_policy_id|uuid_ {
   
}
approval|v_auto_policy_activate|confidence_score|numeric_ {
   
}
approval|v_auto_policy_activate|generated_rule|jsonb_ {
   
}
approval|v_autopilot_company_enabled|company_id|uuid_ {
   
}
approval|v_autopilot_company_enabled|auto_policy_id|uuid_ {
   
}
approval|v_autopilot_recommendation|savings_minutes_total|numeric_ {
   
}
approval|v_autopilot_recommendation|samples_7d|bigint_ {
   
}
approval|v_autopilot_recommendation|auto_policy_id|uuid_ {
   
}
approval|v_autopilot_recommendation|recommended_action|text_ {
   
}
approval|v_autopilot_recommendation|max_error_rate|numeric_ {
   
}
approval|v_autopilot_recommendation|rollout_percent|integer_ {
   
}
approval|v_autopilot_recommendation|error_rate_7d|numeric_ {
   
}
approval|v_autopilot_recommendation|min_samples|integer_ {
   
}
approval|v_autopilot_recommendation|company_id|uuid_ {
   
}
approval|v_autopilot_recommendation|status|text_ {
   
}
approval|v_bad_candidate|detected_at|timestamp with time zone_ {
   
}
approval|v_bad_candidate|company_id|uuid_ {
   
}
approval|v_bad_candidate|order_id|bigint_ {
   
}
approval|v_bad_candidate|entity_id|text_ {
   
}
approval|v_bad_candidate|auto_policy_id|uuid_ {
   
}
approval|v_bad_candidate|status_code|text_ {
   
}
approval|v_bad_candidate_all|entity_id|text_ {
   
}
approval|v_bad_candidate_all|order_id|bigint_ {
   
}
approval|v_bad_candidate_all|company_id|uuid_ {
   
}
approval|v_bad_candidate_all|bad_reason|text_ {
   
}
approval|v_bad_candidate_all|auto_policy_id|uuid_ {
   
}
approval|v_bad_candidate_audit|auto_policy_id|uuid_ {
   
}
approval|v_bad_candidate_audit|entity_id|text_ {
   
}
approval|v_bad_candidate_audit|order_id|bigint_ {
   
}
approval|v_bad_candidate_audit|company_id|uuid_ {
   
}
approval|v_bad_candidate_audit|bad_reason|text_ {
   
}
approval|v_bad_candidate_audit_strict|company_id|uuid_ {
   
}
approval|v_bad_candidate_audit_strict|auto_policy_id|uuid_ {
   
}
approval|v_bad_candidate_audit_strict|order_id|bigint_ {
   
}
approval|v_bad_candidate_audit_strict|entity_id|text_ {
   
}
approval|v_bad_candidate_audit_strict|severity_escalated|text_ {
   
}
approval|v_bad_candidate_audit_strict|bad_reason|text_ {
   
}
approval|v_bad_candidate_extended|bad_reason|text_ {
   
}
approval|v_bad_candidate_extended|auto_policy_id|uuid_ {
   
}
approval|v_bad_candidate_extended|order_id|bigint_ {
   
}
approval|v_bad_candidate_extended|company_id|uuid_ {
   
}
approval|v_bad_candidate_extended|entity_id|text_ {
   
}
approval|v_bottleneck_policy|request_count|bigint_ {
   
}
approval|v_bottleneck_policy|severity|text_ {
   
}
approval|v_bottleneck_policy|policy_id|text_ {
   
}
approval|v_bottleneck_policy|avg_sla_minutes|numeric_ {
   
}
approval|v_bottleneck_policy|max_sla_minutes|numeric_ {
   
}
approval|v_daily_quality_report|total|bigint_ {
   
}
approval|v_daily_quality_report|bad_count|bigint_ {
   
}
approval|v_daily_quality_report|severity|text_ {
   
}
approval|v_daily_quality_report|day|timestamp with time zone_ {
   
}
approval|v_daily_quality_report|avg_sla_minutes|numeric_ {
   
}
approval|v_daily_quality_report|policy_id|text_ {
   
}
approval|v_exec_dashboard|approved_count|bigint_ {
   
}
approval|v_exec_dashboard|avg_sla_minutes|numeric_ {
   
}
approval|v_exec_dashboard|company_id|uuid_ {
   
}
approval|v_exec_dashboard|month|date_ {
   
}
approval|v_exec_dashboard|saved_minutes|numeric_ {
   
}
approval|v_exec_dashboard|saved_yen|numeric_ {
   
}
approval|v_exec_dashboard_yoy|approved_count|bigint_ {
   
}
approval|v_exec_dashboard_yoy|avg_sla_minutes|numeric_ {
   
}
approval|v_exec_dashboard_yoy|avg_sla_minutes_prev_year|numeric_ {
   
}
approval|v_exec_dashboard_yoy|month|date_ {
   
}
approval|v_exec_dashboard_yoy|approved_count_yoy_diff|bigint_ {
   
}
approval|v_exec_dashboard_yoy|approved_count_prev_year|bigint_ {
   
}
approval|v_exec_dashboard_yoy|company_id|uuid_ {
   
}
approval|v_exec_dashboard_yoy|avg_sla_minutes_yoy_diff|numeric_ {
   
}
approval|v_feature_enabled_company|company_id|uuid_ {
   
}
approval|v_invoice_for_payment|amount_yen|numeric_ {
   
}
approval|v_invoice_for_payment|ym|text_ {
   
}
approval|v_invoice_for_payment|status|text_ {
   
}
approval|v_invoice_for_payment|invoice_id|uuid_ {
   
}
approval|v_invoice_for_payment|customer_code|text_ {
   
}
approval|v_jsox_control_matrix|objective|text_ {
   
}
approval|v_jsox_control_matrix|control_code|text_ {
   
}
approval|v_jsox_control_matrix|owner_role|text_ {
   
}
approval|v_jsox_control_matrix|last_evidence_at|timestamp with time zone_ {
   
}
approval|v_jsox_control_matrix|control_name|text_ {
   
}
approval|v_jsox_control_matrix|evidence|text_ {
   
}
approval|v_jsox_control_matrix|frequency|text_ {
   
}
approval|v_layer2_active_policies|auto_policy_id|uuid_ {
   
}
approval|v_layer2_active_policies|generated_rule|jsonb_ {
   
}
approval|v_layer2_active_policies|source_policy_id|text_ {
   
}
approval|v_monthly_request_count|request_count|bigint_ {
   
}
approval|v_monthly_request_count|company_id|uuid_ {
   
}
approval|v_monthly_request_count|month|timestamp with time zone_ {
   
}
approval|v_monthly_roi_report|policy_id|text_ {
   
}
approval|v_monthly_roi_report|savings_yen|numeric_ {
   
}
approval|v_monthly_roi_report|savings_minutes|numeric_ {
   
}
approval|v_monthly_roi_report|cost_per_hour|numeric_ {
   
}
approval|v_monthly_roi_report|month|timestamp with time zone_ {
   
}
approval|v_monthly_roi_report|company_id|uuid_ {
   
}
approval|v_payment_status|ym|text_ {
   
}
approval|v_payment_status|amount_yen|numeric_ {
   
}
approval|v_payment_status|invoice_id|uuid_ {
   
}
approval|v_payment_status|customer_code|text_ {
   
}
approval|v_payment_status|payment_status|text_ {
   
}
approval|v_pending_approval_ui|order_no|text_ {
   
}
approval|v_pending_approval_ui|request_id|uuid_ {
   
}
approval|v_pending_approval_ui|detected_at|timestamp with time zone_ {
   
}
approval|v_pending_approval_ui|company_id|uuid_ {
   
}
approval|v_pending_approval_ui|order_id|bigint_ {
   
}
approval|v_pending_approval_ui|reason|text_ {
   
}
approval|v_pmloop_restart_target|order_id|bigint_ {
   
}
approval|v_pmloop_restart_target|decided_at|timestamp with time zone_ {
   
}
approval|v_pmloop_restart_target|company_id|uuid_ {
   
}
approval|v_pmloop_restart_target|request_id|uuid_ {
   
}
approval|v_policy_ab_test|policy_id|text_ {
   
}
approval|v_policy_ab_test|avg_sla_after|numeric_ {
   
}
approval|v_policy_ab_test|avg_sla_before|numeric_ {
   
}
approval|v_policy_eval_7d|samples|bigint_ {
   
}
approval|v_policy_eval_7d|error_rate|numeric_ {
   
}
approval|v_policy_eval_7d|auto_policy_id|uuid_ {
   
}
approval|v_policy_eval_auto_ok|entity_id|text_ {
   
}
approval|v_policy_eval_auto_ok|auto_policy_id|uuid_ {
   
}
approval|v_policy_eval_auto_ok|request_id|uuid_ {
   
}
approval|v_policy_eval_auto_ok|outcome|text_ {
   
}
approval|v_policy_eval_auto_ok|order_id|bigint_ {
   
}
approval|v_policy_eval_auto_ok|company_id|uuid_ {
   
}
approval|v_policy_roi|avg_sla_before|numeric_ {
   
}
approval|v_policy_roi|savings_minutes_total|numeric_ {
   
}
approval|v_policy_roi|samples_7d|bigint_ {
   
}
approval|v_policy_roi|policy_id|text_ {
   
}
approval|v_policy_roi|auto_policy_id|uuid_ {
   
}
approval|v_policy_roi|avg_sla_after|numeric_ {
   
}
approval|v_policy_roi|after_count|bigint_ {
   
}
approval|v_policy_roi|error_rate_7d|numeric_ {
   
}
approval|v_policy_roi_yen|savings_minutes_total|numeric_ {
   
}
approval|v_policy_roi_yen|policy_id|text_ {
   
}
approval|v_policy_roi_yen|auto_policy_id|uuid_ {
   
}
approval|v_policy_roi_yen|cost_per_hour|numeric_ {
   
}
approval|v_policy_roi_yen|savings_yen|numeric_ {
   
}
approval|v_public_pricing_export|description|text_ {
   
}
approval|v_public_pricing_export|plan_code|text_ {
   
}
approval|v_public_pricing_export|monthly_yen|numeric_ {
   
}
approval|v_public_pricing_export|plan_name|text_ {
   
}
approval|v_public_pricing_export|features|text_ {
   
}
approval|v_roi_report_export|month|timestamp with time zone_ {
   
}
approval|v_roi_report_export|policy_id|text_ {
   
}
approval|v_roi_report_export|savings_minutes|numeric_ {
   
}
approval|v_roi_report_export|savings_yen|numeric_ {
   
}
approval|v_roi_report_export|cost_per_hour|numeric_ {
   
}
approval|v_roi_report_export|company_id|uuid_ {
   
}
approval|v_saas_kpi_company|approvals|bigint_ {
   
}
approval|v_saas_kpi_company|rollbacks|bigint_ {
   
}
approval|v_saas_kpi_company|company_id|uuid_ {
   
}
approval|v_saas_kpi_company|month|date_ {
   
}
approval|v_saas_kpi_company|auto_approves|bigint_ {
   
}
approval|v_saas_limit_status|max_companies|integer_ {
   
}
approval|v_saas_limit_status|used_companies|bigint_ {
   
}
approval|v_saas_limit_status|max_approvals_mo|integer_ {
   
}
approval|v_saas_limit_status|subscription_id|uuid_ {
   
}
approval|v_saas_limit_status|plan_code|text_ {
   
}
approval|v_saas_limit_status|used_approvals|integer_ {
   
}
approval|v_severity_escalation_target|company_id|uuid_ {
   
}
approval|v_severity_escalation_target|severity_escalated|text_ {
   
}
approval|v_severity_escalation_target|order_id|bigint_ {
   
}
approval|v_severity_escalation_target|auto_policy_id|uuid_ {
   
}
approval|v_severity_escalation_target|bad_reason|text_ {
   
}
approval|v_sla_distribution_monthly|company_id|uuid_ {
   
}
approval|v_sla_distribution_monthly|cnt|bigint_ {
   
}
approval|v_sla_distribution_monthly|month|date_ {
   
}
approval|v_sla_distribution_monthly|sla_bin|text_ {
   
}
approval|v_sla_escalation|request_id|uuid_ {
   
}
approval|v_sla_escalation|severity|text_ {
   
}
approval|v_sla_escalation|company_id|uuid_ {
   
}
approval|v_sla_escalation|policy_id|text_ {
   
}
approval|v_sla_escalation|sla_minutes|numeric_ {
   
}
audit|approval_log|note|text_ {
   
}
audit|approval_log|actor|uuid_ {
   
}
audit|approval_log|acted_at|timestamp with time zone_ {
   
}
audit|approval_log|action|text_ {
   
}
audit|approval_log|approval_request_id|uuid_ {
   
}
audit|approval_log|approval_log_id|uuid_ {
   
}
audit|approval_notify_queue|last_error|text_ {
   
}
audit|approval_notify_queue|request_id|uuid_ {
   
}
audit|approval_notify_queue|sent_at|timestamp with time zone_ {
   
}
audit|approval_notify_queue|notify_id|uuid_ {
   
}
audit|approval_notify_queue|retry_count|integer_ {
   
}
audit|approval_notify_queue|status|text_ {
   
}
audit|approval_notify_queue|created_at|timestamp with time zone_ {
   
}
audit|approval_notify_queue|payload|jsonb_ {
   
}
audit|approval_reason_template|template_id|uuid_ {
   
}
audit|approval_reason_template|domain|text_ {
   
}
audit|approval_reason_template|is_active|boolean_ {
   
}
audit|approval_reason_template|template_ja|text_ {
   
}
audit|approval_reason_template|created_at|timestamp with time zone_ {
   
}
audit|approval_request|severity|text_ {
   
}
audit|approval_request|entity_type|text_ {
   
}
audit|approval_request|detected_at|timestamp with time zone_ {
   
}
audit|approval_request|decided_at|timestamp with time zone_ {
   
}
audit|approval_request|reason|text_ {
   
}
audit|approval_request|decided_by|uuid_ {
   
}
audit|approval_request|policy_id|text_ {
   
}
audit|approval_request|request_id|uuid_ {
   
}
audit|approval_request|entity_id|text_ {
   
}
audit|approval_request|status|text_ {
   
}
audit|approval_request|order_id|bigint_ {
   
}
audit|approval_request|company_id|uuid_ {
   
}
audit|approval_request|decision_note|text_ {
   
}
audit|approval_request|domain|text_ {
   
}
audit|audit_event|approval_required|boolean_ {
   
}
audit|audit_event|recorded_at|timestamp with time zone_ {
   
}
audit|audit_event|occurred_at|timestamp with time zone_ {
   
}
audit|audit_event|context|jsonb_ {
   
}
audit|audit_event|task_name|text_ {
   
}
audit|audit_event|business_domain|text_ {
   
}
audit|audit_event|approved_by|uuid_ {
   
}
audit|audit_event|event_key|text_ {
   
}
audit|audit_event|approved_at|timestamp with time zone_ {
   
}
audit|audit_event|company_id|uuid_ {
   
}
audit|audit_event|audit_scope|text_ {
   
}
audit|audit_event|reason_code|text_ {
   
}
audit|audit_event|audit_event_id|bigint_ {
   
}
audit|audit_event|severity|text_ {
   
}
audit|audit_reason_policy|default_severity|text_ {
   
}
audit|audit_reason_policy|description|text_ {
   
}
audit|audit_reason_policy|quarantine_on_fail|boolean_ {
   
}
audit|audit_reason_policy|reason_code|text_ {
   
}
audit|audit_reason_policy|auto_fix_allowed|boolean_ {
   
}
audit|audit_reason_policy|approval_required|boolean_ {
   
}
audit|audit_target_table|reason|text_ {
   
}
audit|audit_target_table|is_enabled|boolean_ {
   
}
audit|audit_target_table|decided_by|text_ {
   
}
audit|audit_target_table|audited_columns|jsonb_ {
   
}
audit|audit_target_table|audit_level|text_ {
   
}
audit|audit_target_table|table_schema|text_ {
   
}
audit|audit_target_table|decided_at|timestamp with time zone_ {
   
}
audit|audit_target_table|table_name|text_ {
   
}
audit|audit_trail_db|occurred_at|timestamp with time zone_ {
   
}
audit|audit_trail_db|actor|text_ {
   
}
audit|audit_trail_db|request_id|uuid_ {
   
}
audit|audit_trail_db|table_schema|text_ {
   
}
audit|audit_trail_db|action|text_ {
   
}
audit|audit_trail_db|company_id|uuid_ {
   
}
audit|audit_trail_db|row_before|jsonb_ {
   
}
audit|audit_trail_db|changed_columns|jsonb_ {
   
}
audit|audit_trail_db|txid|bigint_ {
   
}
audit|audit_trail_db|audit_trail_db_id|bigint_ {
   
}
audit|audit_trail_db|pk|jsonb_ {
   
}
audit|audit_trail_db|table_name|text_ {
   
}
audit|audit_trail_db|row_after|jsonb_ {
   
}
audit|entity_status_history|entity_type|text_ {
   
}
audit|entity_status_history|status_history_id|bigint_ {
   
}
audit|entity_status_history|created_at|timestamp with time zone_ {
   
}
audit|entity_status_history|company_id|uuid_ {
   
}
audit|entity_status_history|status_name|text_ {
   
}
audit|entity_status_history|entity_id|bigint_ {
   
}
audit|entity_status_history|changed_by|uuid_ {
   
}
audit|entity_status_history|reason|text_ {
   
}
audit|entity_status_history|status_code|text_ {
   
}
audit|entity_status_history|changed_at|timestamp with time zone_ {
   
}
audit|event|audit_event_id|bigint_ {
   
}
audit|event|actor|text_ {
   
}
audit|event|company_id|uuid_ {
   
}
audit|event|detail|jsonb_ {
   
}
audit|event|created_at|timestamp with time zone_ {
   
}
audit|event|event_type|text_ {
   
}
audit|event|severity|text_ {
   
}
audit|event|ref_id|text_ {
   
}
audit|exec_audit_event|detail|jsonb_ {
   
}
audit|exec_audit_event|event_type|text_ {
   
}
audit|exec_audit_event|request_id|bigint_ {
   
}
audit|exec_audit_event|created_by|uuid_ {
   
}
audit|exec_audit_event|created_at|timestamp with time zone_ {
   
}
audit|exec_audit_event|audit_event_id|bigint_ {
   
}
audit|ng_event|approved_by|uuid_ {
   
}
audit|ng_event|ng_event_id|bigint_ {
   
}
audit|ng_event|auto_fixed|boolean_ {
   
}
audit|ng_event|company_id|uuid_ {
   
}
audit|ng_event|context|jsonb_ {
   
}
audit|ng_event|approval_required|boolean_ {
   
}
audit|ng_event|approved_at|timestamp with time zone_ {
   
}
audit|ng_event|phase|text_ {
   
}
audit|ng_event|business_domain|text_ {
   
}
audit|ng_event|occurred_at|timestamp with time zone_ {
   
}
audit|ng_event|event_key|text_ {
   
}
audit|ng_event|severity|text_ {
   
}
audit|ng_event|audit_scope|text_ {
   
}
audit|ng_event|task_name|text_ {
   
}
audit|ng_event|reason_code|text_ {
   
}
audit|ng_event|quarantined|boolean_ {
   
}
audit|ng_event|retry_count|integer_ {
   
}
audit|notification_channel|destination|text_ {
   
}
audit|notification_channel|created_at|timestamp with time zone_ {
   
}
audit|notification_channel|channel_type|text_ {
   
}
audit|notification_channel|is_enabled|boolean_ {
   
}
audit|notification_channel|channel_id|uuid_ {
   
}
audit|notification_delivery_log|notification_id|bigint_ {
   
}
audit|notification_delivery_log|request_body|jsonb_ {
   
}
audit|notification_delivery_log|response_http_status|integer_ {
   
}
audit|notification_delivery_log|created_at|timestamp with time zone_ {
   
}
audit|notification_delivery_log|delivery_log_id|bigint_ {
   
}
audit|notification_delivery_log|channel_type|text_ {
   
}
audit|notification_delivery_log|response_body|jsonb_ {
   
}
audit|ops_audit_log|logged_at|timestamp with time zone_ {
   
}
audit|ops_audit_log|event_type|text_ {
   
}
audit|ops_audit_log|job_id|bigint_ {
   
}
audit|ops_audit_log|audit_id|bigint_ {
   
}
audit|ops_audit_log|detail|jsonb_ {
   
}
audit|slack_interaction_log|request_id|uuid_ {
   
}
audit|slack_interaction_log|actor|text_ {
   
}
audit|slack_interaction_log|payload|jsonb_ {
   
}
audit|slack_interaction_log|action|text_ {
   
}
audit|slack_interaction_log|created_at|timestamp with time zone_ {
   
}
audit|slack_interaction_log|interaction_id|uuid_ {
   
}
audit|v_audit_target_suggestions|suggested_level|text_ {
   
}
audit|v_audit_target_suggestions|fk_count|bigint_ {
   
}
audit|v_audit_target_suggestions|has_qty|boolean_ {
   
}
audit|v_audit_target_suggestions|table_schema|name_ {
   
}
audit|v_audit_target_suggestions|score|bigint_ {
   
}
audit|v_audit_target_suggestions|has_company_id|boolean_ {
   
}
audit|v_audit_target_suggestions|table_name|name_ {
   
}
audit|v_audit_target_suggestions|has_money|boolean_ {
   
}
audit|v_audit_target_suggestions|has_status|boolean_ {
   
}
audit|v_external_audit_events|severity|text_ {
   
}
audit|v_external_audit_events|business_domain|text_ {
   
}
audit|v_external_audit_events|approval_required|boolean_ {
   
}
audit|v_external_audit_events|occurred_at|timestamp with time zone_ {
   
}
audit|v_external_audit_events|event_key|text_ {
   
}
audit|v_external_audit_events|reason_code|text_ {
   
}
audit|v_external_audit_events|auto_fixed|text_ {
   
}
audit|v_external_audit_events|approved|boolean_ {
   
}
audit|v_external_audit_events|quarantined|text_ {
   
}
audit|v_external_audit_kpi_by_industry|last_occurred_at|timestamp with time zone_ {
   
}
audit|v_external_audit_kpi_by_industry|quarantined_count|bigint_ {
   
}
audit|v_external_audit_kpi_by_industry|business_domain|text_ {
   
}
audit|v_external_audit_kpi_by_industry|event_count|bigint_ {
   
}
audit|v_external_audit_kpi_by_industry|severity|text_ {
   
}
audit|v_external_audit_kpi_by_industry|approved_count|bigint_ {
   
}
audit|v_external_audit_kpi_monthly_trend|event_count|bigint_ {
   
}
audit|v_external_audit_kpi_monthly_trend|quarantined_count|bigint_ {
   
}
audit|v_external_audit_kpi_monthly_trend|severity|text_ {
   
}
audit|v_external_audit_kpi_monthly_trend|month|timestamp with time zone_ {
   
}
audit|v_external_audit_kpi_monthly_trend|approved_count|bigint_ {
   
}
audit|v_external_audit_kpi_monthly_trend|business_domain|text_ {
   
}
audit|v_external_audit_kpi_summary|severity|text_ {
   
}
audit|v_external_audit_kpi_summary|approved_count|bigint_ {
   
}
audit|v_external_audit_kpi_summary|event_count|bigint_ {
   
}
audit|v_external_audit_kpi_summary|last_occurred_at|timestamp with time zone_ {
   
}
audit|v_external_audit_kpi_summary|business_domain|text_ {
   
}
audit|v_external_audit_kpi_weekly_trend|event_count|bigint_ {
   
}
audit|v_external_audit_kpi_weekly_trend|severity|text_ {
   
}
audit|v_external_audit_kpi_weekly_trend|business_domain|text_ {
   
}
audit|v_external_audit_kpi_weekly_trend|approved_count|bigint_ {
   
}
audit|v_external_audit_kpi_weekly_trend|quarantined_count|bigint_ {
   
}
audit|v_external_audit_kpi_weekly_trend|week|timestamp with time zone_ {
   
}
audit|v_recent_events|ref_id|text_ {
   
}
audit|v_recent_events|detail|jsonb_ {
   
}
audit|v_recent_events|company_id|uuid_ {
   
}
audit|v_recent_events|created_at|timestamp with time zone_ {
   
}
audit|v_recent_events|severity|text_ {
   
}
audit|v_recent_events|event_type|text_ {
   
}
audit|v_recent_events|audit_event_id|bigint_ {
   
}
audit|v_recent_events|actor|text_ {
   
}
auth|audit_log_entries|instance_id|uuid_ {
   
}
auth|audit_log_entries|created_at|timestamp with time zone_ {
   
}
auth|audit_log_entries|ip_address|character varying_ {
   
}
auth|audit_log_entries|payload|json_ {
   
}
auth|audit_log_entries|id|uuid_ {
   
}
auth|custom_oauth_providers|updated_at|timestamp with time zone_ {
   
}
auth|custom_oauth_providers|discovery_cached_at|timestamp with time zone_ {
   
}
auth|custom_oauth_providers|client_secret|text_ {
   
}
auth|custom_oauth_providers|identifier|text_ {
   
}
auth|custom_oauth_providers|scopes|ARRAY_ {
   
}
auth|custom_oauth_providers|token_url|text_ {
   
}
auth|custom_oauth_providers|issuer|text_ {
   
}
auth|custom_oauth_providers|cached_discovery|jsonb_ {
   
}
auth|custom_oauth_providers|name|text_ {
   
}
auth|custom_oauth_providers|id|uuid_ {
   
}
auth|custom_oauth_providers|provider_type|text_ {
   
}
auth|custom_oauth_providers|authorization_url|text_ {
   
}
auth|custom_oauth_providers|skip_nonce_check|boolean_ {
   
}
auth|custom_oauth_providers|pkce_enabled|boolean_ {
   
}
auth|custom_oauth_providers|created_at|timestamp with time zone_ {
   
}
auth|custom_oauth_providers|jwks_uri|text_ {
   
}
auth|custom_oauth_providers|email_optional|boolean_ {
   
}
auth|custom_oauth_providers|authorization_params|jsonb_ {
   
}
auth|custom_oauth_providers|client_id|text_ {
   
}
auth|custom_oauth_providers|userinfo_url|text_ {
   
}
auth|custom_oauth_providers|enabled|boolean_ {
   
}
auth|custom_oauth_providers|acceptable_client_ids|ARRAY_ {
   
}
auth|custom_oauth_providers|attribute_mapping|jsonb_ {
   
}
auth|custom_oauth_providers|discovery_url|text_ {
   
}
auth|flow_state|id|uuid_ {
   
}
auth|flow_state|auth_code_issued_at|timestamp with time zone_ {
   
}
auth|flow_state|provider_type|text_ {
   
}
auth|flow_state|invite_token|text_ {
   
}
auth|flow_state|authentication_method|text_ {
   
}
auth|flow_state|updated_at|timestamp with time zone_ {
   
}
auth|flow_state|auth_code|text_ {
   
}
auth|flow_state|referrer|text_ {
   
}
auth|flow_state|code_challenge_method|USER-DEFINED_ {
   
}
auth|flow_state|linking_target_id|uuid_ {
   
}
auth|flow_state|provider_access_token|text_ {
   
}
auth|flow_state|provider_refresh_token|text_ {
   
}
auth|flow_state|code_challenge|text_ {
   
}
auth|flow_state|oauth_client_state_id|uuid_ {
   
}
auth|flow_state|user_id|uuid_ {
   
}
auth|flow_state|email_optional|boolean_ {
   
}
auth|flow_state|created_at|timestamp with time zone_ {
   
}
auth|identities|user_id|uuid_ {
   
}
auth|identities|provider_id|text_ {
   
}
auth|identities|identity_data|jsonb_ {
   
}
auth|identities|id|uuid_ {
   
}
auth|identities|updated_at|timestamp with time zone_ {
   
}
auth|identities|last_sign_in_at|timestamp with time zone_ {
   
}
auth|identities|created_at|timestamp with time zone_ {
   
}
auth|identities|provider|text_ {
   
}
auth|identities|email|text_ {
   
}
auth|instances|raw_base_config|text_ {
   
}
auth|instances|updated_at|timestamp with time zone_ {
   
}
auth|instances|uuid|uuid_ {
   
}
auth|instances|created_at|timestamp with time zone_ {
   
}
auth|instances|id|uuid_ {
   
}
auth|mfa_amr_claims|updated_at|timestamp with time zone_ {
   
}
auth|mfa_amr_claims|id|uuid_ {
   
}
auth|mfa_amr_claims|created_at|timestamp with time zone_ {
   
}
auth|mfa_amr_claims|session_id|uuid_ {
   
}
auth|mfa_amr_claims|authentication_method|text_ {
   
}
auth|mfa_challenges|otp_code|text_ {
   
}
auth|mfa_challenges|web_authn_session_data|jsonb_ {
   
}
auth|mfa_challenges|ip_address|inet_ {
   
}
auth|mfa_challenges|verified_at|timestamp with time zone_ {
   
}
auth|mfa_challenges|id|uuid_ {
   
}
auth|mfa_challenges|created_at|timestamp with time zone_ {
   
}
auth|mfa_challenges|factor_id|uuid_ {
   
}
auth|mfa_factors|secret|text_ {
   
}
auth|mfa_factors|web_authn_credential|jsonb_ {
   
}
auth|mfa_factors|user_id|uuid_ {
   
}
auth|mfa_factors|phone|text_ {
   
}
auth|mfa_factors|id|uuid_ {
   
}
auth|mfa_factors|created_at|timestamp with time zone_ {
   
}
auth|mfa_factors|last_webauthn_challenge_data|jsonb_ {
   
}
auth|mfa_factors|updated_at|timestamp with time zone_ {
   
}
auth|mfa_factors|status|USER-DEFINED_ {
   
}
auth|mfa_factors|factor_type|USER-DEFINED_ {
   
}
auth|mfa_factors|friendly_name|text_ {
   
}
auth|mfa_factors|web_authn_aaguid|uuid_ {
   
}
auth|mfa_factors|last_challenged_at|timestamp with time zone_ {
   
}
auth|oauth_authorizations|redirect_uri|text_ {
   
}
auth|oauth_authorizations|client_id|uuid_ {
   
}
auth|oauth_authorizations|expires_at|timestamp with time zone_ {
   
}
auth|oauth_authorizations|scope|text_ {
   
}
auth|oauth_authorizations|user_id|uuid_ {
   
}
auth|oauth_authorizations|approved_at|timestamp with time zone_ {
   
}
auth|oauth_authorizations|nonce|text_ {
   
}
auth|oauth_authorizations|resource|text_ {
   
}
auth|oauth_authorizations|state|text_ {
   
}
auth|oauth_authorizations|code_challenge_method|USER-DEFINED_ {
   
}
auth|oauth_authorizations|created_at|timestamp with time zone_ {
   
}
auth|oauth_authorizations|code_challenge|text_ {
   
}
auth|oauth_authorizations|response_type|USER-DEFINED_ {
   
}
auth|oauth_authorizations|authorization_id|text_ {
   
}
auth|oauth_authorizations|id|uuid_ {
   
}
auth|oauth_authorizations|status|USER-DEFINED_ {
   
}
auth|oauth_authorizations|authorization_code|text_ {
   
}
auth|oauth_client_states|provider_type|text_ {
   
}
auth|oauth_client_states|code_verifier|text_ {
   
}
auth|oauth_client_states|id|uuid_ {
   
}
auth|oauth_client_states|created_at|timestamp with time zone_ {
   
}
auth|oauth_clients|client_type|USER-DEFINED_ {
   
}
auth|oauth_clients|deleted_at|timestamp with time zone_ {
   
}
auth|oauth_clients|id|uuid_ {
   
}
auth|oauth_clients|client_name|text_ {
   
}
auth|oauth_clients|redirect_uris|text_ {
   
}
auth|oauth_clients|created_at|timestamp with time zone_ {
   
}
auth|oauth_clients|logo_uri|text_ {
   
}
auth|oauth_clients|grant_types|text_ {
   
}
auth|oauth_clients|updated_at|timestamp with time zone_ {
   
}
auth|oauth_clients|registration_type|USER-DEFINED_ {
   
}
auth|oauth_clients|token_endpoint_auth_method|text_ {
   
}
auth|oauth_clients|client_uri|text_ {
   
}
auth|oauth_clients|client_secret_hash|text_ {
   
}
auth|oauth_consents|revoked_at|timestamp with time zone_ {
   
}
auth|oauth_consents|user_id|uuid_ {
   
}
auth|oauth_consents|scopes|text_ {
   
}
auth|oauth_consents|id|uuid_ {
   
}
auth|oauth_consents|granted_at|timestamp with time zone_ {
   
}
auth|oauth_consents|client_id|uuid_ {
   
}
auth|one_time_tokens|updated_at|timestamp without time zone_ {
   
}
auth|one_time_tokens|user_id|uuid_ {
   
}
auth|one_time_tokens|token_hash|text_ {
   
}
auth|one_time_tokens|token_type|USER-DEFINED_ {
   
}
auth|one_time_tokens|created_at|timestamp without time zone_ {
   
}
auth|one_time_tokens|relates_to|text_ {
   
}
auth|one_time_tokens|id|uuid_ {
   
}
auth|refresh_tokens|token|character varying_ {
   
}
auth|refresh_tokens|created_at|timestamp with time zone_ {
   
}
auth|refresh_tokens|instance_id|uuid_ {
   
}
auth|refresh_tokens|updated_at|timestamp with time zone_ {
   
}
auth|refresh_tokens|parent|character varying_ {
   
}
auth|refresh_tokens|user_id|character varying_ {
   
}
auth|refresh_tokens|id|bigint_ {
   
}
auth|refresh_tokens|session_id|uuid_ {
   
}
auth|refresh_tokens|revoked|boolean_ {
   
}
auth|saml_providers|created_at|timestamp with time zone_ {
   
}
auth|saml_providers|attribute_mapping|jsonb_ {
   
}
auth|saml_providers|metadata_xml|text_ {
   
}
auth|saml_providers|name_id_format|text_ {
   
}
auth|saml_providers|entity_id|text_ {
   
}
auth|saml_providers|metadata_url|text_ {
   
}
auth|saml_providers|sso_provider_id|uuid_ {
   
}
auth|saml_providers|id|uuid_ {
   
}
auth|saml_providers|updated_at|timestamp with time zone_ {
   
}
auth|saml_relay_states|request_id|text_ {
   
}
auth|saml_relay_states|redirect_to|text_ {
   
}
auth|saml_relay_states|updated_at|timestamp with time zone_ {
   
}
auth|saml_relay_states|for_email|text_ {
   
}
auth|saml_relay_states|flow_state_id|uuid_ {
   
}
auth|saml_relay_states|id|uuid_ {
   
}
auth|saml_relay_states|created_at|timestamp with time zone_ {
   
}
auth|saml_relay_states|sso_provider_id|uuid_ {
   
}
auth|schema_migrations|version|character varying_ {
   
}
auth|sessions|ip|inet_ {
   
}
auth|sessions|refresh_token_counter|bigint_ {
   
}
auth|sessions|factor_id|uuid_ {
   
}
auth|sessions|user_agent|text_ {
   
}
auth|sessions|created_at|timestamp with time zone_ {
   
}
auth|sessions|aal|USER-DEFINED_ {
   
}
auth|sessions|id|uuid_ {
   
}
auth|sessions|updated_at|timestamp with time zone_ {
   
}
auth|sessions|refresh_token_hmac_key|text_ {
   
}
auth|sessions|tag|text_ {
   
}
auth|sessions|refreshed_at|timestamp without time zone_ {
   
}
auth|sessions|scopes|text_ {
   
}
auth|sessions|not_after|timestamp with time zone_ {
   
}
auth|sessions|oauth_client_id|uuid_ {
   
}
auth|sessions|user_id|uuid_ {
   
}
auth|sso_domains|id|uuid_ {
   
}
auth|sso_domains|updated_at|timestamp with time zone_ {
   
}
auth|sso_domains|created_at|timestamp with time zone_ {
   
}
auth|sso_domains|domain|text_ {
   
}
auth|sso_domains|sso_provider_id|uuid_ {
   
}
auth|sso_providers|created_at|timestamp with time zone_ {
   
}
auth|sso_providers|resource_id|text_ {
   
}
auth|sso_providers|id|uuid_ {
   
}
auth|sso_providers|updated_at|timestamp with time zone_ {
   
}
auth|sso_providers|disabled|boolean_ {
   
}
auth|users|role|character varying_ {
   
}
auth|users|confirmed_at|timestamp with time zone_ {
   
}
auth|users|email_change_token_current|character varying_ {
   
}
auth|users|id|uuid_ {
   
}
auth|users|is_anonymous|boolean_ {
   
}
auth|users|aud|character varying_ {
   
}
auth|users|raw_user_meta_data|jsonb_ {
   
}
auth|users|deleted_at|timestamp with time zone_ {
   
}
auth|users|email_change|character varying_ {
   
}
auth|users|is_super_admin|boolean_ {
   
}
auth|users|recovery_token|character varying_ {
   
}
auth|users|invited_at|timestamp with time zone_ {
   
}
auth|users|instance_id|uuid_ {
   
}
auth|users|email_confirmed_at|timestamp with time zone_ {
   
}
auth|users|phone_change|text_ {
   
}
auth|users|encrypted_password|character varying_ {
   
}
auth|users|email|character varying_ {
   
}
auth|users|email_change_token_new|character varying_ {
   
}
auth|users|banned_until|timestamp with time zone_ {
   
}
auth|users|confirmation_token|character varying_ {
   
}
auth|users|phone_confirmed_at|timestamp with time zone_ {
   
}
auth|users|email_change_sent_at|timestamp with time zone_ {
   
}
auth|users|last_sign_in_at|timestamp with time zone_ {
   
}
auth|users|raw_app_meta_data|jsonb_ {
   
}
auth|users|reauthentication_sent_at|timestamp with time zone_ {
   
}
auth|users|phone_change_sent_at|timestamp with time zone_ {
   
}
auth|users|confirmation_sent_at|timestamp with time zone_ {
   
}
auth|users|phone|text_ {
   
}
auth|users|phone_change_token|character varying_ {
   
}
auth|users|created_at|timestamp with time zone_ {
   
}
auth|users|reauthentication_token|character varying_ {
   
}
auth|users|updated_at|timestamp with time zone_ {
   
}
auth|users|recovery_sent_at|timestamp with time zone_ {
   
}
auth|users|is_sso_user|boolean_ {
   
}
auth|users|email_change_confirm_status|smallint_ {
   
}
billing|checkout_session|customer_code|text_ {
   
}
billing|checkout_session|checkout_id|uuid_ {
   
}
billing|checkout_session|invoice_id|uuid_ {
   
}
billing|checkout_session|stripe_session_id|text_ {
   
}
billing|checkout_session|provider|text_ {
   
}
billing|checkout_session|created_at|timestamp with time zone_ {
   
}
billing|checkout_session|status|text_ {
   
}
billing|checkout_session|stripe_url|text_ {
   
}
billing|checkout_session|company_id|uuid_ {
   
}
billing|checkout_session|last_error|text_ {
   
}
billing|customer_profile|customer_address1|text_ {
   
}
billing|customer_profile|customer_name|text_ {
   
}
billing|customer_profile|customer_address2|text_ {
   
}
billing|customer_profile|customer_code|text_ {
   
}
billing|customer_profile|customer_tel|text_ {
   
}
billing|customer_profile|customer_postal_code|text_ {
   
}
billing|customer_profile|customer_email|text_ {
   
}
billing|customer_profile|updated_at|timestamp with time zone_ {
   
}
billing|invoice|status|text_ {
   
}
billing|invoice|pdf_url|text_ {
   
}
billing|invoice|subtotal_amount|numeric_ {
   
}
billing|invoice|total_amount|numeric_ {
   
}
billing|invoice|invoice_id|uuid_ {
   
}
billing|invoice|created_at|timestamp with time zone_ {
   
}
billing|invoice|billing_month|date_ {
   
}
billing|invoice|due_date|date_ {
   
}
billing|invoice|tax_amount|numeric_ {
   
}
billing|invoice|currency|text_ {
   
}
billing|invoice|tax_rate|numeric_ {
   
}
billing|invoice|company_id|uuid_ {
   
}
billing|invoice|customer_code|text_ {
   
}
billing|invoice_line|amount|numeric_ {
   
}
billing|invoice_line|tax_category|text_ {
   
}
billing|invoice_line|invoice_line_id|uuid_ {
   
}
billing|invoice_line|unit_price|numeric_ {
   
}
billing|invoice_line|description|text_ {
   
}
billing|invoice_line|quantity|integer_ {
   
}
billing|invoice_line|invoice_id|uuid_ {
   
}
billing|invoice_send_audit|audit_id|uuid_ {
   
}
billing|invoice_send_audit|requested_at|timestamp with time zone_ {
   
}
billing|invoice_send_audit|attempt_no|integer_ {
   
}
billing|invoice_send_audit|channel|text_ {
   
}
billing|invoice_send_audit|status|text_ {
   
}
billing|invoice_send_audit|error_message|text_ {
   
}
billing|invoice_send_audit|created_at|timestamp with time zone_ {
   
}
billing|invoice_send_audit|company_id|uuid_ {
   
}
billing|invoice_send_audit|invoice_id|uuid_ {
   
}
billing|invoice_send_audit|processed_at|timestamp with time zone_ {
   
}
billing|invoice_send_retry|retry_count|integer_ {
   
}
billing|invoice_send_retry|retry_id|uuid_ {
   
}
billing|invoice_send_retry|last_error|text_ {
   
}
billing|invoice_send_retry|company_id|uuid_ {
   
}
billing|invoice_send_retry|created_at|timestamp with time zone_ {
   
}
billing|invoice_send_retry|next_retry_at|timestamp with time zone_ {
   
}
billing|invoice_send_retry|status|text_ {
   
}
billing|invoice_send_retry|invoice_id|uuid_ {
   
}
billing|invoice_template|updated_at|timestamp with time zone_ {
   
}
billing|invoice_template|html_template|text_ {
   
}
billing|invoice_template|template_code|text_ {
   
}
billing|invoice_template|locale|text_ {
   
}
billing|issuer_profile|issuer_reg_no|text_ {
   
}
billing|issuer_profile|issuer_name|text_ {
   
}
billing|issuer_profile|bank_branch|text_ {
   
}
billing|issuer_profile|issuer_address1|text_ {
   
}
billing|issuer_profile|issuer_email|text_ {
   
}
billing|issuer_profile|updated_at|timestamp with time zone_ {
   
}
billing|issuer_profile|bank_account_type|text_ {
   
}
billing|issuer_profile|bank_account_no|text_ {
   
}
billing|issuer_profile|issuer_tel|text_ {
   
}
billing|issuer_profile|issuer_address2|text_ {
   
}
billing|issuer_profile|bank_account_name|text_ {
   
}
billing|issuer_profile|company_id|uuid_ {
   
}
billing|issuer_profile|bank_name|text_ {
   
}
billing|issuer_profile|issuer_postal_code|text_ {
   
}
billing|v_invoice_render_data|lines_text|text_ {
   
}
billing|v_invoice_render_data|company_id|uuid_ {
   
}
billing|v_invoice_render_data|total_amount|numeric_ {
   
}
billing|v_invoice_render_data|billing_month|date_ {
   
}
billing|v_invoice_render_data|status|text_ {
   
}
billing|v_invoice_render_data|currency|text_ {
   
}
billing|v_invoice_render_data|invoice_id|uuid_ {
   
}
billing|v_invoice_render_data_ext|issuer_reg_no|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_address2|text_ {
   
}
billing|v_invoice_render_data_ext|bank_name|text_ {
   
}
billing|v_invoice_render_data_ext|total_amount|numeric_ {
   
}
billing|v_invoice_render_data_ext|company_id|uuid_ {
   
}
billing|v_invoice_render_data_ext|bank_branch|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_name|text_ {
   
}
billing|v_invoice_render_data_ext|bank_account_no|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_tel|text_ {
   
}
billing|v_invoice_render_data_ext|bank_account_name|text_ {
   
}
billing|v_invoice_render_data_ext|status|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_full_address|text_ {
   
}
billing|v_invoice_render_data_ext|billing_month|date_ {
   
}
billing|v_invoice_render_data_ext|lines_text|text_ {
   
}
billing|v_invoice_render_data_ext|bank_account_type|text_ {
   
}
billing|v_invoice_render_data_ext|invoice_id|uuid_ {
   
}
billing|v_invoice_render_data_ext|issuer_postal_code|text_ {
   
}
billing|v_invoice_render_data_ext|render_generated_at|timestamp with time zone_ {
   
}
billing|v_invoice_render_data_ext|currency|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_email|text_ {
   
}
billing|v_invoice_render_data_ext|issuer_address1|text_ {
   
}
ci|escalation_outbox|payload|jsonb_ {
   
}
ci|escalation_outbox|sent_at|timestamp with time zone_ {
   
}
ci|escalation_outbox|status|text_ {
   
}
ci|escalation_outbox|request_id|uuid_ {
   
}
ci|escalation_outbox|retry_count|integer_ {
   
}
ci|escalation_outbox|created_at|timestamp with time zone_ {
   
}
ci|escalation_outbox|last_error|text_ {
   
}
ci|escalation_outbox|outbox_id|uuid_ {
   
}
ci|json_schema_check_log|schema_name|text_ {
   
}
ci|json_schema_check_log|diff_summary|text_ {
   
}
ci|json_schema_check_log|checked_at|timestamp with time zone_ {
   
}
ci|json_schema_check_log|check_id|uuid_ {
   
}
ci|json_schema_check_log|status|text_ {
   
}
ci|json_schema_check_log|check_scope|text_ {
   
}
ci|kill_switch|is_enabled|boolean_ {
   
}
ci|kill_switch|updated_at|timestamp with time zone_ {
   
}
ci|kill_switch|reason|text_ {
   
}
ci|kill_switch|switch_name|text_ {
   
}
ci|ops_notification_queue|created_at|timestamp with time zone_ {
   
}
ci|ops_notification_queue|payload|jsonb_ {
   
}
ci|ops_notification_queue|destination|text_ {
   
}
ci|ops_notification_queue|status|text_ {
   
}
ci|ops_notification_queue|sent_at|timestamp with time zone_ {
   
}
ci|ops_notification_queue|error|text_ {
   
}
ci|ops_notification_queue|channel|text_ {
   
}
ci|ops_notification_queue|notification_id|uuid_ {
   
}
ci|schema_ai_review_job|request_id|uuid_ {
   
}
ci|schema_ai_review_job|prompt|text_ {
   
}
ci|schema_ai_review_job|job_id|uuid_ {
   
}
ci|schema_ai_review_job|status|text_ {
   
}
ci|schema_ai_review_job|updated_at|timestamp with time zone_ {
   
}
ci|schema_ai_review_job|created_at|timestamp with time zone_ {
   
}
ci|schema_ai_review_job|error|text_ {
   
}
ci|schema_ai_review_job|response|text_ {
   
}
ci|schema_change_request|request_id|uuid_ {
   
}
ci|schema_change_request|diff_summary|text_ {
   
}
ci|schema_change_request|review_summary|text_ {
   
}
ci|schema_change_request|domain|text_ {
   
}
ci|schema_change_request|review_summary_ja|text_ {
   
}
ci|schema_change_request|approved_by|text_ {
   
}
ci|schema_change_request|review_status|text_ {
   
}
ci|schema_change_request|approved_at|timestamp with time zone_ {
   
}
ci|schema_change_request|requested_by|text_ {
   
}
ci|schema_change_request|status|text_ {
   
}
ci|schema_change_request|schema_name|text_ {
   
}
ci|schema_change_request|company_id|uuid_ {
   
}
ci|schema_change_request|requested_at|timestamp with time zone_ {
   
}
ci|schema_change_request|reviewed_at|timestamp with time zone_ {
   
}
ci|schema_review_prompt_template|schema_name|text_ {
   
}
ci|schema_review_prompt_template|template_id|uuid_ {
   
}
ci|schema_review_prompt_template|updated_at|timestamp with time zone_ {
   
}
ci|schema_review_prompt_template|domain|text_ {
   
}
ci|schema_review_prompt_template|prompt_prefix|text_ {
   
}
ci|schema_review_prompt_template|is_enabled|boolean_ {
   
}
ci|schema_review_summary|summary_ja|text_ {
   
}
ci|schema_review_summary|request_id|uuid_ {
   
}
ci|schema_review_summary|generated_at|timestamp with time zone_ {
   
}
ci|sla_escalation_policy|is_enabled|boolean_ {
   
}
ci|sla_escalation_policy|policy_id|uuid_ {
   
}
ci|sla_escalation_policy|severity|text_ {
   
}
ci|sla_escalation_policy|threshold_min|integer_ {
   
}
ci|sla_escalation_policy|domain|text_ {
   
}
ci|sla_escalation_policy|updated_at|timestamp with time zone_ {
   
}
ci|slack_approval_audit|created_at|timestamp with time zone_ {
   
}
ci|slack_approval_audit|actor|text_ {
   
}
ci|slack_approval_audit|action|text_ {
   
}
ci|slack_approval_audit|audit_id|uuid_ {
   
}
ci|slack_approval_audit|source|text_ {
   
}
ci|slack_approval_audit|request_id|uuid_ {
   
}
ci|slack_interaction_log|action|text_ {
   
}
ci|slack_interaction_log|created_at|timestamp with time zone_ {
   
}
ci|slack_interaction_log|interaction_id|uuid_ {
   
}
ci|slack_interaction_log|request_id|uuid_ {
   
}
ci|slack_interaction_log|payload|jsonb_ {
   
}
ci|slack_interaction_log|actor|text_ {
   
}
ci|v_admin_all_requests|requested_by|text_ {
   
}
ci|v_admin_all_requests|request_id|uuid_ {
   
}
ci|v_admin_all_requests|status|text_ {
   
}
ci|v_admin_all_requests|approved_by|text_ {
   
}
ci|v_admin_all_requests|review_summary_ja|text_ {
   
}
ci|v_admin_all_requests|domain|text_ {
   
}
ci|v_admin_all_requests|requested_at|timestamp with time zone_ {
   
}
ci|v_admin_all_requests|review_status|text_ {
   
}
ci|v_admin_all_requests|approved_at|timestamp with time zone_ {
   
}
ci|v_admin_all_requests|schema_name|text_ {
   
}
ci|v_android_pending|review_summary_ja|text_ {
   
}
ci|v_android_pending|request_id|uuid_ {
   
}
ci|v_android_pending|review_status|text_ {
   
}
ci|v_android_pending|requested_by|text_ {
   
}
ci|v_android_pending|schema_name|text_ {
   
}
ci|v_android_pending|requested_at|timestamp with time zone_ {
   
}
ci|v_android_pending|domain|text_ {
   
}
ci|v_edge_deploy_allowed|deploy_allowed|boolean_ {
   
}
ci|v_kill_switch|switch_name|text_ {
   
}
ci|v_kill_switch|updated_at|timestamp with time zone_ {
   
}
ci|v_kill_switch|reason|text_ {
   
}
ci|v_kill_switch|is_enabled|boolean_ {
   
}
ci|v_ops_dashboard|p50_seconds_to_approve|double precision_ {
   
}
ci|v_ops_dashboard|p50_seconds_to_review|double precision_ {
   
}
ci|v_ops_dashboard|schema_name|text_ {
   
}
ci|v_ops_dashboard|kill_switch_reason|text_ {
   
}
ci|v_ops_dashboard|requested_by|text_ {
   
}
ci|v_ops_dashboard|requested_at|timestamp with time zone_ {
   
}
ci|v_ops_dashboard|review_summary|text_ {
   
}
ci|v_ops_dashboard|request_id|uuid_ {
   
}
ci|v_ops_dashboard|approved_at|timestamp with time zone_ {
   
}
ci|v_ops_dashboard|approved_by|text_ {
   
}
ci|v_ops_dashboard|status|text_ {
   
}
ci|v_ops_dashboard|edge_deploy_enabled|boolean_ {
   
}
ci|v_ops_dashboard|review_status|text_ {
   
}
ci|v_pending_with_ui_link|review_summary_ja|text_ {
   
}
ci|v_pending_with_ui_link|ui_path|text_ {
   
}
ci|v_pending_with_ui_link|requested_at|timestamp with time zone_ {
   
}
ci|v_pending_with_ui_link|request_id|uuid_ {
   
}
ci|v_pending_with_ui_link|schema_name|text_ {
   
}
ci|v_pending_with_ui_link|domain|text_ {
   
}
ci|v_pending_with_ui_link|requested_by|text_ {
   
}
ci|v_schema_change_approvable|status|text_ {
   
}
ci|v_schema_change_approvable|approved_at|timestamp with time zone_ {
   
}
ci|v_schema_change_approvable|schema_name|text_ {
   
}
ci|v_schema_change_approvable|requested_at|timestamp with time zone_ {
   
}
ci|v_schema_change_approvable|reviewed_at|timestamp with time zone_ {
   
}
ci|v_schema_change_approvable|review_status|text_ {
   
}
ci|v_schema_change_approvable|request_id|uuid_ {
   
}
ci|v_schema_change_approvable|approved_by|text_ {
   
}
ci|v_schema_change_approvable|diff_summary|text_ {
   
}
ci|v_schema_change_approvable|review_summary|text_ {
   
}
ci|v_schema_change_approvable|requested_by|text_ {
   
}
ci|v_schema_change_approvable|edge_deploy_enabled|boolean_ {
   
}
ci|v_schema_change_sla|review_status|text_ {
   
}
ci|v_schema_change_sla|status|text_ {
   
}
ci|v_schema_change_sla|p50_seconds_to_approve|double precision_ {
   
}
ci|v_schema_change_sla|change_count|bigint_ {
   
}
ci|v_schema_change_sla|p90_seconds_to_approve|double precision_ {
   
}
ci|v_schema_change_sla|schema_name|text_ {
   
}
ci|v_schema_change_sla|last_requested_at|timestamp with time zone_ {
   
}
ci|v_schema_change_sla|p50_seconds_to_review|double precision_ {
   
}
ci|v_schema_change_sla_30d|change_count|bigint_ {
   
}
ci|v_schema_change_sla_30d|review_status|text_ {
   
}
ci|v_schema_change_sla_30d|last_requested_at|timestamp with time zone_ {
   
}
ci|v_schema_change_sla_30d|p50_seconds_to_review|double precision_ {
   
}
ci|v_schema_change_sla_30d|p90_seconds_to_approve|double precision_ {
   
}
ci|v_schema_change_sla_30d|status|text_ {
   
}
ci|v_schema_change_sla_30d|p50_seconds_to_approve|double precision_ {
   
}
ci|v_schema_change_sla_30d|schema_name|text_ {
   
}
ci|v_sla_overdue_requests|severity|text_ {
   
}
ci|v_sla_overdue_requests|overdue_by|interval_ {
   
}
ci|v_sla_overdue_requests|schema_name|text_ {
   
}
ci|v_sla_overdue_requests|request_id|uuid_ {
   
}
ci|v_sla_overdue_requests|diff_summary|text_ {
   
}
ci|v_sla_overdue_requests|requested_by|text_ {
   
}
ci|v_sla_overdue_requests|threshold_min|integer_ {
   
}
ci|v_sla_overdue_requests|requested_at|timestamp with time zone_ {
   
}
ci|v_sla_overdue_requests|domain|text_ {
   
}
compliance|audit_action|due_date|date_ {
   
}
compliance|audit_action|created_at|timestamp with time zone_ {
   
}
compliance|audit_action|audit_action_id|bigint_ {
   
}
compliance|audit_action|owner_id|uuid_ {
   
}
compliance|audit_action|status_code|text_ {
   
}
compliance|audit_action|audit_issue_id|bigint_ {
   
}
compliance|audit_action|action_plan|text_ {
   
}
compliance|audit_event|audit_type|text_ {
   
}
compliance|audit_event|audit_event_id|bigint_ {
   
}
compliance|audit_event|audit_date|date_ {
   
}
compliance|audit_event|company_id|uuid_ {
   
}
compliance|audit_event|iso_standard_id|bigint_ {
   
}
compliance|audit_event|created_at|timestamp with time zone_ {
   
}
compliance|audit_issue|severity|text_ {
   
}
compliance|audit_issue|audit_event_id|bigint_ {
   
}
compliance|audit_issue|created_at|timestamp with time zone_ {
   
}
compliance|audit_issue|description|text_ {
   
}
compliance|audit_issue|audit_issue_id|bigint_ {
   
}
compliance|audit_issue|iso_clause_id|bigint_ {
   
}
compliance|iso_clause|clause_name|text_ {
   
}
compliance|iso_clause|clause_code|text_ {
   
}
compliance|iso_clause|iso_clause_id|bigint_ {
   
}
compliance|iso_clause|iso_standard_id|bigint_ {
   
}
compliance|iso_standard|iso_code|text_ {
   
}
compliance|iso_standard|iso_standard_id|bigint_ {
   
}
compliance|iso_standard|iso_name|text_ {
   
}
core|accounting_period|company_id|uuid_ {
   
}
core|accounting_period|is_closed|boolean_ {
   
}
core|accounting_period|period_year|integer_ {
   
}
core|accounting_period|period_month|integer_ {
   
}
core|accounting_period|period_id|bigint_ {
   
}
core|accounting_period|closed_at|timestamp with time zone_ {
   
}
core|accounts|account_code|text_ {
   
}
core|accounts|account_type|text_ {
   
}
core|accounts|account_id|bigint_ {
   
}
core|accounts|created_at|timestamp with time zone_ {
   
}
core|accounts|account_name|text_ {
   
}
core|accounts|is_active|boolean_ {
   
}
core|accounts|company_id|uuid_ {
   
}
core|admin_user|email|text_ {
   
}
core|admin_user|admin_user_id|bigint_ {
   
}
core|admin_user|user_id|uuid_ {
   
}
core|admin_user|company_id|uuid_ {
   
}
core|admin_user|created_at|timestamp with time zone_ {
   
}
core|admin_user|is_active|boolean_ {
   
}
core|app_user|email|text_ {
   
}
core|app_user|user_id|uuid_ {
   
}
core|app_user|created_at|timestamp with time zone_ {
   
}
core|app_user|company_id|uuid_ {
   
}
core|app_user|display_name|text_ {
   
}
core|app_user|is_active|boolean_ {
   
}
core|audit_column_weight|entity_type_like|text_ {
   
}
core|audit_column_weight|weight|numeric_ {
   
}
core|audit_column_weight|company_id|uuid_ {
   
}
core|audit_column_weight|column_weight_id|bigint_ {
   
}
core|audit_column_weight|is_active|boolean_ {
   
}
core|audit_column_weight|column_name|text_ {
   
}
core|audit_entity_pk_map|table_name|text_ {
   
}
core|audit_entity_pk_map|schema_name|text_ {
   
}
core|audit_entity_pk_map|pk_column|text_ {
   
}
core|audit_impact_rule|rule_id|bigint_ {
   
}
core|audit_impact_rule|priority|integer_ {
   
}
core|audit_impact_rule|company_id|uuid_ {
   
}
core|audit_impact_rule|action|text_ {
   
}
core|audit_impact_rule|base_weight|numeric_ {
   
}
core|audit_impact_rule|created_at|timestamp with time zone_ {
   
}
core|audit_impact_rule|is_active|boolean_ {
   
}
core|audit_impact_rule|entity_type_like|text_ {
   
}
core|audit_trail|audit_trail_id|bigint_ {
   
}
core|audit_trail|action_category|text_ {
   
}
core|audit_trail|performed_by|uuid_ {
   
}
core|audit_trail|detail|jsonb_ {
   
}
core|audit_trail|company_id|uuid_ {
   
}
core|audit_trail|entity_type|text_ {
   
}
core|audit_trail|performed_at|timestamp with time zone_ {
   
}
core|audit_trail|entity_id|text_ {
   
}
core|audit_trail|action|text_ {
   
}
core|audit_trail_2025_12|company_id|uuid_ {
   
}
core|audit_trail_2025_12|action_category|text_ {
   
}
core|audit_trail_2025_12|audit_trail_id|bigint_ {
   
}
core|audit_trail_2025_12|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2025_12|action|text_ {
   
}
core|audit_trail_2025_12|entity_id|text_ {
   
}
core|audit_trail_2025_12|performed_by|uuid_ {
   
}
core|audit_trail_2025_12|detail|jsonb_ {
   
}
core|audit_trail_2025_12|entity_type|text_ {
   
}
core|audit_trail_2026_01|detail|jsonb_ {
   
}
core|audit_trail_2026_01|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_01|entity_type|text_ {
   
}
core|audit_trail_2026_01|company_id|uuid_ {
   
}
core|audit_trail_2026_01|performed_by|uuid_ {
   
}
core|audit_trail_2026_01|action|text_ {
   
}
core|audit_trail_2026_01|action_category|text_ {
   
}
core|audit_trail_2026_01|entity_id|text_ {
   
}
core|audit_trail_2026_01|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_02|action|text_ {
   
}
core|audit_trail_2026_02|company_id|uuid_ {
   
}
core|audit_trail_2026_02|detail|jsonb_ {
   
}
core|audit_trail_2026_02|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_02|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_02|performed_by|uuid_ {
   
}
core|audit_trail_2026_02|entity_id|text_ {
   
}
core|audit_trail_2026_02|entity_type|text_ {
   
}
core|audit_trail_2026_02|action_category|text_ {
   
}
core|audit_trail_2026_03|entity_id|text_ {
   
}
core|audit_trail_2026_03|performed_by|uuid_ {
   
}
core|audit_trail_2026_03|detail|jsonb_ {
   
}
core|audit_trail_2026_03|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_03|action|text_ {
   
}
core|audit_trail_2026_03|action_category|text_ {
   
}
core|audit_trail_2026_03|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_03|entity_type|text_ {
   
}
core|audit_trail_2026_03|company_id|uuid_ {
   
}
core|audit_trail_2026_04|company_id|uuid_ {
   
}
core|audit_trail_2026_04|action|text_ {
   
}
core|audit_trail_2026_04|performed_by|uuid_ {
   
}
core|audit_trail_2026_04|action_category|text_ {
   
}
core|audit_trail_2026_04|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_04|entity_type|text_ {
   
}
core|audit_trail_2026_04|entity_id|text_ {
   
}
core|audit_trail_2026_04|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_04|detail|jsonb_ {
   
}
core|audit_trail_2026_05|performed_by|uuid_ {
   
}
core|audit_trail_2026_05|action_category|text_ {
   
}
core|audit_trail_2026_05|entity_type|text_ {
   
}
core|audit_trail_2026_05|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_05|action|text_ {
   
}
core|audit_trail_2026_05|detail|jsonb_ {
   
}
core|audit_trail_2026_05|entity_id|text_ {
   
}
core|audit_trail_2026_05|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_05|company_id|uuid_ {
   
}
core|audit_trail_2026_06|entity_id|text_ {
   
}
core|audit_trail_2026_06|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_06|action|text_ {
   
}
core|audit_trail_2026_06|action_category|text_ {
   
}
core|audit_trail_2026_06|entity_type|text_ {
   
}
core|audit_trail_2026_06|performed_by|uuid_ {
   
}
core|audit_trail_2026_06|detail|jsonb_ {
   
}
core|audit_trail_2026_06|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_06|company_id|uuid_ {
   
}
core|audit_trail_2026_07|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_07|action|text_ {
   
}
core|audit_trail_2026_07|entity_type|text_ {
   
}
core|audit_trail_2026_07|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_07|action_category|text_ {
   
}
core|audit_trail_2026_07|entity_id|text_ {
   
}
core|audit_trail_2026_07|company_id|uuid_ {
   
}
core|audit_trail_2026_07|performed_by|uuid_ {
   
}
core|audit_trail_2026_07|detail|jsonb_ {
   
}
core|audit_trail_2026_08|entity_type|text_ {
   
}
core|audit_trail_2026_08|audit_trail_id|bigint_ {
   
}
core|audit_trail_2026_08|performed_at|timestamp with time zone_ {
   
}
core|audit_trail_2026_08|entity_id|text_ {
   
}
core|audit_trail_2026_08|action|text_ {
   
}
core|audit_trail_2026_08|detail|jsonb_ {
   
}
core|audit_trail_2026_08|performed_by|uuid_ {
   
}
core|audit_trail_2026_08|company_id|uuid_ {
   
}
core|audit_trail_2026_08|action_category|text_ {
   
}
core|company|updated_at|timestamp with time zone_ {
   
}
core|company|currency_code|text_ {
   
}
core|company|company_name|text_ {
   
}
core|company|timezone|text_ {
   
}
core|company|company_id|uuid_ {
   
}
core|company|created_at|timestamp with time zone_ {
   
}
core|company|is_active|boolean_ {
   
}
core|company|company_code|text_ {
   
}
core|company_license|company_id|uuid_ {
   
}
core|company_license|company_license_id|bigint_ {
   
}
core|company_license|expires_at|timestamp with time zone_ {
   
}
core|company_license|license_code|text_ {
   
}
core|company_license|is_active|boolean_ {
   
}
core|company_license|purchased_at|timestamp with time zone_ {
   
}
core|company_permission|permission_code|text_ {
   
}
core|company_permission|created_at|timestamp with time zone_ {
   
}
core|company_permission|company_permission_id|bigint_ {
   
}
core|company_permission|company_id|uuid_ {
   
}
core|company_permission|enabled|boolean_ {
   
}
core|company_users|company_user_id|bigint_ {
   
}
core|company_users|company_id|uuid_ {
   
}
core|company_users|created_at|timestamp with time zone_ {
   
}
core|company_users|role_code|text_ {
   
}
core|company_users|user_id|uuid_ {
   
}
core|document_sequence|doc_type|text_ {
   
}
core|document_sequence|sequence_id|bigint_ {
   
}
core|document_sequence|updated_at|timestamp with time zone_ {
   
}
core|document_sequence|current_no|bigint_ {
   
}
core|document_sequence|company_id|uuid_ {
   
}
core|document_sequence|prefix|text_ {
   
}
core|entity_attribute_def|attribute_code|text_ {
   
}
core|entity_attribute_def|data_type|text_ {
   
}
core|entity_attribute_def|is_active|boolean_ {
   
}
core|entity_attribute_def|entity_type|text_ {
   
}
core|entity_attribute_def|is_required|boolean_ {
   
}
core|entity_attribute_def|attribute_def_id|bigint_ {
   
}
core|entity_attribute_def|attribute_name|text_ {
   
}
core|entity_attribute_value|value_boolean|boolean_ {
   
}
core|entity_attribute_value|created_at|timestamp with time zone_ {
   
}
core|entity_attribute_value|attribute_def_id|bigint_ {
   
}
core|entity_attribute_value|value_number|numeric_ {
   
}
core|entity_attribute_value|entity_type|text_ {
   
}
core|entity_attribute_value|attribute_value_id|bigint_ {
   
}
core|entity_attribute_value|value_date|date_ {
   
}
core|entity_attribute_value|value_text|text_ {
   
}
core|entity_attribute_value|entity_id|text_ {
   
}
core|feature_toggle|company_id|uuid_ {
   
}
core|feature_toggle|updated_by|uuid_ {
   
}
core|feature_toggle|updated_at|timestamp with time zone_ {
   
}
core|feature_toggle|feature_key|text_ {
   
}
core|feature_toggle|is_enabled|boolean_ {
   
}
core|journal_entries|created_at|timestamp with time zone_ {
   
}
core|journal_entries|description|text_ {
   
}
core|journal_entries|period_id|bigint_ {
   
}
core|journal_entries|company_id|uuid_ {
   
}
core|journal_entries|journal_id|bigint_ {
   
}
core|journal_entries|source_id|text_ {
   
}
core|journal_entries|journal_date|date_ {
   
}
core|journal_entries|created_by|uuid_ {
   
}
core|journal_entries|source_type|text_ {
   
}
core|journal_lines|credit_amount|numeric_ {
   
}
core|journal_lines|memo|text_ {
   
}
core|journal_lines|line_no|integer_ {
   
}
core|journal_lines|debit_amount|numeric_ {
   
}
core|journal_lines|journal_line_id|bigint_ {
   
}
core|journal_lines|journal_id|bigint_ {
   
}
core|journal_lines|account_id|bigint_ {
   
}
core|journal_source_link|journal_id|bigint_ {
   
}
core|journal_source_link|created_at|timestamp with time zone_ {
   
}
core|journal_source_link|journal_source_link_id|bigint_ {
   
}
core|journal_source_link|source_type|text_ {
   
}
core|journal_source_link|source_id|text_ {
   
}
core|license_master|code|text_ {
   
}
core|license_master|description|text_ {
   
}
core|license_master|is_active|boolean_ {
   
}
core|license_master|name|text_ {
   
}
core|login_history|user_id|uuid_ {
   
}
core|login_history|login_id|bigint_ {
   
}
core|login_history|user_agent|text_ {
   
}
core|login_history|ip_addr|inet_ {
   
}
core|login_history|logged_in_at|timestamp with time zone_ {
   
}
core|payment_method|is_active|boolean_ {
   
}
core|payment_method|payment_method_code|text_ {
   
}
core|payment_method|payment_method_name|text_ {
   
}
core|payment_term|term_code|text_ {
   
}
core|payment_term|payment_term_id|bigint_ {
   
}
core|payment_term|payment_offset_month|integer_ {
   
}
core|payment_term|description|text_ {
   
}
core|payment_term|closing_day|integer_ {
   
}
core|payment_term|is_active|boolean_ {
   
}
core|payment_term|payment_day|integer_ {
   
}
core|payment_term|term_name|text_ {
   
}
core|permission_group_permissions|permission_id|bigint_ {
   
}
core|permission_group_permissions|group_id|bigint_ {
   
}
core|permission_groups|group_code|text_ {
   
}
core|permission_groups|group_id|bigint_ {
   
}
core|permission_groups|company_id|uuid_ {
   
}
core|permission_groups|group_name|text_ {
   
}
core|permission_groups|created_at|timestamp with time zone_ {
   
}
core|permissions|code|text_ {
   
}
core|permissions|permission_id|bigint_ {
   
}
core|permissions|description|text_ {
   
}
core|permissions|company_id|uuid_ {
   
}
core|permissions|created_at|timestamp with time zone_ {
   
}
core|permissions|name|text_ {
   
}
core|permissions|is_active|boolean_ {
   
}
core|posting_profile|is_active|boolean_ {
   
}
core|posting_profile|description|text_ {
   
}
core|posting_profile|debit_account_id|bigint_ {
   
}
core|posting_profile|source_type|text_ {
   
}
core|posting_profile|profile_code|text_ {
   
}
core|posting_profile|credit_account_id|bigint_ {
   
}
core|posting_profile|posting_profile_id|bigint_ {
   
}
core|posting_profile|company_id|uuid_ {
   
}
core|reason_code_master|reason_name|text_ {
   
}
core|reason_code_master|is_active|boolean_ {
   
}
core|reason_code_master|valid_from|date_ {
   
}
core|reason_code_master|valid_to|date_ {
   
}
core|reason_code_master|created_at|timestamp with time zone_ {
   
}
core|reason_code_master|target_ops|ARRAY_ {
   
}
core|reason_code_master|reason_code|text_ {
   
}
core|status_history|from_status_code|text_ {
   
}
core|status_history|reason|text_ {
   
}
core|status_history|to_status_code|text_ {
   
}
core|status_history|company_id|uuid_ {
   
}
core|status_history|status_history_id|bigint_ {
   
}
core|status_history|entity_type|text_ {
   
}
core|status_history|changed_by|uuid_ {
   
}
core|status_history|entity_id|text_ {
   
}
core|status_history|changed_at|timestamp with time zone_ {
   
}
core|status_master|status_name|text_ {
   
}
core|status_master|sort_order|integer_ {
   
}
core|status_master|entity_type|text_ {
   
}
core|status_master|status_id|bigint_ {
   
}
core|status_master|status_code|text_ {
   
}
core|status_master|is_terminal|boolean_ {
   
}
core|sync_queue|action|text_ {
   
}
core|sync_queue|payload|jsonb_ {
   
}
core|sync_queue|updated_at|timestamp with time zone_ {
   
}
core|sync_queue|entity_type|text_ {
   
}
core|sync_queue|status|text_ {
   
}
core|sync_queue|entity_id|text_ {
   
}
core|sync_queue|company_id|uuid_ {
   
}
core|sync_queue|retry_count|integer_ {
   
}
core|sync_queue|sync_id|bigint_ {
   
}
core|sync_queue|last_error|text_ {
   
}
core|sync_queue|created_at|timestamp with time zone_ {
   
}
core|system_setting|setting_value|jsonb_ {
   
}
core|system_setting|updated_by|uuid_ {
   
}
core|system_setting|setting_key|text_ {
   
}
core|system_setting|company_id|uuid_ {
   
}
core|system_setting|updated_at|timestamp with time zone_ {
   
}
core|uom|is_active|boolean_ {
   
}
core|uom|uom_code|text_ {
   
}
core|uom|uom_type|text_ {
   
}
core|uom|uom_name|text_ {
   
}
core|uom_conversion|to_uom_code|text_ {
   
}
core|uom_conversion|conversion_rate|numeric_ {
   
}
core|uom_conversion|from_uom_code|text_ {
   
}
core|user_permissions|permission_id|bigint_ {
   
}
core|user_permissions|user_id|uuid_ {
   
}
core|user_permissions|granted_at|timestamp with time zone_ {
   
}
core|v_audit_diff_only|action|text_ {
   
}
core|v_audit_diff_only|performed_by|uuid_ {
   
}
core|v_audit_diff_only|diff|jsonb_ {
   
}
core|v_audit_diff_only|entity_id|text_ {
   
}
core|v_audit_diff_only|company_id|uuid_ {
   
}
core|v_audit_diff_only|performed_at|timestamp with time zone_ {
   
}
core|v_audit_diff_only|entity_type|text_ {
   
}
core|v_audit_diff_only|audit_trail_id|bigint_ {
   
}
core|v_change_history_all|action|text_ {
   
}
core|v_change_history_all|performed_at|timestamp with time zone_ {
   
}
core|v_change_history_all|entity_type|text_ {
   
}
core|v_change_history_all|performed_by|uuid_ {
   
}
core|v_change_history_all|action_category|text_ {
   
}
core|v_change_history_all|audit_trail_id|bigint_ {
   
}
core|v_change_history_all|entity_id|text_ {
   
}
core|v_change_history_all|company_id|uuid_ {
   
}
core|v_change_history_all|detail|jsonb_ {
   
}
cron|job|jobname|text_ {
   
}
cron|job|active|boolean_ {
   
}
cron|job|database|text_ {
   
}
cron|job|schedule|text_ {
   
}
cron|job|command|text_ {
   
}
cron|job|username|text_ {
   
}
cron|job|nodename|text_ {
   
}
cron|job|jobid|bigint_ {
   
}
cron|job|nodeport|integer_ {
   
}
cron|job_run_details|return_message|text_ {
   
}
cron|job_run_details|runid|bigint_ {
   
}
cron|job_run_details|status|text_ {
   
}
cron|job_run_details|username|text_ {
   
}
cron|job_run_details|start_time|timestamp with time zone_ {
   
}
cron|job_run_details|end_time|timestamp with time zone_ {
   
}
cron|job_run_details|job_pid|integer_ {
   
}
cron|job_run_details|database|text_ {
   
}
cron|job_run_details|jobid|bigint_ {
   
}
cron|job_run_details|command|text_ {
   
}
devops|codegen_artifact|path|text_ {
   
}
devops|codegen_artifact|kind|text_ {
   
}
devops|codegen_artifact|run_id|uuid_ {
   
}
devops|codegen_artifact|created_at|timestamp with time zone_ {
   
}
devops|codegen_artifact|artifact_id|uuid_ {
   
}
devops|codegen_run|run_id|uuid_ {
   
}
devops|codegen_run|note|text_ {
   
}
devops|codegen_run|input_hash|text_ {
   
}
devops|codegen_run|status|text_ {
   
}
devops|codegen_run|generated_at|timestamp with time zone_ {
   
}
devops|codegen_run|phase|text_ {
   
}
extensions|pg_stat_statements|max_exec_time|double precision_ {
   
}
extensions|pg_stat_statements|wal_records|bigint_ {
   
}
extensions|pg_stat_statements|jit_generation_time|double precision_ {
   
}
extensions|pg_stat_statements|max_plan_time|double precision_ {
   
}
extensions|pg_stat_statements|temp_blks_read|bigint_ {
   
}
extensions|pg_stat_statements|shared_blks_written|bigint_ {
   
}
extensions|pg_stat_statements|toplevel|boolean_ {
   
}
extensions|pg_stat_statements|total_plan_time|double precision_ {
   
}
extensions|pg_stat_statements|min_exec_time|double precision_ {
   
}
extensions|pg_stat_statements|temp_blks_written|bigint_ {
   
}
extensions|pg_stat_statements|jit_deform_count|bigint_ {
   
}
extensions|pg_stat_statements|shared_blks_read|bigint_ {
   
}
extensions|pg_stat_statements|query|text_ {
   
}
extensions|pg_stat_statements|local_blks_hit|bigint_ {
   
}
extensions|pg_stat_statements|plans|bigint_ {
   
}
extensions|pg_stat_statements|wal_fpi|bigint_ {
   
}
extensions|pg_stat_statements|shared_blk_read_time|double precision_ {
   
}
extensions|pg_stat_statements|dbid|oid_ {
   
}
extensions|pg_stat_statements|local_blk_read_time|double precision_ {
   
}
extensions|pg_stat_statements|temp_blk_read_time|double precision_ {
   
}
extensions|pg_stat_statements|minmax_stats_since|timestamp with time zone_ {
   
}
extensions|pg_stat_statements|stddev_exec_time|double precision_ {
   
}
extensions|pg_stat_statements|mean_plan_time|double precision_ {
   
}
extensions|pg_stat_statements|userid|oid_ {
   
}
extensions|pg_stat_statements|local_blk_write_time|double precision_ {
   
}
extensions|pg_stat_statements|local_blks_written|bigint_ {
   
}
extensions|pg_stat_statements|jit_optimization_count|bigint_ {
   
}
extensions|pg_stat_statements|jit_inlining_time|double precision_ {
   
}
extensions|pg_stat_statements|temp_blk_write_time|double precision_ {
   
}
extensions|pg_stat_statements|shared_blks_dirtied|bigint_ {
   
}
extensions|pg_stat_statements|jit_inlining_count|bigint_ {
   
}
extensions|pg_stat_statements|mean_exec_time|double precision_ {
   
}
extensions|pg_stat_statements|calls|bigint_ {
   
}
extensions|pg_stat_statements|stddev_plan_time|double precision_ {
   
}
extensions|pg_stat_statements|local_blks_dirtied|bigint_ {
   
}
extensions|pg_stat_statements|jit_optimization_time|double precision_ {
   
}
extensions|pg_stat_statements|stats_since|timestamp with time zone_ {
   
}
extensions|pg_stat_statements|queryid|bigint_ {
   
}
extensions|pg_stat_statements|shared_blk_write_time|double precision_ {
   
}
extensions|pg_stat_statements|shared_blks_hit|bigint_ {
   
}
extensions|pg_stat_statements|rows|bigint_ {
   
}
extensions|pg_stat_statements|local_blks_read|bigint_ {
   
}
extensions|pg_stat_statements|jit_functions|bigint_ {
   
}
extensions|pg_stat_statements|jit_emission_count|bigint_ {
   
}
extensions|pg_stat_statements|jit_deform_time|double precision_ {
   
}
extensions|pg_stat_statements|min_plan_time|double precision_ {
   
}
extensions|pg_stat_statements|wal_bytes|numeric_ {
   
}
extensions|pg_stat_statements|jit_emission_time|double precision_ {
   
}
extensions|pg_stat_statements|total_exec_time|double precision_ {
   
}
extensions|pg_stat_statements_info|stats_reset|timestamp with time zone_ {
   
}
extensions|pg_stat_statements_info|dealloc|bigint_ {
   
}
finance|bank_account|account_name|text_ {
   
}
finance|bank_account|account_type|text_ {
   
}
finance|bank_account|branch_name|text_ {
   
}
finance|bank_account|company_id|uuid_ {
   
}
finance|bank_account|bank_name|text_ {
   
}
finance|bank_account|account_number|text_ {
   
}
finance|bank_account|bank_account_id|bigint_ {
   
}
finance|bank_account|currency_code|text_ {
   
}
finance|bank_account|is_active|boolean_ {
   
}
finance|bank_statement_header|statement_date|date_ {
   
}
finance|bank_statement_header|bank_statement_id|bigint_ {
   
}
finance|bank_statement_header|imported_at|timestamp with time zone_ {
   
}
finance|bank_statement_header|bank_account_id|bigint_ {
   
}
finance|bank_statement_line|transaction_date|date_ {
   
}
finance|bank_statement_line|balance_amount|numeric_ {
   
}
finance|bank_statement_line|debit_amount|numeric_ {
   
}
finance|bank_statement_line|credit_amount|numeric_ {
   
}
finance|bank_statement_line|line_no|integer_ {
   
}
finance|bank_statement_line|description|text_ {
   
}
finance|bank_statement_line|bank_statement_line_id|bigint_ {
   
}
finance|bank_statement_line|bank_statement_id|bigint_ {
   
}
finance|payment|payment_date|date_ {
   
}
finance|payment|created_at|timestamp with time zone_ {
   
}
finance|payment|amount|numeric_ {
   
}
finance|payment|company_id|uuid_ {
   
}
finance|payment|bank_account_id|bigint_ {
   
}
finance|payment|partner_id|bigint_ {
   
}
finance|payment|status_code|text_ {
   
}
finance|payment|partner_type|text_ {
   
}
finance|payment|payment_id|bigint_ {
   
}
finance|payment|payment_type|text_ {
   
}
finance|payment_allocation|source_id|bigint_ {
   
}
finance|payment_allocation|allocated_amount|numeric_ {
   
}
finance|payment_allocation|source_type|text_ {
   
}
finance|payment_allocation|payment_allocation_id|bigint_ {
   
}
finance|payment_allocation|payment_id|bigint_ {
   
}
finance|payment_allocation|allocated_at|timestamp with time zone_ {
   
}
finance|system_control|updated_at|timestamp with time zone_ {
   
}
finance|system_control|control_value|text_ {
   
}
finance|system_control|control_key|text_ {
   
}
govern|approval_action_log|approval_action_log_id|uuid_ {
   
}
govern|approval_action_log|detail|jsonb_ {
   
}
govern|approval_action_log|note|text_ {
   
}
govern|approval_action_log|actor_id|uuid_ {
   
}
govern|approval_action_log|company_id|uuid_ {
   
}
govern|approval_action_log|action|text_ {
   
}
govern|approval_action_log|acted_at|timestamp with time zone_ {
   
}
govern|approval_action_log|approval_request_id|uuid_ {
   
}
govern|approval_request|payload|jsonb_ {
   
}
govern|approval_request|entity_table|text_ {
   
}
govern|approval_request|status|text_ {
   
}
govern|approval_request|requested_by|uuid_ {
   
}
govern|approval_request|decided_by|uuid_ {
   
}
govern|approval_request|approval_request_id|uuid_ {
   
}
govern|approval_request|entity_id|text_ {
   
}
govern|approval_request|decided_at|timestamp with time zone_ {
   
}
govern|approval_request|decision_reason|text_ {
   
}
govern|approval_request|requested_at|timestamp with time zone_ {
   
}
govern|approval_request|company_id|uuid_ {
   
}
govern|approval_request|request_type|text_ {
   
}
govern|decision_policy|policy_key|text_ {
   
}
govern|decision_policy|version|integer_ {
   
}
govern|decision_policy|updated_at|timestamp with time zone_ {
   
}
govern|decision_policy|policy_body|text_ {
   
}
govern|decision_policy|is_active|boolean_ {
   
}
govern|decision_policy|company_id|uuid_ {
   
}
govern|decision_policy|updated_by|uuid_ {
   
}
governance|ai_actor_registry|actor_name|text_ {
   
}
governance|ai_actor_registry|created_at|timestamp with time zone_ {
   
}
governance|ai_actor_registry|last_seen_at|timestamp with time zone_ {
   
}
governance|ai_actor_registry|actor_type|text_ {
   
}
governance|ai_actor_registry|actor_id|uuid_ {
   
}
governance|ai_actor_registry|is_active|boolean_ {
   
}
governance|anomaly_rule|rule_id|uuid_ {
   
}
governance|anomaly_rule|created_at|timestamp with time zone_ {
   
}
governance|anomaly_rule|severity|text_ {
   
}
governance|anomaly_rule|window_sec|integer_ {
   
}
governance|anomaly_rule|is_active|boolean_ {
   
}
governance|anomaly_rule|threshold|numeric_ {
   
}
governance|anomaly_rule|rule_key|text_ {
   
}
governance|approval_request|requested_by|text_ {
   
}
governance|approval_request|decided_at|timestamp with time zone_ {
   
}
governance|approval_request|decided_by|text_ {
   
}
governance|approval_request|approval_id|bigint_ {
   
}
governance|approval_request|status|text_ {
   
}
governance|approval_request|notification_id|bigint_ {
   
}
governance|approval_request|reason|text_ {
   
}
governance|approval_request|requested_at|timestamp with time zone_ {
   
}
governance|approval_request|company_id|uuid_ {
   
}
governance|autonomy_config|config_id|bigint_ {
   
}
governance|autonomy_config|min_confidence|numeric_ {
   
}
governance|autonomy_config|auto_enqueue_apply|boolean_ {
   
}
governance|autonomy_config|max_risk_score|numeric_ {
   
}
governance|autonomy_config|autonomy_mode|text_ {
   
}
governance|autonomy_config|updated_by|text_ {
   
}
governance|autonomy_config|require_dryrun_ok|boolean_ {
   
}
governance|autonomy_config|updated_at|timestamp with time zone_ {
   
}
governance|autonomy_tuning_log|after_min_conf|numeric_ {
   
}
governance|autonomy_tuning_log|window_applied|integer_ {
   
}
governance|autonomy_tuning_log|window_failed|integer_ {
   
}
governance|autonomy_tuning_log|after_max_risk|numeric_ {
   
}
governance|autonomy_tuning_log|note|text_ {
   
}
governance|autonomy_tuning_log|tuning_id|uuid_ {
   
}
governance|autonomy_tuning_log|tuned_at|timestamp with time zone_ {
   
}
governance|autonomy_tuning_log|before_min_conf|numeric_ {
   
}
governance|autonomy_tuning_log|before_max_risk|numeric_ {
   
}
governance|business_rule|created_at|timestamp with time zone_ {
   
}
governance|business_rule|company_id|uuid_ {
   
}
governance|business_rule|target_entity|text_ {
   
}
governance|business_rule|business_rule_id|bigint_ {
   
}
governance|business_rule|is_active|boolean_ {
   
}
governance|business_rule|rule_code|text_ {
   
}
governance|business_rule|rule_type|text_ {
   
}
governance|business_rule_action|action_value|text_ {
   
}
governance|business_rule_action|action_type|text_ {
   
}
governance|business_rule_action|business_rule_id|bigint_ {
   
}
governance|business_rule_action|rule_action_id|bigint_ {
   
}
governance|business_rule_condition|rule_condition_id|bigint_ {
   
}
governance|business_rule_condition|priority|integer_ {
   
}
governance|business_rule_condition|business_rule_id|bigint_ {
   
}
governance|business_rule_condition|condition_expr|text_ {
   
}
governance|contract_header|created_at|timestamp with time zone_ {
   
}
governance|contract_header|contract_id|bigint_ {
   
}
governance|contract_header|company_id|uuid_ {
   
}
governance|contract_header|contract_type|text_ {
   
}
governance|contract_header|partner_id|bigint_ {
   
}
governance|contract_header|partner_type|text_ {
   
}
governance|contract_header|start_date|date_ {
   
}
governance|contract_header|status_code|text_ {
   
}
governance|contract_header|end_date|date_ {
   
}
governance|contract_item_price|contract_item_price_id|bigint_ {
   
}
governance|contract_item_price|item_id|uuid_ {
   
}
governance|contract_item_price|price|numeric_ {
   
}
governance|contract_item_price|created_at|timestamp with time zone_ {
   
}
governance|decision_log|decided_by|text_ {
   
}
governance|decision_log|reason|text_ {
   
}
governance|decision_log|decision_log_id|uuid_ {
   
}
governance|decision_log|decided_at|timestamp with time zone_ {
   
}
governance|decision_log|decision|text_ {
   
}
governance|decision_log|subject|text_ {
   
}
governance|document_archive|created_at|timestamp with time zone_ {
   
}
governance|document_archive|document_archive_id|bigint_ {
   
}
governance|document_archive|document_category_id|bigint_ {
   
}
governance|document_archive|related_entity_id|text_ {
   
}
governance|document_archive|related_entity_type|text_ {
   
}
governance|document_archive|file_path|text_ {
   
}
governance|document_archive|company_id|uuid_ {
   
}
governance|document_category|retention_years|integer_ {
   
}
governance|document_category|category_name|text_ {
   
}
governance|document_category|document_category_id|bigint_ {
   
}
governance|document_category|category_code|text_ {
   
}
governance|execution_lock|ttl_sec|integer_ {
   
}
governance|execution_lock|holder|text_ {
   
}
governance|execution_lock|acquired_at|timestamp with time zone_ {
   
}
governance|execution_lock|lock_key|text_ {
   
}
governance|freeze_state|freeze_id|bigint_ {
   
}
governance|freeze_state|updated_at|timestamp with time zone_ {
   
}
governance|freeze_state|updated_by|text_ {
   
}
governance|freeze_state|enabled|boolean_ {
   
}
governance|freeze_state|reason|text_ {
   
}
governance|governance_action_log|ref_type|text_ {
   
}
governance|governance_action_log|ref_id|bigint_ {
   
}
governance|governance_action_log|at|timestamp with time zone_ {
   
}
governance|governance_action_log|action_id|bigint_ {
   
}
governance|governance_action_log|action_type|text_ {
   
}
governance|governance_action_log|actor|text_ {
   
}
governance|governance_action_log|payload|jsonb_ {
   
}
governance|ops_event|message|text_ {
   
}
governance|ops_event|created_at|timestamp with time zone_ {
   
}
governance|ops_event|severity|text_ {
   
}
governance|ops_event|event_id|uuid_ {
   
}
governance|ops_event|event_type|text_ {
   
}
governance|ops_event|detail|jsonb_ {
   
}
governance|policy_apply_queue|requested_at|timestamp with time zone_ {
   
}
governance|policy_apply_queue|confidence|numeric_ {
   
}
governance|policy_apply_queue|source_policy_change_id|bigint_ {
   
}
governance|policy_apply_queue|executor_hint|text_ {
   
}
governance|policy_apply_queue|sql_text|text_ {
   
}
governance|policy_apply_queue|requested_by|text_ {
   
}
governance|policy_apply_queue|applied_at|timestamp with time zone_ {
   
}
governance|policy_apply_queue|title|text_ {
   
}
governance|policy_apply_queue|status|text_ {
   
}
governance|policy_apply_queue|last_error|text_ {
   
}
governance|policy_apply_queue|dryrun_status|text_ {
   
}
governance|policy_apply_queue|apply_id|bigint_ {
   
}
governance|policy_apply_queue|risk_score|numeric_ {
   
}
governance|policy_approval_queue|notified_at|timestamp with time zone_ {
   
}
governance|policy_approval_queue|created_at|timestamp with time zone_ {
   
}
governance|policy_approval_queue|dryrun_plan_json|jsonb_ {
   
}
governance|policy_approval_queue|dryrun_error|text_ {
   
}
governance|policy_approval_queue|title|text_ {
   
}
governance|policy_approval_queue|decided_by|text_ {
   
}
governance|policy_approval_queue|sql_text|text_ {
   
}
governance|policy_approval_queue|created_by|text_ {
   
}
governance|policy_approval_queue|risk_score|numeric_ {
   
}
governance|policy_approval_queue|status|text_ {
   
}
governance|policy_approval_queue|decided_at|timestamp with time zone_ {
   
}
governance|policy_approval_queue|approval_id|bigint_ {
   
}
governance|policy_approval_queue|dryrun_status|text_ {
   
}
governance|policy_approval_queue|policy_change_id|bigint_ {
   
}
governance|policy_approval_queue|last_error|text_ {
   
}
governance|policy_approval_queue|decision_note|text_ {
   
}
governance|policy_approval_queue|confidence|numeric_ {
   
}
governance|policy_approval_queue|applied_apply_id|bigint_ {
   
}
governance|policy_change_queue|status|text_ {
   
}
governance|policy_change_queue|requested_by|text_ {
   
}
governance|policy_change_queue|last_error|text_ {
   
}
governance|policy_change_queue|requested_at|timestamp with time zone_ {
   
}
governance|policy_change_queue|applied_at|timestamp with time zone_ {
   
}
governance|policy_change_queue|confidence|numeric_ {
   
}
governance|policy_change_queue|source_alert_event_id|bigint_ {
   
}
governance|policy_change_queue|proposed_value|jsonb_ {
   
}
governance|policy_change_queue|sql_text|text_ {
   
}
governance|policy_change_queue|policy_change_id|bigint_ {
   
}
governance|policy_change_queue|title|text_ {
   
}
governance|policy_change_queue|approved_at|timestamp with time zone_ {
   
}
governance|policy_change_queue|created_at|timestamp with time zone_ {
   
}
governance|policy_change_queue|policy_key|text_ {
   
}
governance|policy_change_queue|proposed_action|text_ {
   
}
governance|policy_dryrun_result|created_at|timestamp with time zone_ {
   
}
governance|policy_dryrun_result|apply_id|bigint_ {
   
}
governance|policy_dryrun_result|dryrun_id|uuid_ {
   
}
governance|policy_dryrun_result|notes|text_ {
   
}
governance|policy_dryrun_result|last_error|text_ {
   
}
governance|policy_dryrun_result|status|text_ {
   
}
governance|policy_execution_log|status|text_ {
   
}
governance|policy_execution_log|started_at|timestamp with time zone_ {
   
}
governance|policy_execution_log|autonomy_mode|text_ {
   
}
governance|policy_execution_log|finished_at|timestamp with time zone_ {
   
}
governance|policy_execution_log|title|text_ {
   
}
governance|policy_execution_log|executor_type|text_ {
   
}
governance|policy_execution_log|apply_id|bigint_ {
   
}
governance|policy_execution_log|last_error|text_ {
   
}
governance|policy_execution_log|exec_id|uuid_ {
   
}
governance|policy_execution_log|sql_text|text_ {
   
}
governance|policy_execution_log|executor|text_ {
   
}
governance|policy_execution_log|dryrun_status|text_ {
   
}
governance|policy_execution_log|source_change_id|bigint_ {
   
}
governance|policy_feedback|created_at|timestamp with time zone_ {
   
}
governance|policy_feedback|actor|text_ {
   
}
governance|policy_feedback|confidence_delta|numeric_ {
   
}
governance|policy_feedback|source_change_id|bigint_ {
   
}
governance|policy_feedback|feedback_id|uuid_ {
   
}
governance|policy_feedback|note|text_ {
   
}
governance|policy_feedback|risk_delta|numeric_ {
   
}
governance|policy_feedback|outcome|text_ {
   
}
governance|policy_feedback|apply_id|bigint_ {
   
}
governance|policy_learning_event|approval_id|bigint_ {
   
}
governance|policy_learning_event|learn_id|bigint_ {
   
}
governance|policy_learning_event|policy_change_id|bigint_ {
   
}
governance|policy_learning_event|apply_id|bigint_ {
   
}
governance|policy_learning_event|risk_score|numeric_ {
   
}
governance|policy_learning_event|outcome|text_ {
   
}
governance|policy_learning_event|confidence|numeric_ {
   
}
governance|policy_learning_event|at|timestamp with time zone_ {
   
}
governance|policy_learning_event|note|text_ {
   
}
governance|policy_learning_event|payload|jsonb_ {
   
}
governance|policy_next|policy_key|text_ {
   
}
governance|policy_next|created_at|timestamp with time zone_ {
   
}
governance|policy_next|company_id|uuid_ {
   
}
governance|policy_next|policy_value|jsonb_ {
   
}
governance|role|role_code|text_ {
   
}
governance|role|created_at|timestamp with time zone_ {
   
}
governance|role|description|text_ {
   
}
governance|role|role_id|uuid_ {
   
}
governance|role_permission|permission|text_ {
   
}
governance|role_permission|role_code|text_ {
   
}
governance|rollback_execution_log|exec_id|uuid_ {
   
}
governance|rollback_execution_log|started_at|timestamp with time zone_ {
   
}
governance|rollback_execution_log|status|text_ {
   
}
governance|rollback_execution_log|last_error|text_ {
   
}
governance|rollback_execution_log|rollback_id|uuid_ {
   
}
governance|rollback_execution_log|finished_at|timestamp with time zone_ {
   
}
governance|rollback_plan|created_by|text_ {
   
}
governance|rollback_plan|status|text_ {
   
}
governance|rollback_plan|title|text_ {
   
}
governance|rollback_plan|rollback_sql|text_ {
   
}
governance|rollback_plan|rollback_id|uuid_ {
   
}
governance|rollback_plan|apply_id|bigint_ {
   
}
governance|rollback_plan|created_at|timestamp with time zone_ {
   
}
governance|sla_alert_event|message|text_ {
   
}
governance|sla_alert_event|alert_id|uuid_ {
   
}
governance|sla_alert_event|alert_type|text_ {
   
}
governance|sla_alert_event|severity|text_ {
   
}
governance|sla_alert_event|snapshot|jsonb_ {
   
}
governance|sla_alert_event|created_at|timestamp with time zone_ {
   
}
governance|v_foundation_status|is_frozen|boolean_ {
   
}
governance|v_foundation_status|apply_pending|bigint_ {
   
}
governance|v_foundation_status|ts|timestamp with time zone_ {
   
}
governance|v_foundation_status|proposal_pending|bigint_ {
   
}
governance|v_kpi_daily|total|numeric_ {
   
}
governance|v_kpi_daily|day|timestamp with time zone_ {
   
}
governance|v_kpi_daily|approved|numeric_ {
   
}
governance|v_kpi_daily|applied|numeric_ {
   
}
governance|v_kpi_daily|rejected|numeric_ {
   
}
governance|v_kpi_daily|failed|numeric_ {
   
}
governance|v_ops_dashboard|total_apply_applied|bigint_ {
   
}
governance|v_ops_dashboard|total_apply_rejected|bigint_ {
   
}
governance|v_ops_dashboard|pending_applies|bigint_ {
   
}
governance|v_ops_dashboard|applied_24h|bigint_ {
   
}
governance|v_ops_dashboard|rejected_24h|bigint_ {
   
}
governance|v_ops_dashboard|autonomy_mode|text_ {
   
}
governance|v_ops_dashboard|asof|timestamp with time zone_ {
   
}
governance|v_ops_dashboard|pending_approvals|bigint_ {
   
}
governance|v_ops_dashboard|max_risk_score|numeric_ {
   
}
governance|v_ops_dashboard|min_confidence|numeric_ {
   
}
governance|v_policy_yaml_source|policy_key|text_ {
   
}
governance|v_policy_yaml_source|proposed_value|jsonb_ {
   
}
hr|attendance_log|attendance_log_id|bigint_ {
   
}
hr|attendance_log|company_id|uuid_ {
   
}
hr|attendance_log|work_minutes|integer_ {
   
}
hr|attendance_log|work_date|date_ {
   
}
hr|attendance_log|clock_out|timestamp with time zone_ {
   
}
hr|attendance_log|clock_in|timestamp with time zone_ {
   
}
hr|attendance_log|employee_id|bigint_ {
   
}
hr|employee|employee_code|text_ {
   
}
hr|employee|is_active|boolean_ {
   
}
hr|employee|employee_id|bigint_ {
   
}
hr|employee|department_id|bigint_ {
   
}
hr|employee|employee_name|text_ {
   
}
hr|employee|hired_date|date_ {
   
}
hr|employee|company_id|uuid_ {
   
}
hr|employee|position_id|bigint_ {
   
}
hr|employment_contract|employment_contract_id|bigint_ {
   
}
hr|employment_contract|employee_id|bigint_ {
   
}
hr|employment_contract|base_salary|numeric_ {
   
}
hr|employment_contract|company_id|uuid_ {
   
}
hr|employment_contract|employment_type|text_ {
   
}
hr|employment_contract|start_date|date_ {
   
}
hr|employment_contract|end_date|date_ {
   
}
hr|employment_contract|created_at|timestamp with time zone_ {
   
}
hr|hr_department|company_id|uuid_ {
   
}
hr|hr_department|department_name|text_ {
   
}
hr|hr_department|department_code|text_ {
   
}
hr|hr_department|department_id|bigint_ {
   
}
hr|hr_position|company_id|uuid_ {
   
}
hr|hr_position|position_id|bigint_ {
   
}
hr|hr_position|position_name|text_ {
   
}
hr|hr_position|position_code|text_ {
   
}
hr|leave_request|created_at|timestamp with time zone_ {
   
}
hr|leave_request|leave_request_id|bigint_ {
   
}
hr|leave_request|start_date|date_ {
   
}
hr|leave_request|company_id|uuid_ {
   
}
hr|leave_request|end_date|date_ {
   
}
hr|leave_request|approved_by|uuid_ {
   
}
hr|leave_request|employee_id|bigint_ {
   
}
hr|leave_request|leave_type_code|text_ {
   
}
hr|leave_request|status_code|text_ {
   
}
hr|leave_type|leave_type_name|text_ {
   
}
hr|leave_type|leave_type_code|text_ {
   
}
hr|payroll_run|payroll_run_id|bigint_ {
   
}
hr|payroll_run|created_at|timestamp with time zone_ {
   
}
hr|payroll_run|company_id|uuid_ {
   
}
hr|payroll_run|status_code|text_ {
   
}
hr|payroll_run|pay_month|date_ {
   
}
hr|payroll_slip|payroll_slip_id|bigint_ {
   
}
hr|payroll_slip|employee_id|bigint_ {
   
}
hr|payroll_slip|net_pay|numeric_ {
   
}
hr|payroll_slip|created_at|timestamp with time zone_ {
   
}
hr|payroll_slip|gross_pay|numeric_ {
   
}
hr|payroll_slip|payroll_run_id|bigint_ {
   
}
hr|system_control|control_key|text_ {
   
}
hr|system_control|updated_at|timestamp with time zone_ {
   
}
hr|system_control|control_value|text_ {
   
}
hr|v_change_history|audit_trail_id|bigint_ {
   
}
hr|v_change_history|detail|jsonb_ {
   
}
hr|v_change_history|action_category|text_ {
   
}
hr|v_change_history|performed_by|uuid_ {
   
}
hr|v_change_history|entity_type|text_ {
   
}
hr|v_change_history|entity_id|text_ {
   
}
hr|v_change_history|performed_at|timestamp with time zone_ {
   
}
hr|v_change_history|action|text_ {
   
}
hr|v_change_history|company_id|uuid_ {
   
}
integration|api_credential|credential_ref|text_ {
   
}
integration|api_credential|expires_at|timestamp with time zone_ {
   
}
integration|api_credential|api_credential_id|bigint_ {
   
}
integration|api_credential|external_system_id|bigint_ {
   
}
integration|api_credential|auth_type|text_ {
   
}
integration|audit_export_queue|from_time|timestamp with time zone_ {
   
}
integration|audit_export_queue|created_at|timestamp with time zone_ {
   
}
integration|audit_export_queue|export_id|bigint_ {
   
}
integration|audit_export_queue|company_id|uuid_ {
   
}
integration|audit_export_queue|to_time|timestamp with time zone_ {
   
}
integration|audit_export_queue|updated_at|timestamp with time zone_ {
   
}
integration|audit_export_queue|last_error|text_ {
   
}
integration|audit_export_queue|status|text_ {
   
}
integration|external_event|signature_verified|boolean_ {
   
}
integration|external_event|created_at|timestamp with time zone_ {
   
}
integration|external_event|event_id|uuid_ {
   
}
integration|external_event|ingest_status|text_ {
   
}
integration|external_event|event_type|text_ {
   
}
integration|external_event|source|text_ {
   
}
integration|external_event|signature|text_ {
   
}
integration|external_event|payload|jsonb_ {
   
}
integration|external_system|system_type|text_ {
   
}
integration|external_system|company_id|uuid_ {
   
}
integration|external_system|system_name|text_ {
   
}
integration|external_system|is_active|boolean_ {
   
}
integration|external_system|external_system_id|bigint_ {
   
}
integration|external_system|system_code|text_ {
   
}
integration|integration_job|last_run_at|timestamp with time zone_ {
   
}
integration|integration_job|schedule_type|text_ {
   
}
integration|integration_job|last_status|text_ {
   
}
integration|integration_job|integration_job_id|bigint_ {
   
}
integration|integration_job|external_system_id|bigint_ {
   
}
integration|integration_job|job_type|text_ {
   
}
integration|integration_log|status|text_ {
   
}
integration|integration_log|executed_at|timestamp with time zone_ {
   
}
integration|integration_log|integration_job_id|bigint_ {
   
}
integration|integration_log|error_message|text_ {
   
}
integration|integration_log|integration_log_id|bigint_ {
   
}
integration|integration_outbox|payload|jsonb_ {
   
}
integration|integration_outbox|occurred_at|timestamp with time zone_ {
   
}
integration|integration_outbox|updated_at|timestamp with time zone_ {
   
}
integration|integration_outbox|last_dispatch_error|text_ {
   
}
integration|integration_outbox|dispatch_status|text_ {
   
}
integration|integration_outbox|company_id|uuid_ {
   
}
integration|integration_outbox|signature|text_ {
   
}
integration|integration_outbox|event_type|text_ {
   
}
integration|integration_outbox|next_retry_at|timestamp with time zone_ {
   
}
integration|integration_outbox|created_at|timestamp with time zone_ {
   
}
integration|integration_outbox|signature_version|integer_ {
   
}
integration|integration_outbox|dispatch_attempts|integer_ {
   
}
integration|integration_outbox|source|text_ {
   
}
integration|integration_outbox|event_id|uuid_ {
   
}
integration|siem_delivery_queue|endpoint_id|bigint_ {
   
}
integration|siem_delivery_queue|sent_at|timestamp with time zone_ {
   
}
integration|siem_delivery_queue|audit_trail_id|bigint_ {
   
}
integration|siem_delivery_queue|retry_count|integer_ {
   
}
integration|siem_delivery_queue|status|text_ {
   
}
integration|siem_delivery_queue|enqueued_at|timestamp with time zone_ {
   
}
integration|siem_delivery_queue|last_error|text_ {
   
}
integration|siem_delivery_queue|delivery_id|bigint_ {
   
}
integration|siem_delivery_queue|company_id|uuid_ {
   
}
integration|siem_endpoint|endpoint_type|text_ {
   
}
integration|siem_endpoint|created_at|timestamp with time zone_ {
   
}
integration|siem_endpoint|endpoint_id|bigint_ {
   
}
integration|siem_endpoint|is_active|boolean_ {
   
}
integration|siem_endpoint|endpoint_name|text_ {
   
}
integration|siem_endpoint|url|text_ {
   
}
integration|siem_endpoint|auth_ref|text_ {
   
}
integration|siem_endpoint|company_id|uuid_ {
   
}
integration|v_audit_export_payload|performed_by|uuid_ {
   
}
integration|v_audit_export_payload|company_id|uuid_ {
   
}
integration|v_audit_export_payload|action|text_ {
   
}
integration|v_audit_export_payload|action_category|text_ {
   
}
integration|v_audit_export_payload|audit_trail_id|bigint_ {
   
}
integration|v_audit_export_payload|detail|jsonb_ {
   
}
integration|v_audit_export_payload|entity_id|text_ {
   
}
integration|v_audit_export_payload|entity_type|text_ {
   
}
integration|v_audit_export_payload|performed_at|timestamp with time zone_ {
   
}
integration|v_siem_payload|performed_by|uuid_ {
   
}
integration|v_siem_payload|endpoint_type|text_ {
   
}
integration|v_siem_payload|audit_trail_id|bigint_ {
   
}
integration|v_siem_payload|entity_id|text_ {
   
}
integration|v_siem_payload|detail|jsonb_ {
   
}
integration|v_siem_payload|endpoint_id|bigint_ {
   
}
integration|v_siem_payload|delivery_id|bigint_ {
   
}
integration|v_siem_payload|company_id|uuid_ {
   
}
integration|v_siem_payload|impact_score|numeric_ {
   
}
integration|v_siem_payload|entity_type|text_ {
   
}
integration|v_siem_payload|auth_ref|text_ {
   
}
integration|v_siem_payload|action|text_ {
   
}
integration|v_siem_payload|performed_at|timestamp with time zone_ {
   
}
integration|v_siem_payload|url|text_ {
   
}
integration|webhook_endpoint|webhook_id|bigint_ {
   
}
integration|webhook_endpoint|created_at|timestamp with time zone_ {
   
}
integration|webhook_endpoint|channel_type|text_ {
   
}
integration|webhook_endpoint|is_active|boolean_ {
   
}
integration|webhook_endpoint|to_user_id|text_ {
   
}
integration|webhook_endpoint|company_id|uuid_ {
   
}
integration|webhook_endpoint|destination|text_ {
   
}
integration|webhook_endpoint|api_url|text_ {
   
}
inventory|event|event_id|uuid_ {
   
}
inventory|event|created_at|timestamp with time zone_ {
   
}
inventory|event|item_id|uuid_ {
   
}
inventory|event|source_ref|text_ {
   
}
inventory|event|event_type|text_ {
   
}
inventory|event|quantity|numeric_ {
   
}
inventory|event|company_id|uuid_ {
   
}
inventory|event|event_date|timestamp with time zone_ {
   
}
inventory|reflected_event|quantity|numeric_ {
   
}
inventory|reflected_event|reflected_event_id|uuid_ {
   
}
inventory|reflected_event|company_id|uuid_ {
   
}
inventory|reflected_event|reflected_at|timestamp with time zone_ {
   
}
inventory|reflected_event|created_at|timestamp with time zone_ {
   
}
inventory|reflected_event|item_id|uuid_ {
   
}
inventory|reflected_event|shipment_line_id|uuid_ {
   
}
inventory|system_control|control_key|text_ {
   
}
inventory|system_control|updated_at|timestamp with time zone_ {
   
}
inventory|system_control|control_value|text_ {
   
}
inventory|v_change_history|detail|jsonb_ {
   
}
inventory|v_change_history|entity_id|text_ {
   
}
inventory|v_change_history|performed_by|uuid_ {
   
}
inventory|v_change_history|action|text_ {
   
}
inventory|v_change_history|action_category|text_ {
   
}
inventory|v_change_history|company_id|uuid_ {
   
}
inventory|v_change_history|entity_type|text_ {
   
}
inventory|v_change_history|performed_at|timestamp with time zone_ {
   
}
inventory|v_change_history|audit_trail_id|bigint_ {
   
}
inventory|v_out_event|item_id|uuid_ {
   
}
inventory|v_out_event|company_id|uuid_ {
   
}
inventory|v_out_event|quantity|numeric_ {
   
}
inventory|v_out_event|created_at|timestamp with time zone_ {
   
}
inventory|v_out_event|event_id|uuid_ {
   
}
inventory|v_out_event|source_ref|text_ {
   
}
inventory|v_out_event|event_date|timestamp with time zone_ {
   
}
licensing|company_feature|ends_at|timestamp with time zone_ {
   
}
licensing|company_feature|enabled|boolean_ {
   
}
licensing|company_feature|feature_key|text_ {
   
}
licensing|company_feature|company_feature_id|bigint_ {
   
}
licensing|company_feature|created_at|timestamp with time zone_ {
   
}
licensing|company_feature|starts_at|timestamp with time zone_ {
   
}
licensing|company_feature|company_id|uuid_ {
   
}
licensing|feature_master|feature_key|text_ {
   
}
licensing|feature_master|is_active|boolean_ {
   
}
licensing|feature_master|created_at|timestamp with time zone_ {
   
}
licensing|feature_master|feature_name|text_ {
   
}
manufacturing|bom_detail|component_item_id|bigint_ {
   
}
manufacturing|bom_detail|qty_per|numeric_ {
   
}
manufacturing|bom_detail|bom_id|bigint_ {
   
}
manufacturing|bom_detail|bom_detail_id|bigint_ {
   
}
manufacturing|bom_detail|issue_method|text_ {
   
}
manufacturing|bom_detail|created_at|timestamp with time zone_ {
   
}
manufacturing|bom_header|is_active|boolean_ {
   
}
manufacturing|bom_header|version|integer_ {
   
}
manufacturing|bom_header|parent_item_id|bigint_ {
   
}
manufacturing|bom_header|created_at|timestamp with time zone_ {
   
}
manufacturing|bom_header|company_id|uuid_ {
   
}
manufacturing|bom_header|bom_id|bigint_ {
   
}
manufacturing|manufacturing_cost_snapshot|company_id|uuid_ {
   
}
manufacturing|manufacturing_cost_snapshot|total_cost|numeric_ {
   
}
manufacturing|manufacturing_cost_snapshot|snapshot_at|timestamp with time zone_ {
   
}
manufacturing|manufacturing_cost_snapshot|work_order_id|bigint_ {
   
}
manufacturing|manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint_ {
   
}
manufacturing|manufacturing_execution|warehouse_id|bigint_ {
   
}
manufacturing|manufacturing_execution|executed_at|timestamp with time zone_ {
   
}
manufacturing|manufacturing_execution|work_order_id|bigint_ {
   
}
manufacturing|manufacturing_execution|execution_id|bigint_ {
   
}
manufacturing|manufacturing_execution|company_id|uuid_ {
   
}
manufacturing|manufacturing_execution|status_code|text_ {
   
}
manufacturing|manufacturing_execution_detail|item_id|uuid_ {
   
}
manufacturing|manufacturing_execution_detail|execution_id|bigint_ {
   
}
manufacturing|manufacturing_execution_detail|manufacturing_execution_detail_id|bigint_ {
   
}
manufacturing|manufacturing_execution_detail|qty|numeric_ {
   
}
manufacturing|manufacturing_execution_detail|created_at|timestamp with time zone_ {
   
}
manufacturing|mps_plan|mps_plan_id|bigint_ {
   
}
manufacturing|mps_plan|qty|numeric_ {
   
}
manufacturing|mps_plan|item_id|uuid_ {
   
}
manufacturing|mps_plan|plan_date|date_ {
   
}
manufacturing|mps_run|run_at|timestamp with time zone_ {
   
}
manufacturing|mps_run|run_type|text_ {
   
}
manufacturing|mps_run|company_id|uuid_ {
   
}
manufacturing|mps_run|mps_run_id|bigint_ {
   
}
manufacturing|mrp_allocation|mrp_requirement_id|bigint_ {
   
}
manufacturing|mrp_allocation|qty_allocated|numeric_ {
   
}
manufacturing|mrp_allocation|mrp_allocation_id|bigint_ {
   
}
manufacturing|mrp_allocation|source_type|text_ {
   
}
manufacturing|mrp_allocation|source_id|text_ {
   
}
manufacturing|mrp_requirement|qty|numeric_ {
   
}
manufacturing|mrp_requirement|mrp_requirement_id|bigint_ {
   
}
manufacturing|mrp_requirement|required_date|date_ {
   
}
manufacturing|mrp_requirement|item_id|uuid_ {
   
}
manufacturing|mrp_run|company_id|uuid_ {
   
}
manufacturing|mrp_run|run_type|text_ {
   
}
manufacturing|mrp_run|run_at|timestamp with time zone_ {
   
}
manufacturing|mrp_run|mrp_run_id|bigint_ {
   
}
manufacturing|process_master|process_id|bigint_ {
   
}
manufacturing|process_master|process_name|text_ {
   
}
manufacturing|process_master|company_id|uuid_ {
   
}
manufacturing|process_master|process_code|text_ {
   
}
manufacturing|routing_header|item_id|uuid_ {
   
}
manufacturing|routing_header|created_at|timestamp with time zone_ {
   
}
manufacturing|routing_header|version|text_ {
   
}
manufacturing|routing_header|routing_header_id|bigint_ {
   
}
manufacturing|routing_operation|std_time_minutes|numeric_ {
   
}
manufacturing|routing_operation|operation_no|integer_ {
   
}
manufacturing|routing_operation|routing_operation_id|bigint_ {
   
}
manufacturing|routing_operation|process_id|bigint_ {
   
}
manufacturing|routing_operation|routing_id|bigint_ {
   
}
manufacturing|v_mps_plan|mps_plan_id|bigint_ {
   
}
manufacturing|v_mps_plan|item_id|uuid_ {
   
}
manufacturing|v_mps_plan|plan_date|date_ {
   
}
manufacturing|v_mps_plan|qty|numeric_ {
   
}
manufacturing|v_mrp_requirement|required_date|date_ {
   
}
manufacturing|v_mrp_requirement|mrp_requirement_id|bigint_ {
   
}
manufacturing|v_mrp_requirement|qty|numeric_ {
   
}
manufacturing|v_mrp_requirement|item_id|uuid_ {
   
}
manufacturing|v_work_order|work_order_id|bigint_ {
   
}
manufacturing|v_work_order|created_at|timestamp with time zone_ {
   
}
manufacturing|v_work_order|item_id|uuid_ {
   
}
manufacturing|v_work_order|status_code|text_ {
   
}
manufacturing|v_work_order|qty|numeric_ {
   
}
manufacturing|work_order|item_id|uuid_ {
   
}
manufacturing|work_order|created_at|timestamp with time zone_ {
   
}
manufacturing|work_order|status_code|text_ {
   
}
manufacturing|work_order|qty|numeric_ {
   
}
manufacturing|work_order|work_order_id|bigint_ {
   
}
manufacturing|yield_metric|yield_rate|numeric_ {
   
}
manufacturing|yield_metric|metric_date|date_ {
   
}
manufacturing|yield_metric|process_id|bigint_ {
   
}
manufacturing|yield_metric|yield_metric_id|bigint_ {
   
}
manufacturing|yield_metric|company_id|uuid_ {
   
}
master|item|company_id|uuid_ {
   
}
master|item|uom_id|text_ {
   
}
master|item|item_status|text_ {
   
}
master|item|item_type|text_ {
   
}
master|item|category_l|text_ {
   
}
master|item|content_name|text_ {
   
}
master|item|item_class|text_ {
   
}
master|item|updated_at|timestamp with time zone_ {
   
}
master|item|item_id|uuid_ {
   
}
master|item|category_m|text_ {
   
}
master|item|created_at|timestamp with time zone_ {
   
}
master|item|category_s|text_ {
   
}
master|item|item_name|text_ {
   
}
master|shelf|code|text_ {
   
}
master|shelf|is_active|boolean_ {
   
}
master|shelf|display_label|text_ {
   
}
master|shelf|shelf_id|uuid_ {
   
}
master|shelf|storage_location_id|uuid_ {
   
}
master|shelf|created_at|timestamp with time zone_ {
   
}
master|storage_location|name|text_ {
   
}
master|storage_location|is_active|boolean_ {
   
}
master|storage_location|warehouse_id|uuid_ {
   
}
master|storage_location|created_at|timestamp with time zone_ {
   
}
master|storage_location|code|text_ {
   
}
master|storage_location|storage_location_id|uuid_ {
   
}
master|warehouse|is_active|boolean_ {
   
}
master|warehouse|code|text_ {
   
}
master|warehouse|created_at|timestamp with time zone_ {
   
}
master|warehouse|warehouse_id|uuid_ {
   
}
master|warehouse|name|text_ {
   
}
media|asset|content_type|text_ {
   
}
media|asset|sha256|text_ {
   
}
media|asset|created_by|uuid_ {
   
}
media|asset|bucket|text_ {
   
}
media|asset|object_path|text_ {
   
}
media|asset|asset_type|text_ {
   
}
media|asset|width_px|integer_ {
   
}
media|asset|byte_size|bigint_ {
   
}
media|asset|public_url|text_ {
   
}
media|asset|storage_provider|text_ {
   
}
media|asset|created_at|timestamp with time zone_ {
   
}
media|asset|note|text_ {
   
}
media|asset|asset_id|bigint_ {
   
}
media|asset|height_px|integer_ {
   
}
media|asset_link|entity_table|text_ {
   
}
media|asset_link|role|text_ {
   
}
media|asset_link|created_at|timestamp with time zone_ {
   
}
media|asset_link|entity_id|bigint_ {
   
}
media|asset_link|is_primary|boolean_ {
   
}
media|asset_link|created_by|uuid_ {
   
}
media|asset_link|sort_order|integer_ {
   
}
media|asset_link|asset_id|bigint_ {
   
}
net|_http_response|timed_out|boolean_ {
   
}
net|_http_response|created|timestamp with time zone_ {
   
}
net|_http_response|id|bigint_ {
   
}
net|_http_response|status_code|integer_ {
   
}
net|_http_response|headers|jsonb_ {
   
}
net|_http_response|content_type|text_ {
   
}
net|_http_response|error_msg|text_ {
   
}
net|_http_response|content|text_ {
   
}
net|http_request_queue|id|bigint_ {
   
}
net|http_request_queue|url|text_ {
   
}
net|http_request_queue|body|bytea_ {
   
}
net|http_request_queue|headers|jsonb_ {
   
}
net|http_request_queue|method|text_ {
   
}
net|http_request_queue|timeout_milliseconds|integer_ {
   
}
notify|ai_event|company_id|uuid_ {
   
}
notify|ai_event|ai_rule_id|bigint_ {
   
}
notify|ai_event|status|text_ {
   
}
notify|ai_event|created_at|timestamp with time zone_ {
   
}
notify|ai_event|ai_event_id|bigint_ {
   
}
notify|ai_event|title|text_ {
   
}
notify|ai_event|detail|jsonb_ {
   
}
notify|ai_event|severity|text_ {
   
}
notify|ai_rule|created_at|timestamp with time zone_ {
   
}
notify|ai_rule|company_id|uuid_ {
   
}
notify|ai_rule|rule_key|text_ {
   
}
notify|ai_rule|is_active|boolean_ {
   
}
notify|ai_rule|severity|text_ {
   
}
notify|ai_rule|rule|jsonb_ {
   
}
notify|ai_rule|ai_rule_id|bigint_ {
   
}
notify|approval_action_log|action|text_ {
   
}
notify|approval_action_log|company_id|uuid_ {
   
}
notify|approval_action_log|line_user_id|text_ {
   
}
notify|approval_action_log|created_at|timestamp with time zone_ {
   
}
notify|approval_action_log|approval_request_id|bigint_ {
   
}
notify|approval_action_log|action_log_id|bigint_ {
   
}
notify|approval_request|status|text_ {
   
}
notify|approval_request|title|text_ {
   
}
notify|approval_request|company_id|uuid_ {
   
}
notify|approval_request|detail|jsonb_ {
   
}
notify|approval_request|requested_at|timestamp with time zone_ {
   
}
notify|approval_request|approval_request_id|bigint_ {
   
}
notify|approval_request|decided_by_line_user_id|text_ {
   
}
notify|approval_request|request_type|text_ {
   
}
notify|approval_request|decided_at|timestamp with time zone_ {
   
}
notify|approval_request|entity_id|text_ {
   
}
notify|audit_trail|company_id|uuid_ {
   
}
notify|audit_trail|created_at|timestamp with time zone_ {
   
}
notify|audit_trail|entity_id|text_ {
   
}
notify|audit_trail|audit_id|bigint_ {
   
}
notify|audit_trail|actor|text_ {
   
}
notify|audit_trail|actor_line_user_id|text_ {
   
}
notify|audit_trail|entity_type|text_ {
   
}
notify|audit_trail|detail|jsonb_ {
   
}
notify|audit_trail|action|text_ {
   
}
notify|notification_log|retry_count|integer_ {
   
}
notify|notification_log|payload|jsonb_ {
   
}
notify|notification_log|company_id|uuid_ {
   
}
notify|notification_log|template_key|text_ {
   
}
notify|notification_log|status|text_ {
   
}
notify|notification_log|route_key|text_ {
   
}
notify|notification_log|notification_id|bigint_ {
   
}
notify|notification_log|created_at|timestamp with time zone_ {
   
}
notify|notification_log|last_error|text_ {
   
}
notify|notification_log|sent_at|timestamp with time zone_ {
   
}
notify|notification_log|line_user_id|text_ {
   
}
notify|notification_log|sla_violation_id|uuid_ {
   
}
notify|notification_route|company_id|uuid_ {
   
}
notify|notification_route|line_user_id|text_ {
   
}
notify|notification_route|is_active|boolean_ {
   
}
notify|notification_route|route_id|bigint_ {
   
}
notify|notification_route|created_at|timestamp with time zone_ {
   
}
notify|notification_route|route_key|text_ {
   
}
notify|notification_rule|is_active|boolean_ {
   
}
notify|notification_rule|template_key|text_ {
   
}
notify|notification_rule|channel|text_ {
   
}
notify|notification_rule|created_at|timestamp with time zone_ {
   
}
notify|notification_rule|rule_key|text_ {
   
}
notify|notification_rule|company_id|uuid_ {
   
}
notify|notification_template|body|text_ {
   
}
notify|notification_template|template_id|bigint_ {
   
}
notify|notification_template|kind|text_ {
   
}
notify|notification_template|company_id|uuid_ {
   
}
notify|notification_template|is_active|boolean_ {
   
}
notify|notification_template|title|text_ {
   
}
notify|notification_template|template_key|text_ {
   
}
notify|notification_template|severity|text_ {
   
}
notify|notification_template|created_at|timestamp with time zone_ {
   
}
notify|v_audit_recent|created_at|timestamp with time zone_ {
   
}
notify|v_audit_recent|actor_line_user_id|text_ {
   
}
notify|v_audit_recent|company_id|uuid_ {
   
}
notify|v_audit_recent|entity_type|text_ {
   
}
notify|v_audit_recent|detail|jsonb_ {
   
}
notify|v_audit_recent|entity_id|text_ {
   
}
notify|v_audit_recent|actor|text_ {
   
}
notify|v_audit_recent|action|text_ {
   
}
notify|v_audit_recent|audit_id|bigint_ {
   
}
ops|alert|alert_id|bigint_ {
   
}
ops|alert|status|text_ {
   
}
ops|alert|closed_at|timestamp with time zone_ {
   
}
ops|alert|company_id|uuid_ {
   
}
ops|alert|alert_type|text_ {
   
}
ops|alert|severity|text_ {
   
}
ops|alert|detail|jsonb_ {
   
}
ops|alert|created_at|timestamp with time zone_ {
   
}
ops|alert_ack|ack_by|text_ {
   
}
ops|alert_ack|company_id|uuid_ {
   
}
ops|alert_ack|ack_at|timestamp with time zone_ {
   
}
ops|alert_ack|alert_id|bigint_ {
   
}
ops|approval_rule|domain|text_ {
   
}
ops|approval_rule|created_at|timestamp with time zone_ {
   
}
ops|approval_rule|event_type|text_ {
   
}
ops|approval_rule|rule_id|uuid_ {
   
}
ops|approval_rule|is_enabled|boolean_ {
   
}
ops|approval_rule|threshold_amount|numeric_ {
   
}
ops|backup_log|location|text_ {
   
}
ops|backup_log|executed_at|timestamp with time zone_ {
   
}
ops|backup_log|backup_type|text_ {
   
}
ops|backup_log|status|text_ {
   
}
ops|backup_log|backup_id|uuid_ {
   
}
ops|business_event|currency|text_ {
   
}
ops|business_event|event_type|text_ {
   
}
ops|business_event|event_id|uuid_ {
   
}
ops|business_event|amount|numeric_ {
   
}
ops|business_event|company_id|uuid_ {
   
}
ops|business_event|created_by|text_ {
   
}
ops|business_event|entity_id|uuid_ {
   
}
ops|business_event|entity_type|text_ {
   
}
ops|business_event|domain|text_ {
   
}
ops|business_event|created_at|timestamp with time zone_ {
   
}
ops|document_file|file_path|text_ {
   
}
ops|document_file|generated_by|uuid_ {
   
}
ops|document_file|generated_at|timestamp with time zone_ {
   
}
ops|document_file|document_id|bigint_ {
   
}
ops|document_file|document_type_code|text_ {
   
}
ops|document_file|file_hash|text_ {
   
}
ops|document_file|document_file_id|bigint_ {
   
}
ops|document_file|is_active|boolean_ {
   
}
ops|document_send_history|created_at|timestamp with time zone_ {
   
}
ops|document_send_history|notified_at|timestamp with time zone_ {
   
}
ops|document_send_history|channel_code|text_ {
   
}
ops|document_send_history|send_history_id|bigint_ {
   
}
ops|document_send_history|document_id|bigint_ {
   
}
ops|document_send_history|company_id|uuid_ {
   
}
ops|document_send_history|send_fee_amount|numeric_ {
   
}
ops|document_send_history|sent_at|timestamp with time zone_ {
   
}
ops|document_send_history|created_by|uuid_ {
   
}
ops|document_send_history|send_status|text_ {
   
}
ops|document_send_history|resend_type_code|text_ {
   
}
ops|document_send_history|document_type_code|text_ {
   
}
ops|document_send_history|currency_code|text_ {
   
}
ops|document_send_history|retry_count|integer_ {
   
}
ops|document_send_queue|send_queue_id|bigint_ {
   
}
ops|document_send_queue|sent_at|timestamp with time zone_ {
   
}
ops|document_send_queue|business_id|bigint_ {
   
}
ops|document_send_queue|queued_at|timestamp with time zone_ {
   
}
ops|document_send_queue|document_type_code|text_ {
   
}
ops|document_send_queue|channel_code|text_ {
   
}
ops|document_type_master|created_at|timestamp with time zone_ {
   
}
ops|document_type_master|document_type_code|text_ {
   
}
ops|document_type_master|is_active|boolean_ {
   
}
ops|document_type_master|is_external|boolean_ {
   
}
ops|document_type_master|is_chargeable_paper|boolean_ {
   
}
ops|document_type_master|document_type_name|text_ {
   
}
ops|healthcheck_log|created_at|timestamp with time zone_ {
   
}
ops|healthcheck_log|error_text|text_ {
   
}
ops|healthcheck_log|ssl_on|boolean_ {
   
}
ops|healthcheck_log|healthcheck_id|bigint_ {
   
}
ops|healthcheck_log|run_id|text_ {
   
}
ops|healthcheck_log|db_version|text_ {
   
}
ops|healthcheck_log|status|text_ {
   
}
ops|healthcheck_log|inet_server_port|integer_ {
   
}
ops|healthcheck_log|inet_server_addr|inet_ {
   
}
ops|job_execution_log|detail|jsonb_ {
   
}
ops|job_execution_log|company_id|uuid_ {
   
}
ops|job_execution_log|status|text_ {
   
}
ops|job_execution_log|can_retry|boolean_ {
   
}
ops|job_execution_log|job_name|text_ {
   
}
ops|job_execution_log|retry_count|integer_ {
   
}
ops|job_execution_log|created_at|timestamp with time zone_ {
   
}
ops|job_execution_log|job_execution_id|uuid_ {
   
}
ops|job_execution_log|last_error|text_ {
   
}
ops|job_execution_log|started_at|timestamp with time zone_ {
   
}
ops|job_execution_log|ended_at|timestamp with time zone_ {
   
}
ops|kill_switch|updated_at|timestamp with time zone_ {
   
}
ops|kill_switch|company_id|uuid_ {
   
}
ops|kill_switch|reason|text_ {
   
}
ops|kill_switch|is_on|boolean_ {
   
}
ops|notification_outbox|retry_count|integer_ {
   
}
ops|notification_outbox|notification_id|bigint_ {
   
}
ops|notification_outbox|sent_at|timestamp with time zone_ {
   
}
ops|notification_outbox|title|text_ {
   
}
ops|notification_outbox|channel_type|text_ {
   
}
ops|notification_outbox|payload|jsonb_ {
   
}
ops|notification_outbox|destination|text_ {
   
}
ops|notification_outbox|message|text_ {
   
}
ops|notification_outbox|created_by|uuid_ {
   
}
ops|notification_outbox|run_after|timestamp with time zone_ {
   
}
ops|notification_outbox|created_at|timestamp with time zone_ {
   
}
ops|notification_outbox|last_error|text_ {
   
}
ops|notification_outbox|max_retry|integer_ {
   
}
ops|notification_outbox|channel_code|text_ {
   
}
ops|notification_outbox|body|text_ {
   
}
ops|notification_outbox|status|text_ {
   
}
ops|notify_queue|retry_count|integer_ {
   
}
ops|notify_queue|last_error|text_ {
   
}
ops|notify_queue|sending_started_at|timestamp with time zone_ {
   
}
ops|notify_queue|status|text_ {
   
}
ops|notify_queue|channel|text_ {
   
}
ops|notify_queue|body|text_ {
   
}
ops|notify_queue|created_at|timestamp with time zone_ {
   
}
ops|notify_queue|sent_at|timestamp with time zone_ {
   
}
ops|notify_queue|title|text_ {
   
}
ops|notify_queue|severity|text_ {
   
}
ops|notify_queue|dedupe_hash|text_ {
   
}
ops|notify_queue|locked_by|text_ {
   
}
ops|notify_queue|next_retry_at|timestamp with time zone_ {
   
}
ops|notify_queue|notify_id|bigint_ {
   
}
ops|notify_queue|company_id|uuid_ {
   
}
ops|notify_queue|locked_at|timestamp with time zone_ {
   
}
ops|ops_idempotency|business_id|bigint_ {
   
}
ops|ops_idempotency|business_table|text_ {
   
}
ops|ops_idempotency|idempotency_key|text_ {
   
}
ops|ops_idempotency|job_type|text_ {
   
}
ops|ops_idempotency|created_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|max_attempts|integer_ {
   
}
ops|ops_job_queue|last_error|text_ {
   
}
ops|ops_job_queue|job_type|text_ {
   
}
ops|ops_job_queue|business_id|bigint_ {
   
}
ops|ops_job_queue|retry_count|integer_ {
   
}
ops|ops_job_queue|max_retry|integer_ {
   
}
ops|ops_job_queue|business_table|text_ {
   
}
ops|ops_job_queue|function_code|text_ {
   
}
ops|ops_job_queue|created_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|payload|jsonb_ {
   
}
ops|ops_job_queue|locked_by|text_ {
   
}
ops|ops_job_queue|finished_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|job_id|bigint_ {
   
}
ops|ops_job_queue|executed_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|priority|integer_ {
   
}
ops|ops_job_queue|attempts|integer_ {
   
}
ops|ops_job_queue|picked_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|document_type_code|text_ {
   
}
ops|ops_job_queue|locked_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|job_status|text_ {
   
}
ops|ops_job_queue|run_after|timestamp with time zone_ {
   
}
ops|ops_job_queue|status|text_ {
   
}
ops|ops_job_queue|updated_at|timestamp with time zone_ {
   
}
ops|ops_job_queue|created_by|uuid_ {
   
}
ops|ops_job_result|job_id|bigint_ {
   
}
ops|ops_job_result|status|text_ {
   
}
ops|ops_job_result|result_status|text_ {
   
}
ops|ops_job_result|completed_at|timestamp with time zone_ {
   
}
ops|ops_job_result|result_message|text_ {
   
}
ops|ops_job_result|result_payload|jsonb_ {
   
}
ops|ops_job_result|result_detail|jsonb_ {
   
}
ops|ops_job_result|created_at|timestamp with time zone_ {
   
}
ops|ops_job_result|finished_at|timestamp with time zone_ {
   
}
ops|pdf_generate_queue|queued_at|timestamp with time zone_ {
   
}
ops|pdf_generate_queue|processed_at|timestamp with time zone_ {
   
}
ops|pdf_generate_queue|document_type_code|text_ {
   
}
ops|pdf_generate_queue|business_id|bigint_ {
   
}
ops|pdf_generate_queue|queue_id|bigint_ {
   
}
ops|pdf_generate_queue|function_code|text_ {
   
}
ops|resend_type_master|is_active|boolean_ {
   
}
ops|resend_type_master|resend_type_name|text_ {
   
}
ops|resend_type_master|description|text_ {
   
}
ops|resend_type_master|resend_type_code|text_ {
   
}
ops|resend_type_master|created_at|timestamp with time zone_ {
   
}
ops|resend_type_master|is_chargeable_paper|boolean_ {
   
}
ops|run_log|run_id|text_ {
   
}
ops|run_log|status|text_ {
   
}
ops|run_log|run_log_id|bigint_ {
   
}
ops|run_log|created_at|timestamp with time zone_ {
   
}
ops|run_log|runner|text_ {
   
}
ops|run_log|phase|text_ {
   
}
ops|run_log|detail|jsonb_ {
   
}
ops|runtime_flag|updated_at|timestamp with time zone_ {
   
}
ops|runtime_flag|flag_value|text_ {
   
}
ops|runtime_flag|flag_key|text_ {
   
}
ops|runtime_health|component|text_ {
   
}
ops|runtime_health|message|text_ {
   
}
ops|runtime_health|status|text_ {
   
}
ops|runtime_health|checked_at|timestamp with time zone_ {
   
}
ops|runtime_health|health_id|uuid_ {
   
}
ops|send_channel_master|channel_code|text_ {
   
}
ops|send_channel_master|created_at|timestamp with time zone_ {
   
}
ops|send_channel_master|channel_name|text_ {
   
}
ops|send_channel_master|is_paper|boolean_ {
   
}
ops|send_channel_master|is_active|boolean_ {
   
}
ops|send_fee_master|currency_code|text_ {
   
}
ops|send_fee_master|fee_id|bigint_ {
   
}
ops|send_fee_master|fee_amount|numeric_ {
   
}
ops|send_fee_master|document_type_code|text_ {
   
}
ops|send_fee_master|created_at|timestamp with time zone_ {
   
}
ops|send_fee_master|is_active|boolean_ {
   
}
ops|send_fee_master|resend_type_code|text_ {
   
}
ops|sla_event|sla_event_id|uuid_ {
   
}
ops|sla_event|subject_id|text_ {
   
}
ops|sla_event|event_type|text_ {
   
}
ops|sla_event|company_id|uuid_ {
   
}
ops|sla_event|detail|jsonb_ {
   
}
ops|sla_event|subject_type|text_ {
   
}
ops|sla_event|occurred_at|timestamp with time zone_ {
   
}
ops|sla_metric|company_id|uuid_ {
   
}
ops|sla_metric|detail|jsonb_ {
   
}
ops|sla_metric|created_at|timestamp with time zone_ {
   
}
ops|sla_metric|metric_key|text_ {
   
}
ops|sla_metric|metric_value|numeric_ {
   
}
ops|sla_metric|metric_id|bigint_ {
   
}
ops|sla_rule|window_sec|integer_ {
   
}
ops|sla_rule|rule_key|text_ {
   
}
ops|sla_rule|is_active|boolean_ {
   
}
ops|sla_rule|created_at|timestamp with time zone_ {
   
}
ops|sla_rule|updated_at|timestamp with time zone_ {
   
}
ops|sla_rule|threshold|integer_ {
   
}
ops|sla_rule|severity|text_ {
   
}
ops|sla_rule|subject_type|text_ {
   
}
ops|sla_rule|company_id|uuid_ {
   
}
ops|sla_violation|company_id|uuid_ {
   
}
ops|sla_violation|detail|jsonb_ {
   
}
ops|sla_violation|rule_key|text_ {
   
}
ops|sla_violation|last_error|text_ {
   
}
ops|sla_violation|resolved_at|timestamp with time zone_ {
   
}
ops|sla_violation|window_end|timestamp with time zone_ {
   
}
ops|sla_violation|severity|text_ {
   
}
ops|sla_violation|status|text_ {
   
}
ops|sla_violation|detected_at|timestamp with time zone_ {
   
}
ops|sla_violation|window_start|timestamp with time zone_ {
   
}
ops|sla_violation|sla_violation_id|uuid_ {
   
}
ops|v_dashboard_send_summary|document_type_name|text_ {
   
}
ops|v_dashboard_send_summary|failed_count|bigint_ {
   
}
ops|v_dashboard_send_summary|failed_rate|numeric_ {
   
}
ops|v_dashboard_send_summary|total_fee|numeric_ {
   
}
ops|v_dashboard_send_summary|channel_name|text_ {
   
}
ops|v_dashboard_send_summary|send_count|bigint_ {
   
}
ops|v_dashboard_send_summary|month|text_ {
   
}
ops|v_dashboard_summary|asof|timestamp with time zone_ {
   
}
ops|v_dashboard_summary|notify_backlog|bigint_ {
   
}
ops|v_dashboard_summary|approvals_pending|bigint_ {
   
}
ops|v_dashboard_summary|critical_24h|bigint_ {
   
}
ops|v_dashboard_summary|ai_ng_24h|bigint_ {
   
}
ops|v_dashboard_summary|alerts_open|bigint_ {
   
}
ops|v_dashboard_summary_ext|runs_1h|bigint_ {
   
}
ops|v_dashboard_summary_ext|critical_24h|bigint_ {
   
}
ops|v_dashboard_summary_ext|asof|timestamp with time zone_ {
   
}
ops|v_dashboard_summary_ext|ai_ng_24h|bigint_ {
   
}
ops|v_dashboard_summary_ext|approvals_pending|bigint_ {
   
}
ops|v_document_send_fee_calc|document_type_code|text_ {
   
}
ops|v_document_send_fee_calc|company_id|uuid_ {
   
}
ops|v_document_send_fee_calc|send_history_id|bigint_ {
   
}
ops|v_document_send_fee_calc|calculated_fee|numeric_ {
   
}
ops|v_document_send_fee_calc|currency_code|text_ {
   
}
ops|v_document_send_fee_calc|resend_type_code|text_ {
   
}
ops|v_document_send_fee_calc|channel_code|text_ {
   
}
ops|v_open_sla_violations|sla_violation_id|uuid_ {
   
}
ops|v_open_sla_violations|last_error|text_ {
   
}
ops|v_open_sla_violations|window_end|timestamp with time zone_ {
   
}
ops|v_open_sla_violations|company_id|uuid_ {
   
}
ops|v_open_sla_violations|status|text_ {
   
}
ops|v_open_sla_violations|window_start|timestamp with time zone_ {
   
}
ops|v_open_sla_violations|detected_at|timestamp with time zone_ {
   
}
ops|v_open_sla_violations|rule_key|text_ {
   
}
ops|v_open_sla_violations|detail|jsonb_ {
   
}
ops|v_open_sla_violations|severity|text_ {
   
}
ops|v_ops_job_metrics|oldest_created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_metrics|cnt|bigint_ {
   
}
ops|v_ops_job_metrics|status|text_ {
   
}
ops|v_ops_job_metrics|newest_created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_metrics|job_type|text_ {
   
}
ops|v_ops_job_queue_failed|status|text_ {
   
}
ops|v_ops_job_queue_failed|executed_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_failed|retry_count|integer_ {
   
}
ops|v_ops_job_queue_failed|updated_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_failed|run_after|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_failed|locked_by|text_ {
   
}
ops|v_ops_job_queue_failed|max_retry|integer_ {
   
}
ops|v_ops_job_queue_failed|function_code|text_ {
   
}
ops|v_ops_job_queue_failed|max_attempts|integer_ {
   
}
ops|v_ops_job_queue_failed|job_type|text_ {
   
}
ops|v_ops_job_queue_failed|attempts|integer_ {
   
}
ops|v_ops_job_queue_failed|payload|jsonb_ {
   
}
ops|v_ops_job_queue_failed|document_type_code|text_ {
   
}
ops|v_ops_job_queue_failed|business_table|text_ {
   
}
ops|v_ops_job_queue_failed|locked_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_failed|created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_failed|job_status|text_ {
   
}
ops|v_ops_job_queue_failed|created_by|uuid_ {
   
}
ops|v_ops_job_queue_failed|priority|integer_ {
   
}
ops|v_ops_job_queue_failed|last_error|text_ {
   
}
ops|v_ops_job_queue_failed|business_id|bigint_ {
   
}
ops|v_ops_job_queue_failed|job_id|bigint_ {
   
}
ops|v_ops_job_queue_open|max_retry|integer_ {
   
}
ops|v_ops_job_queue_open|job_id|bigint_ {
   
}
ops|v_ops_job_queue_open|payload|jsonb_ {
   
}
ops|v_ops_job_queue_open|created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_open|function_code|text_ {
   
}
ops|v_ops_job_queue_open|job_type|text_ {
   
}
ops|v_ops_job_queue_open|retry_count|integer_ {
   
}
ops|v_ops_job_queue_open|picked_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_open|document_type_code|text_ {
   
}
ops|v_ops_job_queue_open|priority|integer_ {
   
}
ops|v_ops_job_queue_open|business_id|bigint_ {
   
}
ops|v_ops_job_queue_open|status|text_ {
   
}
ops|v_ops_job_queue_open|business_table|text_ {
   
}
ops|v_ops_job_queue_open|locked_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|business_table|text_ {
   
}
ops|v_ops_job_queue_stuck|business_id|bigint_ {
   
}
ops|v_ops_job_queue_stuck|created_by|uuid_ {
   
}
ops|v_ops_job_queue_stuck|locked_age|interval_ {
   
}
ops|v_ops_job_queue_stuck|priority|integer_ {
   
}
ops|v_ops_job_queue_stuck|run_after|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|picked_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|job_status|text_ {
   
}
ops|v_ops_job_queue_stuck|job_type|text_ {
   
}
ops|v_ops_job_queue_stuck|max_attempts|integer_ {
   
}
ops|v_ops_job_queue_stuck|job_id|bigint_ {
   
}
ops|v_ops_job_queue_stuck|status|text_ {
   
}
ops|v_ops_job_queue_stuck|max_retry|integer_ {
   
}
ops|v_ops_job_queue_stuck|retry_count|integer_ {
   
}
ops|v_ops_job_queue_stuck|attempts|integer_ {
   
}
ops|v_ops_job_queue_stuck|updated_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|locked_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|function_code|text_ {
   
}
ops|v_ops_job_queue_stuck|finished_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|payload|jsonb_ {
   
}
ops|v_ops_job_queue_stuck|document_type_code|text_ {
   
}
ops|v_ops_job_queue_stuck|executed_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_stuck|last_error|text_ {
   
}
ops|v_ops_job_queue_stuck|locked_by|text_ {
   
}
ops|v_ops_job_queue_summary|oldest_created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_summary|oldest_run_after|timestamp with time zone_ {
   
}
ops|v_ops_job_queue_summary|status|text_ {
   
}
ops|v_ops_job_queue_summary|job_count|bigint_ {
   
}
ops|v_ops_job_recent|updated_at|timestamp with time zone_ {
   
}
ops|v_ops_job_recent|status|text_ {
   
}
ops|v_ops_job_recent|document_type_code|text_ {
   
}
ops|v_ops_job_recent|job_id|bigint_ {
   
}
ops|v_ops_job_recent|business_table|text_ {
   
}
ops|v_ops_job_recent|completed_at|timestamp with time zone_ {
   
}
ops|v_ops_job_recent|job_type|text_ {
   
}
ops|v_ops_job_recent|function_code|text_ {
   
}
ops|v_ops_job_recent|created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_recent|business_id|bigint_ {
   
}
ops|v_ops_job_recent|result_status|text_ {
   
}
ops|v_ops_job_result_latest|created_at|timestamp with time zone_ {
   
}
ops|v_ops_job_result_latest|job_id|bigint_ {
   
}
ops|v_ops_job_result_latest|status|text_ {
   
}
ops|v_ops_job_result_latest|result_payload|jsonb_ {
   
}
ops|v_outbox_job_latest|job_execution_id|uuid_ {
   
}
ops|v_outbox_job_latest|retry_count|integer_ {
   
}
ops|v_outbox_job_latest|job_name|text_ {
   
}
ops|v_outbox_job_latest|can_retry|boolean_ {
   
}
ops|v_outbox_job_latest|last_error|text_ {
   
}
ops|v_outbox_job_latest|ended_at|timestamp with time zone_ {
   
}
ops|v_outbox_job_latest|status|text_ {
   
}
ops|v_outbox_job_latest|detail|jsonb_ {
   
}
ops|v_outbox_job_latest|company_id|uuid_ {
   
}
ops|v_outbox_job_latest|started_at|timestamp with time zone_ {
   
}
ops|v_outbox_queue|last_error|text_ {
   
}
ops|v_outbox_queue|sent_at|timestamp with time zone_ {
   
}
ops|v_outbox_queue|status|text_ {
   
}
ops|v_outbox_queue|payload|jsonb_ {
   
}
ops|v_outbox_queue|body|text_ {
   
}
ops|v_outbox_queue|message|text_ {
   
}
ops|v_outbox_queue|retry_count|integer_ {
   
}
ops|v_outbox_queue|max_retry|integer_ {
   
}
ops|v_outbox_queue|notification_id|bigint_ {
   
}
ops|v_outbox_queue|created_by|uuid_ {
   
}
ops|v_outbox_queue|channel_code|text_ {
   
}
ops|v_outbox_queue|destination|text_ {
   
}
ops|v_outbox_queue|channel_type|text_ {
   
}
ops|v_outbox_queue|run_after|timestamp with time zone_ {
   
}
ops|v_outbox_queue|title|text_ {
   
}
ops|v_outbox_queue|created_at|timestamp with time zone_ {
   
}
ops|v_paper_send_cost_monthly|total_fee|numeric_ {
   
}
ops|v_paper_send_cost_monthly|send_count|bigint_ {
   
}
ops|v_paper_send_cost_monthly|document_type_code|text_ {
   
}
ops|v_paper_send_cost_monthly|company_id|uuid_ {
   
}
ops|v_paper_send_cost_monthly|month|timestamp with time zone_ {
   
}
ops|v_recent_healthcheck|status|text_ {
   
}
ops|v_recent_healthcheck|error_text|text_ {
   
}
ops|v_recent_healthcheck|created_at|timestamp with time zone_ {
   
}
ops|v_recent_healthcheck|db_version|text_ {
   
}
ops|v_recent_healthcheck|inet_server_port|integer_ {
   
}
ops|v_recent_healthcheck|ssl_on|boolean_ {
   
}
ops|v_recent_healthcheck|healthcheck_id|bigint_ {
   
}
ops|v_recent_healthcheck|inet_server_addr|inet_ {
   
}
ops|v_recent_healthcheck|run_id|text_ {
   
}
ops|v_send_failed_alert|company_id|uuid_ {
   
}
ops|v_send_failed_alert|retry_count|integer_ {
   
}
ops|v_send_failed_alert|document_type_code|text_ {
   
}
ops|v_send_failed_alert|resend_type_code|text_ {
   
}
ops|v_send_failed_alert|created_at|timestamp with time zone_ {
   
}
ops|v_send_failed_alert|channel_code|text_ {
   
}
ops|v_send_failed_alert|document_id|bigint_ {
   
}
ops|v_send_failed_alert|send_history_id|bigint_ {
   
}
ops|v_shipping_package_photos|content_type|text_ {
   
}
ops|v_shipping_package_photos|asset_id|bigint_ {
   
}
ops|v_shipping_package_photos|sort_order|integer_ {
   
}
ops|v_shipping_package_photos|object_path|text_ {
   
}
ops|v_shipping_package_photos|created_at|timestamp with time zone_ {
   
}
ops|v_shipping_package_photos|public_url|text_ {
   
}
ops|v_shipping_package_photos|shipping_id|bigint_ {
   
}
ops|v_shipping_package_photos|bucket|text_ {
   
}
ops|v_shipping_package_photos|height_px|integer_ {
   
}
ops|v_shipping_package_photos|byte_size|bigint_ {
   
}
ops|v_shipping_package_photos|width_px|integer_ {
   
}
ops|v_shipping_package_photos|is_primary|boolean_ {
   
}
ops|v_sla_events|company_id|uuid_ {
   
}
ops|v_sla_events|occurred_at|timestamp with time zone_ {
   
}
ops|v_sla_events|detail|jsonb_ {
   
}
ops|v_sla_events|subject_id|text_ {
   
}
ops|v_sla_events|subject_type|text_ {
   
}
ops|v_sla_events|event_type|text_ {
   
}
planning|reservation_candidate|item_id|uuid_ {
   
}
planning|reservation_candidate|created_at|timestamp with time zone_ {
   
}
planning|reservation_candidate|source_ref|text_ {
   
}
planning|reservation_candidate|company_id|uuid_ {
   
}
planning|reservation_candidate|status|text_ {
   
}
planning|reservation_candidate|reserve_qty|numeric_ {
   
}
planning|reservation_candidate|reservation_candidate_id|uuid_ {
   
}
public|accounting_period|company_id|uuid_ {
   
}
public|accounting_period|period_id|bigint_ {
   
}
public|accounting_period|period_year|integer_ {
   
}
public|accounting_period|closed_at|timestamp with time zone_ {
   
}
public|accounting_period|period_month|integer_ {
   
}
public|accounting_period|is_closed|boolean_ {
   
}
public|accounts|company_id|uuid_ {
   
}
public|accounts|is_active|boolean_ {
   
}
public|accounts|account_name|text_ {
   
}
public|accounts|created_at|timestamp with time zone_ {
   
}
public|accounts|account_code|text_ {
   
}
public|accounts|account_id|bigint_ {
   
}
public|accounts|account_type|text_ {
   
}
public|app_user|created_at|timestamp with time zone_ {
   
}
public|app_user|user_id|uuid_ {
   
}
public|app_user|is_active|boolean_ {
   
}
public|app_user|email|text_ {
   
}
public|app_user|company_id|uuid_ {
   
}
public|app_user|display_name|text_ {
   
}
public|approval_completed_event|status|text_ {
   
}
public|approval_completed_event|order_id|bigint_ {
   
}
public|approval_completed_event|request_id|uuid_ {
   
}
public|approval_completed_event|decided_at|timestamp with time zone_ {
   
}
public|approval_request_with_url|status|text_ {
   
}
public|approval_request_with_url|detected_at|timestamp with time zone_ {
   
}
public|approval_request_with_url|domain|text_ {
   
}
public|approval_request_with_url|entity_id|text_ {
   
}
public|approval_request_with_url|policy_id|text_ {
   
}
public|approval_request_with_url|decision_note|text_ {
   
}
public|approval_request_with_url|decided_at|timestamp with time zone_ {
   
}
public|approval_request_with_url|company_id|uuid_ {
   
}
public|approval_request_with_url|request_id|uuid_ {
   
}
public|approval_request_with_url|decided_by|uuid_ {
   
}
public|approval_request_with_url|order_id|bigint_ {
   
}
public|approval_request_with_url|entity_type|text_ {
   
}
public|approval_request_with_url|approval_url|text_ {
   
}
public|attendance_log|work_minutes|integer_ {
   
}
public|attendance_log|company_id|uuid_ {
   
}
public|attendance_log|work_date|date_ {
   
}
public|attendance_log|employee_id|bigint_ {
   
}
public|attendance_log|clock_in|timestamp with time zone_ {
   
}
public|attendance_log|clock_out|timestamp with time zone_ {
   
}
public|attendance_log|attendance_log_id|bigint_ {
   
}
public|audit_trail|entity_type|text_ {
   
}
public|audit_trail|performed_by|uuid_ {
   
}
public|audit_trail|performed_at|timestamp with time zone_ {
   
}
public|audit_trail|company_id|uuid_ {
   
}
public|audit_trail|action|text_ {
   
}
public|audit_trail|entity_id|text_ {
   
}
public|audit_trail|audit_trail_id|bigint_ {
   
}
public|audit_trail|action_category|text_ {
   
}
public|audit_trail|detail|jsonb_ {
   
}
public|billing_header|total_amount|numeric_ {
   
}
public|billing_header|billing_id|bigint_ {
   
}
public|billing_header|status_code|text_ {
   
}
public|billing_header|billing_no|text_ {
   
}
public|billing_header|created_by|uuid_ {
   
}
public|billing_header|billing_date|date_ {
   
}
public|billing_header|company_id|uuid_ {
   
}
public|billing_header|created_at|timestamp with time zone_ {
   
}
public|billing_header|customer_id|bigint_ {
   
}
public|company|timezone|text_ {
   
}
public|company|company_name|text_ {
   
}
public|company|created_at|timestamp with time zone_ {
   
}
public|company|company_code|text_ {
   
}
public|company|currency_code|text_ {
   
}
public|company|is_active|boolean_ {
   
}
public|company|updated_at|timestamp with time zone_ {
   
}
public|company|company_id|uuid_ {
   
}
public|company_license|company_id|uuid_ {
   
}
public|company_license|is_active|boolean_ {
   
}
public|company_license|expires_at|timestamp with time zone_ {
   
}
public|company_license|purchased_at|timestamp with time zone_ {
   
}
public|company_license|company_license_id|bigint_ {
   
}
public|company_license|license_code|text_ {
   
}
public|company_users|role_code|text_ {
   
}
public|company_users|user_id|uuid_ {
   
}
public|company_users|created_at|timestamp with time zone_ {
   
}
public|company_users|company_id|uuid_ {
   
}
public|company_users|company_user_id|bigint_ {
   
}
public|customer|company_id|uuid_ {
   
}
public|customer|is_active|boolean_ {
   
}
public|customer|shipping_address|text_ {
   
}
public|customer|credit_limit|numeric_ {
   
}
public|customer|customer_name|text_ {
   
}
public|customer|created_at|timestamp with time zone_ {
   
}
public|customer|billing_address|text_ {
   
}
public|customer|payment_term|text_ {
   
}
public|customer|customer_id|bigint_ {
   
}
public|customer|customer_code|text_ {
   
}
public|document_sequence|current_no|bigint_ {
   
}
public|document_sequence|sequence_id|bigint_ {
   
}
public|document_sequence|company_id|uuid_ {
   
}
public|document_sequence|prefix|text_ {
   
}
public|document_sequence|doc_type|text_ {
   
}
public|document_sequence|updated_at|timestamp with time zone_ {
   
}
public|employee|employee_id|bigint_ {
   
}
public|employee|employee_code|text_ {
   
}
public|employee|hired_date|date_ {
   
}
public|employee|is_active|boolean_ {
   
}
public|employee|company_id|uuid_ {
   
}
public|employee|position_id|bigint_ {
   
}
public|employee|employee_name|text_ {
   
}
public|employee|department_id|bigint_ {
   
}
public|employment_contract|end_date|date_ {
   
}
public|employment_contract|employee_id|bigint_ {
   
}
public|employment_contract|created_at|timestamp with time zone_ {
   
}
public|employment_contract|base_salary|numeric_ {
   
}
public|employment_contract|employment_type|text_ {
   
}
public|employment_contract|employment_contract_id|bigint_ {
   
}
public|employment_contract|company_id|uuid_ {
   
}
public|employment_contract|start_date|date_ {
   
}
public|hr_department|department_name|text_ {
   
}
public|hr_department|department_id|bigint_ {
   
}
public|hr_department|department_code|text_ {
   
}
public|hr_department|company_id|uuid_ {
   
}
public|hr_position|position_id|bigint_ {
   
}
public|hr_position|position_name|text_ {
   
}
public|hr_position|company_id|uuid_ {
   
}
public|hr_position|position_code|text_ {
   
}
public|invoice_pdf|invoice_pdf_id|bigint_ {
   
}
public|invoice_pdf|billing_id|bigint_ {
   
}
public|invoice_pdf|created_at|timestamp with time zone_ {
   
}
public|invoice_pdf|file_path|text_ {
   
}
public|invoice_pdf|company_id|uuid_ {
   
}
public|item_category|company_id|uuid_ {
   
}
public|item_category|category_level|integer_ {
   
}
public|item_category|category_code|text_ {
   
}
public|item_category|category_name|text_ {
   
}
public|item_category|parent_category_id|bigint_ {
   
}
public|item_category|item_category_id|bigint_ {
   
}
public|journal_entries|company_id|uuid_ {
   
}
public|journal_entries|source_type|text_ {
   
}
public|journal_entries|period_id|bigint_ {
   
}
public|journal_entries|description|text_ {
   
}
public|journal_entries|created_by|uuid_ {
   
}
public|journal_entries|created_at|timestamp with time zone_ {
   
}
public|journal_entries|source_id|text_ {
   
}
public|journal_entries|journal_date|date_ {
   
}
public|journal_entries|journal_id|bigint_ {
   
}
public|journal_lines|debit_amount|numeric_ {
   
}
public|journal_lines|journal_id|bigint_ {
   
}
public|journal_lines|credit_amount|numeric_ {
   
}
public|journal_lines|memo|text_ {
   
}
public|journal_lines|line_no|integer_ {
   
}
public|journal_lines|journal_line_id|bigint_ {
   
}
public|journal_lines|account_id|bigint_ {
   
}
public|leave_request|status_code|text_ {
   
}
public|leave_request|approved_by|uuid_ {
   
}
public|leave_request|company_id|uuid_ {
   
}
public|leave_request|end_date|date_ {
   
}
public|leave_request|created_at|timestamp with time zone_ {
   
}
public|leave_request|leave_type_code|text_ {
   
}
public|leave_request|start_date|date_ {
   
}
public|leave_request|employee_id|bigint_ {
   
}
public|leave_request|leave_request_id|bigint_ {
   
}
public|leave_type|leave_type_name|text_ {
   
}
public|leave_type|leave_type_code|text_ {
   
}
public|license_master|description|text_ {
   
}
public|license_master|name|text_ {
   
}
public|license_master|code|text_ {
   
}
public|license_master|is_active|boolean_ {
   
}
public|login_history|user_agent|text_ {
   
}
public|login_history|logged_in_at|timestamp with time zone_ {
   
}
public|login_history|user_id|uuid_ {
   
}
public|login_history|login_id|bigint_ {
   
}
public|login_history|ip_addr|inet_ {
   
}
public|manufacturing_cost_snapshot|total_cost|numeric_ {
   
}
public|manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint_ {
   
}
public|manufacturing_cost_snapshot|company_id|uuid_ {
   
}
public|manufacturing_cost_snapshot|snapshot_at|timestamp with time zone_ {
   
}
public|manufacturing_cost_snapshot|work_order_id|bigint_ {
   
}
public|manufacturing_execution|warehouse_id|bigint_ {
   
}
public|manufacturing_execution|execution_id|bigint_ {
   
}
public|manufacturing_execution|executed_at|timestamp with time zone_ {
   
}
public|manufacturing_execution|status_code|text_ {
   
}
public|manufacturing_execution|company_id|uuid_ {
   
}
public|manufacturing_execution|work_order_id|bigint_ {
   
}
public|mps_run|run_at|timestamp with time zone_ {
   
}
public|mps_run|run_type|text_ {
   
}
public|mps_run|mps_run_id|bigint_ {
   
}
public|mps_run|company_id|uuid_ {
   
}
public|mrp_allocation|mrp_requirement_id|bigint_ {
   
}
public|mrp_allocation|qty_allocated|numeric_ {
   
}
public|mrp_allocation|source_id|text_ {
   
}
public|mrp_allocation|mrp_allocation_id|bigint_ {
   
}
public|mrp_allocation|source_type|text_ {
   
}
public|mrp_run|run_at|timestamp with time zone_ {
   
}
public|mrp_run|mrp_run_id|bigint_ {
   
}
public|mrp_run|company_id|uuid_ {
   
}
public|mrp_run|run_type|text_ {
   
}
public|order_header|order_id|bigint_ {
   
}
public|order_header|company_id|uuid_ {
   
}
public|order_header|order_date|date_ {
   
}
public|order_header|status_code|text_ {
   
}
public|order_header|created_by|uuid_ {
   
}
public|order_header|customer_id|bigint_ {
   
}
public|order_header|remarks|text_ {
   
}
public|order_header|order_no|text_ {
   
}
public|order_header|created_at|timestamp with time zone_ {
   
}
public|payment|created_at|timestamp with time zone_ {
   
}
public|payment|status_code|text_ {
   
}
public|payment|amount|numeric_ {
   
}
public|payment|partner_id|bigint_ {
   
}
public|payment|partner_type|text_ {
   
}
public|payment|payment_id|bigint_ {
   
}
public|payment|payment_date|date_ {
   
}
public|payment|company_id|uuid_ {
   
}
public|payment|payment_type|text_ {
   
}
public|payment|bank_account_id|bigint_ {
   
}
public|payroll_run|payroll_run_id|bigint_ {
   
}
public|payroll_run|pay_month|date_ {
   
}
public|payroll_run|company_id|uuid_ {
   
}
public|payroll_run|created_at|timestamp with time zone_ {
   
}
public|payroll_run|status_code|text_ {
   
}
public|payroll_slip|payroll_slip_id|bigint_ {
   
}
public|payroll_slip|employee_id|bigint_ {
   
}
public|payroll_slip|net_pay|numeric_ {
   
}
public|payroll_slip|payroll_run_id|bigint_ {
   
}
public|payroll_slip|gross_pay|numeric_ {
   
}
public|payroll_slip|created_at|timestamp with time zone_ {
   
}
public|permission_groups|created_at|timestamp with time zone_ {
   
}
public|permission_groups|group_name|text_ {
   
}
public|permission_groups|company_id|uuid_ {
   
}
public|permission_groups|group_code|text_ {
   
}
public|permission_groups|group_id|bigint_ {
   
}
public|permissions|description|text_ {
   
}
public|permissions|created_at|timestamp with time zone_ {
   
}
public|permissions|company_id|uuid_ {
   
}
public|permissions|name|text_ {
   
}
public|permissions|code|text_ {
   
}
public|permissions|permission_id|bigint_ {
   
}
public|permissions|is_active|boolean_ {
   
}
public|process_master|process_name|text_ {
   
}
public|process_master|process_id|bigint_ {
   
}
public|process_master|company_id|uuid_ {
   
}
public|process_master|process_code|text_ {
   
}
public|purchase_invoice|invoice_date|date_ {
   
}
public|purchase_invoice|created_at|timestamp with time zone_ {
   
}
public|purchase_invoice|purchase_invoice_id|bigint_ {
   
}
public|purchase_invoice|invoice_no|text_ {
   
}
public|purchase_invoice|total_amount|numeric_ {
   
}
public|purchase_invoice|supplier_id|bigint_ {
   
}
public|purchase_invoice|company_id|uuid_ {
   
}
public|purchase_invoice|status_code|text_ {
   
}
public|purchase_order_header|created_at|timestamp with time zone_ {
   
}
public|purchase_order_header|company_id|uuid_ {
   
}
public|purchase_order_header|order_date|date_ {
   
}
public|purchase_order_header|created_by|uuid_ {
   
}
public|purchase_order_header|supplier_id|bigint_ {
   
}
public|purchase_order_header|status_code|text_ {
   
}
public|purchase_order_header|purchase_order_no|text_ {
   
}
public|purchase_order_header|purchase_order_id|bigint_ {
   
}
public|purchase_quotation|company_id|uuid_ {
   
}
public|purchase_quotation|status_code|text_ {
   
}
public|purchase_quotation|quotation_date|date_ {
   
}
public|purchase_quotation|supplier_id|bigint_ {
   
}
public|purchase_quotation|purchase_quotation_id|bigint_ {
   
}
public|purchase_quotation|created_at|timestamp with time zone_ {
   
}
public|purchase_quotation|quotation_no|text_ {
   
}
public|purchase_receipt|warehouse_id|bigint_ {
   
}
public|purchase_receipt|created_at|timestamp with time zone_ {
   
}
public|purchase_receipt|company_id|uuid_ {
   
}
public|purchase_receipt|receipt_id|bigint_ {
   
}
public|purchase_receipt|receipt_date|date_ {
   
}
public|purchase_receipt|status_code|text_ {
   
}
public|purchase_receipt|purchase_order_id|bigint_ {
   
}
public|purchase_requisition|created_at|timestamp with time zone_ {
   
}
public|purchase_requisition|requester_id|uuid_ {
   
}
public|purchase_requisition|company_id|uuid_ {
   
}
public|purchase_requisition|requisition_no|text_ {
   
}
public|purchase_requisition|status_code|text_ {
   
}
public|purchase_requisition|purchase_requisition_id|bigint_ {
   
}
public|purchase_requisition|requisition_date|date_ {
   
}
public|purchase_three_way_match|receipt_detail_id|bigint_ {
   
}
public|purchase_three_way_match|matched_at|timestamp with time zone_ {
   
}
public|purchase_three_way_match|status_code|text_ {
   
}
public|purchase_three_way_match|purchase_invoice_detail_id|bigint_ {
   
}
public|purchase_three_way_match|purchase_order_detail_id|bigint_ {
   
}
public|purchase_three_way_match|purchase_three_way_match_id|bigint_ {
   
}
public|purchase_three_way_match|company_id|uuid_ {
   
}
public|return_header|billing_id|bigint_ {
   
}
public|return_header|company_id|uuid_ {
   
}
public|return_header|return_date|date_ {
   
}
public|return_header|created_at|timestamp with time zone_ {
   
}
public|return_header|return_id|bigint_ {
   
}
public|return_header|created_by|uuid_ {
   
}
public|return_header|return_no|text_ {
   
}
public|return_header|status_code|text_ {
   
}
public|routing_operation|routing_id|bigint_ {
   
}
public|routing_operation|routing_operation_id|bigint_ {
   
}
public|routing_operation|process_id|bigint_ {
   
}
public|routing_operation|std_time_minutes|numeric_ {
   
}
public|routing_operation|operation_no|integer_ {
   
}
public|sales_quotation|created_by|uuid_ {
   
}
public|sales_quotation|quotation_no|text_ {
   
}
public|sales_quotation|status_code|text_ {
   
}
public|sales_quotation|customer_id|bigint_ {
   
}
public|sales_quotation|created_at|timestamp with time zone_ {
   
}
public|sales_quotation|company_id|uuid_ {
   
}
public|sales_quotation|quotation_date|date_ {
   
}
public|sales_quotation|sales_quotation_id|bigint_ {
   
}
public|shipping_header|shipping_fee|numeric_ {
   
}
public|shipping_header|shipping_no|text_ {
   
}
public|shipping_header|shipping_date|date_ {
   
}
public|shipping_header|created_by|uuid_ {
   
}
public|shipping_header|company_id|uuid_ {
   
}
public|shipping_header|status_code|text_ {
   
}
public|shipping_header|order_id|bigint_ {
   
}
public|shipping_header|shipping_id|bigint_ {
   
}
public|shipping_header|created_at|timestamp with time zone_ {
   
}
public|status_history|changed_by|uuid_ {
   
}
public|status_history|to_status_code|text_ {
   
}
public|status_history|status_history_id|bigint_ {
   
}
public|status_history|company_id|uuid_ {
   
}
public|status_history|entity_type|text_ {
   
}
public|status_history|entity_id|text_ {
   
}
public|status_history|reason|text_ {
   
}
public|status_history|changed_at|timestamp with time zone_ {
   
}
public|status_history|from_status_code|text_ {
   
}
public|status_master|status_name|text_ {
   
}
public|status_master|entity_type|text_ {
   
}
public|status_master|is_terminal|boolean_ {
   
}
public|status_master|status_code|text_ {
   
}
public|status_master|status_id|bigint_ {
   
}
public|status_master|sort_order|integer_ {
   
}
public|supplier_master|tax_handling|text_ {
   
}
public|supplier_master|created_at|timestamp with time zone_ {
   
}
public|supplier_master|supplier_name|text_ {
   
}
public|supplier_master|is_active|boolean_ {
   
}
public|supplier_master|supplier_id|bigint_ {
   
}
public|supplier_master|supplier_code|text_ {
   
}
public|supplier_master|company_id|uuid_ {
   
}
public|sync_queue|created_at|timestamp with time zone_ {
   
}
public|sync_queue|updated_at|timestamp with time zone_ {
   
}
public|sync_queue|sync_id|bigint_ {
   
}
public|sync_queue|last_error|text_ {
   
}
public|sync_queue|payload|jsonb_ {
   
}
public|sync_queue|retry_count|integer_ {
   
}
public|sync_queue|entity_id|text_ {
   
}
public|sync_queue|entity_type|text_ {
   
}
public|sync_queue|company_id|uuid_ {
   
}
public|sync_queue|action|text_ {
   
}
public|sync_queue|status|text_ {
   
}
public|user_permissions|permission_id|bigint_ {
   
}
public|user_permissions|user_id|uuid_ {
   
}
public|user_permissions|granted_at|timestamp with time zone_ {
   
}
public|v_accounting_journal_draft_read|source_view|text_ {
   
}
public|v_accounting_journal_draft_read|status|text_ {
   
}
public|v_accounting_journal_draft_read|amount|numeric_ {
   
}
public|v_accounting_journal_draft_read|draft_type|text_ {
   
}
public|v_accounting_journal_draft_read|company_id|uuid_ {
   
}
public|v_accounting_journal_draft_read|currency|text_ {
   
}
public|v_accounting_journal_draft_read|occurred_at|timestamp with time zone_ {
   
}
public|v_accounting_journal_draft_read|note|text_ {
   
}
public|v_accounting_journal_draft_read|source_domain|text_ {
   
}
public|v_accounting_journal_draft_read|journal_draft_id|uuid_ {
   
}
public|v_accounting_journal_draft_read|generated_at|timestamp with time zone_ {
   
}
public|v_accounting_journal_draft_read|source_event_id|text_ {
   
}
public|v_alert_unbilled_shipping|shipping_date|date_ {
   
}
public|v_alert_unbilled_shipping|shipping_id|bigint_ {
   
}
public|v_alert_unbilled_shipping|shipping_no|text_ {
   
}
public|v_alert_unbilled_shipping|company_id|uuid_ {
   
}
public|v_ap_accrual_preview|created_at|timestamp with time zone_ {
   
}
public|v_ap_accrual_preview|source_event_id|uuid_ {
   
}
public|v_ap_accrual_preview|event_date|timestamp with time zone_ {
   
}
public|v_ap_accrual_preview|item_id|uuid_ {
   
}
public|v_ap_accrual_preview|source_order_detail_id|uuid_ {
   
}
public|v_ap_accrual_preview|company_id|uuid_ {
   
}
public|v_ap_accrual_preview|receipt_qty|numeric_ {
   
}
public|v_approval_approved_list|company_id|uuid_ {
   
}
public|v_approval_approved_list|approved_by|uuid_ {
   
}
public|v_approval_approved_list|approved_at|timestamp with time zone_ {
   
}
public|v_approval_approved_list|approval_note|text_ {
   
}
public|v_approval_approved_list|request_id|uuid_ {
   
}
public|v_approval_approved_list|entity_type|text_ {
   
}
public|v_approval_approved_list|domain|text_ {
   
}
public|v_approval_approved_list|entity_id|text_ {
   
}
public|v_approval_domain_summary|company_id|uuid_ {
   
}
public|v_approval_domain_summary|domain|text_ {
   
}
public|v_approval_domain_summary|approved_count|bigint_ {
   
}
public|v_approval_domain_summary|pending_count|bigint_ {
   
}
public|v_approval_domain_summary|rejected_count|bigint_ {
   
}
public|v_approval_home_summary|pending_count|bigint_ {
   
}
public|v_approval_home_summary|rejected_count|bigint_ {
   
}
public|v_approval_home_summary|approved_count|bigint_ {
   
}
public|v_approval_home_summary|company_id|uuid_ {
   
}
public|v_approval_log|note|text_ {
   
}
public|v_approval_log|actor|uuid_ {
   
}
public|v_approval_log|action|text_ {
   
}
public|v_approval_log|acted_at|timestamp with time zone_ {
   
}
public|v_approval_log|approval_log_id|uuid_ {
   
}
public|v_approval_log|approval_request_id|uuid_ {
   
}
public|v_approval_pending_list|company_id|uuid_ {
   
}
public|v_approval_pending_list|entity_type|text_ {
   
}
public|v_approval_pending_list|entity_id|text_ {
   
}
public|v_approval_pending_list|decision_note|text_ {
   
}
public|v_approval_pending_list|detected_at|timestamp with time zone_ {
   
}
public|v_approval_pending_list|decided_by|uuid_ {
   
}
public|v_approval_pending_list|domain|text_ {
   
}
public|v_approval_pending_list|reason|text_ {
   
}
public|v_approval_pending_list|request_id|uuid_ {
   
}
public|v_approval_pending_list|pending_duration|interval_ {
   
}
public|v_approval_pending_list|decided_at|timestamp with time zone_ {
   
}
public|v_approval_rejected_list|rejected_by|uuid_ {
   
}
public|v_approval_rejected_list|company_id|uuid_ {
   
}
public|v_approval_rejected_list|domain|text_ {
   
}
public|v_approval_rejected_list|entity_type|text_ {
   
}
public|v_approval_rejected_list|entity_id|text_ {
   
}
public|v_approval_rejected_list|rejected_at|timestamp with time zone_ {
   
}
public|v_approval_rejected_list|request_id|uuid_ {
   
}
public|v_approval_rejected_list|rejection_note|text_ {
   
}
public|v_approval_request|order_id|bigint_ {
   
}
public|v_approval_request|severity|text_ {
   
}
public|v_approval_request|reason|text_ {
   
}
public|v_approval_request|decided_by|uuid_ {
   
}
public|v_approval_request|company_id|uuid_ {
   
}
public|v_approval_request|entity_id|text_ {
   
}
public|v_approval_request|domain|text_ {
   
}
public|v_approval_request|entity_type|text_ {
   
}
public|v_approval_request|request_id|uuid_ {
   
}
public|v_approval_request|policy_id|text_ {
   
}
public|v_approval_request|decision_note|text_ {
   
}
public|v_approval_request|status|text_ {
   
}
public|v_approval_request|detected_at|timestamp with time zone_ {
   
}
public|v_approval_request|decided_at|timestamp with time zone_ {
   
}
public|v_approval_status_summary|status|text_ {
   
}
public|v_approval_status_summary|request_count|bigint_ {
   
}
public|v_approval_status_summary|company_id|uuid_ {
   
}
public|v_approval_summary|pending_count|bigint_ {
   
}
public|v_approval_summary|company_id|uuid_ {
   
}
public|v_approval_summary|rejected_count|bigint_ {
   
}
public|v_approval_summary|approved_count|bigint_ {
   
}
public|v_ar_accrual_preview|shipped_date|date_ {
   
}
public|v_ar_accrual_preview|created_at|timestamp with time zone_ {
   
}
public|v_ar_accrual_preview|shipping_id|bigint_ {
   
}
public|v_ar_accrual_preview|shipped_qty|numeric_ {
   
}
public|v_ar_accrual_preview|source_event_id|uuid_ {
   
}
public|v_ar_accrual_preview|company_id|uuid_ {
   
}
public|v_ar_accrual_preview|item_id|uuid_ {
   
}
public|v_audit_approval_log_read|approval_log_id|uuid_ {
   
}
public|v_audit_approval_log_read|action|text_ {
   
}
public|v_audit_approval_log_read|note|text_ {
   
}
public|v_audit_approval_log_read|actor|uuid_ {
   
}
public|v_audit_approval_log_read|approval_request_id|uuid_ {
   
}
public|v_audit_approval_log_read|acted_at|timestamp with time zone_ {
   
}
public|v_audit_approval_request_read|status|text_ {
   
}
public|v_audit_approval_request_read|decided_by|uuid_ {
   
}
public|v_audit_approval_request_read|entity_id|text_ {
   
}
public|v_audit_approval_request_read|decision_note|text_ {
   
}
public|v_audit_approval_request_read|request_id|uuid_ {
   
}
public|v_audit_approval_request_read|order_id|bigint_ {
   
}
public|v_audit_approval_request_read|decided_at|timestamp with time zone_ {
   
}
public|v_audit_approval_request_read|reason|text_ {
   
}
public|v_audit_approval_request_read|entity_type|text_ {
   
}
public|v_audit_approval_request_read|severity|text_ {
   
}
public|v_audit_approval_request_read|detected_at|timestamp with time zone_ {
   
}
public|v_audit_approval_request_read|domain|text_ {
   
}
public|v_audit_approval_request_read|policy_id|text_ {
   
}
public|v_audit_approval_request_read|company_id|uuid_ {
   
}
public|v_audit_event_read|occurred_at|timestamp with time zone_ {
   
}
public|v_audit_event_read|context|jsonb_ {
   
}
public|v_audit_event_read|event_key|text_ {
   
}
public|v_audit_event_read|company_id|uuid_ {
   
}
public|v_audit_event_read|audit_scope|text_ {
   
}
public|v_audit_event_read|severity|text_ {
   
}
public|v_audit_event_read|approved_at|timestamp with time zone_ {
   
}
public|v_audit_event_read|task_name|text_ {
   
}
public|v_audit_event_read|reason_code|text_ {
   
}
public|v_audit_event_read|approval_required|boolean_ {
   
}
public|v_audit_event_read|business_domain|text_ {
   
}
public|v_audit_event_read|recorded_at|timestamp with time zone_ {
   
}
public|v_audit_event_read|approved_by|uuid_ {
   
}
public|v_audit_event_read|audit_event_id|bigint_ {
   
}
public|v_audit_kpi_summary|last_occurred_at|timestamp with time zone_ {
   
}
public|v_audit_kpi_summary|business_domain|text_ {
   
}
public|v_audit_kpi_summary|quarantined_count|bigint_ {
   
}
public|v_audit_kpi_summary|severity|text_ {
   
}
public|v_audit_kpi_summary|audit_scope|text_ {
   
}
public|v_audit_kpi_summary|event_count|bigint_ {
   
}
public|v_audit_kpi_summary|auto_fixed_count|bigint_ {
   
}
public|v_audit_kpi_summary|company_id|uuid_ {
   
}
public|v_audit_kpi_weekly|event_count|bigint_ {
   
}
public|v_audit_kpi_weekly|severity|text_ {
   
}
public|v_audit_kpi_weekly|business_domain|text_ {
   
}
public|v_audit_kpi_weekly|week|timestamp with time zone_ {
   
}
public|v_audit_kpi_weekly|company_id|uuid_ {
   
}
public|v_audit_ng_event_read|context|jsonb_ {
   
}
public|v_audit_ng_event_read|severity|text_ {
   
}
public|v_audit_ng_event_read|approved_at|timestamp with time zone_ {
   
}
public|v_audit_ng_event_read|business_domain|text_ {
   
}
public|v_audit_ng_event_read|phase|text_ {
   
}
public|v_audit_ng_event_read|approval_required|boolean_ {
   
}
public|v_audit_ng_event_read|audit_scope|text_ {
   
}
public|v_audit_ng_event_read|occurred_at|timestamp with time zone_ {
   
}
public|v_audit_ng_event_read|ng_event_id|bigint_ {
   
}
public|v_audit_ng_event_read|auto_fixed|boolean_ {
   
}
public|v_audit_ng_event_read|reason_code|text_ {
   
}
public|v_audit_ng_event_read|quarantined|boolean_ {
   
}
public|v_audit_ng_event_read|event_key|text_ {
   
}
public|v_audit_ng_event_read|retry_count|integer_ {
   
}
public|v_audit_ng_event_read|task_name|text_ {
   
}
public|v_audit_ng_event_read|company_id|uuid_ {
   
}
public|v_audit_ng_event_read|approved_by|uuid_ {
   
}
public|v_core_audit_trail|entity_type|text_ {
   
}
public|v_core_audit_trail|performed_by|uuid_ {
   
}
public|v_core_audit_trail|company_id|uuid_ {
   
}
public|v_core_audit_trail|detail|jsonb_ {
   
}
public|v_core_audit_trail|performed_at|timestamp with time zone_ {
   
}
public|v_core_audit_trail|action_category|text_ {
   
}
public|v_core_audit_trail|action|text_ {
   
}
public|v_core_audit_trail|audit_trail_id|bigint_ {
   
}
public|v_core_audit_trail|entity_id|text_ {
   
}
public|v_core_company|created_at|timestamp with time zone_ {
   
}
public|v_core_company|timezone|text_ {
   
}
public|v_core_company|company_code|text_ {
   
}
public|v_core_company|company_id|uuid_ {
   
}
public|v_core_company|currency_code|text_ {
   
}
public|v_core_company|is_active|boolean_ {
   
}
public|v_core_company|updated_at|timestamp with time zone_ {
   
}
public|v_core_company|company_name|text_ {
   
}
public|v_core_company_license|purchased_at|timestamp with time zone_ {
   
}
public|v_core_company_license|company_id|uuid_ {
   
}
public|v_core_company_license|is_active|boolean_ {
   
}
public|v_core_company_license|company_license_id|bigint_ {
   
}
public|v_core_company_license|license_code|text_ {
   
}
public|v_core_company_license|expires_at|timestamp with time zone_ {
   
}
public|v_core_company_permission|created_at|timestamp with time zone_ {
   
}
public|v_core_company_permission|company_permission_id|bigint_ {
   
}
public|v_core_company_permission|enabled|boolean_ {
   
}
public|v_core_company_permission|company_id|uuid_ {
   
}
public|v_core_company_permission|permission_code|text_ {
   
}
public|v_core_journal_source_link|source_type|text_ {
   
}
public|v_core_journal_source_link|journal_source_link_id|bigint_ {
   
}
public|v_core_journal_source_link|source_id|text_ {
   
}
public|v_core_journal_source_link|journal_id|bigint_ {
   
}
public|v_core_journal_source_link|created_at|timestamp with time zone_ {
   
}
public|v_core_payment_term|term_name|text_ {
   
}
public|v_core_payment_term|is_active|boolean_ {
   
}
public|v_core_payment_term|term_code|text_ {
   
}
public|v_core_payment_term|description|text_ {
   
}
public|v_core_payment_term|payment_offset_month|integer_ {
   
}
public|v_core_payment_term|payment_day|integer_ {
   
}
public|v_core_payment_term|payment_term_id|bigint_ {
   
}
public|v_core_payment_term|closing_day|integer_ {
   
}
public|v_core_posting_profile|description|text_ {
   
}
public|v_core_posting_profile|source_type|text_ {
   
}
public|v_core_posting_profile|debit_account_id|bigint_ {
   
}
public|v_core_posting_profile|is_active|boolean_ {
   
}
public|v_core_posting_profile|credit_account_id|bigint_ {
   
}
public|v_core_posting_profile|company_id|uuid_ {
   
}
public|v_core_posting_profile|posting_profile_id|bigint_ {
   
}
public|v_core_posting_profile|profile_code|text_ {
   
}
public|v_core_status_history|entity_type|text_ {
   
}
public|v_core_status_history|entity_id|text_ {
   
}
public|v_core_status_history|status_history_id|bigint_ {
   
}
public|v_core_status_history|changed_by|uuid_ {
   
}
public|v_core_status_history|from_status_code|text_ {
   
}
public|v_core_status_history|changed_at|timestamp with time zone_ {
   
}
public|v_core_status_history|reason|text_ {
   
}
public|v_core_status_history|to_status_code|text_ {
   
}
public|v_core_status_history|company_id|uuid_ {
   
}
public|v_finance_bank_account|company_id|uuid_ {
   
}
public|v_finance_bank_account|account_number|text_ {
   
}
public|v_finance_bank_account|branch_name|text_ {
   
}
public|v_finance_bank_account|account_name|text_ {
   
}
public|v_finance_bank_account|currency_code|text_ {
   
}
public|v_finance_bank_account|bank_account_id|bigint_ {
   
}
public|v_finance_bank_account|account_type|text_ {
   
}
public|v_finance_bank_account|bank_name|text_ {
   
}
public|v_finance_bank_account|is_active|boolean_ {
   
}
public|v_finance_bank_statement_line|credit_amount|numeric_ {
   
}
public|v_finance_bank_statement_line|line_no|integer_ {
   
}
public|v_finance_bank_statement_line|bank_statement_line_id|bigint_ {
   
}
public|v_finance_bank_statement_line|balance_amount|numeric_ {
   
}
public|v_finance_bank_statement_line|debit_amount|numeric_ {
   
}
public|v_finance_bank_statement_line|transaction_date|date_ {
   
}
public|v_finance_bank_statement_line|bank_statement_id|bigint_ {
   
}
public|v_finance_bank_statement_line|description|text_ {
   
}
public|v_finance_payment|payment_id|bigint_ {
   
}
public|v_finance_payment|bank_account_id|bigint_ {
   
}
public|v_finance_payment|partner_type|text_ {
   
}
public|v_finance_payment|amount|numeric_ {
   
}
public|v_finance_payment|payment_date|date_ {
   
}
public|v_finance_payment|company_id|uuid_ {
   
}
public|v_finance_payment|payment_type|text_ {
   
}
public|v_finance_payment|partner_id|bigint_ {
   
}
public|v_finance_payment|created_at|timestamp with time zone_ {
   
}
public|v_finance_payment|status_code|text_ {
   
}
public|v_finance_payment_allocation|payment_allocation_id|bigint_ {
   
}
public|v_finance_payment_allocation|allocated_at|timestamp with time zone_ {
   
}
public|v_finance_payment_allocation|source_id|bigint_ {
   
}
public|v_finance_payment_allocation|source_type|text_ {
   
}
public|v_finance_payment_allocation|payment_id|bigint_ {
   
}
public|v_finance_payment_allocation|allocated_amount|numeric_ {
   
}
public|v_hr_attendance_log|work_minutes|integer_ {
   
}
public|v_hr_attendance_log|company_id|uuid_ {
   
}
public|v_hr_attendance_log|clock_out|timestamp with time zone_ {
   
}
public|v_hr_attendance_log|clock_in|timestamp with time zone_ {
   
}
public|v_hr_attendance_log|work_date|date_ {
   
}
public|v_hr_attendance_log|employee_id|bigint_ {
   
}
public|v_hr_attendance_log|attendance_log_id|bigint_ {
   
}
public|v_hr_employee|is_active|boolean_ {
   
}
public|v_hr_employee|position_id|bigint_ {
   
}
public|v_hr_employee|employee_code|text_ {
   
}
public|v_hr_employee|company_id|uuid_ {
   
}
public|v_hr_employee|employee_id|bigint_ {
   
}
public|v_hr_employee|department_id|bigint_ {
   
}
public|v_hr_employee|employee_name|text_ {
   
}
public|v_hr_employee|hired_date|date_ {
   
}
public|v_hr_employment_contract|company_id|uuid_ {
   
}
public|v_hr_employment_contract|base_salary|numeric_ {
   
}
public|v_hr_employment_contract|end_date|date_ {
   
}
public|v_hr_employment_contract|employee_id|bigint_ {
   
}
public|v_hr_employment_contract|start_date|date_ {
   
}
public|v_hr_employment_contract|employment_contract_id|bigint_ {
   
}
public|v_hr_employment_contract|employment_type|text_ {
   
}
public|v_hr_employment_contract|created_at|timestamp with time zone_ {
   
}
public|v_hr_leave_request|end_date|date_ {
   
}
public|v_hr_leave_request|approved_by|uuid_ {
   
}
public|v_hr_leave_request|company_id|uuid_ {
   
}
public|v_hr_leave_request|status_code|text_ {
   
}
public|v_hr_leave_request|employee_id|bigint_ {
   
}
public|v_hr_leave_request|start_date|date_ {
   
}
public|v_hr_leave_request|leave_request_id|bigint_ {
   
}
public|v_hr_leave_request|leave_type_code|text_ {
   
}
public|v_hr_leave_request|created_at|timestamp with time zone_ {
   
}
public|v_hr_payroll_run|payroll_run_id|bigint_ {
   
}
public|v_hr_payroll_run|created_at|timestamp with time zone_ {
   
}
public|v_hr_payroll_run|pay_month|date_ {
   
}
public|v_hr_payroll_run|company_id|uuid_ {
   
}
public|v_hr_payroll_run|status_code|text_ {
   
}
public|v_hr_payroll_slip|payroll_run_id|bigint_ {
   
}
public|v_hr_payroll_slip|employee_id|bigint_ {
   
}
public|v_hr_payroll_slip|gross_pay|numeric_ {
   
}
public|v_hr_payroll_slip|created_at|timestamp with time zone_ {
   
}
public|v_hr_payroll_slip|payroll_slip_id|bigint_ {
   
}
public|v_hr_payroll_slip|net_pay|numeric_ {
   
}
public|v_inventory_change_history_read|performed_at|timestamp with time zone_ {
   
}
public|v_inventory_change_history_read|audit_trail_id|bigint_ {
   
}
public|v_inventory_change_history_read|action|text_ {
   
}
public|v_inventory_change_history_read|detail|jsonb_ {
   
}
public|v_inventory_change_history_read|entity_type|text_ {
   
}
public|v_inventory_change_history_read|entity_id|text_ {
   
}
public|v_inventory_change_history_read|performed_by|uuid_ {
   
}
public|v_inventory_change_history_read|company_id|uuid_ {
   
}
public|v_inventory_change_history_read|action_category|text_ {
   
}
public|v_inventory_event_read|created_at|timestamp with time zone_ {
   
}
public|v_inventory_event_read|event_id|uuid_ {
   
}
public|v_inventory_event_read|company_id|uuid_ {
   
}
public|v_inventory_event_read|item_id|uuid_ {
   
}
public|v_inventory_event_read|source_ref|text_ {
   
}
public|v_inventory_event_read|event_date|timestamp with time zone_ {
   
}
public|v_inventory_event_read|quantity|numeric_ {
   
}
public|v_inventory_event_read|event_type|text_ {
   
}
public|v_inventory_out_event_read|item_id|uuid_ {
   
}
public|v_inventory_out_event_read|created_at|timestamp with time zone_ {
   
}
public|v_inventory_out_event_read|source_ref|text_ {
   
}
public|v_inventory_out_event_read|company_id|uuid_ {
   
}
public|v_inventory_out_event_read|event_id|uuid_ {
   
}
public|v_inventory_out_event_read|event_date|timestamp with time zone_ {
   
}
public|v_inventory_out_event_read|quantity|numeric_ {
   
}
public|v_manufacturing_manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint_ {
   
}
public|v_manufacturing_manufacturing_cost_snapshot|work_order_id|bigint_ {
   
}
public|v_manufacturing_manufacturing_cost_snapshot|company_id|uuid_ {
   
}
public|v_manufacturing_manufacturing_cost_snapshot|snapshot_at|timestamp with time zone_ {
   
}
public|v_manufacturing_manufacturing_cost_snapshot|total_cost|numeric_ {
   
}
public|v_manufacturing_mps_run|run_at|timestamp with time zone_ {
   
}
public|v_manufacturing_mps_run|company_id|uuid_ {
   
}
public|v_manufacturing_mps_run|mps_run_id|bigint_ {
   
}
public|v_manufacturing_mps_run|run_type|text_ {
   
}
public|v_manufacturing_mrp_allocation|source_id|text_ {
   
}
public|v_manufacturing_mrp_allocation|qty_allocated|numeric_ {
   
}
public|v_manufacturing_mrp_allocation|mrp_requirement_id|bigint_ {
   
}
public|v_manufacturing_mrp_allocation|mrp_allocation_id|bigint_ {
   
}
public|v_manufacturing_mrp_allocation|source_type|text_ {
   
}
public|v_manufacturing_mrp_run|run_at|timestamp with time zone_ {
   
}
public|v_manufacturing_mrp_run|run_type|text_ {
   
}
public|v_manufacturing_mrp_run|company_id|uuid_ {
   
}
public|v_manufacturing_mrp_run|mrp_run_id|bigint_ {
   
}
public|v_manufacturing_routing_operation|std_time_minutes|numeric_ {
   
}
public|v_manufacturing_routing_operation|routing_operation_id|bigint_ {
   
}
public|v_manufacturing_routing_operation|process_id|bigint_ {
   
}
public|v_manufacturing_routing_operation|operation_no|integer_ {
   
}
public|v_manufacturing_routing_operation|routing_id|bigint_ {
   
}
public|v_manufacturing_yield_metric|yield_metric_id|bigint_ {
   
}
public|v_manufacturing_yield_metric|process_id|bigint_ {
   
}
public|v_manufacturing_yield_metric|metric_date|date_ {
   
}
public|v_manufacturing_yield_metric|company_id|uuid_ {
   
}
public|v_manufacturing_yield_metric|yield_rate|numeric_ {
   
}
public|v_ng_daily_trend|company_id|uuid_ {
   
}
public|v_ng_daily_trend|event_count|bigint_ {
   
}
public|v_ng_daily_trend|day|timestamp with time zone_ {
   
}
public|v_ng_daily_trend|severity|text_ {
   
}
public|v_ng_event|severity|text_ {
   
}
public|v_ng_event|phase|text_ {
   
}
public|v_ng_event|reason_code|text_ {
   
}
public|v_ng_event|auto_fixed|boolean_ {
   
}
public|v_ng_event|approved_at|timestamp with time zone_ {
   
}
public|v_ng_event|retry_count|integer_ {
   
}
public|v_ng_event|quarantined|boolean_ {
   
}
public|v_ng_event|ng_event_id|bigint_ {
   
}
public|v_ng_event|business_domain|text_ {
   
}
public|v_ng_event|event_key|text_ {
   
}
public|v_ng_event|task_name|text_ {
   
}
public|v_ng_event|approved_by|uuid_ {
   
}
public|v_ng_event|audit_scope|text_ {
   
}
public|v_ng_event|context|jsonb_ {
   
}
public|v_ng_event|occurred_at|timestamp with time zone_ {
   
}
public|v_ng_event|company_id|uuid_ {
   
}
public|v_ng_event|approval_required|boolean_ {
   
}
public|v_ng_event_list|auto_fixed|boolean_ {
   
}
public|v_ng_event_list|occurred_at|timestamp with time zone_ {
   
}
public|v_ng_event_list|business_domain|text_ {
   
}
public|v_ng_event_list|reason_code|text_ {
   
}
public|v_ng_event_list|ng_event_id|bigint_ {
   
}
public|v_ng_event_list|task_name|text_ {
   
}
public|v_ng_event_list|approved_at|timestamp with time zone_ {
   
}
public|v_ng_event_list|event_key|text_ {
   
}
public|v_ng_event_list|audit_scope|text_ {
   
}
public|v_ng_event_list|retry_count|integer_ {
   
}
public|v_ng_event_list|phase|text_ {
   
}
public|v_ng_event_list|quarantined|boolean_ {
   
}
public|v_ng_event_list|severity|text_ {
   
}
public|v_ng_event_list|approval_required|boolean_ {
   
}
public|v_ng_event_list|company_id|uuid_ {
   
}
public|v_ng_reason_stats|event_count|bigint_ {
   
}
public|v_ng_reason_stats|severity|text_ {
   
}
public|v_ng_reason_stats|company_id|uuid_ {
   
}
public|v_ng_reason_stats|reason_code|text_ {
   
}
public|v_ops_backup_log_read|backup_id|uuid_ {
   
}
public|v_ops_backup_log_read|executed_at|timestamp with time zone_ {
   
}
public|v_ops_backup_log_read|status|text_ {
   
}
public|v_ops_backup_log_read|backup_type|text_ {
   
}
public|v_ops_backup_log_read|location|text_ {
   
}
public|v_ops_healthcheck_log_read|inet_server_addr|inet_ {
   
}
public|v_ops_healthcheck_log_read|status|text_ {
   
}
public|v_ops_healthcheck_log_read|inet_server_port|integer_ {
   
}
public|v_ops_healthcheck_log_read|ssl_on|boolean_ {
   
}
public|v_ops_healthcheck_log_read|healthcheck_id|bigint_ {
   
}
public|v_ops_healthcheck_log_read|db_version|text_ {
   
}
public|v_ops_healthcheck_log_read|run_id|text_ {
   
}
public|v_ops_healthcheck_log_read|created_at|timestamp with time zone_ {
   
}
public|v_ops_healthcheck_log_read|error_text|text_ {
   
}
public|v_ops_job_execution_log_read|job_execution_id|uuid_ {
   
}
public|v_ops_job_execution_log_read|job_name|text_ {
   
}
public|v_ops_job_execution_log_read|started_at|timestamp with time zone_ {
   
}
public|v_ops_job_execution_log_read|can_retry|boolean_ {
   
}
public|v_ops_job_execution_log_read|detail|jsonb_ {
   
}
public|v_ops_job_execution_log_read|company_id|uuid_ {
   
}
public|v_ops_job_execution_log_read|retry_count|integer_ {
   
}
public|v_ops_job_execution_log_read|last_error|text_ {
   
}
public|v_ops_job_execution_log_read|status|text_ {
   
}
public|v_ops_job_execution_log_read|ended_at|timestamp with time zone_ {
   
}
public|v_ops_job_execution_log_read|created_at|timestamp with time zone_ {
   
}
public|v_ops_run_log_read|run_id|text_ {
   
}
public|v_ops_run_log_read|detail|jsonb_ {
   
}
public|v_ops_run_log_read|status|text_ {
   
}
public|v_ops_run_log_read|run_log_id|bigint_ {
   
}
public|v_ops_run_log_read|runner|text_ {
   
}
public|v_ops_run_log_read|phase|text_ {
   
}
public|v_ops_run_log_read|created_at|timestamp with time zone_ {
   
}
public|v_order_status_list|status|text_ {
   
}
public|v_order_status_list|customer_code|text_ {
   
}
public|v_order_status_list|created_at|timestamp with time zone_ {
   
}
public|v_order_status_list|customer_ref|bigint_ {
   
}
public|v_order_status_list|order_no|text_ {
   
}
public|v_order_status_list|shipped_qty_total|numeric_ {
   
}
public|v_order_status_list|ordered_qty_total|numeric_ {
   
}
public|v_order_status_list|company_id|uuid_ {
   
}
public|v_order_status_list|customer_name|text_ {
   
}
public|v_order_status_list|invoiced_qty_total|numeric_ {
   
}
public|v_policy_update_candidate|event_key|text_ {
   
}
public|v_policy_update_candidate|reason_code|text_ {
   
}
public|v_policy_update_candidate|business_domain|text_ {
   
}
public|v_policy_update_candidate|last_occurred_at|timestamp with time zone_ {
   
}
public|v_policy_update_candidate|ng_count|bigint_ {
   
}
public|v_purchase_purchase_invoice|supplier_id|bigint_ {
   
}
public|v_purchase_purchase_invoice|purchase_invoice_id|bigint_ {
   
}
public|v_purchase_purchase_invoice|status_code|text_ {
   
}
public|v_purchase_purchase_invoice|invoice_no|text_ {
   
}
public|v_purchase_purchase_invoice|invoice_date|date_ {
   
}
public|v_purchase_purchase_invoice|total_amount|numeric_ {
   
}
public|v_purchase_purchase_invoice|created_at|timestamp with time zone_ {
   
}
public|v_purchase_purchase_invoice|company_id|uuid_ {
   
}
public|v_purchase_purchase_quotation|quotation_date|date_ {
   
}
public|v_purchase_purchase_quotation|quotation_no|text_ {
   
}
public|v_purchase_purchase_quotation|purchase_quotation_id|bigint_ {
   
}
public|v_purchase_purchase_quotation|supplier_id|bigint_ {
   
}
public|v_purchase_purchase_quotation|created_at|timestamp with time zone_ {
   
}
public|v_purchase_purchase_quotation|company_id|uuid_ {
   
}
public|v_purchase_purchase_quotation|status_code|text_ {
   
}
public|v_purchase_purchase_requisition|created_at|timestamp with time zone_ {
   
}
public|v_purchase_purchase_requisition|company_id|uuid_ {
   
}
public|v_purchase_purchase_requisition|requisition_date|date_ {
   
}
public|v_purchase_purchase_requisition|purchase_requisition_id|bigint_ {
   
}
public|v_purchase_purchase_requisition|status_code|text_ {
   
}
public|v_purchase_purchase_requisition|requester_id|uuid_ {
   
}
public|v_purchase_purchase_requisition|requisition_no|text_ {
   
}
public|v_purchase_purchase_three_way_match|receipt_detail_id|bigint_ {
   
}
public|v_purchase_purchase_three_way_match|purchase_invoice_detail_id|bigint_ {
   
}
public|v_purchase_purchase_three_way_match|purchase_three_way_match_id|bigint_ {
   
}
public|v_purchase_purchase_three_way_match|company_id|uuid_ {
   
}
public|v_purchase_purchase_three_way_match|matched_at|timestamp with time zone_ {
   
}
public|v_purchase_purchase_three_way_match|status_code|text_ {
   
}
public|v_purchase_purchase_three_way_match|purchase_order_detail_id|bigint_ {
   
}
public|v_purchase_supplier_address|country_code|text_ {
   
}
public|v_purchase_supplier_address|address_line1|text_ {
   
}
public|v_purchase_supplier_address|city|text_ {
   
}
public|v_purchase_supplier_address|address_type|text_ {
   
}
public|v_purchase_supplier_address|supplier_address_id|bigint_ {
   
}
public|v_purchase_supplier_address|postal_code|text_ {
   
}
public|v_purchase_supplier_address|supplier_id|bigint_ {
   
}
public|v_purchase_supplier_address|created_at|timestamp with time zone_ {
   
}
public|v_purchase_supplier_address|address_line2|text_ {
   
}
public|v_purchase_supplier_address|prefecture|text_ {
   
}
public|v_purchase_supplier_address|is_default|boolean_ {
   
}
public|v_purchase_supplier_contact|email|text_ {
   
}
public|v_purchase_supplier_contact|supplier_contact_id|bigint_ {
   
}
public|v_purchase_supplier_contact|mobile|text_ {
   
}
public|v_purchase_supplier_contact|is_primary|boolean_ {
   
}
public|v_purchase_supplier_contact|department_name|text_ {
   
}
public|v_purchase_supplier_contact|supplier_id|bigint_ {
   
}
public|v_purchase_supplier_contact|contact_name|text_ {
   
}
public|v_purchase_supplier_contact|phone|text_ {
   
}
public|v_purchase_supplier_contact|created_at|timestamp with time zone_ {
   
}
public|v_purchase_supplier_contact|is_active|boolean_ {
   
}
public|v_purchase_supplier_payment_term|payment_method_code|text_ {
   
}
public|v_purchase_supplier_payment_term|is_active|boolean_ {
   
}
public|v_purchase_supplier_payment_term|payment_term_id|bigint_ {
   
}
public|v_purchase_supplier_payment_term|valid_to|date_ {
   
}
public|v_purchase_supplier_payment_term|supplier_id|bigint_ {
   
}
public|v_purchase_supplier_payment_term|valid_from|date_ {
   
}
public|v_purchase_supplier_payment_term|supplier_payment_term_id|bigint_ {
   
}
public|v_rls_table_status|has_company_id|boolean_ {
   
}
public|v_rls_table_status|table_name|name_ {
   
}
public|v_rls_table_status|rls_enabled|boolean_ {
   
}
public|v_rls_table_status|has_company_policy|boolean_ {
   
}
public|v_rls_table_status|rls_forced|boolean_ {
   
}
public|v_rls_table_status|schema_name|name_ {
   
}
public|v_rls_table_status|has_admin_bypass|boolean_ {
   
}
public|v_rls_table_status|category|text_ {
   
}
public|v_sales_billing_detail_read|item_id|uuid_ {
   
}
public|v_sales_billing_detail_read|billing_detail_id|bigint_ {
   
}
public|v_sales_billing_detail_read|billing_id|bigint_ {
   
}
public|v_sales_billing_detail_read|qty|numeric_ {
   
}
public|v_sales_billing_detail_read|amount|numeric_ {
   
}
public|v_sales_customer|credit_limit|numeric_ {
   
}
public|v_sales_customer|company_id|uuid_ {
   
}
public|v_sales_customer|customer_code|text_ {
   
}
public|v_sales_customer|is_active|boolean_ {
   
}
public|v_sales_customer|payment_term|text_ {
   
}
public|v_sales_customer|shipping_address|text_ {
   
}
public|v_sales_customer|customer_id|bigint_ {
   
}
public|v_sales_customer|billing_address|text_ {
   
}
public|v_sales_customer|customer_name|text_ {
   
}
public|v_sales_customer|created_at|timestamp with time zone_ {
   
}
public|v_sales_customer_address|address_line2|text_ {
   
}
public|v_sales_customer_address|address_line1|text_ {
   
}
public|v_sales_customer_address|city|text_ {
   
}
public|v_sales_customer_address|prefecture|text_ {
   
}
public|v_sales_customer_address|customer_id|bigint_ {
   
}
public|v_sales_customer_address|postal_code|text_ {
   
}
public|v_sales_customer_address|customer_address_id|bigint_ {
   
}
public|v_sales_customer_address|address_type|text_ {
   
}
public|v_sales_customer_address|created_at|timestamp with time zone_ {
   
}
public|v_sales_customer_address|is_default|boolean_ {
   
}
public|v_sales_customer_address|country_code|text_ {
   
}
public|v_sales_customer_contact|customer_id|bigint_ {
   
}
public|v_sales_customer_contact|customer_contact_id|bigint_ {
   
}
public|v_sales_customer_contact|email|text_ {
   
}
public|v_sales_customer_contact|contact_name|text_ {
   
}
public|v_sales_customer_contact|phone|text_ {
   
}
public|v_sales_customer_contact|is_active|boolean_ {
   
}
public|v_sales_customer_contact|is_primary|boolean_ {
   
}
public|v_sales_customer_contact|created_at|timestamp with time zone_ {
   
}
public|v_sales_customer_contact|mobile|text_ {
   
}
public|v_sales_customer_contact|department_name|text_ {
   
}
public|v_sales_customer_payment_term|valid_from|date_ {
   
}
public|v_sales_customer_payment_term|customer_id|bigint_ {
   
}
public|v_sales_customer_payment_term|valid_to|date_ {
   
}
public|v_sales_customer_payment_term|payment_method_code|text_ {
   
}
public|v_sales_customer_payment_term|is_active|boolean_ {
   
}
public|v_sales_customer_payment_term|payment_term_id|bigint_ {
   
}
public|v_sales_customer_payment_term|customer_payment_term_id|bigint_ {
   
}
public|v_sales_invoice_pdf|file_path|text_ {
   
}
public|v_sales_invoice_pdf|created_at|timestamp with time zone_ {
   
}
public|v_sales_invoice_pdf|invoice_pdf_id|bigint_ {
   
}
public|v_sales_invoice_pdf|billing_id|bigint_ {
   
}
public|v_sales_invoice_pdf|company_id|uuid_ {
   
}
public|v_sales_item|item_id|uuid_ {
   
}
public|v_sales_item|item_code|text_ {
   
}
public|v_sales_item|item_name|text_ {
   
}
public|v_sales_item_category|parent_category_id|bigint_ {
   
}
public|v_sales_item_category|category_level|integer_ {
   
}
public|v_sales_item_category|category_name|text_ {
   
}
public|v_sales_item_category|category_code|text_ {
   
}
public|v_sales_item_category|item_category_id|bigint_ {
   
}
public|v_sales_item_category|company_id|uuid_ {
   
}
public|v_sales_item_uom|item_id|uuid_ {
   
}
public|v_sales_item_uom|uom|text_ {
   
}
public|v_sales_order_detail_read|shipped_qty|numeric_ {
   
}
public|v_sales_order_detail_read|ordered_qty|numeric_ {
   
}
public|v_sales_order_detail_read|item_id|uuid_ {
   
}
public|v_sales_order_detail_read|shipping_status|text_ {
   
}
public|v_sales_order_detail_read|order_id|bigint_ {
   
}
public|v_sales_order_detail_read|order_detail_id|bigint_ {
   
}
public|v_sales_order_header_read|order_id|bigint_ {
   
}
public|v_sales_order_header_read|created_at|timestamp with time zone_ {
   
}
public|v_sales_order_header_read|created_by|uuid_ {
   
}
public|v_sales_order_header_read|status_code|text_ {
   
}
public|v_sales_order_header_read|order_date|date_ {
   
}
public|v_sales_order_header_read|order_no|text_ {
   
}
public|v_sales_order_header_read|company_id|uuid_ {
   
}
public|v_sales_order_header_read|customer_id|bigint_ {
   
}
public|v_sales_order_header_read|remarks|text_ {
   
}
public|v_sales_sales_quotation|created_by|uuid_ {
   
}
public|v_sales_sales_quotation|customer_id|bigint_ {
   
}
public|v_sales_sales_quotation|status_code|text_ {
   
}
public|v_sales_sales_quotation|sales_quotation_id|bigint_ {
   
}
public|v_sales_sales_quotation|quotation_date|date_ {
   
}
public|v_sales_sales_quotation|quotation_no|text_ {
   
}
public|v_sales_sales_quotation|company_id|uuid_ {
   
}
public|v_sales_sales_quotation|created_at|timestamp with time zone_ {
   
}
public|v_sales_shipping_detail_read|company_id|uuid_ {
   
}
public|v_sales_shipping_detail_read|item_id|uuid_ {
   
}
public|v_sales_shipping_detail_read|shipped_qty|numeric_ {
   
}
public|v_sales_shipping_detail_read|shipping_detail_id|uuid_ {
   
}
public|v_sales_shipping_detail_read|shipping_id|bigint_ {
   
}
public|v_sales_shipping_detail_read|created_at|timestamp with time zone_ {
   
}
public|v_sales_shipping_detail_read|shipped_date|date_ {
   
}
public|v_stock_out_of_stock_alert|stock_qty|numeric_ {
   
}
public|v_stock_out_of_stock_alert|shortage_status|text_ {
   
}
public|v_stock_out_of_stock_alert|company_id|uuid_ {
   
}
public|v_stock_out_of_stock_alert|item_id|uuid_ {
   
}
public|yield_metric|metric_date|date_ {
   
}
public|yield_metric|yield_metric_id|bigint_ {
   
}
public|yield_metric|process_id|bigint_ {
   
}
public|yield_metric|company_id|uuid_ {
   
}
public|yield_metric|yield_rate|numeric_ {
   
}
purchase|purchase_invoice|created_at|timestamp with time zone_ {
   
}
purchase|purchase_invoice|invoice_no|text_ {
   
}
purchase|purchase_invoice|supplier_id|bigint_ {
   
}
purchase|purchase_invoice|company_id|uuid_ {
   
}
purchase|purchase_invoice|total_amount|numeric_ {
   
}
purchase|purchase_invoice|invoice_date|date_ {
   
}
purchase|purchase_invoice|purchase_invoice_id|bigint_ {
   
}
purchase|purchase_invoice|status_code|text_ {
   
}
purchase|purchase_invoice_detail|item_id|uuid_ {
   
}
purchase|purchase_invoice_detail|amount|numeric_ {
   
}
purchase|purchase_invoice_detail|qty|numeric_ {
   
}
purchase|purchase_invoice_detail|line_no|integer_ {
   
}
purchase|purchase_invoice_detail|invoice_id|bigint_ {
   
}
purchase|purchase_invoice_detail|purchase_invoice_detail_id|bigint_ {
   
}
purchase|purchase_order_detail|expected_date|date_ {
   
}
purchase|purchase_order_detail|expected_qty|numeric_ {
   
}
purchase|purchase_order_detail|company_id|uuid_ {
   
}
purchase|purchase_order_detail|item_id|uuid_ {
   
}
purchase|purchase_order_detail|purchase_order_detail_id|uuid_ {
   
}
purchase|purchase_order_detail|created_at|timestamp with time zone_ {
   
}
purchase|purchase_order_header|supplier_id|bigint_ {
   
}
purchase|purchase_order_header|created_at|timestamp with time zone_ {
   
}
purchase|purchase_order_header|purchase_order_no|text_ {
   
}
purchase|purchase_order_header|status_code|text_ {
   
}
purchase|purchase_order_header|created_by|uuid_ {
   
}
purchase|purchase_order_header|purchase_order_id|bigint_ {
   
}
purchase|purchase_order_header|company_id|uuid_ {
   
}
purchase|purchase_order_header|order_date|date_ {
   
}
purchase|purchase_quotation|supplier_id|bigint_ {
   
}
purchase|purchase_quotation|status_code|text_ {
   
}
purchase|purchase_quotation|purchase_quotation_id|bigint_ {
   
}
purchase|purchase_quotation|quotation_date|date_ {
   
}
purchase|purchase_quotation|company_id|uuid_ {
   
}
purchase|purchase_quotation|quotation_no|text_ {
   
}
purchase|purchase_quotation|created_at|timestamp with time zone_ {
   
}
purchase|purchase_quotation_detail|line_no|integer_ {
   
}
purchase|purchase_quotation_detail|purchase_quotation_detail_id|bigint_ {
   
}
purchase|purchase_quotation_detail|unit_price|numeric_ {
   
}
purchase|purchase_quotation_detail|quotation_id|bigint_ {
   
}
purchase|purchase_quotation_detail|qty|numeric_ {
   
}
purchase|purchase_quotation_detail|item_id|uuid_ {
   
}
purchase|purchase_receipt|purchase_order_id|bigint_ {
   
}
purchase|purchase_receipt|warehouse_id|bigint_ {
   
}
purchase|purchase_receipt|receipt_date|date_ {
   
}
purchase|purchase_receipt|created_at|timestamp with time zone_ {
   
}
purchase|purchase_receipt|company_id|uuid_ {
   
}
purchase|purchase_receipt|status_code|text_ {
   
}
purchase|purchase_receipt|receipt_id|bigint_ {
   
}
purchase|purchase_receipt_detail|receipt_date|timestamp with time zone_ {
   
}
purchase|purchase_receipt_detail|receipt_qty|numeric_ {
   
}
purchase|purchase_receipt_detail|item_id|uuid_ {
   
}
purchase|purchase_receipt_detail|purchase_receipt_detail_id|uuid_ {
   
}
purchase|purchase_receipt_detail|source_order_detail_id|uuid_ {
   
}
purchase|purchase_receipt_detail|created_at|timestamp with time zone_ {
   
}
purchase|purchase_receipt_detail|company_id|uuid_ {
   
}
purchase|purchase_requisition|company_id|uuid_ {
   
}
purchase|purchase_requisition|requester_id|uuid_ {
   
}
purchase|purchase_requisition|requisition_no|text_ {
   
}
purchase|purchase_requisition|requisition_date|date_ {
   
}
purchase|purchase_requisition|purchase_requisition_id|bigint_ {
   
}
purchase|purchase_requisition|status_code|text_ {
   
}
purchase|purchase_requisition|created_at|timestamp with time zone_ {
   
}
purchase|purchase_requisition_detail|required_date|date_ {
   
}
purchase|purchase_requisition_detail|qty|numeric_ {
   
}
purchase|purchase_requisition_detail|purchase_requisition_detail_id|bigint_ {
   
}
purchase|purchase_requisition_detail|line_no|integer_ {
   
}
purchase|purchase_requisition_detail|item_id|uuid_ {
   
}
purchase|purchase_requisition_detail|requisition_id|bigint_ {
   
}
purchase|purchase_three_way_match|matched_at|timestamp with time zone_ {
   
}
purchase|purchase_three_way_match|purchase_invoice_detail_id|bigint_ {
   
}
purchase|purchase_three_way_match|purchase_three_way_match_id|bigint_ {
   
}
purchase|purchase_three_way_match|status_code|text_ {
   
}
purchase|purchase_three_way_match|purchase_order_detail_id|bigint_ {
   
}
purchase|purchase_three_way_match|company_id|uuid_ {
   
}
purchase|purchase_three_way_match|receipt_detail_id|bigint_ {
   
}
purchase|supplier_address|supplier_id|bigint_ {
   
}
purchase|supplier_address|country_code|text_ {
   
}
purchase|supplier_address|address_type|text_ {
   
}
purchase|supplier_address|postal_code|text_ {
   
}
purchase|supplier_address|city|text_ {
   
}
purchase|supplier_address|created_at|timestamp with time zone_ {
   
}
purchase|supplier_address|address_line2|text_ {
   
}
purchase|supplier_address|supplier_address_id|bigint_ {
   
}
purchase|supplier_address|prefecture|text_ {
   
}
purchase|supplier_address|is_default|boolean_ {
   
}
purchase|supplier_address|address_line1|text_ {
   
}
purchase|supplier_contact|mobile|text_ {
   
}
purchase|supplier_contact|supplier_id|bigint_ {
   
}
purchase|supplier_contact|is_active|boolean_ {
   
}
purchase|supplier_contact|department_name|text_ {
   
}
purchase|supplier_contact|phone|text_ {
   
}
purchase|supplier_contact|supplier_contact_id|bigint_ {
   
}
purchase|supplier_contact|created_at|timestamp with time zone_ {
   
}
purchase|supplier_contact|email|text_ {
   
}
purchase|supplier_contact|is_primary|boolean_ {
   
}
purchase|supplier_contact|contact_name|text_ {
   
}
purchase|supplier_item_price|supplier_id|bigint_ {
   
}
purchase|supplier_item_price|supplier_item_price_id|bigint_ {
   
}
purchase|supplier_item_price|item_id|uuid_ {
   
}
purchase|supplier_item_price|price|numeric_ {
   
}
purchase|supplier_master|supplier_name|text_ {
   
}
purchase|supplier_master|tax_handling|text_ {
   
}
purchase|supplier_master|is_active|boolean_ {
   
}
purchase|supplier_master|supplier_code|text_ {
   
}
purchase|supplier_master|company_id|uuid_ {
   
}
purchase|supplier_master|created_at|timestamp with time zone_ {
   
}
purchase|supplier_master|supplier_id|bigint_ {
   
}
purchase|supplier_payment_term|valid_to|date_ {
   
}
purchase|supplier_payment_term|supplier_payment_term_id|bigint_ {
   
}
purchase|supplier_payment_term|is_active|boolean_ {
   
}
purchase|supplier_payment_term|payment_term_id|bigint_ {
   
}
purchase|supplier_payment_term|payment_method_code|text_ {
   
}
purchase|supplier_payment_term|supplier_id|bigint_ {
   
}
purchase|supplier_payment_term|valid_from|date_ {
   
}
purchase|system_control|control_key|text_ {
   
}
purchase|system_control|updated_at|timestamp with time zone_ {
   
}
purchase|system_control|control_value|text_ {
   
}
purchase|v_change_history|company_id|uuid_ {
   
}
purchase|v_change_history|entity_id|text_ {
   
}
purchase|v_change_history|performed_at|timestamp with time zone_ {
   
}
purchase|v_change_history|performed_by|uuid_ {
   
}
purchase|v_change_history|audit_trail_id|bigint_ {
   
}
purchase|v_change_history|action|text_ {
   
}
purchase|v_change_history|detail|jsonb_ {
   
}
purchase|v_change_history|entity_type|text_ {
   
}
purchase|v_change_history|action_category|text_ {
   
}
purchase|v_purchase_invoice_detail|line_no|integer_ {
   
}
purchase|v_purchase_invoice_detail|invoice_id|bigint_ {
   
}
purchase|v_purchase_invoice_detail|amount|numeric_ {
   
}
purchase|v_purchase_invoice_detail|item_id|uuid_ {
   
}
purchase|v_purchase_invoice_detail|purchase_invoice_detail_id|bigint_ {
   
}
purchase|v_purchase_invoice_detail|qty|numeric_ {
   
}
purchase|v_purchase_order_detail|expected_date|date_ {
   
}
purchase|v_purchase_order_detail|purchase_order_detail_id|uuid_ {
   
}
purchase|v_purchase_order_detail|created_at|timestamp with time zone_ {
   
}
purchase|v_purchase_order_detail|item_id|uuid_ {
   
}
purchase|v_purchase_order_detail|company_id|uuid_ {
   
}
purchase|v_purchase_order_detail|expected_qty|numeric_ {
   
}
purchase|v_purchase_receipt_detail|source_order_detail_id|uuid_ {
   
}
purchase|v_purchase_receipt_detail|created_at|timestamp with time zone_ {
   
}
purchase|v_purchase_receipt_detail|item_id|uuid_ {
   
}
purchase|v_purchase_receipt_detail|company_id|uuid_ {
   
}
purchase|v_purchase_receipt_detail|receipt_date|timestamp with time zone_ {
   
}
purchase|v_purchase_receipt_detail|receipt_qty|numeric_ {
   
}
purchase|v_purchase_receipt_detail|purchase_receipt_detail_id|uuid_ {
   
}
purchase|v_supplier_item_price|supplier_id|bigint_ {
   
}
purchase|v_supplier_item_price|price|numeric_ {
   
}
purchase|v_supplier_item_price|item_id|uuid_ {
   
}
purchase|v_supplier_item_price|supplier_item_price_id|bigint_ {
   
}
realtime|messages|id|uuid_ {
   
}
realtime|messages|extension|text_ {
   
}
realtime|messages|event|text_ {
   
}
realtime|messages|updated_at|timestamp without time zone_ {
   
}
realtime|messages|topic|text_ {
   
}
realtime|messages|inserted_at|timestamp without time zone_ {
   
}
realtime|messages|payload|jsonb_ {
   
}
realtime|messages|private|boolean_ {
   
}
realtime|schema_migrations|version|bigint_ {
   
}
realtime|schema_migrations|inserted_at|timestamp without time zone_ {
   
}
realtime|subscription|filters|ARRAY_ {
   
}
realtime|subscription|created_at|timestamp without time zone_ {
   
}
realtime|subscription|action_filter|text_ {
   
}
realtime|subscription|claims|jsonb_ {
   
}
realtime|subscription|entity|regclass_ {
   
}
realtime|subscription|claims_role|regrole_ {
   
}
realtime|subscription|subscription_id|uuid_ {
   
}
realtime|subscription|id|bigint_ {
   
}
sales|billing_detail|billing_detail_id|bigint_ {
   
}
sales|billing_detail|amount|numeric_ {
   
}
sales|billing_detail|billing_id|bigint_ {
   
}
sales|billing_detail|item_id|uuid_ {
   
}
sales|billing_detail|qty|numeric_ {
   
}
sales|billing_header|status_code|text_ {
   
}
sales|billing_header|created_by|uuid_ {
   
}
sales|billing_header|company_id|uuid_ {
   
}
sales|billing_header|created_at|timestamp with time zone_ {
   
}
sales|billing_header|customer_id|bigint_ {
   
}
sales|billing_header|billing_no|text_ {
   
}
sales|billing_header|billing_date|date_ {
   
}
sales|billing_header|total_amount|numeric_ {
   
}
sales|billing_header|billing_id|bigint_ {
   
}
sales|billing_header|original_billing_id|bigint_ {
   
}
sales|customer|created_at|timestamp with time zone_ {
   
}
sales|customer|billing_address|text_ {
   
}
sales|customer|shipping_address|text_ {
   
}
sales|customer|customer_id|bigint_ {
   
}
sales|customer|customer_name|text_ {
   
}
sales|customer|customer_code|text_ {
   
}
sales|customer|company_id|uuid_ {
   
}
sales|customer|credit_limit|numeric_ {
   
}
sales|customer|is_active|boolean_ {
   
}
sales|customer|payment_term|text_ {
   
}
sales|customer_address|prefecture|text_ {
   
}
sales|customer_address|postal_code|text_ {
   
}
sales|customer_address|address_line1|text_ {
   
}
sales|customer_address|city|text_ {
   
}
sales|customer_address|customer_address_id|bigint_ {
   
}
sales|customer_address|is_default|boolean_ {
   
}
sales|customer_address|address_line2|text_ {
   
}
sales|customer_address|country_code|text_ {
   
}
sales|customer_address|address_type|text_ {
   
}
sales|customer_address|customer_id|bigint_ {
   
}
sales|customer_address|created_at|timestamp with time zone_ {
   
}
sales|customer_contact|department_name|text_ {
   
}
sales|customer_contact|created_at|timestamp with time zone_ {
   
}
sales|customer_contact|contact_name|text_ {
   
}
sales|customer_contact|mobile|text_ {
   
}
sales|customer_contact|is_active|boolean_ {
   
}
sales|customer_contact|phone|text_ {
   
}
sales|customer_contact|customer_contact_id|bigint_ {
   
}
sales|customer_contact|customer_id|bigint_ {
   
}
sales|customer_contact|email|text_ {
   
}
sales|customer_contact|is_primary|boolean_ {
   
}
sales|customer_payment_term|valid_to|date_ {
   
}
sales|customer_payment_term|customer_payment_term_id|bigint_ {
   
}
sales|customer_payment_term|customer_id|bigint_ {
   
}
sales|customer_payment_term|is_active|boolean_ {
   
}
sales|customer_payment_term|valid_from|date_ {
   
}
sales|customer_payment_term|payment_method_code|text_ {
   
}
sales|customer_payment_term|payment_term_id|bigint_ {
   
}
sales|invoice_pdf|company_id|uuid_ {
   
}
sales|invoice_pdf|billing_id|bigint_ {
   
}
sales|invoice_pdf|file_path|text_ {
   
}
sales|invoice_pdf|created_at|timestamp with time zone_ {
   
}
sales|invoice_pdf|invoice_pdf_id|bigint_ {
   
}
sales|item|item_name|text_ {
   
}
sales|item|item_code|text_ {
   
}
sales|item|item_id|uuid_ {
   
}
sales|item|created_at|timestamp with time zone_ {
   
}
sales|item_category|item_category_id|bigint_ {
   
}
sales|item_category|category_name|text_ {
   
}
sales|item_category|category_code|text_ {
   
}
sales|item_category|company_id|uuid_ {
   
}
sales|item_category|category_level|integer_ {
   
}
sales|item_category|parent_category_id|bigint_ {
   
}
sales|item_price_master|price|numeric_ {
   
}
sales|item_price_master|item_id|uuid_ {
   
}
sales|item_price_master|item_price_master_id|bigint_ {
   
}
sales|item_price_master|effective_from|date_ {
   
}
sales|item_uom|item_uom_id|bigint_ {
   
}
sales|item_uom|item_id|uuid_ {
   
}
sales|item_uom|uom|text_ {
   
}
sales|order_detail|shipped_qty|numeric_ {
   
}
sales|order_detail|order_detail_id|bigint_ {
   
}
sales|order_detail|ordered_qty|numeric_ {
   
}
sales|order_detail|item_id|uuid_ {
   
}
sales|order_detail|shipping_status|text_ {
   
}
sales|order_detail|order_id|bigint_ {
   
}
sales|order_header|created_by|uuid_ {
   
}
sales|order_header|order_date|date_ {
   
}
sales|order_header|order_id|bigint_ {
   
}
sales|order_header|customer_id|bigint_ {
   
}
sales|order_header|order_no|text_ {
   
}
sales|order_header|company_id|uuid_ {
   
}
sales|order_header|remarks|text_ {
   
}
sales|order_header|status_code|text_ {
   
}
sales|order_header|created_at|timestamp with time zone_ {
   
}
sales|price_history|item_id|uuid_ {
   
}
sales|price_history|created_at|timestamp with time zone_ {
   
}
sales|price_history|price|numeric_ {
   
}
sales|price_history|price_history_id|uuid_ {
   
}
sales|price_history|effective_date|date_ {
   
}
sales|price_history|company_id|uuid_ {
   
}
sales|quotation_order_link|quotation_id|bigint_ {
   
}
sales|quotation_order_link|converted_by|uuid_ {
   
}
sales|quotation_order_link|company_id|uuid_ {
   
}
sales|quotation_order_link|converted_at|timestamp with time zone_ {
   
}
sales|quotation_order_link|quotation_order_link_id|bigint_ {
   
}
sales|quotation_order_link|order_id|bigint_ {
   
}
sales|quotation_order_link|created_at|timestamp with time zone_ {
   
}
sales|return_detail|item_id|uuid_ {
   
}
sales|return_detail|return_id|bigint_ {
   
}
sales|return_detail|return_detail_id|bigint_ {
   
}
sales|return_detail|qty|numeric_ {
   
}
sales|return_header|status_code|text_ {
   
}
sales|return_header|return_no|text_ {
   
}
sales|return_header|shipping_id|bigint_ {
   
}
sales|return_header|billing_id|bigint_ {
   
}
sales|return_header|created_at|timestamp with time zone_ {
   
}
sales|return_header|company_id|uuid_ {
   
}
sales|return_header|return_date|date_ {
   
}
sales|return_header|created_by|uuid_ {
   
}
sales|return_header|return_id|bigint_ {
   
}
sales|sale_event|event_date|timestamp with time zone_ {
   
}
sales|sale_event|item_id|uuid_ {
   
}
sales|sale_event|sale_event_type|text_ {
   
}
sales|sale_event|company_id|uuid_ {
   
}
sales|sale_event|reason|text_ {
   
}
sales|sale_event|created_at|timestamp with time zone_ {
   
}
sales|sale_event|sale_event_id|uuid_ {
   
}
sales|sales_quotation|sales_quotation_id|bigint_ {
   
}
sales|sales_quotation|created_by|uuid_ {
   
}
sales|sales_quotation|quotation_no|text_ {
   
}
sales|sales_quotation|quotation_date|date_ {
   
}
sales|sales_quotation|created_at|timestamp with time zone_ {
   
}
sales|sales_quotation|company_id|uuid_ {
   
}
sales|sales_quotation|status_code|text_ {
   
}
sales|sales_quotation|customer_id|bigint_ {
   
}
sales|sales_quotation_detail|item_id|uuid_ {
   
}
sales|sales_quotation_detail|line_no|integer_ {
   
}
sales|sales_quotation_detail|sales_quotation_detail_id|bigint_ {
   
}
sales|sales_quotation_detail|qty|numeric_ {
   
}
sales|sales_quotation_detail|quotation_id|bigint_ {
   
}
sales|sales_quotation_detail|unit_price|numeric_ {
   
}
sales|shipping_detail|shipping_detail_id|uuid_ {
   
}
sales|shipping_detail|created_at|timestamp with time zone_ {
   
}
sales|shipping_detail|shipping_id|bigint_ {
   
}
sales|shipping_detail|shipped_qty|numeric_ {
   
}
sales|shipping_detail|company_id|uuid_ {
   
}
sales|shipping_detail|shipped_date|date_ {
   
}
sales|shipping_detail|item_id|uuid_ {
   
}
sales|shipping_header|shipping_no|text_ {
   
}
sales|shipping_header|created_by|uuid_ {
   
}
sales|shipping_header|shipping_fee|numeric_ {
   
}
sales|shipping_header|order_id|bigint_ {
   
}
sales|shipping_header|shipping_date|date_ {
   
}
sales|shipping_header|company_id|uuid_ {
   
}
sales|shipping_header|shipping_id|bigint_ {
   
}
sales|shipping_header|status_code|text_ {
   
}
sales|shipping_header|created_at|timestamp with time zone_ {
   
}
sales|shipping_revision|created_at|timestamp with time zone_ {
   
}
sales|shipping_revision|shipping_revision_id|bigint_ {
   
}
sales|shipping_revision|approved_by|uuid_ {
   
}
sales|shipping_revision|reason|text_ {
   
}
sales|shipping_revision|after_unit_price|numeric_ {
   
}
sales|shipping_revision|company_id|uuid_ {
   
}
sales|shipping_revision|revised_by|uuid_ {
   
}
sales|shipping_revision|approved_at|timestamp with time zone_ {
   
}
sales|shipping_revision|revised_at|timestamp with time zone_ {
   
}
sales|shipping_revision|after_qty|numeric_ {
   
}
sales|shipping_revision|revision_no|integer_ {
   
}
sales|shipping_revision|before_unit_price|numeric_ {
   
}
sales|shipping_revision|shipping_id|bigint_ {
   
}
sales|shipping_revision|before_qty|numeric_ {
   
}
sales|system_control|control_key|text_ {
   
}
sales|system_control|control_value|text_ {
   
}
sales|system_control|updated_at|timestamp with time zone_ {
   
}
sales|v_change_history|audit_trail_id|bigint_ {
   
}
sales|v_change_history|performed_by|uuid_ {
   
}
sales|v_change_history|entity_id|text_ {
   
}
sales|v_change_history|performed_at|timestamp with time zone_ {
   
}
sales|v_change_history|company_id|uuid_ {
   
}
sales|v_change_history|action|text_ {
   
}
sales|v_change_history|action_category|text_ {
   
}
sales|v_change_history|detail|jsonb_ {
   
}
sales|v_change_history|entity_type|text_ {
   
}
sales|v_order_detail_shipping_status|shipping_status|text_ {
   
}
sales|v_order_detail_shipping_status|item_id|uuid_ {
   
}
sales|v_order_detail_shipping_status|order_id|bigint_ {
   
}
sales|v_order_detail_shipping_status|order_detail_id|bigint_ {
   
}
sales|v_order_detail_shipping_status|ordered_qty|numeric_ {
   
}
sales|v_order_detail_shipping_status|shipped_qty|numeric_ {
   
}
sales|v_order_header_read|created_at|timestamp with time zone_ {
   
}
sales|v_order_header_read|created_by|uuid_ {
   
}
sales|v_order_header_read|status_code|text_ {
   
}
sales|v_order_header_read|remarks|text_ {
   
}
sales|v_order_header_read|customer_id|bigint_ {
   
}
sales|v_order_header_read|order_date|date_ {
   
}
sales|v_order_header_read|company_id|uuid_ {
   
}
sales|v_order_header_read|order_id|bigint_ {
   
}
sales|v_order_header_read|order_no|text_ {
   
}
sales|v_sales_billing_detail|billing_detail_id|bigint_ {
   
}
sales|v_sales_billing_detail|billing_id|bigint_ {
   
}
sales|v_sales_billing_detail|item_id|uuid_ {
   
}
sales|v_sales_billing_detail|qty|numeric_ {
   
}
sales|v_sales_billing_detail|amount|numeric_ {
   
}
sales|v_sales_order_detail|shipped_qty|numeric_ {
   
}
sales|v_sales_order_detail|shipping_status|text_ {
   
}
sales|v_sales_order_detail|order_id|bigint_ {
   
}
sales|v_sales_order_detail|item_id|uuid_ {
   
}
sales|v_sales_order_detail|order_detail_id|bigint_ {
   
}
sales|v_sales_order_detail|ordered_qty|numeric_ {
   
}
sales|v_sales_return_detail|item_id|uuid_ {
   
}
sales|v_sales_return_detail|qty|numeric_ {
   
}
sales|v_sales_return_detail|return_id|bigint_ {
   
}
sales|v_sales_return_detail|return_detail_id|bigint_ {
   
}
sales|v_sales_shipping_detail|shipped_qty|numeric_ {
   
}
sales|v_sales_shipping_detail|company_id|uuid_ {
   
}
sales|v_sales_shipping_detail|shipping_detail_id|uuid_ {
   
}
sales|v_sales_shipping_detail|shipped_date|date_ {
   
}
sales|v_sales_shipping_detail|shipping_id|bigint_ {
   
}
sales|v_sales_shipping_detail|created_at|timestamp with time zone_ {
   
}
sales|v_sales_shipping_detail|item_id|uuid_ {
   
}
shipping|confirmed_event|quantity|numeric_ {
   
}
shipping|confirmed_event|confirmed_event_id|uuid_ {
   
}
shipping|confirmed_event|created_at|timestamp with time zone_ {
   
}
shipping|confirmed_event|item_id|uuid_ {
   
}
shipping|confirmed_event|company_id|uuid_ {
   
}
shipping|confirmed_event|order_id|bigint_ {
   
}
shipping|confirmed_event|approval_request_id|uuid_ {
   
}
shipping|confirmed_event|confirmed_at|timestamp with time zone_ {
   
}
shipping|shipment_line|item_id|uuid_ {
   
}
shipping|shipment_line|quantity|numeric_ {
   
}
shipping|shipment_line|approval_request_id|uuid_ {
   
}
shipping|shipment_line|order_id|bigint_ {
   
}
shipping|shipment_line|company_id|uuid_ {
   
}
shipping|shipment_line|shipped_at|timestamp with time zone_ {
   
}
shipping|shipment_line|created_at|timestamp with time zone_ {
   
}
shipping|shipment_line|shipment_line_id|uuid_ {
   
}
staging|item_register_buffer|company_id|uuid_ {
   
}
staging|item_register_buffer|content_name|text_ {
   
}
staging|item_register_buffer|uom_id|text_ {
   
}
staging|item_register_buffer|item_type|text_ {
   
}
staging|item_register_buffer|category_s|text_ {
   
}
staging|item_register_buffer|item_name|text_ {
   
}
staging|item_register_buffer|loaded_at|timestamp with time zone_ {
   
}
staging|item_register_buffer|category_l|text_ {
   
}
staging|item_register_buffer|item_class|text_ {
   
}
staging|item_register_buffer|item_id|uuid_ {
   
}
staging|item_register_buffer|category_m|text_ {
   
}
staging|item_status_buffer|target_status|text_ {
   
}
staging|item_status_buffer|company_id|uuid_ {
   
}
staging|item_status_buffer|item_id|uuid_ {
   
}
staging|item_status_buffer|loaded_at|timestamp with time zone_ {
   
}
staging|price_revision_buffer|item_id|uuid_ {
   
}
staging|price_revision_buffer|effective_date|date_ {
   
}
staging|price_revision_buffer|new_price|numeric_ {
   
}
staging|price_revision_buffer|loaded_at|timestamp with time zone_ {
   
}
staging|price_revision_buffer|company_id|uuid_ {
   
}
storage|buckets|avif_autodetection|boolean_ {
   
}
storage|buckets|created_at|timestamp with time zone_ {
   
}
storage|buckets|file_size_limit|bigint_ {
   
}
storage|buckets|allowed_mime_types|ARRAY_ {
   
}
storage|buckets|name|text_ {
   
}
storage|buckets|owner|uuid_ {
   
}
storage|buckets|type|USER-DEFINED_ {
   
}
storage|buckets|updated_at|timestamp with time zone_ {
   
}
storage|buckets|owner_id|text_ {
   
}
storage|buckets|id|text_ {
   
}
storage|buckets|public|boolean_ {
   
}
storage|buckets_analytics|id|uuid_ {
   
}
storage|buckets_analytics|deleted_at|timestamp with time zone_ {
   
}
storage|buckets_analytics|created_at|timestamp with time zone_ {
   
}
storage|buckets_analytics|name|text_ {
   
}
storage|buckets_analytics|updated_at|timestamp with time zone_ {
   
}
storage|buckets_analytics|format|text_ {
   
}
storage|buckets_analytics|type|USER-DEFINED_ {
   
}
storage|buckets_vectors|created_at|timestamp with time zone_ {
   
}
storage|buckets_vectors|type|USER-DEFINED_ {
   
}
storage|buckets_vectors|updated_at|timestamp with time zone_ {
   
}
storage|buckets_vectors|id|text_ {
   
}
storage|migrations|id|integer_ {
   
}
storage|migrations|hash|character varying_ {
   
}
storage|migrations|name|character varying_ {
   
}
storage|migrations|executed_at|timestamp without time zone_ {
   
}
storage|objects|owner_id|text_ {
   
}
storage|objects|id|uuid_ {
   
}
storage|objects|user_metadata|jsonb_ {
   
}
storage|objects|path_tokens|ARRAY_ {
   
}
storage|objects|bucket_id|text_ {
   
}
storage|objects|created_at|timestamp with time zone_ {
   
}
storage|objects|updated_at|timestamp with time zone_ {
   
}
storage|objects|version|text_ {
   
}
storage|objects|owner|uuid_ {
   
}
storage|objects|name|text_ {
   
}
storage|objects|metadata|jsonb_ {
   
}
storage|objects|last_accessed_at|timestamp with time zone_ {
   
}
storage|s3_multipart_uploads|in_progress_size|bigint_ {
   
}
storage|s3_multipart_uploads|key|text_ {
   
}
storage|s3_multipart_uploads|created_at|timestamp with time zone_ {
   
}
storage|s3_multipart_uploads|upload_signature|text_ {
   
}
storage|s3_multipart_uploads|owner_id|text_ {
   
}
storage|s3_multipart_uploads|user_metadata|jsonb_ {
   
}
storage|s3_multipart_uploads|bucket_id|text_ {
   
}
storage|s3_multipart_uploads|id|text_ {
   
}
storage|s3_multipart_uploads|version|text_ {
   
}
storage|s3_multipart_uploads_parts|key|text_ {
   
}
storage|s3_multipart_uploads_parts|etag|text_ {
   
}
storage|s3_multipart_uploads_parts|created_at|timestamp with time zone_ {
   
}
storage|s3_multipart_uploads_parts|id|uuid_ {
   
}
storage|s3_multipart_uploads_parts|bucket_id|text_ {
   
}
storage|s3_multipart_uploads_parts|owner_id|text_ {
   
}
storage|s3_multipart_uploads_parts|upload_id|text_ {
   
}
storage|s3_multipart_uploads_parts|part_number|integer_ {
   
}
storage|s3_multipart_uploads_parts|size|bigint_ {
   
}
storage|s3_multipart_uploads_parts|version|text_ {
   
}
storage|vector_indexes|id|text_ {
   
}
storage|vector_indexes|created_at|timestamp with time zone_ {
   
}
storage|vector_indexes|updated_at|timestamp with time zone_ {
   
}
storage|vector_indexes|dimension|integer_ {
   
}
storage|vector_indexes|name|text_ {
   
}
storage|vector_indexes|data_type|text_ {
   
}
storage|vector_indexes|bucket_id|text_ {
   
}
storage|vector_indexes|distance_metric|text_ {
   
}
storage|vector_indexes|metadata_configuration|jsonb_ {
   
}
system|action_approval_map|action_code|text_ {
   
}
system|action_approval_map|approval_flow_code|text_ {
   
}
system|action_approval_map|function_code|text_ {
   
}
system|ai_agent|agent_name|text_ {
   
}
system|ai_agent|created_at|timestamp with time zone_ {
   
}
system|ai_agent|agent_role|text_ {
   
}
system|ai_agent|agent_code|text_ {
   
}
system|ai_agent|is_active|boolean_ {
   
}
system|ai_signal|status|text_ {
   
}
system|ai_signal|payload|jsonb_ {
   
}
system|ai_signal|signal_type|text_ {
   
}
system|ai_signal|signal_id|bigint_ {
   
}
system|ai_signal|created_at|timestamp with time zone_ {
   
}
system|ai_task|priority|integer_ {
   
}
system|ai_task|status|text_ {
   
}
system|ai_task|error_text|text_ {
   
}
system|ai_task|task_type|text_ {
   
}
system|ai_task|requested_at|timestamp with time zone_ {
   
}
system|ai_task|requested_by|uuid_ {
   
}
system|ai_task|result_json|jsonb_ {
   
}
system|ai_task|agent_code|text_ {
   
}
system|ai_task|task_id|bigint_ {
   
}
system|ai_task|completed_at|timestamp with time zone_ {
   
}
system|ai_task|started_at|timestamp with time zone_ {
   
}
system|ai_task|input_json|jsonb_ {
   
}
system|ai_task_run|created_at|timestamp with time zone_ {
   
}
system|ai_task_run|run_status|text_ {
   
}
system|ai_task_run|note|text_ {
   
}
system|ai_task_run|run_id|bigint_ {
   
}
system|ai_task_run|task_id|bigint_ {
   
}
system|approval_action_log|action_by|uuid_ {
   
}
system|approval_action_log|step_no|integer_ {
   
}
system|approval_action_log|action_at|timestamp with time zone_ {
   
}
system|approval_action_log|approval_action_id|bigint_ {
   
}
system|approval_action_log|comment|text_ {
   
}
system|approval_action_log|approval_request_id|bigint_ {
   
}
system|approval_action_log|action|text_ {
   
}
system|approval_exec_map|approval_flow_code|text_ {
   
}
system|approval_exec_map|worker_tag|text_ {
   
}
system|approval_exec_map|command_code|text_ {
   
}
system|approval_finalize_rule|finalize_status|text_ {
   
}
system|approval_finalize_rule|function_code|text_ {
   
}
system|approval_flow_def|function_code|text_ {
   
}
system|approval_flow_def|module_code|text_ {
   
}
system|approval_flow_def|approval_flow_code|text_ {
   
}
system|approval_flow_def|is_active|boolean_ {
   
}
system|approval_flow_def|flow_name|text_ {
   
}
system|approval_flow_def|allow_direct|boolean_ {
   
}
system|approval_request|requested_by|uuid_ {
   
}
system|approval_request|function_code|text_ {
   
}
system|approval_request|approval_flow_code|text_ {
   
}
system|approval_request|requested_at|timestamp with time zone_ {
   
}
system|approval_request|approval_request_id|bigint_ {
   
}
system|approval_request|business_table|text_ {
   
}
system|approval_request|approval_status|text_ {
   
}
system|approval_request|current_step|integer_ {
   
}
system|approval_request|business_id|bigint_ {
   
}
system|approval_request|approved_at|timestamp with time zone_ {
   
}
system|approval_step_def|step_no|integer_ {
   
}
system|approval_step_def|step_name|text_ {
   
}
system|approval_step_def|approval_flow_code|text_ {
   
}
system|business_finalize_event|generates_document|boolean_ {
   
}
system|business_finalize_event|requires_approval|boolean_ {
   
}
system|business_finalize_event|sends_document|boolean_ {
   
}
system|business_finalize_event|function_code|text_ {
   
}
system|business_ops_map|generate_pdf|boolean_ {
   
}
system|business_ops_map|function_code|text_ {
   
}
system|business_ops_map|document_type_code|text_ {
   
}
system|business_ops_map|auto_send|boolean_ {
   
}
system|db_session|started_at|timestamp with time zone_ {
   
}
system|db_session|session_id|uuid_ {
   
}
system|db_session|ended_by|uuid_ {
   
}
system|db_session|client_info|text_ {
   
}
system|db_session|ended_at|timestamp with time zone_ {
   
}
system|db_session|started_by|uuid_ {
   
}
system|db_session|user_id|uuid_ {
   
}
system|exec_command|template_vars|jsonb_ {
   
}
system|exec_command|requires_approval|boolean_ {
   
}
system|exec_command|run_as|text_ {
   
}
system|exec_command|created_by|uuid_ {
   
}
system|exec_command|created_at|timestamp with time zone_ {
   
}
system|exec_command|is_active|boolean_ {
   
}
system|exec_command|command_code|text_ {
   
}
system|exec_command|command_kind|text_ {
   
}
system|exec_command|command_text|text_ {
   
}
system|exec_command|description|text_ {
   
}
system|exec_command|updated_at|timestamp with time zone_ {
   
}
system|exec_run_request|picked_at|timestamp with time zone_ {
   
}
system|exec_run_request|requested_by|uuid_ {
   
}
system|exec_run_request|exit_code|integer_ {
   
}
system|exec_run_request|completed_at|timestamp with time zone_ {
   
}
system|exec_run_request|picked_by|uuid_ {
   
}
system|exec_run_request|status|text_ {
   
}
system|exec_run_request|stderr_text|text_ {
   
}
system|exec_run_request|worker_tag|text_ {
   
}
system|exec_run_request|request_id|bigint_ {
   
}
system|exec_run_request|stdout_text|text_ {
   
}
system|exec_run_request|command_code|text_ {
   
}
system|exec_run_request|requested_at|timestamp with time zone_ {
   
}
system|exec_run_request|priority|integer_ {
   
}
system|exec_run_request|args_json|jsonb_ {
   
}
system|exec_run_request|rendered_command|text_ {
   
}
system|function_def|function_name|text_ {
   
}
system|function_def|requires_approval|boolean_ {
   
}
system|function_def|function_code|text_ {
   
}
system|function_def|module_code|text_ {
   
}
system|function_def|allow_direct|boolean_ {
   
}
system|loop_autotune_rule|fail_ratio_threshold|numeric_ {
   
}
system|loop_autotune_rule|interval_min_sec|integer_ {
   
}
system|loop_autotune_rule|rule_id|bigint_ {
   
}
system|loop_autotune_rule|loop_code|text_ {
   
}
system|loop_autotune_rule|interval_max_sec|integer_ {
   
}
system|loop_autotune_rule|created_at|timestamp with time zone_ {
   
}
system|loop_autotune_rule|step_up_sec|integer_ {
   
}
system|loop_autotune_rule|step_down_sec|integer_ {
   
}
system|loop_autotune_rule|is_active|boolean_ {
   
}
system|loop_config|command_code|text_ {
   
}
system|loop_config|loop_code|text_ {
   
}
system|loop_config|jitter_sec|integer_ {
   
}
system|loop_config|updated_at|timestamp with time zone_ {
   
}
system|loop_config|next_run_at|timestamp with time zone_ {
   
}
system|loop_config|is_enabled|boolean_ {
   
}
system|loop_config|note|text_ {
   
}
system|loop_config|last_run_at|timestamp with time zone_ {
   
}
system|loop_config|interval_sec|integer_ {
   
}
system|loop_sla_stat|stat_id|bigint_ {
   
}
system|loop_sla_stat|window_start|timestamp with time zone_ {
   
}
system|loop_sla_stat|loop_code|text_ {
   
}
system|loop_sla_stat|fail_count|integer_ {
   
}
system|loop_sla_stat|window_end|timestamp with time zone_ {
   
}
system|loop_sla_stat|computed_at|timestamp with time zone_ {
   
}
system|loop_sla_stat|tick_count|integer_ {
   
}
system|loop_tick_log|created_at|timestamp with time zone_ {
   
}
system|loop_tick_log|tick_status|text_ {
   
}
system|loop_tick_log|loop_code|text_ {
   
}
system|loop_tick_log|tick_id|bigint_ {
   
}
system|loop_tick_log|note|text_ {
   
}
system|module_def|is_active|boolean_ {
   
}
system|module_def|module_code|text_ {
   
}
system|module_def|module_name|text_ {
   
}
system|notification_endpoint|channel_type|text_ {
   
}
system|notification_endpoint|endpoint_code|text_ {
   
}
system|notification_endpoint|destination|text_ {
   
}
system|notification_endpoint|is_active|boolean_ {
   
}
system|notification_endpoint|created_at|timestamp with time zone_ {
   
}
system|notification_subscription|event_type|text_ {
   
}
system|notification_subscription|is_active|boolean_ {
   
}
system|notification_subscription|endpoint_code|text_ {
   
}
system|operation_log|operated_at|timestamp with time zone_ {
   
}
system|operation_log|screen_code|text_ {
   
}
system|operation_log|session_id|uuid_ {
   
}
system|operation_log|error_message|text_ {
   
}
system|operation_log|operation_type|text_ {
   
}
system|operation_log|operation_status|text_ {
   
}
system|operation_log|module_code|text_ {
   
}
system|operation_log|operation_log_id|bigint_ {
   
}
system|operation_log|operated_by|uuid_ {
   
}
system|operation_log|function_code|text_ {
   
}
system|operation_log|role_code|text_ {
   
}
system|operation_log|target_table|text_ {
   
}
system|operation_log|target_id|text_ {
   
}
system|operation_type_def|operation_type|text_ {
   
}
system|operation_type_def|operation_name|text_ {
   
}
system|role_def|role_code|text_ {
   
}
system|role_def|is_active|boolean_ {
   
}
system|role_def|role_name|text_ {
   
}
system|role_screen_permission|can_view|boolean_ {
   
}
system|role_screen_permission|can_edit|boolean_ {
   
}
system|role_screen_permission|can_final|boolean_ {
   
}
system|role_screen_permission|screen_code|text_ {
   
}
system|role_screen_permission|can_approve|boolean_ {
   
}
system|role_screen_permission|role_code|text_ {
   
}
system|runtime_killswitch|reason|text_ {
   
}
system|runtime_killswitch|is_enabled|boolean_ {
   
}
system|runtime_killswitch|key|text_ {
   
}
system|runtime_killswitch|updated_at|timestamp with time zone_ {
   
}
system|screen_action_map|screen_code|text_ {
   
}
system|screen_action_map|requires_confirmation|boolean_ {
   
}
system|screen_action_map|action_code|text_ {
   
}
system|screen_action_map|target_table|text_ {
   
}
system|screen_action_map|requires_approval|boolean_ {
   
}
system|screen_master|screen_type|text_ {
   
}
system|screen_master|created_at|timestamp with time zone_ {
   
}
system|screen_master|module_code|text_ {
   
}
system|screen_master|sort_order|integer_ {
   
}
system|screen_master|screen_code|text_ {
   
}
system|screen_master|screen_name|text_ {
   
}
system|screen_master|function_code|text_ {
   
}
system|screen_rule|screen_type|text_ {
   
}
system|screen_rule|sort_order|integer_ {
   
}
system|v_business_ops_pipeline|auto_send|boolean_ {
   
}
system|v_business_ops_pipeline|function_code|text_ {
   
}
system|v_business_ops_pipeline|document_type_code|text_ {
   
}
system|v_business_ops_pipeline|sends_document|boolean_ {
   
}
system|v_business_ops_pipeline|generate_pdf|boolean_ {
   
}
system|v_business_ops_pipeline|generates_document|boolean_ {
   
}
system|v_business_ops_ready|document_type_code|text_ {
   
}
system|v_business_ops_ready|document_type_name|text_ {
   
}
system|v_business_ops_ready|generate_pdf|boolean_ {
   
}
system|v_business_ops_ready|function_code|text_ {
   
}
system|v_business_ops_ready|auto_send|boolean_ {
   
}
system|v_exec_commands|updated_at|timestamp with time zone_ {
   
}
system|v_exec_commands|command_code|text_ {
   
}
system|v_exec_commands|run_as|text_ {
   
}
system|v_exec_commands|description|text_ {
   
}
system|v_exec_commands|is_active|boolean_ {
   
}
system|v_exec_commands|requires_approval|boolean_ {
   
}
system|v_exec_run_recent|stdout_head|text_ {
   
}
system|v_exec_run_recent|requested_at|timestamp with time zone_ {
   
}
system|v_exec_run_recent|stderr_head|text_ {
   
}
system|v_exec_run_recent|request_id|bigint_ {
   
}
system|v_exec_run_recent|exit_code|integer_ {
   
}
system|v_exec_run_recent|picked_at|timestamp with time zone_ {
   
}
system|v_exec_run_recent|status|text_ {
   
}
system|v_exec_run_recent|completed_at|timestamp with time zone_ {
   
}
system|v_exec_run_recent|command_code|text_ {
   
}
system|v_exec_run_recent|priority|integer_ {
   
}
system|v_loop_configs|is_enabled|boolean_ {
   
}
system|v_loop_configs|interval_sec|integer_ {
   
}
system|v_loop_configs|updated_at|timestamp with time zone_ {
   
}
system|v_loop_configs|jitter_sec|integer_ {
   
}
system|v_loop_configs|last_run_at|timestamp with time zone_ {
   
}
system|v_loop_configs|next_run_at|timestamp with time zone_ {
   
}
system|v_loop_configs|command_code|text_ {
   
}
system|v_loop_configs|loop_code|text_ {
   
}
system|v_operation_log_audit|screen_name|text_ {
   
}
system|v_operation_log_audit|operation_type|text_ {
   
}
system|v_operation_log_audit|role_name|text_ {
   
}
system|v_operation_log_audit|function_code|text_ {
   
}
system|v_operation_log_audit|error_message|text_ {
   
}
system|v_operation_log_audit|module_code|text_ {
   
}
system|v_operation_log_audit|operation_status|text_ {
   
}
system|v_operation_log_audit|operated_at|timestamp with time zone_ {
   
}
system|v_operation_log_audit|target_table|text_ {
   
}
system|v_operation_log_audit|target_id|text_ {
   
}
system|v_operation_log_audit|operated_by|uuid_ {
   
}
tenant|company|company_id|uuid_ {
   
}
tenant|company|created_at|timestamp with time zone_ {
   
}
tenant|company|company_code|text_ {
   
}
tenant|company|company_name|text_ {
   
}
tenant|company|is_active|boolean_ {
   
}
tenant|company_license|license_code|text_ {
   
}
tenant|company_license|granted_at|timestamp with time zone_ {
   
}
tenant|company_license|is_enabled|boolean_ {
   
}
tenant|company_license|company_id|uuid_ {
   
}
tenant|license_master|license_code|text_ {
   
}
tenant|license_master|is_active|boolean_ {
   
}
tenant|license_master|company_id|uuid_ {
   
}
tenant|license_master|description|text_ {
   
}
vault|decrypted_secrets|created_at|timestamp with time zone_ {
   
}
vault|decrypted_secrets|key_id|uuid_ {
   
}
vault|decrypted_secrets|nonce|bytea_ {
   
}
vault|decrypted_secrets|decrypted_secret|text_ {
   
}
vault|decrypted_secrets|name|text_ {
   
}
vault|decrypted_secrets|description|text_ {
   
}
vault|decrypted_secrets|updated_at|timestamp with time zone_ {
   
}
vault|decrypted_secrets|id|uuid_ {
   
}
vault|decrypted_secrets|secret|text_ {
   
}
vault|secrets|description|text_ {
   
}
vault|secrets|updated_at|timestamp with time zone_ {
   
}
vault|secrets|name|text_ {
   
}
vault|secrets|nonce|bytea_ {
   
}
vault|secrets|secret|text_ {
   
}
vault|secrets|id|uuid_ {
   
}
vault|secrets|key_id|uuid_ {
   
}
vault|secrets|created_at|timestamp with time zone_ {
   
}
workflow|approval_request|approved_by|text_ {
   
}
workflow|approval_request|ref_schema|text_ {
   
}
workflow|approval_request|company_id|uuid_ {
   
}
workflow|approval_request|status|text_ {
   
}
workflow|approval_request|detail|jsonb_ {
   
}
workflow|approval_request|request_type|text_ {
   
}
workflow|approval_request|approval_request_id|bigint_ {
   
}
workflow|approval_request|title|text_ {
   
}
workflow|approval_request|decision_note|text_ {
   
}
workflow|approval_request|body|text_ {
   
}
workflow|approval_request|created_at|timestamp with time zone_ {
   
}
workflow|approval_request|decided_at|timestamp with time zone_ {
   
}
workflow|approval_request|ref_id|text_ {
   
}
workflow|approval_request|ref_entity|text_ {
   
}
workflow|approval_request|requested_by|text_ {
   
}
workflow|system_control|control_key|text_ {
   
}
workflow|system_control|updated_at|timestamp with time zone_ {
   
}
workflow|system_control|control_value|text_ {
   
}
workflow|v_pending_approvals|ref_entity|text_ {
   
}
workflow|v_pending_approvals|request_type|text_ {
   
}
workflow|v_pending_approvals|decided_at|timestamp with time zone_ {
   
}
workflow|v_pending_approvals|body|text_ {
   
}
workflow|v_pending_approvals|ref_schema|text_ {
   
}
workflow|v_pending_approvals|approval_request_id|bigint_ {
   
}
workflow|v_pending_approvals|status|text_ {
   
}
workflow|v_pending_approvals|decision_note|text_ {
   
}
workflow|v_pending_approvals|approved_by|text_ {
   
}
workflow|v_pending_approvals|title|text_ {
   
}
workflow|v_pending_approvals|company_id|uuid_ {
   
}
workflow|v_pending_approvals|requested_by|text_ {
   
}
workflow|v_pending_approvals|detail|jsonb_ {
   
}
workflow|v_pending_approvals|created_at|timestamp with time zone_ {
   
}
workflow|v_pending_approvals|ref_id|text_ {
   
}
```
