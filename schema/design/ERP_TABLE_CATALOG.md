# ==================================================
# ERP TABLE CATALOG (AUTO GENERATED)
# ==================================================

--------------------------------------------------
## accounting|account_dictionary|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|account_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|account_dictionary_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|account_dictionary|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|accounting_candidate_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|accounting_candidate|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|period_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|period_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|invoice_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|period_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|invoice_period_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|invoice_period|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|journal_candidate_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|revenue_bucket|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|credit_account|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|invoice_period_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_candidate|debit_account|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|source_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|source_event_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|source_view|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|draft_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|journal_draft_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|journal_draft|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|account_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|journal_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|send_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|fee_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|paper_send_fee_journal|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|revenue_bucket|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|target_fiscal_month|character.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|revenue_recognition_candidate_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|invoice_period_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|revenue_recognition_candidate|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|send_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|source_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|fee_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## accounting|v_paper_send_fee_posting|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent|version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|effective_from|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|policy_set_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_agent_policy_binding|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_confidence_state|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_confidence_state|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_confidence_state|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_confidence_state|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|confidence_before|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|exit_code|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|risk_after|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|mode|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|decision_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|risk_before|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|confidence_after|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|result|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_decision_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|eval_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|predicted_label|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|actual_label|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_eval_event|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|payload_normalized|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|last_http_status|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|next_retry_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|quarantined_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|quarantine_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_notification_event|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|policy_set_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|policy_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|policy_yaml|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_policy_set|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_risk_state|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_risk_state|risk|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_risk_state|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|ai_risk_state|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|approval_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|status|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|approval_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|eval_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|verdict|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|eval_result|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|verdict|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|feedback_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|feedback|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|notify_config|key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|notify_config|value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|notify_config|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|version|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|policy_yaml|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|policy_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy|self_improvable|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|last_seen_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|policy_set_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|metric|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|weight|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|policy_state|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_confidence_risk_history|risk|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_confidence_risk_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_confidence_risk_history|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_confidence_risk_history|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_confidence_risk_history|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|policy_set_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|effective_from|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|policy_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_effective_policy|policy_yaml|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|fp|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|recall_ng|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|total|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|fn|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|tn|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|precision_ng|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|bucket_day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_eval_metrics|tp|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|quarantined|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|total_runs|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|ng_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|ng_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|bucket|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|ng_streak_5|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_dashboard|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|ai_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|ng_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|ng_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|bucket|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|total_runs|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ai|v_sla_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|before_state|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|audit_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|action_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|after_state|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_apply_audit|applied_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|source_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|swept_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|source_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_event|ai_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|result_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|applied_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|applied_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|proposed_action|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|is_applied|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|processed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|summary_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|rollback_of|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|insight_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|target_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_insight_job|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|params|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|ai_job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|default_requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|risk_level|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_job_type_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_kill_switch|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_kill_switch|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_kill_switch|scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_module_manifest|module_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_module_manifest|summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_module_manifest|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_module_manifest|scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_module_manifest|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_rate_limit|cooldown_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_rate_limit|max_per_min|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_rate_limit|last_failed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|ai_rate_limit|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|comment|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|feedback_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|feedback_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|judgement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_feedback|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_job|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_llm_result|model_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_llm_result|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_llm_result|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_llm_result|judgement_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_ai_llm_result|llm_result_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|judgement_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|is_anomaly|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|judgement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_ai_judgement|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|window_end|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|matched_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|window_start|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|severity|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_event|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_notification|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|actions|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|severity_base|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|threshold_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|table_name_like|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|rule_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|severity_cap|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|window_seconds|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|audit_alert_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|metric_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|fact_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|metric_value|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|fact_metric|metric_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|notification_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|breach_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|threshold_seconds|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|p90_seconds|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_breach_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_definition|threshold_seconds|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_definition|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_definition|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_escalation_target|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_escalation_target|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_escalation_target|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|sla_escalation_target|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_daily_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_daily_summary|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_daily_summary|total_quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_daily_summary|event_cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|event_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|approval_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|draft_journal_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|source_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_draft_read|draft_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_kpi_daily|draft_cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_kpi_daily|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_journal_kpi_daily|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|candidate_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|event_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_accounting_pending_candidate|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|ai_job_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|policy_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|matched_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|severity|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|proposed_value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|window_start|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|policy_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|judgement_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|proposed_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|policy_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|is_anomaly|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_admin_alert_review|window_end|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_approval_opt_candidate|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_approval_opt_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_approval_opt_candidate|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_approval_opt_candidate|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats|false_positive_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats|false_positive_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats|feedback_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|severity|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|false_positive_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|false_positive_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|feedback_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_feedback_stats_ext|true_positive_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|target_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|result_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|proposed_action|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_actionable|insight_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|after_state|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|insight_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|before_state|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|audit_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|action_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|target_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|applied_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_applied|applied_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|target_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|insight_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|result_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|processed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_insight_outbox|company_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_stats|pending|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_stats|done|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_stats|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_stats|failed|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|risk_level|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|default_requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_job_type_master|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_module_manifest|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_module_manifest|module_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_module_manifest|summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_module_manifest|scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_object_inventory|schema_name|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_object_inventory|object_name|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_object_inventory|object_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_rule_suggest|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_rule_suggest|reject_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_sla_risk|p90_seconds|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ai_sla_risk|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_approved_request|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|oldest_detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_backlog|max_pending_hours|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_dashboard|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_dashboard|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_dashboard|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_decision_read|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|acted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|actor|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|approval_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_log_read|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|rationale|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|confidence_band|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|recommendation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|evidence_refs|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_recommendation_candidate|suggested_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|elapsed_hours|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|elapsed_hours|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_sla_breach|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|total_requests|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_approval_trend_daily|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_atp_candidate|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_atp_candidate|atp_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_atp_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_count|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_count|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_count|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_count|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_count|audit_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_summary|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_summary|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_summary|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_daily_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|avg_impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|time_bucket|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|max_impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|max_impact|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_dashboard_daily|avg_impact|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_export|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_reason_kpi|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_reason_kpi|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_reason_kpi|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_reason_kpi|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|total_changes|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|high_impact_changes|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|distinct_actors|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|deletes|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_summary_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_table_rank|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_table_rank|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_table_rank|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_top_impact|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_user_activity|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_user_activity|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_user_activity|last_activity|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_user_activity|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_audit_with_impact|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|source_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_event_read|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|evidence_refs|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|rationale|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|confidence_band|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|recommendation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_billing_recommendation_candidate|suggested_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_domain_sla|p90_seconds|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_domain_sla|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_domain_sla|p50_seconds|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_domain_sla|request_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_summary|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_summary|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_summary|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_summary|max_elapsed_hours|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_warning|stop_recommended|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_warning|has_sla_risk|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_warning|no_approved|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_warning|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_final_apply_check_warning|has_pending|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|sla_breach_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|today_requests|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|has_sla_breach|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|today_approved|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_human_gate_summary|has_pending|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_balance_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_balance_read|current_quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_balance_read|last_event_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_balance_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_event_read|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_outflow_trend|period_month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_outflow_trend|outflow_quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_outflow_trend|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|evidence_refs|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|rationale|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|confidence_band|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|recommendation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_recommendation_candidate|suggested_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|reflected_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflected_event_read|reflected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_kpi_daily|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_kpi_daily|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_kpi_daily|reflected_quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_kpi_daily|reflected_cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|shipped_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_inventory_reflection_pending_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_iso_process_change_report|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_failure_summary|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_failure_summary|last_http_status|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_failure_summary|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_failure_summary|newest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_health|oldest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_health|newest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_health|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_health|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_health|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|quarantine_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|next_retry_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|last_http_status|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|quarantined_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_queue|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_sla|newest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_sla|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_sla|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_notify_sla|oldest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|last_decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|last_detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_ops_overview|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_profit_summary_draft|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_profit_summary_draft|revenue_candidate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_profit_summary_draft|gross_profit_candidate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_profit_summary_draft|period_month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_profit_summary_draft|cost_candidate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_backlog_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_backlog_read|max_pending_hours|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_backlog_read|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_backlog_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_backlog_read|oldest_detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|approval_requests|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_daily_read|shipping_events|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_kpi_daily_read|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_kpi_daily_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_kpi_daily_read|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_kpi_daily_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_kpi_daily_read|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_approval_plan_read|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|event_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|source_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_event_read|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|suggested_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|confidence_band|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|recommendation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|evidence_refs|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|rationale|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_recommendation_candidate|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_shipping_shipment_line_read|shipped_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_access_change_report|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_financial_change_report|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|before_snapshot|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|after_snapshot|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_sox_iso_audit_report|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_stock_balance|stock_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_stock_balance|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## analytics|v_stock_balance|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|ai_suggestion|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|ai_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|proposal_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|request_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|ai_improvement_proposal|sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|approver|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|approver|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|approver|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_customer|billing_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_customer|stripe_customer_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_customer|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|ym|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_invoice|amount_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|amount_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|provider_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|provider|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|billing_payment|payment_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|company_cost|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|company_cost|cost_per_hour|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|company_plan|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|company_plan|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|company_plan|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|feature_flag|feature_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|feature_flag|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|feature_flag|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|feature_flag|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|delivery_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|invoice_delivery_log|to_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|owner_role|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|control_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|control_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|objective|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|evidence|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|frequency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_control|control_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|period_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|evidence_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|period_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|evidence_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|control_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|jsox_evidence_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|lp_copy_i18n|text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|lp_copy_i18n|copy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|lp_copy_i18n|lang|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|payment_provider|webhook_hint|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|payment_provider|provider_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|payment_provider|provider_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|plan_master|max_requests_per_month|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|plan_master|max_companies|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|plan_master|max_policies|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|plan_master|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_activation_log|activated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_activation_log|activated_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_activation_log|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_activation_log|log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|source_policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|generated_rule|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|confidence_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|activated|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_auto_generated|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|outcome|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|eval_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_eval_event|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|min_confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|max_error_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|rollout_percent|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|min_samples|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|to_percent|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|from_percent|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|policy_rollout_log|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|public_pricing|monthly_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|public_pricing|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|public_pricing|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|public_pricing|features|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|public_pricing|plan_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|closed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|task_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|rework_task|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_company_map|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_company_map|subscription_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan|monthly_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan|plan_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan|features|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan_limit|max_users|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan_limit|max_companies|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan_limit|price_yen_mo|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan_limit|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_plan_limit|max_approvals_mo|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|subscription_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_subscription|ended_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_daily|day|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_daily|auto_approves|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_daily|approvals|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_daily|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_daily|rollbacks|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_monthly|subscription_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_monthly|ym|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|saas_usage_monthly|approvals_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|received_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|process_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|processed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|stripe_webhook_event|event_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|overridden_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|override_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|ai_decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_override_audit_report|overridden_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|rollout_percent|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_rule_applicable_order|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_ai_saas_enabled|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_audit|actor|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_result_event|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_approval_sla_kpi|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_action_classified|action_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_action_classified|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_action_classified|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_action_classified|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|overridden_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|override_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|overridden_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_audit_report_export|ai_decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_auto_policy_activate|source_policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_auto_policy_activate|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_auto_policy_activate|confidence_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_auto_policy_activate|generated_rule|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_company_enabled|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_company_enabled|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|savings_minutes_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|samples_7d|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|recommended_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|max_error_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|rollout_percent|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|error_rate_7d|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|min_samples|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_autopilot_recommendation|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_all|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_all|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_all|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_all|bad_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_all|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit|bad_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|severity_escalated|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_audit_strict|bad_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_extended|bad_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_extended|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_extended|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_extended|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bad_candidate_extended|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bottleneck_policy|request_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bottleneck_policy|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bottleneck_policy|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bottleneck_policy|avg_sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_bottleneck_policy|max_sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|total|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|bad_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|avg_sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_daily_quality_report|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|avg_sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|saved_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard|saved_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|avg_sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|avg_sla_minutes_prev_year|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|approved_count_yoy_diff|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|approved_count_prev_year|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_exec_dashboard_yoy|avg_sla_minutes_yoy_diff|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_feature_enabled_company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_invoice_for_payment|amount_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_invoice_for_payment|ym|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_invoice_for_payment|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_invoice_for_payment|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_invoice_for_payment|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|objective|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|control_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|owner_role|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|last_evidence_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|control_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|evidence|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_jsox_control_matrix|frequency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_layer2_active_policies|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_layer2_active_policies|generated_rule|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_layer2_active_policies|source_policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_request_count|request_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_request_count|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_request_count|month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|savings_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|savings_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|cost_per_hour|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_monthly_roi_report|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_payment_status|ym|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_payment_status|amount_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_payment_status|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_payment_status|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_payment_status|payment_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pending_approval_ui|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pmloop_restart_target|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pmloop_restart_target|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pmloop_restart_target|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_pmloop_restart_target|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_ab_test|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_ab_test|avg_sla_after|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_ab_test|avg_sla_before|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_7d|samples|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_7d|error_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_7d|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|outcome|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_eval_auto_ok|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|avg_sla_before|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|savings_minutes_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|samples_7d|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|avg_sla_after|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|after_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi|error_rate_7d|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi_yen|savings_minutes_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi_yen|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi_yen|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi_yen|cost_per_hour|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_policy_roi_yen|savings_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_public_pricing_export|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_public_pricing_export|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_public_pricing_export|monthly_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_public_pricing_export|plan_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_public_pricing_export|features|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|savings_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|savings_yen|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|cost_per_hour|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_roi_report_export|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_kpi_company|approvals|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_kpi_company|rollbacks|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_kpi_company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_kpi_company|month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_kpi_company|auto_approves|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|max_companies|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|used_companies|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|max_approvals_mo|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|subscription_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|plan_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_saas_limit_status|used_approvals|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_severity_escalation_target|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_severity_escalation_target|severity_escalated|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_severity_escalation_target|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_severity_escalation_target|auto_policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_severity_escalation_target|bad_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_distribution_monthly|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_distribution_monthly|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_distribution_monthly|month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_distribution_monthly|sla_bin|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_escalation|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_escalation|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_escalation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_escalation|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## approval|v_sla_escalation|sla_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|actor|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|acted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_log|approval_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|notify_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_notify_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_reason_template|template_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_reason_template|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_reason_template|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_reason_template|template_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_reason_template|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|approval_request|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|recorded_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|default_severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|quarantine_on_fail|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|auto_fix_allowed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_reason_policy|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|audited_columns|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|audit_level|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|table_schema|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_target_table|table_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|table_schema|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|row_before|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|changed_columns|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|txid|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|audit_trail_db_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|pk|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|table_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|audit_trail_db|row_after|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|status_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|status_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|entity_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|changed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|entity_status_history|changed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|event|ref_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|exec_audit_event|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|ng_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|auto_fixed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|quarantined|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ng_event|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_channel|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_channel|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_channel|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_channel|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_channel|channel_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|request_body|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|response_http_status|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|delivery_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|notification_delivery_log|response_body|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ops_audit_log|logged_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ops_audit_log|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ops_audit_log|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ops_audit_log|audit_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|ops_audit_log|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|slack_interaction_log|interaction_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|suggested_level|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|fk_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|has_qty|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|table_schema|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|score|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|has_company_id|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|table_name|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|has_money|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_audit_target_suggestions|has_status|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|auto_fixed|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|approved|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_events|quarantined|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|last_occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|quarantined_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_by_industry|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|quarantined_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_monthly_trend|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_summary|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_summary|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_summary|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_summary|last_occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_summary|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|quarantined_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_external_audit_kpi_weekly_trend|week|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|ref_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## audit|v_recent_events|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|audit_log_entries|instance_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|audit_log_entries|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|audit_log_entries|ip_address|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|audit_log_entries|payload|json.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|audit_log_entries|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|discovery_cached_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|client_secret|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|identifier|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|scopes|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|token_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|issuer|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|cached_discovery|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|provider_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|authorization_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|skip_nonce_check|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|pkce_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|jwks_uri|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|email_optional|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|authorization_params|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|client_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|userinfo_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|acceptable_client_ids|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|attribute_mapping|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|custom_oauth_providers|discovery_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|auth_code_issued_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|provider_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|invite_token|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|authentication_method|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|auth_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|referrer|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|code_challenge_method|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|linking_target_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|provider_access_token|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|provider_refresh_token|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|code_challenge|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|oauth_client_state_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|email_optional|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|flow_state|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|provider_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|identity_data|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|last_sign_in_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|provider|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|identities|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|instances|raw_base_config|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|instances|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|instances|uuid|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|instances|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|instances|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_amr_claims|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_amr_claims|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_amr_claims|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_amr_claims|session_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_amr_claims|authentication_method|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|otp_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|web_authn_session_data|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|ip_address|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|verified_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_challenges|factor_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|secret|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|web_authn_credential|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|last_webauthn_challenge_data|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|status|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|factor_type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|friendly_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|web_authn_aaguid|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|mfa_factors|last_challenged_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|redirect_uri|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|client_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|expires_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|nonce|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|resource|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|state|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|code_challenge_method|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|code_challenge|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|response_type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|authorization_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|status|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_authorizations|authorization_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_client_states|provider_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_client_states|code_verifier|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_client_states|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_client_states|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|client_type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|deleted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|client_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|redirect_uris|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|logo_uri|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|grant_types|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|registration_type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|token_endpoint_auth_method|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|client_uri|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_clients|client_secret_hash|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|revoked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|scopes|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|granted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|oauth_consents|client_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|updated_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|token_hash|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|token_type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|created_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|relates_to|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|one_time_tokens|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|token|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|instance_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|parent|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|user_id|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|session_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|refresh_tokens|revoked|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|attribute_mapping|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|metadata_xml|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|name_id_format|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|metadata_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|sso_provider_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_providers|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|request_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|redirect_to|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|for_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|flow_state_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|saml_relay_states|sso_provider_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|schema_migrations|version|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|ip|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|refresh_token_counter|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|factor_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|user_agent|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|aal|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|refresh_token_hmac_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|tag|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|refreshed_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|scopes|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|not_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|oauth_client_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sessions|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_domains|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_domains|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_domains|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_domains|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_domains|sso_provider_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_providers|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_providers|resource_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_providers|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_providers|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|sso_providers|disabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|role|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|confirmed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_change_token_current|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|is_anonymous|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|aud|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|raw_user_meta_data|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|deleted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_change|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|is_super_admin|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|recovery_token|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|invited_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|instance_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_confirmed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|phone_change|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|encrypted_password|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_change_token_new|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|banned_until|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|confirmation_token|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|phone_confirmed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_change_sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|last_sign_in_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|raw_app_meta_data|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|reauthentication_sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|phone_change_sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|confirmation_sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|phone_change_token|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|reauthentication_token|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|recovery_sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|is_sso_user|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## auth|users|email_change_confirm_status|smallint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|checkout_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|stripe_session_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|provider|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|stripe_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|checkout_session|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_address1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_address2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_tel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|customer_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|customer_profile|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|pdf_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|subtotal_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|billing_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|due_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|tax_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|tax_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|tax_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|invoice_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|unit_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|quantity|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_line|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|audit_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|attempt_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|error_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_audit|processed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|retry_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|next_retry_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_send_retry|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_template|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_template|html_template|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_template|template_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|invoice_template|locale|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_reg_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|bank_branch|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_address1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|bank_account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|bank_account_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_tel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_address2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|bank_account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|bank_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|issuer_profile|issuer_postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|lines_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|billing_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_reg_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_address2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|bank_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|bank_branch|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|bank_account_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_tel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|bank_account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_full_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|billing_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|lines_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|bank_account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|invoice_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|render_generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## billing|v_invoice_render_data_ext|issuer_address1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|escalation_outbox|outbox_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|diff_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|checked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|check_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|json_schema_check_log|check_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|kill_switch|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|kill_switch|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|kill_switch|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|kill_switch|switch_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|ops_notification_queue|notification_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|prompt|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|job_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_ai_review_job|response|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|diff_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|review_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|review_summary_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_change_request|reviewed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|template_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|prompt_prefix|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_prompt_template|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_summary|summary_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_summary|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|schema_review_summary|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|policy_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|threshold_min|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|sla_escalation_policy|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|audit_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|source|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_approval_audit|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|interaction_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|slack_interaction_log|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|review_summary_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_admin_all_requests|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|review_summary_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_android_pending|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_edge_deploy_allowed|deploy_allowed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_kill_switch|switch_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_kill_switch|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_kill_switch|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_kill_switch|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|p50_seconds_to_approve|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|p50_seconds_to_review|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|kill_switch_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|review_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|edge_deploy_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_ops_dashboard|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|review_summary_ja|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|ui_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_pending_with_ui_link|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|reviewed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|diff_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|review_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_approvable|edge_deploy_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|p50_seconds_to_approve|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|p90_seconds_to_approve|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|last_requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla|p50_seconds_to_review|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|change_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|review_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|last_requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|p50_seconds_to_review|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|p90_seconds_to_approve|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|p50_seconds_to_approve|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_schema_change_sla_30d|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|overdue_by|interval.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|diff_summary|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|threshold_min|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ci|v_sla_overdue_requests|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|due_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|audit_action_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|owner_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|audit_issue_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_action|action_plan|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|audit_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|audit_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|iso_standard_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|audit_issue_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|audit_issue|iso_clause_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_clause|clause_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_clause|clause_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_clause|iso_clause_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_clause|iso_standard_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_standard|iso_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_standard|iso_standard_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## compliance|iso_standard|iso_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|is_closed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|period_year|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|period_month|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|period_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounting_period|closed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|account_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|accounts|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|admin_user_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|admin_user|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|display_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|app_user|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|entity_type_like|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|weight|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|column_weight_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_column_weight|column_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_entity_pk_map|table_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_entity_pk_map|schema_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_entity_pk_map|pk_column|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|base_weight|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_impact_rule|entity_type_like|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2025_12|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_01|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_02|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_03|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_04|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_05|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_06|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_07|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|audit_trail_2026_08|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|company_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|timezone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company|company_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|company_license_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|expires_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|license_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_license|purchased_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_permission|permission_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_permission|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_permission|company_permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_permission|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_permission|enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_users|company_user_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_users|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_users|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_users|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|company_users|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|doc_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|sequence_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|current_no|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|document_sequence|prefix|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|attribute_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|data_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|is_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|attribute_def_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_def|attribute_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|value_boolean|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|attribute_def_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|value_number|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|attribute_value_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|value_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|value_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|entity_attribute_value|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|feature_toggle|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|feature_toggle|updated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|feature_toggle|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|feature_toggle|feature_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|feature_toggle|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|period_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|journal_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_entries|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|credit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|memo|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|debit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|journal_line_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_lines|account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_source_link|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_source_link|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_source_link|journal_source_link_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_source_link|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|journal_source_link|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|license_master|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|license_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|license_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|license_master|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|login_history|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|login_history|login_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|login_history|user_agent|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|login_history|ip_addr|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|login_history|logged_in_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_method|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_method|payment_method_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_method|payment_method_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|term_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|payment_offset_month|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|closing_day|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|payment_day|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|payment_term|term_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_group_permissions|permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_group_permissions|group_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_groups|group_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_groups|group_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_groups|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_groups|group_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permission_groups|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|permissions|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|debit_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|profile_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|credit_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|posting_profile_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|posting_profile|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|reason_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|valid_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|valid_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|target_ops|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|reason_code_master|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|from_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|to_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|status_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|changed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_history|changed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|status_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|status_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|status_master|is_terminal|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|sync_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|sync_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|system_setting|setting_value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|system_setting|updated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|system_setting|setting_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|system_setting|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|system_setting|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom|uom_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom|uom_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom|uom_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom_conversion|to_uom_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom_conversion|conversion_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|uom_conversion|from_uom_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|user_permissions|permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|user_permissions|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|user_permissions|granted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|diff|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_audit_diff_only|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## core|v_change_history_all|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|jobname|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|database|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|schedule|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|command|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|username|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|nodename|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|jobid|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job|nodeport|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|return_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|runid|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|username|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|start_time|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|end_time|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|job_pid|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|database|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|jobid|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## cron|job_run_details|command|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_artifact|path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_artifact|kind|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_artifact|run_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_artifact|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_artifact|artifact_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|run_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|input_hash|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## devops|codegen_run|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|max_exec_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|wal_records|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_generation_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|max_plan_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|temp_blks_read|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blks_written|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|toplevel|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|total_plan_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|min_exec_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|temp_blks_written|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_deform_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blks_read|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|query|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blks_hit|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|plans|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|wal_fpi|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blk_read_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|dbid|oid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blk_read_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|temp_blk_read_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|minmax_stats_since|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|stddev_exec_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|mean_plan_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|userid|oid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blk_write_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blks_written|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_optimization_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_inlining_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|temp_blk_write_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blks_dirtied|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_inlining_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|mean_exec_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|calls|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|stddev_plan_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blks_dirtied|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_optimization_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|stats_since|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|queryid|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blk_write_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|shared_blks_hit|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|rows|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|local_blks_read|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_functions|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_emission_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_deform_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|min_plan_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|wal_bytes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|jit_emission_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements|total_exec_time|double precision.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements_info|stats_reset|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## extensions|pg_stat_statements_info|dealloc|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|branch_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|bank_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|account_number|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_account|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_header|statement_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_header|bank_statement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_header|imported_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_header|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|transaction_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|balance_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|debit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|credit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|bank_statement_line_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|bank_statement_line|bank_statement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|payment_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|partner_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|partner_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|payment_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment|payment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|source_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|allocated_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|payment_allocation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|payment_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|payment_allocation|allocated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## finance|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|approval_action_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|actor_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|acted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_action_log|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|entity_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|requested_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|decision_reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|approval_request|request_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|version|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|policy_body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## govern|decision_policy|updated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|actor_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|last_seen_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|actor_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|actor_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ai_actor_registry|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|rule_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|window_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|threshold|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|anomaly_rule|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|approval_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|config_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|min_confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|auto_enqueue_apply|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|max_risk_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|autonomy_mode|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|updated_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|require_dryrun_ok|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_config|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|after_min_conf|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|window_applied|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|window_failed|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|after_max_risk|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|tuning_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|tuned_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|before_min_conf|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|autonomy_tuning_log|before_max_risk|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|target_entity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|business_rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|rule_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule|rule_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_action|action_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_action|action_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_action|business_rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_action|rule_action_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_condition|rule_condition_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_condition|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_condition|business_rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|business_rule_condition|condition_expr|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|contract_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|contract_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|partner_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|partner_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_header|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_item_price|contract_item_price_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_item_price|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_item_price|price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|contract_item_price|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|decision_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|decision|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|decision_log|subject|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|document_archive_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|document_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|related_entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|related_entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|file_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_archive|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_category|retention_years|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_category|category_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_category|document_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|document_category|category_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|execution_lock|ttl_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|execution_lock|holder|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|execution_lock|acquired_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|execution_lock|lock_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|freeze_state|freeze_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|freeze_state|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|freeze_state|updated_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|freeze_state|enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|freeze_state|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|ref_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|ref_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|action_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|action_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|governance_action_log|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|ops_event|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|source_policy_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|executor_hint|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|sql_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|applied_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|dryrun_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_apply_queue|risk_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|notified_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|dryrun_plan_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|dryrun_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|decided_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|sql_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|risk_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|approval_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|dryrun_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|policy_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_approval_queue|applied_apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|applied_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|source_alert_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|proposed_value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|sql_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|policy_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_change_queue|proposed_action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|dryrun_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|notes|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_dryrun_result|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|autonomy_mode|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|executor_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|exec_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|sql_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|executor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|dryrun_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_execution_log|source_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|confidence_delta|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|source_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|feedback_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|risk_delta|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|outcome|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_feedback|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|approval_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|learn_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|policy_change_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|risk_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|outcome|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_learning_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_next|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_next|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_next|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|policy_next|policy_value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role|role_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role_permission|permission|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|role_permission|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|exec_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|rollback_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_execution_log|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|rollback_sql|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|rollback_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|apply_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|rollback_plan|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|alert_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|alert_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|snapshot|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|sla_alert_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_foundation_status|is_frozen|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_foundation_status|apply_pending|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_foundation_status|ts|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_foundation_status|proposal_pending|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|approved|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|applied|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|rejected|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_kpi_daily|failed|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|total_apply_applied|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|total_apply_rejected|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|pending_applies|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|applied_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|rejected_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|autonomy_mode|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|asof|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|pending_approvals|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|max_risk_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_ops_dashboard|min_confidence|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_policy_yaml_source|policy_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## governance|v_policy_yaml_source|proposed_value|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|attendance_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|work_minutes|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|work_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|clock_out|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|clock_in|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|attendance_log|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|employee_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|department_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|employee_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|hired_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employee|position_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|employment_contract_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|base_salary|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|employment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|employment_contract|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_department|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_department|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_department|department_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_department|department_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_position|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_position|position_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_position|position_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|hr_position|position_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|leave_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|leave_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_request|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_type|leave_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|leave_type|leave_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_run|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_run|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_run|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_run|pay_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|payroll_slip_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|net_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|gross_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|payroll_slip|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## hr|v_change_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|api_credential|credential_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|api_credential|expires_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|api_credential|api_credential_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|api_credential|external_system_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|api_credential|auth_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|from_time|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|export_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|to_time|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|audit_export_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|signature_verified|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|ingest_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|source|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|signature|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_event|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|system_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|system_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|external_system_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|external_system|system_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|last_run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|schedule_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|last_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|integration_job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|external_system_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_job|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_log|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_log|integration_job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_log|error_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_log|integration_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|last_dispatch_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|dispatch_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|signature|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|next_retry_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|signature_version|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|dispatch_attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|source|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|integration_outbox|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|endpoint_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|enqueued_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|delivery_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_delivery_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|endpoint_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|endpoint_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|endpoint_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|auth_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|siem_endpoint|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_audit_export_payload|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|endpoint_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|endpoint_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|delivery_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|impact_score|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|auth_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|v_siem_payload|url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|webhook_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|to_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## integration|webhook_endpoint|api_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|event|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|reflected_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|reflected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|reflected_event|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_change_history|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## inventory|v_out_event|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|ends_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|feature_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|company_feature_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|starts_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|company_feature|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|feature_master|feature_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|feature_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|feature_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## licensing|feature_master|feature_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|component_item_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|qty_per|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|bom_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|bom_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|issue_method|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|version|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|parent_item_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|bom_header|bom_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_cost_snapshot|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_cost_snapshot|total_cost|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_cost_snapshot|snapshot_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_cost_snapshot|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|warehouse_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|execution_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution_detail|execution_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution_detail|manufacturing_execution_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|manufacturing_execution_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_plan|mps_plan_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_plan|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_plan|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_plan|plan_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mps_run|mps_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_allocation|mrp_requirement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_allocation|qty_allocated|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_allocation|mrp_allocation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_allocation|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_allocation|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_requirement|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_requirement|mrp_requirement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_requirement|required_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_requirement|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|mrp_run|mrp_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|process_master|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|process_master|process_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|process_master|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|process_master|process_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_header|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_header|version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_header|routing_header_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_operation|std_time_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_operation|operation_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_operation|routing_operation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_operation|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|routing_operation|routing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mps_plan|mps_plan_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mps_plan|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mps_plan|plan_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mps_plan|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mrp_requirement|required_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mrp_requirement|mrp_requirement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mrp_requirement|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_mrp_requirement|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_work_order|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_work_order|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_work_order|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_work_order|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|v_work_order|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|work_order|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|work_order|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|work_order|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|work_order|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|work_order|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|yield_metric|yield_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|yield_metric|metric_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|yield_metric|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|yield_metric|yield_metric_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## manufacturing|yield_metric|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|uom_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|item_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|item_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|category_l|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|content_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|item_class|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|category_m|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|category_s|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|item|item_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|display_label|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|shelf_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|storage_location_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|shelf|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|warehouse_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|storage_location|storage_location_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|warehouse|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|warehouse|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|warehouse|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|warehouse|warehouse_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## master|warehouse|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|content_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|sha256|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|bucket|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|object_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|asset_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|width_px|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|byte_size|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|public_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|storage_provider|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|asset_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset|height_px|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|entity_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|role|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|entity_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## media|asset_link|asset_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|timed_out|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|created|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|status_code|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|headers|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|content_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|error_msg|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|_http_response|content|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|body|bytea.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|headers|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|method|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## net|http_request_queue|timeout_milliseconds|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|ai_rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|ai_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|rule|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|ai_rule|ai_rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_action_log|action_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|decided_by_line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|request_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|approval_request|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|audit_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|actor_line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|audit_trail|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|template_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|route_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_log|sla_violation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|route_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_route|route_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|template_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|template_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|kind|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|template_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|notification_template|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|actor_line_user_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|actor|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## notify|v_audit_recent|audit_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|alert_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|closed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|alert_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert_ack|ack_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert_ack|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert_ack|ack_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|alert_ack|alert_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|rule_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|approval_rule|threshold_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|backup_log|location|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|backup_log|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|backup_log|backup_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|backup_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|backup_log|backup_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|created_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|entity_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|business_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|file_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|generated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|document_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|file_hash|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|document_file_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_file|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|notified_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|send_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|document_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|send_fee_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|send_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|resend_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_history|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|send_queue_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|queued_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_send_queue|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|is_external|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|is_chargeable_paper|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|document_type_master|document_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|error_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|ssl_on|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|healthcheck_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|db_version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|inet_server_port|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|healthcheck_log|inet_server_addr|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|can_retry|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|job_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|job_execution_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|job_execution_log|ended_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|kill_switch|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|kill_switch|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|kill_switch|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|kill_switch|is_on|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notification_outbox|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|sending_started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|channel|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|dedupe_hash|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|next_retry_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|notify_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|notify_queue|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_idempotency|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_idempotency|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_idempotency|idempotency_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_idempotency|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_idempotency|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|max_attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|picked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|job_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_queue|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|result_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|completed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|result_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|result_payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|result_detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|ops_job_result|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|queued_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|processed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|queue_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|pdf_generate_queue|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|resend_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|resend_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|resend_type_master|is_chargeable_paper|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|run_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|runner|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|run_log|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_flag|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_flag|flag_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_flag|flag_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_health|component|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_health|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_health|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_health|checked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|runtime_health|health_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_channel_master|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_channel_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_channel_master|channel_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_channel_master|is_paper|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_channel_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|fee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|fee_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|send_fee_master|resend_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|sla_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|subject_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|subject_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_event|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|metric_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|metric_value|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_metric|metric_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|window_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|threshold|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|subject_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_rule|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|resolved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|window_end|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|window_start|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|sla_violation|sla_violation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|document_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|failed_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|failed_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|total_fee|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|channel_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|send_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_send_summary|month|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|asof|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|notify_backlog|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|approvals_pending|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|critical_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|ai_ng_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary|alerts_open|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary_ext|runs_1h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary_ext|critical_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary_ext|asof|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary_ext|ai_ng_24h|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_dashboard_summary_ext|approvals_pending|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|send_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|calculated_fee|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|resend_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_document_send_fee_calc|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|sla_violation_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|window_end|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|window_start|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|rule_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_open_sla_violations|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_metrics|oldest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_metrics|cnt|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_metrics|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_metrics|newest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_metrics|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|max_attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|job_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_failed|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|picked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_open|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|locked_age|interval.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|picked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|job_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|max_attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|attempts|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|locked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|finished_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_stuck|locked_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_summary|oldest_created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_summary|oldest_run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_summary|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_queue_summary|job_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|completed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|job_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_recent|result_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_result_latest|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_result_latest|job_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_result_latest|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_ops_job_result_latest|result_payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|job_execution_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|job_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|can_retry|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|ended_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_job_latest|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|sent_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|max_retry|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|notification_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|run_after|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_outbox_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_paper_send_cost_monthly|total_fee|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_paper_send_cost_monthly|send_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_paper_send_cost_monthly|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_paper_send_cost_monthly|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_paper_send_cost_monthly|month|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|error_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|db_version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|inet_server_port|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|ssl_on|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|healthcheck_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|inet_server_addr|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_recent_healthcheck|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|resend_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|channel_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|document_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_send_failed_alert|send_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|content_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|asset_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|object_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|public_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|bucket|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|height_px|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|byte_size|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|width_px|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_shipping_package_photos|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|subject_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|subject_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## ops|v_sla_events|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|reserve_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## planning|reservation_candidate|reservation_candidate_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|period_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|period_year|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|closed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|period_month|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounting_period|is_closed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|account_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|accounts|account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|app_user|display_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_completed_event|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_completed_event|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_completed_event|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_completed_event|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|approval_request_with_url|approval_url|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|work_minutes|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|work_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|clock_in|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|clock_out|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|attendance_log|attendance_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|audit_trail|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|billing_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|billing_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|billing_header|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|timezone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|company_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|company_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|expires_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|purchased_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|company_license_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_license|license_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_users|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_users|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_users|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_users|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|company_users|company_user_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|shipping_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|credit_limit|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|customer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|billing_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|payment_term|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|customer|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|current_no|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|sequence_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|prefix|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|doc_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|document_sequence|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|employee_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|hired_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|position_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|employee_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employee|department_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|base_salary|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|employment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|employment_contract_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|employment_contract|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_department|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_department|department_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_department|department_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_department|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_position|position_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_position|position_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_position|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|hr_position|position_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|invoice_pdf|invoice_pdf_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|invoice_pdf|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|invoice_pdf|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|invoice_pdf|file_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|invoice_pdf|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|category_level|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|category_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|category_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|parent_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|item_category|item_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|period_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|journal_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_entries|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|debit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|credit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|memo|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|journal_line_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|journal_lines|account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|leave_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_request|leave_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_type|leave_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|leave_type|leave_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|license_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|license_master|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|license_master|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|license_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|login_history|user_agent|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|login_history|logged_in_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|login_history|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|login_history|login_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|login_history|ip_addr|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_cost_snapshot|total_cost|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_cost_snapshot|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_cost_snapshot|snapshot_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_cost_snapshot|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|warehouse_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|execution_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|manufacturing_execution|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mps_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mps_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mps_run|mps_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mps_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_allocation|mrp_requirement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_allocation|qty_allocated|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_allocation|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_allocation|mrp_allocation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_allocation|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_run|mrp_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|mrp_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|remarks|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|order_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|partner_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|partner_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|payment_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|payment_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|payment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payment|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_run|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_run|pay_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_run|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_run|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|payroll_slip_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|net_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|gross_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|payroll_slip|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permission_groups|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permission_groups|group_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permission_groups|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permission_groups|group_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permission_groups|group_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|permissions|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|process_master|process_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|process_master|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|process_master|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|process_master|process_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|invoice_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|purchase_invoice_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|invoice_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_invoice|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|purchase_order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_order_header|purchase_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|purchase_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|warehouse_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|receipt_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|receipt_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_receipt|purchase_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|requester_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|requisition_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|purchase_requisition_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_requisition|requisition_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|receipt_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|matched_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|purchase_invoice_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|purchase_order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|purchase_three_way_match_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|purchase_three_way_match|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|return_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|return_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|return_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|return_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|routing_operation|routing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|routing_operation|routing_operation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|routing_operation|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|routing_operation|std_time_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|routing_operation|operation_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sales_quotation|sales_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|shipping_fee|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|shipping_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|shipping_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|shipping_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|changed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|to_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|status_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|changed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_history|from_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|status_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|is_terminal|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|status_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|status_master|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|tax_handling|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|supplier_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|supplier_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|supplier_master|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|sync_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|sync_queue|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|user_permissions|permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|user_permissions|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|user_permissions|granted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|source_view|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|draft_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|currency|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|source_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|journal_draft_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|generated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_accounting_journal_draft_read|source_event_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_alert_unbilled_shipping|shipping_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_alert_unbilled_shipping|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_alert_unbilled_shipping|shipping_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_alert_unbilled_shipping|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|source_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|source_order_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ap_accrual_preview|receipt_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|approval_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_approved_list|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_domain_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_domain_summary|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_domain_summary|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_domain_summary|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_domain_summary|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_home_summary|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_home_summary|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_home_summary|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_home_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|actor|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|acted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|approval_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_log|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|pending_duration|interval.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_pending_list|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|rejected_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|rejected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_rejected_list|rejection_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_status_summary|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_status_summary|request_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_status_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_summary|pending_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_summary|rejected_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_approval_summary|approved_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|shipped_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|source_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ar_accrual_preview|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|approval_log_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|actor|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_log_read|acted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|decided_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|detected_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|policy_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_approval_request_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|recorded_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_event_read|audit_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|last_occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|quarantined_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|auto_fixed_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_summary|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_weekly|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_weekly|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_weekly|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_weekly|week|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_kpi_weekly|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|ng_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|auto_fixed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|quarantined|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_audit_ng_event_read|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_audit_trail|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|timezone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|company_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company|company_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|purchased_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|company_license_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|license_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_license|expires_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_permission|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_permission|company_permission_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_permission|enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_permission|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_company_permission|permission_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_journal_source_link|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_journal_source_link|journal_source_link_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_journal_source_link|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_journal_source_link|journal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_journal_source_link|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|term_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|term_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|payment_offset_month|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|payment_day|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_payment_term|closing_day|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|debit_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|credit_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|posting_profile_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_posting_profile|profile_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|status_history_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|changed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|from_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|changed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|to_status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_core_status_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|account_number|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|branch_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|account_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|currency_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|account_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|bank_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_account|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|credit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|bank_statement_line_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|balance_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|debit_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|transaction_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|bank_statement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_bank_statement_line|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|payment_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|bank_account_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|partner_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|payment_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|payment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|partner_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|payment_allocation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|allocated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|source_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|payment_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_finance_payment_allocation|allocated_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|work_minutes|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|clock_out|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|clock_in|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|work_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_attendance_log|attendance_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|position_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|employee_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|department_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|employee_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employee|hired_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|base_salary|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|employment_contract_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|employment_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_employment_contract|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|end_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|start_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|leave_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|leave_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_leave_request|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_run|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_run|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_run|pay_month|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_run|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|payroll_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|employee_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|gross_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|payroll_slip_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_hr_payroll_slip|net_pay|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_change_history_read|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_event_read|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|source_ref|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_inventory_out_event_read|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_manufacturing_cost_snapshot|manufacturing_cost_snapshot_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_manufacturing_cost_snapshot|work_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_manufacturing_cost_snapshot|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_manufacturing_cost_snapshot|snapshot_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_manufacturing_cost_snapshot|total_cost|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mps_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mps_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mps_run|mps_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mps_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_allocation|source_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_allocation|qty_allocated|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_allocation|mrp_requirement_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_allocation|mrp_allocation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_allocation|source_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_run|run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_run|run_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_run|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_mrp_run|mrp_run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_routing_operation|std_time_minutes|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_routing_operation|routing_operation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_routing_operation|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_routing_operation|operation_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_routing_operation|routing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_yield_metric|yield_metric_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_yield_metric|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_yield_metric|metric_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_yield_metric|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_manufacturing_yield_metric|yield_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_daily_trend|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_daily_trend|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_daily_trend|day|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_daily_trend|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|auto_fixed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|quarantined|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|ng_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|context|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|auto_fixed|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|ng_event_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|task_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|audit_scope|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|quarantined|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|approval_required|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_event_list|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_reason_stats|event_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_reason_stats|severity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_reason_stats|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ng_reason_stats|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_backup_log_read|backup_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_backup_log_read|executed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_backup_log_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_backup_log_read|backup_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_backup_log_read|location|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|inet_server_addr|inet.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|inet_server_port|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|ssl_on|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|healthcheck_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|db_version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_healthcheck_log_read|error_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|job_execution_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|job_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|can_retry|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|retry_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|last_error|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|ended_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_job_execution_log_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|run_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|run_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|runner|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|phase|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_ops_run_log_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|customer_ref|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|shipped_qty_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|ordered_qty_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|customer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_order_status_list|invoiced_qty_total|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_policy_update_candidate|event_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_policy_update_candidate|reason_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_policy_update_candidate|business_domain|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_policy_update_candidate|last_occurred_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_policy_update_candidate|ng_count|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|purchase_invoice_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|invoice_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|invoice_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_invoice|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|purchase_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|requisition_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|purchase_requisition_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|requester_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_requisition|requisition_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|receipt_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|purchase_invoice_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|purchase_three_way_match_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|matched_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_purchase_three_way_match|purchase_order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|country_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|address_line1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|city|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|address_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|supplier_address_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|address_line2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|prefecture|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_address|is_default|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|supplier_contact_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|mobile|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|contact_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_contact|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|payment_method_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|valid_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|valid_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_purchase_supplier_payment_term|supplier_payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|has_company_id|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|table_name|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|rls_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|has_company_policy|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|rls_forced|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|schema_name|name.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|has_admin_bypass|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_rls_table_status|category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_billing_detail_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_billing_detail_read|billing_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_billing_detail_read|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_billing_detail_read|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_billing_detail_read|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|credit_limit|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|payment_term|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|shipping_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|billing_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|customer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|address_line2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|address_line1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|city|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|prefecture|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|customer_address_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|address_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|is_default|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_address|country_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|customer_contact_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|contact_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|mobile|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_contact|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|valid_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|valid_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|payment_method_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_customer_payment_term|customer_payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_invoice_pdf|file_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_invoice_pdf|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_invoice_pdf|invoice_pdf_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_invoice_pdf|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_invoice_pdf|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item|item_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item|item_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|parent_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|category_level|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|category_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|category_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|item_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_category|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_uom|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_item_uom|uom|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|ordered_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|shipping_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_detail_read|order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_order_header_read|remarks|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|sales_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_sales_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|shipping_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_sales_shipping_detail_read|shipped_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_stock_out_of_stock_alert|stock_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_stock_out_of_stock_alert|shortage_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_stock_out_of_stock_alert|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|v_stock_out_of_stock_alert|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|yield_metric|metric_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|yield_metric|yield_metric_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|yield_metric|process_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|yield_metric|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## public|yield_metric|yield_rate|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|invoice_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|invoice_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|purchase_invoice_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|invoice_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_invoice_detail|purchase_invoice_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|expected_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|expected_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|purchase_order_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|purchase_order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|purchase_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_order_header|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|purchase_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|purchase_quotation_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|unit_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_quotation_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|purchase_order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|warehouse_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|receipt_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt|receipt_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|receipt_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|receipt_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|purchase_receipt_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|source_order_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_receipt_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|requester_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|requisition_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|requisition_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|purchase_requisition_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|required_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|purchase_requisition_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_requisition_detail|requisition_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|matched_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|purchase_invoice_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|purchase_three_way_match_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|purchase_order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|purchase_three_way_match|receipt_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|country_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|address_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|city|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|address_line2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|supplier_address_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|prefecture|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|is_default|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_address|address_line1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|mobile|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|supplier_contact_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_contact|contact_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_item_price|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_item_price|supplier_item_price_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_item_price|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_item_price|price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|supplier_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|tax_handling|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|supplier_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_master|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|valid_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|supplier_payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|payment_method_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|supplier_payment_term|valid_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_change_history|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|invoice_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|purchase_invoice_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_invoice_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|expected_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|purchase_order_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_order_detail|expected_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|source_order_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|receipt_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|receipt_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_purchase_receipt_detail|purchase_receipt_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_supplier_item_price|supplier_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_supplier_item_price|price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_supplier_item_price|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## purchase|v_supplier_item_price|supplier_item_price_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|extension|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|event|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|updated_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|topic|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|inserted_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|messages|private|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|schema_migrations|version|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|schema_migrations|inserted_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|filters|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|created_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|action_filter|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|claims|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|entity|regclass.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|claims_role|regrole.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|subscription_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## realtime|subscription|id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_detail|billing_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_detail|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_detail|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|billing_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|billing_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|total_amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|billing_header|original_billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|billing_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|shipping_address|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|customer_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|customer_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|credit_limit|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer|payment_term|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|prefecture|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|postal_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|address_line1|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|city|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|customer_address_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|is_default|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|address_line2|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|country_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|address_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_address|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|department_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|contact_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|mobile|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|phone|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|customer_contact_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|email|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_contact|is_primary|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|valid_to|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|customer_payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|valid_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|payment_method_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|customer_payment_term|payment_term_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|invoice_pdf|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|invoice_pdf|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|invoice_pdf|file_path|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|invoice_pdf|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|invoice_pdf|invoice_pdf_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item|item_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item|item_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|item_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|category_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|category_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|category_level|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_category|parent_category_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_price_master|price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_price_master|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_price_master|item_price_master_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_price_master|effective_from|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_uom|item_uom_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_uom|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|item_uom|uom|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|ordered_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|shipping_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_detail|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|remarks|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|order_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|price_history_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|effective_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|price_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|converted_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|converted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|quotation_order_link_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|quotation_order_link|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_detail|return_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_detail|return_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|return_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|return_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|return_header|return_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|event_date|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|sale_event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sale_event|sale_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|sales_quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|quotation_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|quotation_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|line_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|sales_quotation_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|quotation_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|sales_quotation_detail|unit_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|shipping_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|shipped_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|shipping_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|shipping_fee|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|shipping_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_header|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|shipping_revision_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|approved_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|after_unit_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|revised_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|revised_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|after_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|revision_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|before_unit_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|shipping_revision|before_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|audit_trail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|performed_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|entity_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|performed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|action_category|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_change_history|entity_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|shipping_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|ordered_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_detail_shipping_status|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|status_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|remarks|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|customer_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|order_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_order_header_read|order_no|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_billing_detail|billing_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_billing_detail|billing_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_billing_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_billing_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_billing_detail|amount|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|shipping_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|order_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_order_detail|ordered_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_return_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_return_detail|qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_return_detail|return_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_return_detail|return_detail_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|shipped_qty|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|shipping_detail_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|shipped_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|shipping_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## sales|v_sales_shipping_detail|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|confirmed_event_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|confirmed_event|confirmed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|quantity|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|approval_request_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|order_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|shipped_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## shipping|shipment_line|shipment_line_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|content_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|uom_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|item_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|category_s|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|item_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|loaded_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|category_l|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|item_class|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_register_buffer|category_m|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_status_buffer|target_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_status_buffer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_status_buffer|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|item_status_buffer|loaded_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|price_revision_buffer|item_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|price_revision_buffer|effective_date|date.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|price_revision_buffer|new_price|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|price_revision_buffer|loaded_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## staging|price_revision_buffer|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|avif_autodetection|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|file_size_limit|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|allowed_mime_types|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|owner|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|owner_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets|public|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|deleted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|format|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_analytics|type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_vectors|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_vectors|type|USER-DEFINED.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_vectors|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|buckets_vectors|id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|migrations|id|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|migrations|hash|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|migrations|name|character varying.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|migrations|executed_at|timestamp without time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|owner_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|user_metadata|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|path_tokens|ARRAY.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|bucket_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|owner|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|metadata|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|objects|last_accessed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|in_progress_size|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|upload_signature|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|owner_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|user_metadata|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|bucket_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads|version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|etag|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|bucket_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|owner_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|upload_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|part_number|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|size|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|s3_multipart_uploads_parts|version|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|dimension|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|data_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|bucket_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|distance_metric|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## storage|vector_indexes|metadata_configuration|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|action_approval_map|action_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|action_approval_map|approval_flow_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|action_approval_map|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_agent|agent_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_agent|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_agent|agent_role|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_agent|agent_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_agent|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_signal|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_signal|payload|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_signal|signal_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_signal|signal_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_signal|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|error_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|task_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|requested_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|result_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|agent_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|task_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|completed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task|input_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task_run|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task_run|run_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task_run|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task_run|run_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|ai_task_run|task_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|action_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|step_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|action_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|approval_action_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|comment|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_action_log|action|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_exec_map|approval_flow_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_exec_map|worker_tag|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_exec_map|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_finalize_rule|finalize_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_finalize_rule|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|approval_flow_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|flow_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_flow_def|allow_direct|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|requested_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|approval_flow_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|business_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|approval_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|current_step|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|business_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_request|approved_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_step_def|step_no|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_step_def|step_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|approval_step_def|approval_flow_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_finalize_event|generates_document|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_finalize_event|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_finalize_event|sends_document|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_finalize_event|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_ops_map|generate_pdf|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_ops_map|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_ops_map|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|business_ops_map|auto_send|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|started_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|session_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|ended_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|client_info|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|ended_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|started_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|db_session|user_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|template_vars|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|run_as|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|created_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|command_kind|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|command_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_command|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|picked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|requested_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|exit_code|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|completed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|picked_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|stderr_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|worker_tag|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|stdout_text|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|args_json|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|exec_run_request|rendered_command|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|function_def|function_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|function_def|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|function_def|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|function_def|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|function_def|allow_direct|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|fail_ratio_threshold|numeric.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|interval_min_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|rule_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|loop_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|interval_max_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|step_up_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|step_down_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_autotune_rule|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|loop_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|jitter_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|next_run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|last_run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_config|interval_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|stat_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|window_start|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|loop_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|fail_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|window_end|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|computed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_sla_stat|tick_count|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_tick_log|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_tick_log|tick_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_tick_log|loop_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_tick_log|tick_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|loop_tick_log|note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|module_def|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|module_def|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|module_def|module_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_endpoint|channel_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_endpoint|endpoint_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_endpoint|destination|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_endpoint|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_endpoint|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_subscription|event_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_subscription|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|notification_subscription|endpoint_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|operated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|screen_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|session_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|error_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|operation_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|operation_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|operation_log_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|operated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|target_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_log|target_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_type_def|operation_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|operation_type_def|operation_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_def|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_def|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_def|role_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|can_view|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|can_edit|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|can_final|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|screen_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|can_approve|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|role_screen_permission|role_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|runtime_killswitch|reason|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|runtime_killswitch|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|runtime_killswitch|key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|runtime_killswitch|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_action_map|screen_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_action_map|requires_confirmation|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_action_map|action_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_action_map|target_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_action_map|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|screen_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|screen_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|screen_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_master|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_rule|screen_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|screen_rule|sort_order|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|auto_send|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|sends_document|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|generate_pdf|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_pipeline|generates_document|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_ready|document_type_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_ready|document_type_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_ready|generate_pdf|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_ready|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_business_ops_ready|auto_send|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|run_as|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_commands|requires_approval|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|stdout_head|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|requested_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|stderr_head|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|exit_code|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|picked_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|completed_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_exec_run_recent|priority|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|interval_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|jitter_sec|integer.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|last_run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|next_run_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|command_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_loop_configs|loop_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|screen_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|operation_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|role_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|function_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|error_message|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|module_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|operation_status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|operated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|target_table|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|target_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## system|v_operation_log_audit|operated_by|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company|company_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company|company_name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company_license|license_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company_license|granted_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company_license|is_enabled|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|company_license|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|license_master|license_code|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|license_master|is_active|boolean.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|license_master|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## tenant|license_master|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|key_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|nonce|bytea.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|decrypted_secret|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|decrypted_secrets|secret|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|description|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|name|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|nonce|bytea.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|secret|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|key_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## vault|secrets|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|ref_schema|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|request_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|ref_id|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|ref_entity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|approval_request|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|system_control|control_key|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|system_control|updated_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|system_control|control_value|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|ref_entity|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|request_type|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|decided_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|body|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|ref_schema|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|approval_request_id|bigint.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|status|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|decision_note|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|approved_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|title|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|company_id|uuid.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|requested_by|text.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|detail|jsonb.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|created_at|timestamp with time zone.

| column | type |
|-------|------|
|  |  |

--------------------------------------------------
## workflow|v_pending_approvals|ref_id|text.

| column | type |
|-------|------|
|  |  |
