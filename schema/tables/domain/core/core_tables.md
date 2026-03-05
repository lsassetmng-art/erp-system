TABLE: ai.ai_agent
================================================
schema: ai
table: ai_agent

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| ai_name | text | YES |  |
| version | text | YES | 'v1'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, ai_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_agent_pkey ON ai.ai_agent USING btree (company_id, ai_name)


================================================
TABLE: ai.ai_agent_policy_binding
================================================
schema: ai
table: ai_agent_policy_binding

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| ai_name | text | YES |  |
| policy_set_id | bigint | YES |  |
| is_active | boolean | YES | true |
| effective_from | timestamp with time zone | YES | now() |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, ai_name, policy_set_id)

FOREIGN KEYS
FOREIGN KEY (policy_set_id) REFERENCES ai.ai_policy_set(policy_set_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX ai_agent_policy_binding_pkey ON ai.ai_agent_policy_binding USING btree (company_id, ai_name, policy_set_id)
CREATE INDEX ix_ai_agent_policy_binding_active ON ai.ai_agent_policy_binding USING btree (company_id, ai_name, is_active, effective_from DESC)


================================================
TABLE: ai.ai_confidence_state
================================================
schema: ai
table: ai_confidence_state

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| ai_name | text | YES | 'mother'::text |
| confidence | numeric | YES | 0.5000 |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, ai_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_confidence_state_pkey ON ai.ai_confidence_state USING btree (company_id, ai_name)


================================================
TABLE: ai.ai_decision_log
================================================
schema: ai
table: ai_decision_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| decision_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| ai_name | text | YES |  |
| mode | USER-DEFINED | YES |  |
| result | USER-DEFINED | YES |  |
| confidence_before | numeric | NO |  |
| risk_before | numeric | NO |  |
| confidence_after | numeric | NO |  |
| risk_after | numeric | NO |  |
| exit_code | integer | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (decision_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_decision_log_pkey ON ai.ai_decision_log USING btree (decision_id)


================================================
TABLE: ai.ai_eval_event
================================================
schema: ai
table: ai_eval_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| eval_event_id | bigint | YES | nextval('ai.ai_eval_event_eval_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| ai_name | text | YES | 'mother'::text |
| occurred_at | timestamp with time zone | YES | now() |
| entity_type | text | YES | 'unknown'::text |
| entity_id | text | YES | ''::text |
| predicted_label | text | YES |  |
| actual_label | text | YES |  |
| note | text | NO |  |
| payload | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (eval_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_eval_event_pkey ON ai.ai_eval_event USING btree (eval_event_id)
CREATE INDEX ix_ai_eval_event_company_time ON ai.ai_eval_event USING btree (company_id, ai_name, occurred_at DESC)


================================================
TABLE: ai.ai_notification_event
================================================
schema: ai
table: ai_notification_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | bigint | YES | nextval('ai.ai_notification_event_notification_id_seq'::regclass) |
| company_id | uuid | YES |  |
| ai_name | text | YES | 'mother'::text |
| event_type | text | YES |  |
| payload | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'pending'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |
| requires_approval | boolean | YES | false |
| next_retry_at | timestamp with time zone | NO |  |
| locked_at | timestamp with time zone | NO |  |
| locked_by | text | NO |  |
| last_http_status | integer | NO |  |
| channel_type | text | YES | 'line_push'::text |
| quarantined_at | timestamp with time zone | NO |  |
| quarantine_reason | text | NO |  |
| payload_normalized | jsonb | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_notification_event_pkey ON ai.ai_notification_event USING btree (notification_id)
CREATE INDEX ix_ai_notification_pending ON ai.ai_notification_event USING btree (status, created_at)
CREATE INDEX idx_notify_status_nextretry ON ai.ai_notification_event USING btree (status, next_retry_at)
CREATE INDEX idx_notify_locked_at ON ai.ai_notification_event USING btree (locked_at)


================================================
TABLE: ai.ai_policy_set
================================================
schema: ai
table: ai_policy_set

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| policy_set_id | bigint | YES | nextval('ai.ai_policy_set_policy_set_id_seq'::regclass) |
| company_id | uuid | YES |  |
| name | text | YES |  |
| policy_yaml | text | YES | ''::text |
| policy_json | jsonb | YES | '{}'::jsonb |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (policy_set_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_policy_set_pkey ON ai.ai_policy_set USING btree (policy_set_id)
CREATE INDEX ix_ai_policy_set_company_active ON ai.ai_policy_set USING btree (company_id, is_active, created_at DESC)


================================================
TABLE: ai.ai_risk_state
================================================
schema: ai
table: ai_risk_state

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| ai_name | text | YES | 'mother'::text |
| risk | numeric | YES | 0.5000 |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, ai_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_risk_state_pkey ON ai.ai_risk_state USING btree (company_id, ai_name)


================================================
TABLE: ai.eval_result
================================================
schema: ai
table: eval_result

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| eval_id | bigint | YES | nextval('ai.eval_result_eval_id_seq'::regclass) |
| run_id | text | YES |  |
| policy_key | text | YES |  |
| verdict | text | YES |  |
| score | numeric | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (eval_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX eval_result_pkey ON ai.eval_result USING btree (eval_id)


================================================
TABLE: ai.feedback
================================================
schema: ai
table: feedback

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| feedback_id | bigint | YES | nextval('ai.feedback_feedback_id_seq'::regclass) |
| run_id | text | YES |  |
| policy_key | text | NO |  |
| verdict | text | NO |  |
| message | text | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (feedback_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX feedback_pkey ON ai.feedback USING btree (feedback_id)


================================================
TABLE: ai.notify_config
================================================
schema: ai
table: notify_config

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| key | text | YES |  |
| value | jsonb | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notify_config_pkey ON ai.notify_config USING btree (key)


================================================
TABLE: ai.policy
================================================
schema: ai
table: policy

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| policy_id | bigint | YES | nextval('ai.policy_policy_id_seq'::regclass) |
| policy_key | text | YES |  |
| policy_yaml | text | YES |  |
| version | integer | YES | 1 |
| is_active | boolean | YES | true |
| updated_at | timestamp with time zone | YES | now() |
| self_improvable | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (policy_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_pkey ON ai.policy USING btree (policy_id)
CREATE UNIQUE INDEX policy_policy_key_key ON ai.policy USING btree (policy_key)


================================================
TABLE: ai.policy_state
================================================
schema: ai
table: policy_state

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| ai_name | text | YES | 'mother'::text |
| reason | text | YES |  |
| weight | numeric | YES | 0.0000 |
| last_seen_at | timestamp with time zone | YES | now() |
| metric | text | YES | 'ng_rate'::text |
| policy_set_id | bigint | NO |  |

PRIMARY KEY
PRIMARY KEY (company_id, ai_name, reason)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_state_pkey ON ai.policy_state USING btree (company_id, ai_name, reason)
CREATE UNIQUE INDEX ux_policy_state_metric ON ai.policy_state USING btree (company_id, ai_name, metric)
CREATE UNIQUE INDEX ux_policy_state_all ON ai.policy_state USING btree (company_id, ai_name, metric)


================================================
TABLE: analytics.ai_apply_audit
================================================
schema: analytics
table: ai_apply_audit

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_id | uuid | YES | gen_random_uuid() |
| job_id | uuid | YES |  |
| company_id | uuid | NO |  |
| action_type | text | YES |  |
| before_state | jsonb | YES |  |
| after_state | jsonb | YES |  |
| applied_by | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_apply_audit_pkey ON analytics.ai_apply_audit USING btree (audit_id)


================================================
TABLE: analytics.ai_event
================================================
schema: analytics
table: ai_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| ai_event_id | bigint | YES | nextval('analytics.ai_event_ai_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| source_table | text | YES |  |
| source_id | bigint | YES |  |
| event_type | text | YES |  |
| severity | text | YES | 'info'::text |
| status | text | YES | 'pending'::text |
| payload | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |
| swept_at | timestamp with time zone | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (ai_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_event_pkey ON analytics.ai_event USING btree (ai_event_id)
CREATE INDEX idx_ai_event_pending ON analytics.ai_event USING btree (company_id, status) WHERE (status = 'pending'::text)


================================================
TABLE: analytics.ai_insight_job
================================================
schema: analytics
table: ai_insight_job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | NO |  |
| insight_type | text | YES |  |
| target_key | text | YES |  |
| context | jsonb | YES |  |
| status | text | YES | 'queued'::text |
| result_ja | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| processed_at | timestamp with time zone | NO |  |
| proposed_action | jsonb | NO |  |
| is_applied | boolean | YES | false |
| applied_at | timestamp with time zone | NO |  |
| applied_by | text | NO |  |
| rollback_of | uuid | NO |  |
| summary_type | text | NO |  |
| confidence | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (job_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_insight_job_pkey ON analytics.ai_insight_job USING btree (job_id)


================================================
TABLE: analytics.ai_job
================================================
schema: analytics
table: ai_job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| ai_job_id | bigint | YES | nextval('analytics.ai_job_ai_job_id_seq'::regclass) |
| company_id | uuid | YES |  |
| job_type | text | YES |  |
| params | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'pending'::text |
| decided_by | text | YES |  |
| created_at | timestamp with time zone | YES | now() |
| started_at | timestamp with time zone | NO |  |
| finished_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |
| requires_approval | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (ai_job_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_job_pkey ON analytics.ai_job USING btree (ai_job_id)
CREATE INDEX idx_ai_job_pending ON analytics.ai_job USING btree (company_id, status) WHERE (status = 'pending'::text)


================================================
TABLE: analytics.ai_job_type_master
================================================
schema: analytics
table: ai_job_type_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_type | text | YES |  |
| description | text | YES | ''::text |
| risk_level | text | YES | 'low'::text |
| default_requires_approval | boolean | YES | false |
| is_enabled | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (job_type)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_job_type_master_pkey ON analytics.ai_job_type_master USING btree (job_type)


================================================
TABLE: analytics.ai_kill_switch
================================================
schema: analytics
table: ai_kill_switch

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| scope | text | YES |  |
| is_enabled | boolean | YES | true |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (scope)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_kill_switch_pkey ON analytics.ai_kill_switch USING btree (scope)


================================================
TABLE: analytics.ai_module_manifest
================================================
schema: analytics
table: ai_module_manifest

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| module_name | text | YES |  |
| summary | text | YES | ''::text |
| scope | text | YES | ''::text |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (module_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_module_manifest_pkey ON analytics.ai_module_manifest USING btree (module_name)


================================================
TABLE: analytics.ai_rate_limit
================================================
schema: analytics
table: ai_rate_limit

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_type | text | YES |  |
| max_per_min | integer | YES | 30 |
| cooldown_sec | integer | YES | 60 |
| last_failed_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (job_type)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_rate_limit_pkey ON analytics.ai_rate_limit USING btree (job_type)


================================================
TABLE: analytics.audit_ai_feedback
================================================
schema: analytics
table: audit_ai_feedback

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| feedback_id | bigint | YES | nextval('analytics.audit_ai_feedback_feedback_id_seq'::regclass) |
| alert_event_id | bigint | YES |  |
| judgement_id | bigint | NO |  |
| feedback_type | text | YES |  |
| comment | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (feedback_id)

FOREIGN KEYS
FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE
FOREIGN KEY (judgement_id) REFERENCES analytics.audit_alert_ai_judgement(judgement_id) ON DELETE SET NULL

INDEX
CREATE UNIQUE INDEX audit_ai_feedback_pkey ON analytics.audit_ai_feedback USING btree (feedback_id)


================================================
TABLE: analytics.audit_ai_job
================================================
schema: analytics
table: audit_ai_job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_id | bigint | YES | nextval('analytics.audit_ai_job_job_id_seq'::regclass) |
| alert_event_id | bigint | YES |  |
| status | text | YES | 'queued'::text |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| started_at | timestamp with time zone | NO |  |
| finished_at | timestamp with time zone | NO |  |
| retry_count | integer | YES | 0 |

PRIMARY KEY
PRIMARY KEY (job_id)

FOREIGN KEYS
FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX audit_ai_job_pkey ON analytics.audit_ai_job USING btree (job_id)
CREATE UNIQUE INDEX audit_ai_job_alert_event_id_key ON analytics.audit_ai_job USING btree (alert_event_id)


================================================
TABLE: analytics.audit_ai_llm_result
================================================
schema: analytics
table: audit_ai_llm_result

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| llm_result_id | bigint | YES | nextval('analytics.audit_ai_llm_result_llm_result_id_seq'::regclass) |
| alert_event_id | bigint | YES |  |
| judgement_json | jsonb | YES |  |
| model_name | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (llm_result_id)

FOREIGN KEYS
FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX audit_ai_llm_result_pkey ON analytics.audit_ai_llm_result USING btree (llm_result_id)


================================================
TABLE: analytics.audit_alert_ai_judgement
================================================
schema: analytics
table: audit_alert_ai_judgement

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| judgement_id | bigint | YES | nextval('analytics.audit_alert_ai_judgement_judgement_id_seq'::regclass) |
| alert_event_id | bigint | YES |  |
| is_anomaly | boolean | YES |  |
| confidence | numeric | YES |  |
| judgement_reason | text | YES |  |
| decided_by | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (judgement_id)

FOREIGN KEYS
FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX audit_alert_ai_judgement_pkey ON analytics.audit_alert_ai_judgement USING btree (judgement_id)
CREATE UNIQUE INDEX audit_alert_ai_judgement_alert_event_id_key ON analytics.audit_alert_ai_judgement USING btree (alert_event_id)


================================================
TABLE: analytics.audit_alert_event
================================================
schema: analytics
table: audit_alert_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| alert_event_id | bigint | YES | nextval('analytics.audit_alert_event_alert_event_id_seq'::regclass) |
| rule_id | bigint | YES |  |
| company_id | uuid | YES |  |
| window_start | timestamp with time zone | YES |  |
| window_end | timestamp with time zone | YES |  |
| matched_count | integer | YES |  |
| severity | integer | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (alert_event_id)

FOREIGN KEYS
FOREIGN KEY (rule_id) REFERENCES analytics.audit_alert_rule(rule_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX audit_alert_event_pkey ON analytics.audit_alert_event USING btree (alert_event_id)
CREATE UNIQUE INDEX ux_alert_event_dedupe ON analytics.audit_alert_event USING btree (rule_id, company_id, window_end)


================================================
TABLE: analytics.audit_alert_notification
================================================
schema: analytics
table: audit_alert_notification

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | bigint | YES | nextval('analytics.audit_alert_notification_notification_id_seq'::regclass) |
| alert_event_id | bigint | YES |  |
| channel_type | text | YES |  |
| destination | text | YES |  |
| status | text | YES |  |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX audit_alert_notification_pkey ON analytics.audit_alert_notification USING btree (notification_id)
CREATE INDEX ix_alert_notification_status ON analytics.audit_alert_notification USING btree (status, created_at)


================================================
TABLE: analytics.audit_alert_rule
================================================
schema: analytics
table: audit_alert_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_id | bigint | YES | nextval('analytics.audit_alert_rule_rule_id_seq'::regclass) |
| company_id | uuid | YES |  |
| rule_name | text | YES |  |
| is_enabled | boolean | YES | true |
| window_seconds | integer | YES |  |
| threshold_count | integer | YES |  |
| table_name_like | text | NO |  |
| actions | ARRAY | NO |  |
| severity_base | integer | YES |  |
| severity_cap | integer | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_alert_rule_pkey ON analytics.audit_alert_rule USING btree (rule_id)
CREATE INDEX ix_audit_alert_rule_company ON analytics.audit_alert_rule USING btree (company_id, is_enabled)


================================================
TABLE: analytics.fact_metric
================================================
schema: analytics
table: fact_metric

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| fact_id | bigint | YES | nextval('analytics.fact_metric_fact_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | NO |  |
| metric_code | text | YES |  |
| metric_date | date | YES |  |
| metric_value | numeric | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (fact_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX fact_metric_pkey ON analytics.fact_metric USING btree (fact_id)
CREATE INDEX idx_fact_metric_lookup ON analytics.fact_metric USING btree (company_id, metric_code, metric_date DESC)


================================================
TABLE: analytics.notification_queue
================================================
schema: analytics
table: notification_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | bigint | YES | nextval('analytics.notification_queue_notification_id_seq'::regclass) |
| company_id | uuid | YES |  |
| channel | text | YES |  |
| destination | text | YES |  |
| payload | jsonb | YES |  |
| status | text | YES | 'pending'::text |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_queue_pkey ON analytics.notification_queue USING btree (notification_id)
CREATE INDEX idx_notification_pending ON analytics.notification_queue USING btree (status) WHERE (status = 'pending'::text)


================================================
TABLE: analytics.sla_breach_event
================================================
schema: analytics
table: sla_breach_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| breach_id | uuid | YES | gen_random_uuid() |
| domain | text | YES |  |
| p90_seconds | integer | YES |  |
| threshold_seconds | integer | YES |  |
| severity | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (breach_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_breach_event_pkey ON analytics.sla_breach_event USING btree (breach_id)


================================================
TABLE: analytics.sla_definition
================================================
schema: analytics
table: sla_definition

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| domain | text | YES |  |
| threshold_seconds | integer | YES |  |
| severity | text | YES | 'warn'::text |

PRIMARY KEY
PRIMARY KEY (domain)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_definition_pkey ON analytics.sla_definition USING btree (domain)


================================================
TABLE: analytics.sla_escalation_target
================================================
schema: analytics
table: sla_escalation_target

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| domain | text | YES |  |
| channel_type | text | YES |  |
| destination | text | YES |  |
| severity | text | YES | 'critical'::text |

PRIMARY KEY
PRIMARY KEY (domain)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_escalation_target_pkey ON analytics.sla_escalation_target USING btree (domain)


================================================
TABLE: audit.audit_event
================================================
schema: audit
table: audit_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_event_id | bigint | YES | nextval('audit.audit_event_audit_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| occurred_at | timestamp with time zone | YES |  |
| recorded_at | timestamp with time zone | YES | now() |
| business_domain | text | YES |  |
| event_key | text | YES |  |
| task_name | text | NO |  |
| audit_scope | text | YES |  |
| severity | text | YES |  |
| reason_code | text | YES |  |
| approval_required | boolean | YES | false |
| approved_by | uuid | NO |  |
| approved_at | timestamp with time zone | NO |  |
| context | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (audit_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_event_pkey ON audit.audit_event USING btree (audit_event_id)
CREATE UNIQUE INDEX ux_audit_event_unique ON audit.audit_event USING btree (company_id, occurred_at, business_domain, event_key, reason_code)


================================================
TABLE: audit.audit_reason_policy
================================================
schema: audit
table: audit_reason_policy

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| reason_code | text | YES |  |
| default_severity | text | YES |  |
| approval_required | boolean | YES |  |
| auto_fix_allowed | boolean | YES |  |
| quarantine_on_fail | boolean | YES |  |
| description | text | YES |  |

PRIMARY KEY
PRIMARY KEY (reason_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_reason_policy_pkey ON audit.audit_reason_policy USING btree (reason_code)


================================================
TABLE: audit.audit_target_table
================================================
schema: audit
table: audit_target_table

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| table_schema | text | YES |  |
| table_name | text | YES |  |
| audit_level | text | YES | 'FULL'::text |
| audited_columns | jsonb | NO |  |
| reason | text | NO |  |
| decided_by | text | NO |  |
| decided_at | timestamp with time zone | YES | now() |
| is_enabled | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (table_schema, table_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_target_table_pkey ON audit.audit_target_table USING btree (table_schema, table_name)


================================================
TABLE: audit.audit_trail_db
================================================
schema: audit
table: audit_trail_db

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_db_id | bigint | YES | nextval('audit.audit_trail_db_audit_trail_db_id_seq'::regclass) |
| company_id | uuid | NO |  |
| table_schema | text | YES |  |
| table_name | text | YES |  |
| action | text | YES |  |
| pk | jsonb | NO |  |
| row_before | jsonb | NO |  |
| row_after | jsonb | NO |  |
| changed_columns | jsonb | NO |  |
| actor | text | NO |  |
| request_id | uuid | NO |  |
| txid | bigint | YES | txid_current() |
| occurred_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_db_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_db_pkey ON audit.audit_trail_db USING btree (audit_trail_db_id)


================================================
TABLE: audit.entity_status_history
================================================
schema: audit
table: entity_status_history

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| status_history_id | bigint | YES | nextval('audit.entity_status_history_status_history_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | bigint | YES |  |
| status_code | text | YES |  |
| status_name | text | NO |  |
| reason | text | NO |  |
| changed_by | uuid | NO |  |
| changed_at | timestamp with time zone | YES | now() |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (status_history_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX entity_status_history_pkey ON audit.entity_status_history USING btree (status_history_id)
CREATE INDEX idx_entity_status_history_entity ON audit.entity_status_history USING btree (entity_type, entity_id)
CREATE INDEX idx_entity_status_history_company ON audit.entity_status_history USING btree (company_id)


================================================
TABLE: audit.event
================================================
schema: audit
table: event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_event_id | bigint | YES | nextval('audit.event_audit_event_id_seq'::regclass) |
| company_id | uuid | NO |  |
| event_type | text | YES |  |
| severity | text | YES | 'info'::text |
| actor | text | YES | 'system'::text |
| ref_id | text | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE INDEX ix_audit_event_company_time ON audit.event USING btree (company_id, created_at DESC)
CREATE UNIQUE INDEX event_pkey ON audit.event USING btree (audit_event_id)


================================================
TABLE: audit.exec_audit_event
================================================
schema: audit
table: exec_audit_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_event_id | bigint | YES | nextval('audit.exec_audit_event_audit_event_id_seq'::regclass) |
| request_id | bigint | NO |  |
| event_type | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX exec_audit_event_pkey ON audit.exec_audit_event USING btree (audit_event_id)


================================================
TABLE: audit.ng_event
================================================
schema: audit
table: ng_event

description: Internal audit & runtime control canonical table (event_key enabled).

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| ng_event_id | bigint | YES | nextval('audit.ng_event_ng_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| occurred_at | timestamp with time zone | YES | now() |
| event_key | text | YES |  |
| task_name | text | NO |  |
| audit_scope | text | YES |  |
| severity | text | YES |  |
| reason_code | text | YES |  |
| phase | text | NO |  |
| retry_count | integer | YES | 0 |
| auto_fixed | boolean | YES | false |
| quarantined | boolean | YES | false |
| approval_required | boolean | YES | false |
| approved_by | uuid | NO |  |
| approved_at | timestamp with time zone | NO |  |
| business_domain | text | NO |  |
| context | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (ng_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ng_event_pkey ON audit.ng_event USING btree (ng_event_id)
CREATE INDEX idx_ng_event_company_time ON audit.ng_event USING btree (company_id, occurred_at DESC)
CREATE INDEX idx_ng_event_event_key ON audit.ng_event USING btree (event_key)
CREATE INDEX idx_ng_event_scope_severity ON audit.ng_event USING btree (audit_scope, severity)
CREATE INDEX idx_ng_event_quarantined ON audit.ng_event USING btree (quarantined) WHERE (quarantined = true)


================================================
TABLE: audit.notification_channel
================================================
schema: audit
table: notification_channel

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| channel_id | uuid | YES | gen_random_uuid() |
| channel_type | text | YES |  |
| destination | text | YES |  |
| is_enabled | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (channel_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_channel_pkey ON audit.notification_channel USING btree (channel_id)


================================================
TABLE: audit.notification_delivery_log
================================================
schema: audit
table: notification_delivery_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| delivery_log_id | bigint | YES | nextval('audit.notification_delivery_log_delivery_log_id_seq'::regclass) |
| notification_id | bigint | YES |  |
| channel_type | text | YES |  |
| request_body | jsonb | NO |  |
| response_http_status | integer | NO |  |
| response_body | jsonb | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (delivery_log_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_delivery_log_pkey ON audit.notification_delivery_log USING btree (delivery_log_id)
CREATE INDEX idx_delivery_log_nid ON audit.notification_delivery_log USING btree (notification_id)


================================================
TABLE: audit.ops_audit_log
================================================
schema: audit
table: ops_audit_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_id | bigint | YES | nextval('audit.ops_audit_log_audit_id_seq'::regclass) |
| job_id | bigint | NO |  |
| event_type | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| logged_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ops_audit_log_pkey ON audit.ops_audit_log USING btree (audit_id)


================================================
TABLE: audit.slack_interaction_log
================================================
schema: audit
table: slack_interaction_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| interaction_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | YES |  |
| action | text | YES |  |
| actor | text | YES |  |
| payload | jsonb | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (interaction_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX slack_interaction_log_pkey ON audit.slack_interaction_log USING btree (interaction_id)


================================================
TABLE: billing.checkout_session
================================================
schema: billing
table: checkout_session

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| checkout_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| company_id | uuid | YES |  |
| customer_code | text | NO |  |
| provider | text | YES | 'stripe'::text |
| status | text | YES | 'created'::text |
| stripe_session_id | text | NO |  |
| stripe_url | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (checkout_id)

FOREIGN KEYS
FOREIGN KEY (invoice_id) REFERENCES billing.invoice(invoice_id)

INDEX
CREATE UNIQUE INDEX checkout_session_pkey ON billing.checkout_session USING btree (checkout_id)
CREATE INDEX idx_checkout_invoice ON billing.checkout_session USING btree (invoice_id, created_at DESC)


================================================
TABLE: billing.issuer_profile
================================================
schema: billing
table: issuer_profile

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| issuer_name | text | YES |  |
| issuer_postal_code | text | NO |  |
| issuer_address1 | text | NO |  |
| issuer_address2 | text | NO |  |
| issuer_tel | text | NO |  |
| issuer_email | text | NO |  |
| issuer_reg_no | text | NO |  |
| bank_name | text | NO |  |
| bank_branch | text | NO |  |
| bank_account_type | text | NO |  |
| bank_account_no | text | NO |  |
| bank_account_name | text | NO |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX issuer_profile_pkey ON billing.issuer_profile USING btree (company_id)


================================================
TABLE: ci.escalation_outbox
================================================
schema: ci
table: escalation_outbox

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| outbox_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | YES |  |
| payload | jsonb | YES |  |
| status | text | YES | 'queued'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (outbox_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX escalation_outbox_pkey ON ci.escalation_outbox USING btree (outbox_id)
CREATE UNIQUE INDEX uq_escalation_outbox_queued ON ci.escalation_outbox USING btree (request_id) WHERE (status = 'queued'::text)


================================================
TABLE: ci.json_schema_check_log
================================================
schema: ci
table: json_schema_check_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| check_id | uuid | YES | gen_random_uuid() |
| check_scope | text | YES |  |
| schema_name | text | YES |  |
| status | text | YES |  |
| diff_summary | text | NO |  |
| checked_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (check_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX json_schema_check_log_pkey ON ci.json_schema_check_log USING btree (check_id)


================================================
TABLE: ci.kill_switch
================================================
schema: ci
table: kill_switch

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| switch_name | text | YES |  |
| is_enabled | boolean | YES | true |
| reason | text | NO |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (switch_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX kill_switch_pkey ON ci.kill_switch USING btree (switch_name)


================================================
TABLE: ci.ops_notification_queue
================================================
schema: ci
table: ops_notification_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | uuid | YES | gen_random_uuid() |
| channel | text | YES |  |
| destination | text | YES |  |
| payload | jsonb | YES |  |
| status | text | YES | 'pending'::text |
| error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ops_notification_queue_pkey ON ci.ops_notification_queue USING btree (notification_id)
CREATE INDEX idx_ops_notification_pending ON ci.ops_notification_queue USING btree (status, created_at)


================================================
TABLE: ci.schema_ai_review_job
================================================
schema: ci
table: schema_ai_review_job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | YES |  |
| status | text | YES | 'queued'::text |
| prompt | text | YES |  |
| response | text | NO |  |
| error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (job_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX schema_ai_review_job_pkey ON ci.schema_ai_review_job USING btree (job_id)
CREATE UNIQUE INDEX schema_ai_review_job_request_id_key ON ci.schema_ai_review_job USING btree (request_id)
CREATE INDEX idx_schema_ai_review_job_status ON ci.schema_ai_review_job USING btree (status, created_at)


================================================
TABLE: ci.schema_change_request
================================================
schema: ci
table: schema_change_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| request_id | uuid | YES | gen_random_uuid() |
| schema_name | text | YES |  |
| requested_by | text | YES |  |
| diff_summary | text | YES |  |
| status | text | YES | 'pending'::text |
| requested_at | timestamp with time zone | YES | now() |
| approved_by | text | NO |  |
| approved_at | timestamp with time zone | NO |  |
| review_status | text | YES | 'pending'::text |
| review_summary | text | NO |  |
| reviewed_at | timestamp with time zone | NO |  |
| domain | text | NO |  |
| review_summary_ja | text | NO |  |
| company_id | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX schema_change_request_pkey ON ci.schema_change_request USING btree (request_id)


================================================
TABLE: ci.schema_review_prompt_template
================================================
schema: ci
table: schema_review_prompt_template

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| template_id | uuid | YES | gen_random_uuid() |
| domain | text | YES |  |
| schema_name | text | YES |  |
| is_enabled | boolean | YES | true |
| prompt_prefix | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (template_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX schema_review_prompt_template_pkey ON ci.schema_review_prompt_template USING btree (template_id)
CREATE UNIQUE INDEX schema_review_prompt_template_domain_schema_name_key ON ci.schema_review_prompt_template USING btree (domain, schema_name)


================================================
TABLE: ci.schema_review_summary
================================================
schema: ci
table: schema_review_summary

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| request_id | uuid | YES |  |
| summary_ja | text | YES |  |
| generated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX schema_review_summary_pkey ON ci.schema_review_summary USING btree (request_id)


================================================
TABLE: ci.sla_escalation_policy
================================================
schema: ci
table: sla_escalation_policy

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| policy_id | uuid | YES | gen_random_uuid() |
| domain | text | YES |  |
| threshold_min | integer | YES |  |
| severity | text | YES | 'high'::text |
| is_enabled | boolean | YES | true |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (policy_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_escalation_policy_pkey ON ci.sla_escalation_policy USING btree (policy_id)
CREATE UNIQUE INDEX sla_escalation_policy_domain_key ON ci.sla_escalation_policy USING btree (domain)


================================================
TABLE: ci.slack_interaction_log
================================================
schema: ci
table: slack_interaction_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| interaction_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | NO |  |
| action | text | NO |  |
| actor | text | NO |  |
| payload | jsonb | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (interaction_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX slack_interaction_log_pkey ON ci.slack_interaction_log USING btree (interaction_id)


================================================
TABLE: compliance.audit_action
================================================
schema: compliance
table: audit_action

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_action_id | bigint | YES | nextval('compliance.audit_action_audit_action_id_seq'::regclass) |
| audit_issue_id | bigint | YES |  |
| action_plan | text | YES |  |
| owner_id | uuid | NO |  |
| due_date | date | NO |  |
| status_code | text | YES | 'OPEN'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_action_id)

FOREIGN KEYS
FOREIGN KEY (audit_issue_id) REFERENCES compliance.audit_issue(audit_issue_id) ON DELETE CASCADE
FOREIGN KEY (owner_id) REFERENCES core.app_user(user_id)

INDEX
CREATE UNIQUE INDEX audit_action_pkey ON compliance.audit_action USING btree (audit_action_id)


================================================
TABLE: compliance.audit_event
================================================
schema: compliance
table: audit_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_event_id | bigint | YES | nextval('compliance.audit_event_audit_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| iso_standard_id | bigint | NO |  |
| audit_date | date | YES |  |
| audit_type | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_event_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (iso_standard_id) REFERENCES compliance.iso_standard(iso_standard_id)

INDEX
CREATE UNIQUE INDEX audit_event_pkey ON compliance.audit_event USING btree (audit_event_id)


================================================
TABLE: compliance.audit_issue
================================================
schema: compliance
table: audit_issue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_issue_id | bigint | YES | nextval('compliance.audit_issue_audit_issue_id_seq'::regclass) |
| audit_event_id | bigint | YES |  |
| iso_clause_id | bigint | NO |  |
| severity | text | YES | 'MINOR'::text |
| description | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_issue_id)

FOREIGN KEYS
FOREIGN KEY (audit_event_id) REFERENCES compliance.audit_event(audit_event_id) ON DELETE CASCADE
FOREIGN KEY (iso_clause_id) REFERENCES compliance.iso_clause(iso_clause_id)

INDEX
CREATE UNIQUE INDEX audit_issue_pkey ON compliance.audit_issue USING btree (audit_issue_id)


================================================
TABLE: compliance.iso_clause
================================================
schema: compliance
table: iso_clause

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| iso_clause_id | bigint | YES | nextval('compliance.iso_clause_iso_clause_id_seq'::regclass) |
| iso_standard_id | bigint | YES |  |
| clause_code | text | YES |  |
| clause_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (iso_clause_id)

FOREIGN KEYS
FOREIGN KEY (iso_standard_id) REFERENCES compliance.iso_standard(iso_standard_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX iso_clause_pkey ON compliance.iso_clause USING btree (iso_clause_id)
CREATE UNIQUE INDEX iso_clause_iso_standard_id_clause_code_key ON compliance.iso_clause USING btree (iso_standard_id, clause_code)


================================================
TABLE: compliance.iso_standard
================================================
schema: compliance
table: iso_standard

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| iso_standard_id | bigint | YES | nextval('compliance.iso_standard_iso_standard_id_seq'::regclass) |
| iso_code | text | YES |  |
| iso_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (iso_standard_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX iso_standard_pkey ON compliance.iso_standard USING btree (iso_standard_id)
CREATE UNIQUE INDEX iso_standard_iso_code_key ON compliance.iso_standard USING btree (iso_code)


================================================
TABLE: core.admin_user
================================================
schema: core
table: admin_user

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| admin_user_id | bigint | YES | nextval('core.admin_user_admin_user_id_seq'::regclass) |
| company_id | uuid | YES |  |
| user_id | uuid | NO |  |
| email | text | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (admin_user_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX admin_user_pkey ON core.admin_user USING btree (admin_user_id)
CREATE UNIQUE INDEX admin_user_company_id_user_id_key ON core.admin_user USING btree (company_id, user_id)


================================================
TABLE: core.app_user
================================================
schema: core
table: app_user

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| user_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| email | text | YES |  |
| display_name | text | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (user_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX app_user_pkey ON core.app_user USING btree (user_id)
CREATE UNIQUE INDEX app_user_email_key ON core.app_user USING btree (email)


================================================
TABLE: core.audit_column_weight
================================================
schema: core
table: audit_column_weight

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| column_weight_id | bigint | YES | nextval('core.audit_column_weight_column_weight_id_seq'::regclass) |
| company_id | uuid | NO |  |
| entity_type_like | text | YES |  |
| column_name | text | YES |  |
| weight | numeric | YES | 1.0 |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (column_weight_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_column_weight_pkey ON core.audit_column_weight USING btree (column_weight_id)
CREATE UNIQUE INDEX audit_column_weight_company_id_entity_type_like_column_name_key ON core.audit_column_weight USING btree (company_id, entity_type_like, column_name)


================================================
TABLE: core.audit_entity_pk_map
================================================
schema: core
table: audit_entity_pk_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| schema_name | text | YES |  |
| table_name | text | YES |  |
| pk_column | text | YES |  |

PRIMARY KEY
PRIMARY KEY (schema_name, table_name)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_entity_pk_map_pkey ON core.audit_entity_pk_map USING btree (schema_name, table_name)


================================================
TABLE: core.audit_impact_rule
================================================
schema: core
table: audit_impact_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_id | bigint | YES | nextval('core.audit_impact_rule_rule_id_seq'::regclass) |
| company_id | uuid | NO |  |
| entity_type_like | text | YES |  |
| action | text | YES |  |
| base_weight | numeric | YES | 1.0 |
| is_active | boolean | YES | true |
| priority | integer | YES | 100 |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_impact_rule_pkey ON core.audit_impact_rule USING btree (rule_id)
CREATE INDEX idx_audit_impact_rule_lookup ON core.audit_impact_rule USING btree (company_id, action, priority)


================================================
TABLE: core.audit_trail_2025_12
================================================
schema: core
table: audit_trail_2025_12

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2025_12_pkey ON core.audit_trail_2025_12 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2025_12_entity_type_entity_id_idx ON core.audit_trail_2025_12 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2025_12_entity_type_entity_id_performed_at_idx ON core.audit_trail_2025_12 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2025_12_company_id_entity_type_entity_id_idx ON core.audit_trail_2025_12 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2025_12_company_id_performed_at_idx ON core.audit_trail_2025_12 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_01
================================================
schema: core
table: audit_trail_2026_01

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_01_pkey ON core.audit_trail_2026_01 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_01_entity_type_entity_id_idx ON core.audit_trail_2026_01 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_01_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_01 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_01_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_01 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_01_company_id_performed_at_idx ON core.audit_trail_2026_01 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_02
================================================
schema: core
table: audit_trail_2026_02

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_02_pkey ON core.audit_trail_2026_02 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_02_entity_type_entity_id_idx ON core.audit_trail_2026_02 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_02_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_02 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_02_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_02 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_02_company_id_performed_at_idx ON core.audit_trail_2026_02 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_03
================================================
schema: core
table: audit_trail_2026_03

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_03_pkey ON core.audit_trail_2026_03 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_03_entity_type_entity_id_idx ON core.audit_trail_2026_03 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_03_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_03 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_03_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_03 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_03_company_id_performed_at_idx ON core.audit_trail_2026_03 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_04
================================================
schema: core
table: audit_trail_2026_04

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_04_pkey ON core.audit_trail_2026_04 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_04_entity_type_entity_id_idx ON core.audit_trail_2026_04 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_04_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_04 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_04_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_04 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_04_company_id_performed_at_idx ON core.audit_trail_2026_04 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_05
================================================
schema: core
table: audit_trail_2026_05

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_05_pkey ON core.audit_trail_2026_05 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_05_entity_type_entity_id_idx ON core.audit_trail_2026_05 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_05_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_05 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_05_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_05 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_05_company_id_performed_at_idx ON core.audit_trail_2026_05 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_06
================================================
schema: core
table: audit_trail_2026_06

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_06_pkey ON core.audit_trail_2026_06 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_06_entity_type_entity_id_idx ON core.audit_trail_2026_06 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_06_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_06 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_06_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_06 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_06_company_id_performed_at_idx ON core.audit_trail_2026_06 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_07
================================================
schema: core
table: audit_trail_2026_07

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_07_pkey ON core.audit_trail_2026_07 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_07_entity_type_entity_id_idx ON core.audit_trail_2026_07 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_07_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_07 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_07_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_07 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_07_company_id_performed_at_idx ON core.audit_trail_2026_07 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.audit_trail_2026_08
================================================
schema: core
table: audit_trail_2026_08

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_trail_id | bigint | YES | nextval('core.audit_trail_audit_trail_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| action_category | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| performed_by | uuid | NO |  |
| performed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_trail_id, performed_at)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_2026_08_pkey ON core.audit_trail_2026_08 USING btree (audit_trail_id, performed_at)
CREATE INDEX audit_trail_2026_08_entity_type_entity_id_idx ON core.audit_trail_2026_08 USING btree (entity_type, entity_id)
CREATE INDEX audit_trail_2026_08_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_08 USING btree (entity_type, entity_id, performed_at DESC)
CREATE INDEX audit_trail_2026_08_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_08 USING btree (company_id, entity_type, entity_id)
CREATE INDEX audit_trail_2026_08_company_id_performed_at_idx ON core.audit_trail_2026_08 USING btree (company_id, performed_at DESC)


================================================
TABLE: core.company
================================================
schema: core
table: company

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES | gen_random_uuid() |
| company_code | text | YES |  |
| company_name | text | YES |  |
| currency_code | text | YES | 'JPY'::text |
| timezone | text | YES | 'Asia/Tokyo'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX company_pkey ON core.company USING btree (company_id)
CREATE UNIQUE INDEX company_company_code_key ON core.company USING btree (company_code)


================================================
TABLE: core.company_license
================================================
schema: core
table: company_license

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_license_id | bigint | YES | nextval('core.company_license_company_license_id_seq'::regclass) |
| company_id | uuid | YES |  |
| license_code | text | YES |  |
| purchased_at | timestamp with time zone | YES | now() |
| expires_at | timestamp with time zone | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (company_license_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (license_code) REFERENCES core.license_master(code)

INDEX
CREATE UNIQUE INDEX company_license_pkey ON core.company_license USING btree (company_license_id)
CREATE UNIQUE INDEX company_license_company_id_license_code_key ON core.company_license USING btree (company_id, license_code)


================================================
TABLE: core.company_permission
================================================
schema: core
table: company_permission

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_permission_id | bigint | YES | nextval('core.company_permission_company_permission_id_seq'::regclass) |
| company_id | uuid | YES |  |
| permission_code | text | YES |  |
| enabled | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_permission_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX company_permission_pkey ON core.company_permission USING btree (company_permission_id)
CREATE UNIQUE INDEX company_permission_company_id_permission_code_key ON core.company_permission USING btree (company_id, permission_code)


================================================
TABLE: core.company_users
================================================
schema: core
table: company_users

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_user_id | bigint | YES | nextval('core.company_users_company_user_id_seq'::regclass) |
| company_id | uuid | YES |  |
| user_id | uuid | YES |  |
| role_code | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_user_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX company_users_pkey ON core.company_users USING btree (company_user_id)
CREATE UNIQUE INDEX company_users_company_id_user_id_key ON core.company_users USING btree (company_id, user_id)


================================================
TABLE: core.document_sequence
================================================
schema: core
table: document_sequence

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sequence_id | bigint | YES | nextval('core.document_sequence_sequence_id_seq'::regclass) |
| company_id | uuid | YES |  |
| doc_type | text | YES |  |
| prefix | text | YES | ''::text |
| current_no | bigint | YES | 0 |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (sequence_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX document_sequence_pkey ON core.document_sequence USING btree (sequence_id)
CREATE UNIQUE INDEX document_sequence_company_id_doc_type_key ON core.document_sequence USING btree (company_id, doc_type)


================================================
TABLE: core.entity_attribute_def
================================================
schema: core
table: entity_attribute_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| attribute_def_id | bigint | YES | nextval('core.entity_attribute_def_attribute_def_id_seq'::regclass) |
| entity_type | text | YES |  |
| attribute_code | text | YES |  |
| attribute_name | text | YES |  |
| data_type | text | YES |  |
| is_required | boolean | YES | false |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (attribute_def_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX entity_attribute_def_pkey ON core.entity_attribute_def USING btree (attribute_def_id)
CREATE UNIQUE INDEX entity_attribute_def_entity_type_attribute_code_key ON core.entity_attribute_def USING btree (entity_type, attribute_code)


================================================
TABLE: core.entity_attribute_value
================================================
schema: core
table: entity_attribute_value

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| attribute_value_id | bigint | YES | nextval('core.entity_attribute_value_attribute_value_id_seq'::regclass) |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| attribute_def_id | bigint | YES |  |
| value_text | text | NO |  |
| value_number | numeric | NO |  |
| value_date | date | NO |  |
| value_boolean | boolean | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (attribute_value_id)

FOREIGN KEYS
FOREIGN KEY (attribute_def_id) REFERENCES core.entity_attribute_def(attribute_def_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX entity_attribute_value_pkey ON core.entity_attribute_value USING btree (attribute_value_id)
CREATE UNIQUE INDEX entity_attribute_value_entity_type_entity_id_attribute_def__key ON core.entity_attribute_value USING btree (entity_type, entity_id, attribute_def_id)


================================================
TABLE: core.feature_toggle
================================================
schema: core
table: feature_toggle

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| feature_key | text | YES |  |
| is_enabled | boolean | YES | false |
| updated_at | timestamp with time zone | YES | now() |
| updated_by | uuid | YES |  |

PRIMARY KEY
PRIMARY KEY (company_id, feature_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX feature_toggle_pkey ON core.feature_toggle USING btree (company_id, feature_key)


================================================
TABLE: core.license_master
================================================
schema: core
table: license_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| code | text | YES |  |
| name | text | YES |  |
| description | text | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX license_master_pkey ON core.license_master USING btree (code)


================================================
TABLE: core.login_history
================================================
schema: core
table: login_history

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| login_id | bigint | YES | nextval('core.login_history_login_id_seq'::regclass) |
| user_id | uuid | YES |  |
| logged_in_at | timestamp with time zone | YES | now() |
| ip_addr | inet | NO |  |
| user_agent | text | NO |  |

PRIMARY KEY
PRIMARY KEY (login_id)

FOREIGN KEYS
FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX login_history_pkey ON core.login_history USING btree (login_id)


================================================
TABLE: core.payment_method
================================================
schema: core
table: payment_method

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payment_method_code | text | YES |  |
| payment_method_name | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (payment_method_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX payment_method_pkey ON core.payment_method USING btree (payment_method_code)


================================================
TABLE: core.payment_term
================================================
schema: core
table: payment_term

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payment_term_id | bigint | YES | nextval('core.payment_term_payment_term_id_seq'::regclass) |
| term_code | text | YES |  |
| term_name | text | YES |  |
| closing_day | integer | NO |  |
| payment_offset_month | integer | YES | 0 |
| payment_day | integer | NO |  |
| description | text | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (payment_term_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX payment_term_pkey ON core.payment_term USING btree (payment_term_id)
CREATE UNIQUE INDEX payment_term_term_code_key ON core.payment_term USING btree (term_code)


================================================
TABLE: core.permission_group_permissions
================================================
schema: core
table: permission_group_permissions

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| group_id | bigint | YES |  |
| permission_id | bigint | YES |  |

PRIMARY KEY
PRIMARY KEY (group_id, permission_id)

FOREIGN KEYS
FOREIGN KEY (group_id) REFERENCES core.permission_groups(group_id) ON DELETE CASCADE
FOREIGN KEY (permission_id) REFERENCES core.permissions(permission_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX permission_group_permissions_pkey ON core.permission_group_permissions USING btree (group_id, permission_id)


================================================
TABLE: core.permission_groups
================================================
schema: core
table: permission_groups

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| group_id | bigint | YES | nextval('core.permission_groups_group_id_seq'::regclass) |
| company_id | uuid | YES |  |
| group_code | text | YES |  |
| group_name | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (group_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX permission_groups_pkey ON core.permission_groups USING btree (group_id)
CREATE UNIQUE INDEX permission_groups_company_id_group_code_key ON core.permission_groups USING btree (company_id, group_code)


================================================
TABLE: core.permissions
================================================
schema: core
table: permissions

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| permission_id | bigint | YES | nextval('core.permissions_permission_id_seq'::regclass) |
| company_id | uuid | NO |  |
| code | text | YES |  |
| name | text | YES |  |
| description | text | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (permission_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX permissions_pkey ON core.permissions USING btree (permission_id)
CREATE UNIQUE INDEX permissions_company_id_code_key ON core.permissions USING btree (company_id, code)


================================================
TABLE: core.posting_profile
================================================
schema: core
table: posting_profile

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| posting_profile_id | bigint | YES | nextval('core.posting_profile_posting_profile_id_seq'::regclass) |
| company_id | uuid | YES |  |
| profile_code | text | YES |  |
| source_type | text | YES |  |
| debit_account_id | bigint | YES |  |
| credit_account_id | bigint | YES |  |
| description | text | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (posting_profile_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (credit_account_id) REFERENCES core.accounts(account_id)
FOREIGN KEY (debit_account_id) REFERENCES core.accounts(account_id)

INDEX
CREATE UNIQUE INDEX posting_profile_pkey ON core.posting_profile USING btree (posting_profile_id)
CREATE UNIQUE INDEX posting_profile_company_id_profile_code_key ON core.posting_profile USING btree (company_id, profile_code)


================================================
TABLE: core.reason_code_master
================================================
schema: core
table: reason_code_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| reason_code | text | YES |  |
| reason_name | text | YES |  |
| target_ops | ARRAY | YES |  |
| is_active | boolean | YES | true |
| valid_from | date | YES | CURRENT_DATE |
| valid_to | date | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (reason_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX reason_code_master_pkey ON core.reason_code_master USING btree (reason_code)


================================================
TABLE: core.status_history
================================================
schema: core
table: status_history

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| status_history_id | bigint | YES | nextval('core.status_history_status_history_id_seq'::regclass) |
| company_id | uuid | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| from_status_code | text | NO |  |
| to_status_code | text | YES |  |
| changed_by | uuid | NO |  |
| changed_at | timestamp with time zone | YES | now() |
| reason | text | NO |  |

PRIMARY KEY
PRIMARY KEY (status_history_id)

FOREIGN KEYS
FOREIGN KEY (changed_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX status_history_pkey ON core.status_history USING btree (status_history_id)
CREATE INDEX idx_status_history_entity ON core.status_history USING btree (company_id, entity_type, entity_id, changed_at DESC)


================================================
TABLE: core.status_master
================================================
schema: core
table: status_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| status_id | bigint | YES | nextval('core.status_master_status_id_seq'::regclass) |
| entity_type | text | YES |  |
| status_code | text | YES |  |
| status_name | text | YES |  |
| sort_order | integer | YES | 0 |
| is_terminal | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (status_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX status_master_pkey ON core.status_master USING btree (status_id)
CREATE UNIQUE INDEX status_master_entity_type_status_code_key ON core.status_master USING btree (entity_type, status_code)


================================================
TABLE: core.sync_queue
================================================
schema: core
table: sync_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sync_id | bigint | YES | nextval('core.sync_queue_sync_id_seq'::regclass) |
| company_id | uuid | NO |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| action | text | YES |  |
| payload | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'PENDING'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (sync_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sync_queue_pkey ON core.sync_queue USING btree (sync_id)
CREATE INDEX idx_sync_queue_status ON core.sync_queue USING btree (status, created_at)


================================================
TABLE: core.system_setting
================================================
schema: core
table: system_setting

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| setting_key | text | YES |  |
| setting_value | jsonb | YES | '{}'::jsonb |
| updated_at | timestamp with time zone | YES | now() |
| updated_by | uuid | YES |  |

PRIMARY KEY
PRIMARY KEY (company_id, setting_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX system_setting_pkey ON core.system_setting USING btree (company_id, setting_key)


================================================
TABLE: core.uom
================================================
schema: core
table: uom

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| uom_code | text | YES |  |
| uom_name | text | YES |  |
| uom_type | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (uom_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX uom_pkey ON core.uom USING btree (uom_code)


================================================
TABLE: core.uom_conversion
================================================
schema: core
table: uom_conversion

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| from_uom_code | text | YES |  |
| to_uom_code | text | YES |  |
| conversion_rate | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (from_uom_code, to_uom_code)

FOREIGN KEYS
FOREIGN KEY (from_uom_code) REFERENCES core.uom(uom_code)
FOREIGN KEY (to_uom_code) REFERENCES core.uom(uom_code)

INDEX
CREATE UNIQUE INDEX uom_conversion_pkey ON core.uom_conversion USING btree (from_uom_code, to_uom_code)


================================================
TABLE: core.user_permissions
================================================
schema: core
table: user_permissions

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| user_id | uuid | YES |  |
| permission_id | bigint | YES |  |
| granted_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (user_id, permission_id)

FOREIGN KEYS
FOREIGN KEY (permission_id) REFERENCES core.permissions(permission_id) ON DELETE CASCADE
FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX user_permissions_pkey ON core.user_permissions USING btree (user_id, permission_id)


================================================
TABLE: cron.job
================================================
schema: cron
table: job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| jobid | bigint | YES | nextval('cron.jobid_seq'::regclass) |
| schedule | text | YES |  |
| command | text | YES |  |
| nodename | text | YES | 'localhost'::text |
| nodeport | integer | YES | inet_server_port() |
| database | text | YES | current_database() |
| username | text | YES | CURRENT_USER |
| active | boolean | YES | true |
| jobname | text | NO |  |

PRIMARY KEY
PRIMARY KEY (jobid)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX job_pkey ON cron.job USING btree (jobid)
CREATE UNIQUE INDEX jobname_username_uniq ON cron.job USING btree (jobname, username)


================================================
TABLE: cron.job_run_details
================================================
schema: cron
table: job_run_details

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| jobid | bigint | NO |  |
| runid | bigint | YES | nextval('cron.runid_seq'::regclass) |
| job_pid | integer | NO |  |
| database | text | NO |  |
| username | text | NO |  |
| command | text | NO |  |
| status | text | NO |  |
| return_message | text | NO |  |
| start_time | timestamp with time zone | NO |  |
| end_time | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (runid)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX job_run_details_pkey ON cron.job_run_details USING btree (runid)


================================================
TABLE: devops.codegen_artifact
================================================
schema: devops
table: codegen_artifact

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| artifact_id | uuid | YES | gen_random_uuid() |
| run_id | uuid | YES |  |
| kind | text | YES |  |
| path | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (artifact_id)

FOREIGN KEYS
FOREIGN KEY (run_id) REFERENCES devops.codegen_run(run_id)

INDEX
CREATE UNIQUE INDEX codegen_artifact_pkey ON devops.codegen_artifact USING btree (artifact_id)


================================================
TABLE: devops.codegen_run
================================================
schema: devops
table: codegen_run

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| run_id | uuid | YES | gen_random_uuid() |
| phase | text | YES |  |
| input_hash | text | YES |  |
| status | text | YES |  |
| generated_at | timestamp with time zone | YES | now() |
| note | text | NO |  |

PRIMARY KEY
PRIMARY KEY (run_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX codegen_run_pkey ON devops.codegen_run USING btree (run_id)


================================================
TABLE: finance.bank_statement_header
================================================
schema: finance
table: bank_statement_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| bank_statement_id | bigint | YES | nextval('finance.bank_statement_header_bank_statement_id_seq'::regclass) |
| bank_account_id | bigint | YES |  |
| statement_date | date | YES |  |
| imported_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (bank_statement_id)

FOREIGN KEYS
FOREIGN KEY (bank_account_id) REFERENCES finance.bank_account(bank_account_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX bank_statement_header_pkey ON finance.bank_statement_header USING btree (bank_statement_id)
CREATE UNIQUE INDEX bank_statement_header_bank_account_id_statement_date_key ON finance.bank_statement_header USING btree (bank_account_id, statement_date)


================================================
TABLE: finance.bank_statement_line
================================================
schema: finance
table: bank_statement_line

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| bank_statement_line_id | bigint | YES | nextval('finance.bank_statement_line_bank_statement_line_id_seq'::regclass) |
| bank_statement_id | bigint | YES |  |
| line_no | integer | YES |  |
| transaction_date | date | YES |  |
| description | text | NO |  |
| debit_amount | numeric | YES | 0 |
| credit_amount | numeric | YES | 0 |
| balance_amount | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (bank_statement_line_id)

FOREIGN KEYS
FOREIGN KEY (bank_statement_id) REFERENCES finance.bank_statement_header(bank_statement_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX bank_statement_line_pkey ON finance.bank_statement_line USING btree (bank_statement_line_id)
CREATE UNIQUE INDEX bank_statement_line_bank_statement_id_line_no_key ON finance.bank_statement_line USING btree (bank_statement_id, line_no)


================================================
TABLE: finance.payment
================================================
schema: finance
table: payment

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payment_id | bigint | YES | nextval('finance.payment_payment_id_seq'::regclass) |
| company_id | uuid | YES |  |
| payment_type | text | YES |  |
| partner_type | text | YES |  |
| partner_id | bigint | YES |  |
| payment_date | date | YES |  |
| amount | numeric | YES |  |
| bank_account_id | bigint | NO |  |
| status_code | text | YES | 'POSTED'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (payment_id)

FOREIGN KEYS
FOREIGN KEY (bank_account_id) REFERENCES finance.bank_account(bank_account_id)
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX payment_pkey ON finance.payment USING btree (payment_id)


================================================
TABLE: finance.payment_allocation
================================================
schema: finance
table: payment_allocation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payment_allocation_id | bigint | YES | nextval('finance.payment_allocation_payment_allocation_id_seq'::regclass) |
| payment_id | bigint | YES |  |
| source_type | text | YES |  |
| source_id | bigint | YES |  |
| allocated_amount | numeric | YES |  |
| allocated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (payment_allocation_id)

FOREIGN KEYS
FOREIGN KEY (payment_id) REFERENCES finance.payment(payment_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX payment_allocation_pkey ON finance.payment_allocation USING btree (payment_allocation_id)


================================================
TABLE: finance.system_control
================================================
schema: finance
table: system_control

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| control_key | text | YES |  |
| control_value | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (control_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX system_control_pkey ON finance.system_control USING btree (control_key)


================================================
TABLE: govern.decision_policy
================================================
schema: govern
table: decision_policy

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| policy_key | text | YES |  |
| policy_body | text | YES |  |
| version | integer | YES | 1 |
| is_active | boolean | YES | true |
| updated_at | timestamp with time zone | YES | now() |
| updated_by | uuid | YES |  |

PRIMARY KEY
PRIMARY KEY (company_id, policy_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX decision_policy_pkey ON govern.decision_policy USING btree (company_id, policy_key)


================================================
TABLE: governance.ai_actor_registry
================================================
schema: governance
table: ai_actor_registry

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| actor_id | uuid | YES | gen_random_uuid() |
| actor_name | text | YES |  |
| actor_type | text | YES | 'ai'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |
| last_seen_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (actor_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_actor_registry_pkey ON governance.ai_actor_registry USING btree (actor_id)


================================================
TABLE: governance.anomaly_rule
================================================
schema: governance
table: anomaly_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_id | uuid | YES | gen_random_uuid() |
| is_active | boolean | YES | true |
| rule_key | text | YES |  |
| severity | text | YES | 'warn'::text |
| threshold | numeric | NO |  |
| window_sec | integer | YES | 300 |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX anomaly_rule_pkey ON governance.anomaly_rule USING btree (rule_id)
CREATE UNIQUE INDEX anomaly_rule_rule_key_key ON governance.anomaly_rule USING btree (rule_key)


================================================
TABLE: governance.autonomy_config
================================================
schema: governance
table: autonomy_config

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| config_id | bigint | YES |  |
| updated_at | timestamp with time zone | YES | now() |
| updated_by | text | YES | CURRENT_USER |
| autonomy_mode | text | YES | 'manual'::text |
| min_confidence | numeric | YES | 0.900 |
| max_risk_score | numeric | YES | 0.300 |
| require_dryrun_ok | boolean | YES | true |
| auto_enqueue_apply | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (config_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX autonomy_config_pkey ON governance.autonomy_config USING btree (config_id)


================================================
TABLE: governance.autonomy_tuning_log
================================================
schema: governance
table: autonomy_tuning_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| tuning_id | uuid | YES | gen_random_uuid() |
| tuned_at | timestamp with time zone | YES | now() |
| before_min_conf | numeric | NO |  |
| before_max_risk | numeric | NO |  |
| after_min_conf | numeric | NO |  |
| after_max_risk | numeric | NO |  |
| window_applied | integer | NO |  |
| window_failed | integer | NO |  |
| note | text | NO |  |

PRIMARY KEY
PRIMARY KEY (tuning_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX autonomy_tuning_log_pkey ON governance.autonomy_tuning_log USING btree (tuning_id)


================================================
TABLE: governance.business_rule
================================================
schema: governance
table: business_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| business_rule_id | bigint | YES | nextval('governance.business_rule_business_rule_id_seq'::regclass) |
| company_id | uuid | YES |  |
| rule_code | text | YES |  |
| target_entity | text | YES |  |
| rule_type | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (business_rule_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX business_rule_pkey ON governance.business_rule USING btree (business_rule_id)
CREATE UNIQUE INDEX business_rule_company_id_rule_code_key ON governance.business_rule USING btree (company_id, rule_code)


================================================
TABLE: governance.business_rule_action
================================================
schema: governance
table: business_rule_action

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_action_id | bigint | YES | nextval('governance.business_rule_action_rule_action_id_seq'::regclass) |
| business_rule_id | bigint | YES |  |
| action_type | text | YES |  |
| action_value | text | NO |  |

PRIMARY KEY
PRIMARY KEY (rule_action_id)

FOREIGN KEYS
FOREIGN KEY (business_rule_id) REFERENCES governance.business_rule(business_rule_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX business_rule_action_pkey ON governance.business_rule_action USING btree (rule_action_id)


================================================
TABLE: governance.business_rule_condition
================================================
schema: governance
table: business_rule_condition

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_condition_id | bigint | YES | nextval('governance.business_rule_condition_rule_condition_id_seq'::regclass) |
| business_rule_id | bigint | YES |  |
| condition_expr | text | YES |  |
| priority | integer | YES | 1 |

PRIMARY KEY
PRIMARY KEY (rule_condition_id)

FOREIGN KEYS
FOREIGN KEY (business_rule_id) REFERENCES governance.business_rule(business_rule_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX business_rule_condition_pkey ON governance.business_rule_condition USING btree (rule_condition_id)


================================================
TABLE: governance.contract_header
================================================
schema: governance
table: contract_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| contract_id | bigint | YES | nextval('governance.contract_header_contract_id_seq'::regclass) |
| company_id | uuid | YES |  |
| contract_type | text | YES |  |
| partner_type | text | YES |  |
| partner_id | bigint | YES |  |
| start_date | date | YES |  |
| end_date | date | NO |  |
| status_code | text | YES | 'ACTIVE'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (contract_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX contract_header_pkey ON governance.contract_header USING btree (contract_id)


================================================
TABLE: governance.contract_item_price
================================================
schema: governance
table: contract_item_price

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| contract_item_price_id | bigint | YES | nextval('governance.contract_item_price_contract_item_price_id_seq'::regclass) |
| item_id | uuid | YES |  |
| price | numeric | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (contract_item_price_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX contract_item_price_pkey ON governance.contract_item_price USING btree (contract_item_price_id)


================================================
TABLE: governance.decision_log
================================================
schema: governance
table: decision_log

description: Phase5 判断証跡（必須）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| decision_log_id | uuid | YES | gen_random_uuid() |
| subject | text | YES |  |
| decided_by | text | YES |  |
| decision | text | YES |  |
| reason | text | YES |  |
| decided_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (decision_log_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX decision_log_pkey ON governance.decision_log USING btree (decision_log_id)


================================================
TABLE: governance.document_archive
================================================
schema: governance
table: document_archive

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| document_archive_id | bigint | YES | nextval('governance.document_archive_document_archive_id_seq'::regclass) |
| company_id | uuid | YES |  |
| document_category_id | bigint | YES |  |
| related_entity_type | text | NO |  |
| related_entity_id | text | NO |  |
| file_path | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (document_archive_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (document_category_id) REFERENCES governance.document_category(document_category_id)

INDEX
CREATE UNIQUE INDEX document_archive_pkey ON governance.document_archive USING btree (document_archive_id)


================================================
TABLE: governance.document_category
================================================
schema: governance
table: document_category

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| document_category_id | bigint | YES | nextval('governance.document_category_document_category_id_seq'::regclass) |
| category_code | text | YES |  |
| category_name | text | YES |  |
| retention_years | integer | YES | 7 |

PRIMARY KEY
PRIMARY KEY (document_category_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX document_category_pkey ON governance.document_category USING btree (document_category_id)
CREATE UNIQUE INDEX document_category_category_code_key ON governance.document_category USING btree (category_code)


================================================
TABLE: governance.execution_lock
================================================
schema: governance
table: execution_lock

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| lock_key | text | YES |  |
| holder | text | YES |  |
| acquired_at | timestamp with time zone | YES | now() |
| ttl_sec | integer | YES | 60 |

PRIMARY KEY
PRIMARY KEY (lock_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX execution_lock_pkey ON governance.execution_lock USING btree (lock_key)


================================================
TABLE: governance.freeze_state
================================================
schema: governance
table: freeze_state

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| freeze_id | bigint | YES |  |
| enabled | boolean | YES | false |
| reason | text | NO |  |
| updated_by | text | YES | CURRENT_USER |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (freeze_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX freeze_state_pkey ON governance.freeze_state USING btree (freeze_id)
CREATE INDEX freeze_state_latest_idx ON governance.freeze_state USING btree (updated_at DESC)


================================================
TABLE: governance.governance_action_log
================================================
schema: governance
table: governance_action_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| action_id | bigint | YES |  |
| at | timestamp with time zone | YES | now() |
| actor | text | YES | CURRENT_USER |
| action_type | text | YES |  |
| ref_type | text | YES |  |
| ref_id | bigint | NO |  |
| payload | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (action_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX governance_action_log_pkey ON governance.governance_action_log USING btree (action_id)
CREATE INDEX governance_action_log_at_idx ON governance.governance_action_log USING btree (at DESC)


================================================
TABLE: governance.ops_event
================================================
schema: governance
table: ops_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_id | uuid | YES | gen_random_uuid() |
| created_at | timestamp with time zone | YES | now() |
| severity | text | YES | 'info'::text |
| event_type | text | YES |  |
| message | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ops_event_pkey ON governance.ops_event USING btree (event_id)
CREATE INDEX ops_event_created_idx ON governance.ops_event USING btree (created_at DESC)


================================================
TABLE: governance.policy_apply_queue
================================================
schema: governance
table: policy_apply_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| apply_id | bigint | YES | nextval('governance.policy_apply_queue_apply_id_seq'::regclass) |
| requested_at | timestamp with time zone | YES | now() |
| requested_by | text | YES | CURRENT_USER |
| source_policy_change_id | bigint | NO |  |
| title | text | YES |  |
| sql_text | text | YES |  |
| status | text | YES | 'pending'::text |
| applied_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |
| dryrun_status | text | NO |  |
| risk_score | numeric | NO |  |
| confidence | numeric | NO |  |
| executor_hint | text | NO |  |

PRIMARY KEY
PRIMARY KEY (apply_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_apply_queue_pkey ON governance.policy_apply_queue USING btree (apply_id)
CREATE INDEX policy_apply_queue_status_idx ON governance.policy_apply_queue USING btree (status, requested_at)


================================================
TABLE: governance.policy_change_queue
================================================
schema: governance
table: policy_change_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| policy_change_id | bigint | YES | nextval('governance.policy_change_queue_policy_change_id_seq'::regclass) |
| source_alert_event_id | bigint | NO |  |
| policy_key | text | YES |  |
| proposed_action | text | YES |  |
| proposed_value | jsonb | YES |  |
| confidence | numeric | YES |  |
| status | text | YES | 'pending'::text |
| created_at | timestamp with time zone | YES | now() |
| approved_at | timestamp with time zone | NO |  |
| requested_at | timestamp with time zone | YES |  |
| requested_by | text | YES |  |
| title | text | NO |  |
| sql_text | text | NO |  |
| applied_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (policy_change_id)

FOREIGN KEYS
FOREIGN KEY (source_alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id)

INDEX
CREATE INDEX policy_change_queue_status_idx ON governance.policy_change_queue USING btree (status, requested_at)
CREATE UNIQUE INDEX policy_change_queue_pkey ON governance.policy_change_queue USING btree (policy_change_id)


================================================
TABLE: governance.policy_dryrun_result
================================================
schema: governance
table: policy_dryrun_result

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| dryrun_id | uuid | YES | gen_random_uuid() |
| apply_id | bigint | YES |  |
| created_at | timestamp with time zone | YES | now() |
| status | text | YES | 'skipped'::text |
| notes | text | NO |  |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (dryrun_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_dryrun_result_pkey ON governance.policy_dryrun_result USING btree (dryrun_id)
CREATE INDEX policy_dryrun_result_apply_idx ON governance.policy_dryrun_result USING btree (apply_id, created_at DESC)


================================================
TABLE: governance.policy_execution_log
================================================
schema: governance
table: policy_execution_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| exec_id | uuid | YES | gen_random_uuid() |
| apply_id | bigint | NO |  |
| source_change_id | bigint | NO |  |
| title | text | NO |  |
| sql_text | text | YES |  |
| executor | text | YES | CURRENT_USER |
| executor_type | text | YES | 'service'::text |
| autonomy_mode | text | NO |  |
| dryrun_status | text | NO |  |
| status | text | YES | 'started'::text |
| started_at | timestamp with time zone | YES | now() |
| finished_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (exec_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_execution_log_pkey ON governance.policy_execution_log USING btree (exec_id)
CREATE INDEX policy_execution_log_started_idx ON governance.policy_execution_log USING btree (started_at DESC)


================================================
TABLE: governance.policy_feedback
================================================
schema: governance
table: policy_feedback

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| feedback_id | uuid | YES | gen_random_uuid() |
| apply_id | bigint | NO |  |
| source_change_id | bigint | NO |  |
| created_at | timestamp with time zone | YES | now() |
| actor | text | YES | CURRENT_USER |
| outcome | text | YES |  |
| confidence_delta | numeric | NO |  |
| risk_delta | numeric | NO |  |
| note | text | NO |  |

PRIMARY KEY
PRIMARY KEY (feedback_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_feedback_pkey ON governance.policy_feedback USING btree (feedback_id)
CREATE INDEX policy_feedback_created_idx ON governance.policy_feedback USING btree (created_at DESC)


================================================
TABLE: governance.policy_learning_event
================================================
schema: governance
table: policy_learning_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| learn_id | bigint | YES |  |
| at | timestamp with time zone | YES | now() |
| policy_change_id | bigint | NO |  |
| approval_id | bigint | NO |  |
| apply_id | bigint | NO |  |
| confidence | numeric | NO |  |
| risk_score | numeric | NO |  |
| outcome | text | YES |  |
| note | text | NO |  |
| payload | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (learn_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_learning_event_pkey ON governance.policy_learning_event USING btree (learn_id)
CREATE INDEX policy_learning_event_at_idx ON governance.policy_learning_event USING btree (at DESC)


================================================
TABLE: governance.policy_next
================================================
schema: governance
table: policy_next

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| policy_key | text | YES |  |
| policy_value | jsonb | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, policy_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_next_pkey ON governance.policy_next USING btree (company_id, policy_key)


================================================
TABLE: governance.role
================================================
schema: governance
table: role

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| role_id | uuid | YES | gen_random_uuid() |
| role_code | text | YES |  |
| description | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (role_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX role_pkey ON governance.role USING btree (role_id)
CREATE UNIQUE INDEX role_role_code_key ON governance.role USING btree (role_code)


================================================
TABLE: governance.role_permission
================================================
schema: governance
table: role_permission

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| role_code | text | YES |  |
| permission | text | YES |  |

PRIMARY KEY
PRIMARY KEY (role_code, permission)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX role_permission_pkey ON governance.role_permission USING btree (role_code, permission)


================================================
TABLE: governance.rollback_execution_log
================================================
schema: governance
table: rollback_execution_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| exec_id | uuid | YES | gen_random_uuid() |
| rollback_id | uuid | YES |  |
| started_at | timestamp with time zone | YES | now() |
| finished_at | timestamp with time zone | NO |  |
| status | text | YES | 'started'::text |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (exec_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX rollback_execution_log_pkey ON governance.rollback_execution_log USING btree (exec_id)
CREATE INDEX rollback_exec_started_idx ON governance.rollback_execution_log USING btree (started_at DESC)


================================================
TABLE: governance.rollback_plan
================================================
schema: governance
table: rollback_plan

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rollback_id | uuid | YES | gen_random_uuid() |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | CURRENT_USER |
| apply_id | bigint | NO |  |
| title | text | YES |  |
| rollback_sql | text | YES |  |
| status | text | YES | 'ready'::text |

PRIMARY KEY
PRIMARY KEY (rollback_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX rollback_plan_pkey ON governance.rollback_plan USING btree (rollback_id)
CREATE INDEX rollback_plan_created_idx ON governance.rollback_plan USING btree (created_at DESC)


================================================
TABLE: governance.sla_alert_event
================================================
schema: governance
table: sla_alert_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| alert_id | uuid | YES | gen_random_uuid() |
| created_at | timestamp with time zone | YES | now() |
| alert_type | text | YES |  |
| severity | text | YES | 'warn'::text |
| message | text | YES |  |
| snapshot | jsonb | NO |  |

PRIMARY KEY
PRIMARY KEY (alert_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_alert_event_pkey ON governance.sla_alert_event USING btree (alert_id)
CREATE INDEX sla_alert_event_created_idx ON governance.sla_alert_event USING btree (created_at DESC)


================================================
TABLE: hr.attendance_log
================================================
schema: hr
table: attendance_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| attendance_log_id | bigint | YES | nextval('hr.attendance_log_attendance_log_id_seq'::regclass) |
| company_id | uuid | YES |  |
| employee_id | bigint | YES |  |
| work_date | date | YES |  |
| clock_in | timestamp with time zone | NO |  |
| clock_out | timestamp with time zone | NO |  |
| work_minutes | integer | NO |  |

PRIMARY KEY
PRIMARY KEY (attendance_log_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX attendance_log_pkey ON hr.attendance_log USING btree (attendance_log_id)
CREATE UNIQUE INDEX attendance_log_company_id_employee_id_work_date_key ON hr.attendance_log USING btree (company_id, employee_id, work_date)


================================================
TABLE: hr.employment_contract
================================================
schema: hr
table: employment_contract

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| employment_contract_id | bigint | YES | nextval('hr.employment_contract_employment_contract_id_seq'::regclass) |
| company_id | uuid | YES |  |
| employee_id | bigint | YES |  |
| employment_type | text | YES |  |
| start_date | date | YES |  |
| end_date | date | NO |  |
| base_salary | numeric | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (employment_contract_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX employment_contract_pkey ON hr.employment_contract USING btree (employment_contract_id)


================================================
TABLE: hr.hr_department
================================================
schema: hr
table: hr_department

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| department_id | bigint | YES | nextval('hr.hr_department_department_id_seq'::regclass) |
| company_id | uuid | YES |  |
| department_code | text | YES |  |
| department_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (department_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX hr_department_pkey ON hr.hr_department USING btree (department_id)
CREATE UNIQUE INDEX hr_department_company_id_department_code_key ON hr.hr_department USING btree (company_id, department_code)


================================================
TABLE: hr.hr_position
================================================
schema: hr
table: hr_position

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| position_id | bigint | YES | nextval('hr.hr_position_position_id_seq'::regclass) |
| company_id | uuid | YES |  |
| position_code | text | YES |  |
| position_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (position_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX hr_position_pkey ON hr.hr_position USING btree (position_id)
CREATE UNIQUE INDEX hr_position_company_id_position_code_key ON hr.hr_position USING btree (company_id, position_code)


================================================
TABLE: hr.leave_request
================================================
schema: hr
table: leave_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| leave_request_id | bigint | YES | nextval('hr.leave_request_leave_request_id_seq'::regclass) |
| company_id | uuid | YES |  |
| employee_id | bigint | YES |  |
| leave_type_code | text | YES |  |
| start_date | date | YES |  |
| end_date | date | YES |  |
| status_code | text | YES | 'REQUESTED'::text |
| approved_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (leave_request_id)

FOREIGN KEYS
FOREIGN KEY (approved_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE
FOREIGN KEY (leave_type_code) REFERENCES hr.leave_type(leave_type_code)

INDEX
CREATE UNIQUE INDEX leave_request_pkey ON hr.leave_request USING btree (leave_request_id)


================================================
TABLE: hr.leave_type
================================================
schema: hr
table: leave_type

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| leave_type_code | text | YES |  |
| leave_type_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (leave_type_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX leave_type_pkey ON hr.leave_type USING btree (leave_type_code)


================================================
TABLE: hr.payroll_run
================================================
schema: hr
table: payroll_run

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payroll_run_id | bigint | YES | nextval('hr.payroll_run_payroll_run_id_seq'::regclass) |
| company_id | uuid | YES |  |
| pay_month | date | YES |  |
| status_code | text | YES | 'CALCULATED'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (payroll_run_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX payroll_run_pkey ON hr.payroll_run USING btree (payroll_run_id)
CREATE UNIQUE INDEX payroll_run_company_id_pay_month_key ON hr.payroll_run USING btree (company_id, pay_month)


================================================
TABLE: hr.payroll_slip
================================================
schema: hr
table: payroll_slip

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payroll_slip_id | bigint | YES | nextval('hr.payroll_slip_payroll_slip_id_seq'::regclass) |
| payroll_run_id | bigint | YES |  |
| employee_id | bigint | YES |  |
| gross_pay | numeric | YES | 0 |
| net_pay | numeric | YES | 0 |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (payroll_slip_id)

FOREIGN KEYS
FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id)
FOREIGN KEY (payroll_run_id) REFERENCES hr.payroll_run(payroll_run_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX payroll_slip_pkey ON hr.payroll_slip USING btree (payroll_slip_id)
CREATE UNIQUE INDEX payroll_slip_payroll_run_id_employee_id_key ON hr.payroll_slip USING btree (payroll_run_id, employee_id)


================================================
TABLE: hr.system_control
================================================
schema: hr
table: system_control

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| control_key | text | YES |  |
| control_value | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (control_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX system_control_pkey ON hr.system_control USING btree (control_key)


================================================
TABLE: integration.api_credential
================================================
schema: integration
table: api_credential

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| api_credential_id | bigint | YES | nextval('integration.api_credential_api_credential_id_seq'::regclass) |
| external_system_id | bigint | YES |  |
| auth_type | text | YES |  |
| credential_ref | text | YES |  |
| expires_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (api_credential_id)

FOREIGN KEYS
FOREIGN KEY (external_system_id) REFERENCES integration.external_system(external_system_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX api_credential_pkey ON integration.api_credential USING btree (api_credential_id)


================================================
TABLE: integration.audit_export_queue
================================================
schema: integration
table: audit_export_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| export_id | bigint | YES | nextval('integration.audit_export_queue_export_id_seq'::regclass) |
| company_id | uuid | YES |  |
| from_time | timestamp with time zone | YES |  |
| to_time | timestamp with time zone | YES |  |
| status | text | YES | 'PENDING'::text |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (export_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_export_queue_pkey ON integration.audit_export_queue USING btree (export_id)
CREATE INDEX idx_audit_export_queue_status ON integration.audit_export_queue USING btree (status, created_at)


================================================
TABLE: integration.external_event
================================================
schema: integration
table: external_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_id | uuid | YES |  |
| source | text | YES |  |
| event_type | text | YES |  |
| payload | jsonb | YES |  |
| signature | text | NO |  |
| signature_verified | boolean | NO | false |
| ingest_status | text | NO | 'RECEIVED'::text |
| created_at | timestamp with time zone | NO | now() |

PRIMARY KEY
PRIMARY KEY (event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX external_event_pkey ON integration.external_event USING btree (event_id)


================================================
TABLE: integration.external_system
================================================
schema: integration
table: external_system

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| external_system_id | bigint | YES | nextval('integration.external_system_external_system_id_seq'::regclass) |
| company_id | uuid | YES |  |
| system_code | text | YES |  |
| system_name | text | YES |  |
| system_type | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (external_system_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX external_system_pkey ON integration.external_system USING btree (external_system_id)
CREATE UNIQUE INDEX external_system_company_id_system_code_key ON integration.external_system USING btree (company_id, system_code)


================================================
TABLE: integration.integration_job
================================================
schema: integration
table: integration_job

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| integration_job_id | bigint | YES | nextval('integration.integration_job_integration_job_id_seq'::regclass) |
| external_system_id | bigint | YES |  |
| job_type | text | YES |  |
| schedule_type | text | YES | 'MANUAL'::text |
| last_run_at | timestamp with time zone | NO |  |
| last_status | text | NO |  |

PRIMARY KEY
PRIMARY KEY (integration_job_id)

FOREIGN KEYS
FOREIGN KEY (external_system_id) REFERENCES integration.external_system(external_system_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX integration_job_pkey ON integration.integration_job USING btree (integration_job_id)


================================================
TABLE: integration.integration_log
================================================
schema: integration
table: integration_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| integration_log_id | bigint | YES | nextval('integration.integration_log_integration_log_id_seq'::regclass) |
| integration_job_id | bigint | YES |  |
| status | text | YES |  |
| error_message | text | NO |  |
| executed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (integration_log_id)

FOREIGN KEYS
FOREIGN KEY (integration_job_id) REFERENCES integration.integration_job(integration_job_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX integration_log_pkey ON integration.integration_log USING btree (integration_log_id)


================================================
TABLE: integration.integration_outbox
================================================
schema: integration
table: integration_outbox

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_id | uuid | YES |  |
| source | text | YES | 'ERP'::text |
| company_id | uuid | YES |  |
| event_type | text | YES |  |
| occurred_at | timestamp with time zone | YES |  |
| payload | jsonb | YES |  |
| signature | text | NO |  |
| signature_version | integer | YES | 1 |
| dispatch_status | text | YES | 'PENDING'::text |
| dispatch_attempts | integer | YES | 0 |
| next_retry_at | timestamp with time zone | NO |  |
| last_dispatch_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX integration_outbox_pkey ON integration.integration_outbox USING btree (event_id)
CREATE INDEX idx_integration_outbox_status ON integration.integration_outbox USING btree (dispatch_status)
CREATE INDEX idx_integration_outbox_retry ON integration.integration_outbox USING btree (next_retry_at)
CREATE INDEX idx_integration_outbox_company ON integration.integration_outbox USING btree (company_id)


================================================
TABLE: integration.siem_delivery_queue
================================================
schema: integration
table: siem_delivery_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| delivery_id | bigint | YES | nextval('integration.siem_delivery_queue_delivery_id_seq'::regclass) |
| endpoint_id | bigint | YES |  |
| company_id | uuid | YES |  |
| audit_trail_id | bigint | YES |  |
| status | text | YES | 'PENDING'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| enqueued_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (delivery_id)

FOREIGN KEYS
FOREIGN KEY (endpoint_id) REFERENCES integration.siem_endpoint(endpoint_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX siem_delivery_queue_pkey ON integration.siem_delivery_queue USING btree (delivery_id)
CREATE UNIQUE INDEX siem_delivery_queue_endpoint_id_audit_trail_id_key ON integration.siem_delivery_queue USING btree (endpoint_id, audit_trail_id)
CREATE INDEX idx_siem_queue_status ON integration.siem_delivery_queue USING btree (status, enqueued_at)


================================================
TABLE: integration.siem_endpoint
================================================
schema: integration
table: siem_endpoint

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| endpoint_id | bigint | YES | nextval('integration.siem_endpoint_endpoint_id_seq'::regclass) |
| company_id | uuid | NO |  |
| endpoint_name | text | YES |  |
| endpoint_type | text | YES | 'HTTP'::text |
| url | text | YES |  |
| auth_ref | text | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (endpoint_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX siem_endpoint_pkey ON integration.siem_endpoint USING btree (endpoint_id)


================================================
TABLE: integration.webhook_endpoint
================================================
schema: integration
table: webhook_endpoint

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| webhook_id | bigint | YES | nextval('integration.webhook_endpoint_webhook_id_seq'::regclass) |
| company_id | uuid | YES |  |
| channel_type | text | YES |  |
| destination | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |
| to_user_id | text | NO |  |
| api_url | text | NO |  |

PRIMARY KEY
PRIMARY KEY (webhook_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX webhook_endpoint_pkey ON integration.webhook_endpoint USING btree (webhook_id)
CREATE INDEX ix_webhook_endpoint_company_active ON integration.webhook_endpoint USING btree (company_id, is_active, created_at DESC)


================================================
TABLE: licensing.company_feature
================================================
schema: licensing
table: company_feature

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_feature_id | bigint | YES | nextval('licensing.company_feature_company_feature_id_seq'::regclass) |
| company_id | uuid | YES |  |
| feature_key | text | YES |  |
| enabled | boolean | YES | false |
| starts_at | timestamp with time zone | NO |  |
| ends_at | timestamp with time zone | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_feature_id)

FOREIGN KEYS
FOREIGN KEY (feature_key) REFERENCES licensing.feature_master(feature_key)

INDEX
CREATE UNIQUE INDEX company_feature_pkey ON licensing.company_feature USING btree (company_feature_id)
CREATE UNIQUE INDEX company_feature_company_id_feature_key_key ON licensing.company_feature USING btree (company_id, feature_key)


================================================
TABLE: licensing.feature_master
================================================
schema: licensing
table: feature_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| feature_key | text | YES |  |
| feature_name | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (feature_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX feature_master_pkey ON licensing.feature_master USING btree (feature_key)


================================================
TABLE: manufacturing.bom_detail
================================================
schema: manufacturing
table: bom_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| bom_detail_id | bigint | YES | nextval('manufacturing.bom_detail_bom_detail_id_seq'::regclass) |
| bom_id | bigint | YES |  |
| component_item_id | bigint | YES |  |
| qty_per | numeric | YES |  |
| issue_method | text | YES | 'BACKFLUSH'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (bom_detail_id)

FOREIGN KEYS
FOREIGN KEY (bom_id) REFERENCES manufacturing.bom_header(bom_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX bom_detail_pkey ON manufacturing.bom_detail USING btree (bom_detail_id)


================================================
TABLE: manufacturing.bom_header
================================================
schema: manufacturing
table: bom_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| bom_id | bigint | YES | nextval('manufacturing.bom_header_bom_id_seq'::regclass) |
| company_id | uuid | YES |  |
| parent_item_id | bigint | YES |  |
| version | integer | YES | 1 |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (bom_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX bom_header_pkey ON manufacturing.bom_header USING btree (bom_id)
CREATE UNIQUE INDEX bom_header_company_id_parent_item_id_version_key ON manufacturing.bom_header USING btree (company_id, parent_item_id, version)


================================================
TABLE: manufacturing.manufacturing_cost_snapshot
================================================
schema: manufacturing
table: manufacturing_cost_snapshot

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| manufacturing_cost_snapshot_id | bigint | YES | nextval('manufacturing.manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq'::regclass) |
| company_id | uuid | YES |  |
| work_order_id | bigint | YES |  |
| total_cost | numeric | YES | 0 |
| snapshot_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (manufacturing_cost_snapshot_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX manufacturing_cost_snapshot_pkey ON manufacturing.manufacturing_cost_snapshot USING btree (manufacturing_cost_snapshot_id)
CREATE UNIQUE INDEX manufacturing_cost_snapshot_work_order_id_key ON manufacturing.manufacturing_cost_snapshot USING btree (work_order_id)


================================================
TABLE: manufacturing.manufacturing_execution
================================================
schema: manufacturing
table: manufacturing_execution

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| execution_id | bigint | YES | nextval('manufacturing.manufacturing_execution_execution_id_seq'::regclass) |
| company_id | uuid | YES |  |
| work_order_id | bigint | YES |  |
| warehouse_id | bigint | YES |  |
| executed_at | timestamp with time zone | YES | now() |
| status_code | text | YES | 'DONE'::text |

PRIMARY KEY
PRIMARY KEY (execution_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX manufacturing_execution_pkey ON manufacturing.manufacturing_execution USING btree (execution_id)


================================================
TABLE: manufacturing.manufacturing_execution_detail
================================================
schema: manufacturing
table: manufacturing_execution_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| manufacturing_execution_detail_id | bigint | YES | nextval('manufacturing.manufacturing_execution_detai_manufacturing_execution_detai_seq'::regclass) |
| execution_id | bigint | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (manufacturing_execution_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX manufacturing_execution_detail_pkey ON manufacturing.manufacturing_execution_detail USING btree (manufacturing_execution_detail_id)


================================================
TABLE: manufacturing.mps_plan
================================================
schema: manufacturing
table: mps_plan

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| mps_plan_id | bigint | YES | nextval('manufacturing.mps_plan_mps_plan_id_seq'::regclass) |
| item_id | uuid | YES |  |
| plan_date | date | YES |  |
| qty | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (mps_plan_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX mps_plan_pkey ON manufacturing.mps_plan USING btree (mps_plan_id)


================================================
TABLE: manufacturing.mps_run
================================================
schema: manufacturing
table: mps_run

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| mps_run_id | bigint | YES | nextval('manufacturing.mps_run_mps_run_id_seq'::regclass) |
| company_id | uuid | YES |  |
| run_type | text | YES | 'MONTHLY'::text |
| run_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (mps_run_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX mps_run_pkey ON manufacturing.mps_run USING btree (mps_run_id)


================================================
TABLE: manufacturing.mrp_allocation
================================================
schema: manufacturing
table: mrp_allocation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| mrp_allocation_id | bigint | YES | nextval('manufacturing.mrp_allocation_mrp_allocation_id_seq'::regclass) |
| mrp_requirement_id | bigint | YES |  |
| source_type | text | YES |  |
| source_id | text | YES |  |
| qty_allocated | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (mrp_allocation_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX mrp_allocation_pkey ON manufacturing.mrp_allocation USING btree (mrp_allocation_id)


================================================
TABLE: manufacturing.mrp_requirement
================================================
schema: manufacturing
table: mrp_requirement

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| mrp_requirement_id | bigint | YES | nextval('manufacturing.mrp_requirement_mrp_requirement_id_seq'::regclass) |
| item_id | uuid | YES |  |
| required_date | date | YES |  |
| qty | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (mrp_requirement_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX mrp_requirement_pkey ON manufacturing.mrp_requirement USING btree (mrp_requirement_id)


================================================
TABLE: manufacturing.mrp_run
================================================
schema: manufacturing
table: mrp_run

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| mrp_run_id | bigint | YES | nextval('manufacturing.mrp_run_mrp_run_id_seq'::regclass) |
| company_id | uuid | YES |  |
| run_type | text | YES | 'DAILY'::text |
| run_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (mrp_run_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX mrp_run_pkey ON manufacturing.mrp_run USING btree (mrp_run_id)


================================================
TABLE: manufacturing.process_master
================================================
schema: manufacturing
table: process_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| process_id | bigint | YES | nextval('manufacturing.process_master_process_id_seq'::regclass) |
| company_id | uuid | YES |  |
| process_code | text | YES |  |
| process_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (process_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX process_master_pkey ON manufacturing.process_master USING btree (process_id)
CREATE UNIQUE INDEX process_master_company_id_process_code_key ON manufacturing.process_master USING btree (company_id, process_code)


================================================
TABLE: manufacturing.routing_header
================================================
schema: manufacturing
table: routing_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| routing_header_id | bigint | YES | nextval('manufacturing.routing_header_routing_header_id_seq'::regclass) |
| item_id | uuid | YES |  |
| version | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (routing_header_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX routing_header_pkey ON manufacturing.routing_header USING btree (routing_header_id)


================================================
TABLE: manufacturing.routing_operation
================================================
schema: manufacturing
table: routing_operation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| routing_operation_id | bigint | YES | nextval('manufacturing.routing_operation_routing_operation_id_seq'::regclass) |
| routing_id | bigint | YES |  |
| operation_no | integer | YES |  |
| process_id | bigint | YES |  |
| std_time_minutes | numeric | YES | 0 |

PRIMARY KEY
PRIMARY KEY (routing_operation_id)

FOREIGN KEYS
FOREIGN KEY (process_id) REFERENCES manufacturing.process_master(process_id)

INDEX
CREATE UNIQUE INDEX routing_operation_pkey ON manufacturing.routing_operation USING btree (routing_operation_id)
CREATE UNIQUE INDEX routing_operation_routing_id_operation_no_key ON manufacturing.routing_operation USING btree (routing_id, operation_no)


================================================
TABLE: manufacturing.yield_metric
================================================
schema: manufacturing
table: yield_metric

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| yield_metric_id | bigint | YES | nextval('manufacturing.yield_metric_yield_metric_id_seq'::regclass) |
| company_id | uuid | YES |  |
| process_id | bigint | YES |  |
| metric_date | date | YES |  |
| yield_rate | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (yield_metric_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (process_id) REFERENCES manufacturing.process_master(process_id)

INDEX
CREATE UNIQUE INDEX yield_metric_pkey ON manufacturing.yield_metric USING btree (yield_metric_id)
CREATE UNIQUE INDEX yield_metric_process_id_metric_date_key ON manufacturing.yield_metric USING btree (process_id, metric_date)


================================================
TABLE: master.item
================================================
schema: master
table: item

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_id | uuid | YES |  |
| company_id | uuid | YES |  |
| item_name | text | YES |  |
| item_type | text | YES |  |
| item_class | text | YES |  |
| category_l | text | NO |  |
| category_m | text | NO |  |
| category_s | text | NO |  |
| uom_id | text | YES |  |
| content_name | text | NO |  |
| item_status | text | YES |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (item_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX item_pkey ON master.item USING btree (item_id)
CREATE INDEX idx_item_company ON master.item USING btree (company_id)
CREATE INDEX idx_item_status ON master.item USING btree (company_id, item_status)
CREATE UNIQUE INDEX ux_item_company_name ON master.item USING btree (company_id, item_name)


================================================
TABLE: master.shelf
================================================
schema: master
table: shelf

description: 純マスタ：棚番（人が見る表記）。Inventory判定には使わない。

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| shelf_id | uuid | YES | gen_random_uuid() |
| storage_location_id | uuid | YES |  |
| code | text | YES |  |
| display_label | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (shelf_id)

FOREIGN KEYS
FOREIGN KEY (storage_location_id) REFERENCES master.storage_location(storage_location_id)

INDEX
CREATE UNIQUE INDEX shelf_pkey ON master.shelf USING btree (shelf_id)
CREATE UNIQUE INDEX shelf_storage_location_id_code_key ON master.shelf USING btree (storage_location_id, code)


================================================
TABLE: master.storage_location
================================================
schema: master
table: storage_location

description: 純マスタ：保管エリア（ゾーン等）。数量・在庫・引当なし。

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| storage_location_id | uuid | YES | gen_random_uuid() |
| warehouse_id | uuid | YES |  |
| code | text | YES |  |
| name | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (storage_location_id)

FOREIGN KEYS
FOREIGN KEY (warehouse_id) REFERENCES master.warehouse(warehouse_id)

INDEX
CREATE UNIQUE INDEX storage_location_pkey ON master.storage_location USING btree (storage_location_id)
CREATE UNIQUE INDEX storage_location_warehouse_id_code_key ON master.storage_location USING btree (warehouse_id, code)


================================================
TABLE: master.warehouse
================================================
schema: master
table: warehouse

description: 純マスタ：倉庫。数量・在庫・状態は一切持たない。

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| warehouse_id | uuid | YES | gen_random_uuid() |
| code | text | YES |  |
| name | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (warehouse_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX warehouse_pkey ON master.warehouse USING btree (warehouse_id)
CREATE UNIQUE INDEX warehouse_code_key ON master.warehouse USING btree (code)


================================================
TABLE: media.asset
================================================
schema: media
table: asset

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| asset_id | bigint | YES | nextval('media.asset_asset_id_seq'::regclass) |
| asset_type | text | YES | 'IMAGE'::text |
| storage_provider | text | YES | 'supabase_storage'::text |
| bucket | text | NO |  |
| object_path | text | NO |  |
| public_url | text | NO |  |
| content_type | text | NO |  |
| byte_size | bigint | NO |  |
| sha256 | text | NO |  |
| width_px | integer | NO |  |
| height_px | integer | NO |  |
| note | text | NO |  |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (asset_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX asset_pkey ON media.asset USING btree (asset_id)


================================================
TABLE: media.asset_link
================================================
schema: media
table: asset_link

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| asset_id | bigint | YES |  |
| entity_table | text | YES |  |
| entity_id | bigint | YES |  |
| role | text | YES |  |
| sort_order | integer | YES | 1 |
| is_primary | boolean | YES | false |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (asset_id, entity_table, entity_id, role)

FOREIGN KEYS
FOREIGN KEY (asset_id) REFERENCES media.asset(asset_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX asset_link_pkey ON media.asset_link USING btree (asset_id, entity_table, entity_id, role)
CREATE INDEX ix_asset_link_entity_role ON media.asset_link USING btree (entity_table, entity_id, role, sort_order)
CREATE INDEX ix_asset_link_primary ON media.asset_link USING btree (entity_table, entity_id, role, is_primary)


================================================
TABLE: notify.ai_event
================================================
schema: notify
table: ai_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| ai_event_id | bigint | YES | nextval('notify.ai_event_ai_event_id_seq'::regclass) |
| company_id | uuid | YES |  |
| ai_rule_id | bigint | NO |  |
| title | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| severity | text | YES | 'warn'::text |
| status | text | YES | 'open'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (ai_event_id)

FOREIGN KEYS
FOREIGN KEY (ai_rule_id) REFERENCES notify.ai_rule(ai_rule_id) ON DELETE SET NULL

INDEX
CREATE UNIQUE INDEX ai_event_pkey ON notify.ai_event USING btree (ai_event_id)
CREATE INDEX idx_ai_event_company_status ON notify.ai_event USING btree (company_id, status)


================================================
TABLE: notify.ai_rule
================================================
schema: notify
table: ai_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| ai_rule_id | bigint | YES | nextval('notify.ai_rule_ai_rule_id_seq'::regclass) |
| company_id | uuid | YES |  |
| rule_key | text | YES |  |
| rule | jsonb | YES |  |
| severity | text | YES | 'warn'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (ai_rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_rule_pkey ON notify.ai_rule USING btree (ai_rule_id)
CREATE UNIQUE INDEX ai_rule_company_id_rule_key_key ON notify.ai_rule USING btree (company_id, rule_key)


================================================
TABLE: notify.audit_trail
================================================
schema: notify
table: audit_trail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_id | bigint | YES | nextval('notify.audit_trail_audit_id_seq'::regclass) |
| company_id | uuid | YES |  |
| actor_line_user_id | text | NO |  |
| actor | text | YES |  |
| action | text | YES |  |
| entity_type | text | NO |  |
| entity_id | text | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX audit_trail_pkey ON notify.audit_trail USING btree (audit_id)
CREATE INDEX idx_audit_company_created ON notify.audit_trail USING btree (company_id, created_at)
CREATE INDEX idx_audit_trail_company_created ON notify.audit_trail USING btree (company_id, created_at)


================================================
TABLE: notify.notification_log
================================================
schema: notify
table: notification_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | bigint | YES | nextval('notify.notification_log_notification_id_seq'::regclass) |
| company_id | uuid | YES |  |
| route_key | text | YES |  |
| line_user_id | text | YES |  |
| template_key | text | NO |  |
| payload | jsonb | YES |  |
| status | text | YES | 'queued'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| sent_at | timestamp with time zone | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sla_violation_id | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_log_idem_uk ON notify.notification_log USING btree (company_id, sla_violation_id, route_key, line_user_id) WHERE (sla_violation_id IS NOT NULL)
CREATE UNIQUE INDEX notification_log_pkey ON notify.notification_log USING btree (notification_id)
CREATE INDEX idx_notify_log_company_status ON notify.notification_log USING btree (company_id, status)
CREATE INDEX idx_notify_log_created_at ON notify.notification_log USING btree (created_at)
CREATE INDEX idx_notify_log_retry ON notify.notification_log USING btree (status, retry_count)


================================================
TABLE: notify.notification_route
================================================
schema: notify
table: notification_route

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| route_id | bigint | YES | nextval('notify.notification_route_route_id_seq'::regclass) |
| company_id | uuid | YES |  |
| route_key | text | YES |  |
| line_user_id | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (route_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_route_pkey ON notify.notification_route USING btree (route_id)
CREATE UNIQUE INDEX notification_route_company_id_route_key_line_user_id_key ON notify.notification_route USING btree (company_id, route_key, line_user_id)


================================================
TABLE: notify.notification_rule
================================================
schema: notify
table: notification_rule

description: SLA/イベントルールと通知テンプレート/チャネルの紐付け（正本）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| rule_key | text | YES |  |
| template_key | text | YES |  |
| channel | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, rule_key, channel)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_rule_pkey ON notify.notification_rule USING btree (company_id, rule_key, channel)


================================================
TABLE: notify.notification_template
================================================
schema: notify
table: notification_template

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| template_id | bigint | YES | nextval('notify.notification_template_template_id_seq'::regclass) |
| company_id | uuid | YES |  |
| template_key | text | YES |  |
| title | text | YES |  |
| body | text | YES |  |
| kind | text | YES | 'text'::text |
| severity | text | YES | 'info'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (template_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_template_pkey ON notify.notification_template USING btree (template_id)
CREATE UNIQUE INDEX notification_template_company_id_template_key_key ON notify.notification_template USING btree (company_id, template_key)
CREATE UNIQUE INDEX notification_template_template_key_uk ON notify.notification_template USING btree (template_key)


================================================
TABLE: ops.alert
================================================
schema: ops
table: alert

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| alert_id | bigint | YES | nextval('ops.alert_alert_id_seq'::regclass) |
| company_id | uuid | NO |  |
| alert_type | text | YES |  |
| severity | text | YES | 'warn'::text |
| status | text | YES | 'open'::text |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |
| closed_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (alert_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX alert_pkey ON ops.alert USING btree (alert_id)
CREATE INDEX ix_ops_alert_open ON ops.alert USING btree (company_id, status, created_at DESC)


================================================
TABLE: ops.alert_ack
================================================
schema: ops
table: alert_ack

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| alert_id | bigint | YES |  |
| company_id | uuid | NO |  |
| ack_by | text | YES | 'admin'::text |
| ack_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (alert_id)

FOREIGN KEYS
FOREIGN KEY (alert_id) REFERENCES ops.alert(alert_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX alert_ack_pkey ON ops.alert_ack USING btree (alert_id)


================================================
TABLE: ops.backup_log
================================================
schema: ops
table: backup_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| backup_id | uuid | YES | gen_random_uuid() |
| backup_type | text | YES |  |
| status | text | YES |  |
| location | text | NO |  |
| executed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (backup_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX backup_log_pkey ON ops.backup_log USING btree (backup_id)


================================================
TABLE: ops.business_event
================================================
schema: ops
table: business_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | NO |  |
| domain | text | YES |  |
| entity_type | text | YES |  |
| entity_id | uuid | YES |  |
| event_type | text | YES |  |
| amount | numeric | NO |  |
| currency | text | NO |  |
| created_by | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX business_event_pkey ON ops.business_event USING btree (event_id)


================================================
TABLE: ops.document_file
================================================
schema: ops
table: document_file

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| document_file_id | bigint | YES | nextval('ops.document_file_document_file_id_seq'::regclass) |
| document_type_code | text | YES |  |
| document_id | bigint | YES |  |
| file_path | text | YES |  |
| file_hash | text | YES |  |
| generated_at | timestamp with time zone | YES | now() |
| generated_by | uuid | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (document_file_id)

FOREIGN KEYS
FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code)

INDEX
CREATE UNIQUE INDEX document_file_pkey ON ops.document_file USING btree (document_file_id)


================================================
TABLE: ops.document_send_history
================================================
schema: ops
table: document_send_history

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| send_history_id | bigint | YES | nextval('ops.document_send_history_send_history_id_seq'::regclass) |
| document_type_code | text | YES |  |
| document_id | bigint | YES |  |
| channel_code | text | YES |  |
| resend_type_code | text | YES |  |
| send_fee_amount | numeric | YES | 0 |
| currency_code | text | YES | 'JPY'::text |
| send_status | text | YES |  |
| retry_count | integer | YES | 0 |
| sent_at | timestamp with time zone | NO |  |
| notified_at | timestamp with time zone | NO |  |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |
| company_id | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (send_history_id)

FOREIGN KEYS
FOREIGN KEY (channel_code) REFERENCES ops.send_channel_master(channel_code)
FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code)
FOREIGN KEY (resend_type_code) REFERENCES ops.resend_type_master(resend_type_code)

INDEX
CREATE UNIQUE INDEX document_send_history_pkey ON ops.document_send_history USING btree (send_history_id)
CREATE UNIQUE INDEX ux_ops_send_idempotent ON ops.document_send_history USING btree (document_type_code, document_id, channel_code, resend_type_code, created_at)


================================================
TABLE: ops.document_send_queue
================================================
schema: ops
table: document_send_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| send_queue_id | bigint | YES | nextval('ops.document_send_queue_send_queue_id_seq'::regclass) |
| document_type_code | text | YES |  |
| business_id | bigint | YES |  |
| channel_code | text | YES | 'EMAIL'::text |
| queued_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (send_queue_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX document_send_queue_pkey ON ops.document_send_queue USING btree (send_queue_id)


================================================
TABLE: ops.document_type_master
================================================
schema: ops
table: document_type_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| document_type_code | text | YES |  |
| document_type_name | text | YES |  |
| is_external | boolean | YES |  |
| is_chargeable_paper | boolean | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (document_type_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX document_type_master_pkey ON ops.document_type_master USING btree (document_type_code)


================================================
TABLE: ops.healthcheck_log
================================================
schema: ops
table: healthcheck_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| healthcheck_id | bigint | YES | nextval('ops.healthcheck_log_healthcheck_id_seq'::regclass) |
| run_id | text | YES |  |
| inet_server_addr | inet | NO |  |
| inet_server_port | integer | NO |  |
| ssl_on | boolean | NO |  |
| db_version | text | NO |  |
| status | text | YES |  |
| error_text | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (healthcheck_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX healthcheck_log_pkey ON ops.healthcheck_log USING btree (healthcheck_id)


================================================
TABLE: ops.job_execution_log
================================================
schema: ops
table: job_execution_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_execution_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| job_name | text | YES |  |
| status | text | YES |  |
| retry_count | integer | YES | 0 |
| can_retry | boolean | YES | true |
| started_at | timestamp with time zone | YES | now() |
| ended_at | timestamp with time zone | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (job_execution_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX job_execution_log_pkey ON ops.job_execution_log USING btree (job_execution_id)
CREATE INDEX job_execution_log_company_idx ON ops.job_execution_log USING btree (company_id, started_at DESC)
CREATE UNIQUE INDEX job_exec_idem_idx ON ops.job_execution_log USING btree (company_id, job_name, ((detail ->> 'outbox_id'::text))) WHERE (detail ? 'outbox_id'::text)


================================================
TABLE: ops.kill_switch
================================================
schema: ops
table: kill_switch

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| is_on | boolean | YES | false |
| reason | text | YES | ''::text |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX kill_switch_pkey ON ops.kill_switch USING btree (company_id)


================================================
TABLE: ops.notification_outbox
================================================
schema: ops
table: notification_outbox

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notification_id | bigint | YES | nextval('ops.notification_outbox_notification_id_seq'::regclass) |
| channel_code | text | YES |  |
| destination | text | NO |  |
| message | text | YES |  |
| payload | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'PENDING'::text |
| retry_count | integer | YES | 0 |
| max_retry | integer | YES | 3 |
| last_error | text | NO |  |
| run_after | timestamp with time zone | YES | now() |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |
| channel_type | text | NO |  |
| title | text | NO |  |
| body | text | NO |  |

PRIMARY KEY
PRIMARY KEY (notification_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_outbox_pkey ON ops.notification_outbox USING btree (notification_id)
CREATE INDEX ix_notification_pick ON ops.notification_outbox USING btree (status, run_after, notification_id)
CREATE INDEX ix_notification_outbox_pick ON ops.notification_outbox USING btree (status, retry_count, created_at)
CREATE INDEX ix_outbox_status ON ops.notification_outbox USING btree (status, created_at)


================================================
TABLE: ops.notify_queue
================================================
schema: ops
table: notify_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notify_id | bigint | YES | nextval('ops.notify_queue_notify_id_seq'::regclass) |
| company_id | uuid | NO |  |
| channel | text | YES | 'line'::text |
| title | text | YES | ''::text |
| body | text | YES | ''::text |
| severity | text | YES | 'info'::text |
| status | text | YES | 'queued'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |
| next_retry_at | timestamp with time zone | NO |  |
| dedupe_hash | text | NO |  |
| sending_started_at | timestamp with time zone | NO |  |
| locked_at | timestamp with time zone | NO |  |
| locked_by | text | NO |  |

PRIMARY KEY
PRIMARY KEY (notify_id)

FOREIGN KEYS
(none)

INDEX
CREATE INDEX ix_notify_queue_nextretry ON ops.notify_queue USING btree (next_retry_at, status)
CREATE INDEX ix_notify_queue_dedupe ON ops.notify_queue USING btree (dedupe_hash)
CREATE INDEX ix_notify_queue_next_retry ON ops.notify_queue USING btree (next_retry_at)
CREATE UNIQUE INDEX notify_queue_pkey ON ops.notify_queue USING btree (notify_id)
CREATE INDEX ix_notify_queue_status ON ops.notify_queue USING btree (status, created_at DESC)


================================================
TABLE: ops.ops_idempotency
================================================
schema: ops
table: ops_idempotency

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| idempotency_key | text | YES |  |
| job_type | text | YES |  |
| business_table | text | YES |  |
| business_id | bigint | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (idempotency_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ops_idempotency_pkey ON ops.ops_idempotency USING btree (idempotency_key)


================================================
TABLE: ops.ops_job_queue
================================================
schema: ops
table: ops_job_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_id | bigint | YES | nextval('ops.ops_job_queue_job_id_seq'::regclass) |
| job_type | text | YES |  |
| function_code | text | YES |  |
| document_type_code | text | YES |  |
| business_table | text | YES |  |
| business_id | bigint | YES |  |
| job_status | text | YES | 'PENDING'::text |
| retry_count | integer | YES | 0 |
| max_retry | integer | YES | 3 |
| locked_at | timestamp with time zone | NO |  |
| locked_by | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| executed_at | timestamp with time zone | NO |  |
| payload | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'PENDING'::text |
| priority | integer | YES | 100 |
| run_after | timestamp with time zone | YES | now() |
| attempts | integer | YES | 0 |
| max_attempts | integer | YES | 3 |
| last_error | text | NO |  |
| created_by | uuid | NO |  |
| updated_at | timestamp with time zone | YES | now() |
| picked_at | timestamp with time zone | NO |  |
| finished_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (job_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ops_job_queue_pkey ON ops.ops_job_queue USING btree (job_id)
CREATE INDEX idx_ops_job_pending ON ops.ops_job_queue USING btree (job_status, created_at)
CREATE INDEX ix_ops_job_queue_pick ON ops.ops_job_queue USING btree (status, run_after, priority, job_id)
CREATE INDEX ix_ops_job_queue_locked ON ops.ops_job_queue USING btree (locked_at)
CREATE INDEX ix_ops_job_queue_business ON ops.ops_job_queue USING btree (business_table, business_id)


================================================
TABLE: ops.ops_job_result
================================================
schema: ops
table: ops_job_result

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| job_id | bigint | YES |  |
| result_status | text | YES |  |
| result_message | text | NO |  |
| finished_at | timestamp with time zone | YES | now() |
| status | text | NO | 'SUCCESS'::text |
| result_payload | jsonb | NO | '{}'::jsonb |
| created_at | timestamp with time zone | NO | now() |
| result_detail | jsonb | YES | '{}'::jsonb |
| completed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (job_id)

FOREIGN KEYS
FOREIGN KEY (job_id) REFERENCES ops.ops_job_queue(job_id) NOT VALID
FOREIGN KEY (job_id) REFERENCES ops.ops_job_queue(job_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX ops_job_result_pkey ON ops.ops_job_result USING btree (job_id)
CREATE INDEX ix_ops_job_result_job_id ON ops.ops_job_result USING btree (job_id)
CREATE INDEX ix_ops_job_result_job ON ops.ops_job_result USING btree (job_id)


================================================
TABLE: ops.pdf_generate_queue
================================================
schema: ops
table: pdf_generate_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| queue_id | bigint | YES | nextval('ops.pdf_generate_queue_queue_id_seq'::regclass) |
| function_code | text | YES |  |
| document_type_code | text | YES |  |
| business_id | bigint | YES |  |
| queued_at | timestamp with time zone | YES | now() |
| processed_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (queue_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX pdf_generate_queue_pkey ON ops.pdf_generate_queue USING btree (queue_id)


================================================
TABLE: ops.resend_type_master
================================================
schema: ops
table: resend_type_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| resend_type_code | text | YES |  |
| resend_type_name | text | YES |  |
| is_chargeable_paper | boolean | YES |  |
| description | text | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (resend_type_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX resend_type_master_pkey ON ops.resend_type_master USING btree (resend_type_code)


================================================
TABLE: ops.run_log
================================================
schema: ops
table: run_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| run_log_id | bigint | YES | nextval('ops.run_log_run_log_id_seq'::regclass) |
| run_id | text | YES |  |
| runner | text | YES | 'termux'::text |
| phase | text | YES |  |
| status | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (run_log_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX run_log_pkey ON ops.run_log USING btree (run_log_id)


================================================
TABLE: ops.runtime_flag
================================================
schema: ops
table: runtime_flag

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| flag_key | text | YES |  |
| flag_value | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (flag_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX runtime_flag_pkey ON ops.runtime_flag USING btree (flag_key)


================================================
TABLE: ops.runtime_health
================================================
schema: ops
table: runtime_health

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| health_id | uuid | YES | gen_random_uuid() |
| component | text | YES |  |
| status | text | YES |  |
| message | text | NO |  |
| checked_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (health_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX runtime_health_pkey ON ops.runtime_health USING btree (health_id)


================================================
TABLE: ops.send_channel_master
================================================
schema: ops
table: send_channel_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| channel_code | text | YES |  |
| channel_name | text | YES |  |
| is_paper | boolean | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (channel_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX send_channel_master_pkey ON ops.send_channel_master USING btree (channel_code)


================================================
TABLE: ops.send_fee_master
================================================
schema: ops
table: send_fee_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| fee_id | bigint | YES | nextval('ops.send_fee_master_fee_id_seq'::regclass) |
| document_type_code | text | YES |  |
| resend_type_code | text | YES |  |
| fee_amount | numeric | YES |  |
| currency_code | text | YES | 'JPY'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (fee_id)

FOREIGN KEYS
FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code)
FOREIGN KEY (resend_type_code) REFERENCES ops.resend_type_master(resend_type_code)

INDEX
CREATE UNIQUE INDEX send_fee_master_pkey ON ops.send_fee_master USING btree (fee_id)
CREATE UNIQUE INDEX send_fee_master_document_type_code_resend_type_code_key ON ops.send_fee_master USING btree (document_type_code, resend_type_code)


================================================
TABLE: ops.sla_event
================================================
schema: ops
table: sla_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sla_event_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| subject_type | text | YES |  |
| subject_id | text | YES |  |
| event_type | text | YES |  |
| occurred_at | timestamp with time zone | YES | now() |
| detail | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (sla_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_event_pkey ON ops.sla_event USING btree (sla_event_id)


================================================
TABLE: ops.sla_metric
================================================
schema: ops
table: sla_metric

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| metric_id | bigint | YES | nextval('ops.sla_metric_metric_id_seq'::regclass) |
| company_id | uuid | NO |  |
| metric_key | text | YES |  |
| metric_value | numeric | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (metric_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_metric_pkey ON ops.sla_metric USING btree (metric_id)


================================================
TABLE: ops.sla_rule
================================================
schema: ops
table: sla_rule

description: SLA/アラート判定ルールの正本（閾値・重大度）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| rule_key | text | YES |  |
| subject_type | text | YES |  |
| severity | text | YES |  |
| threshold | integer | NO |  |
| window_sec | integer | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, rule_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_rule_pkey ON ops.sla_rule USING btree (company_id, rule_key)


================================================
TABLE: ops.sla_violation
================================================
schema: ops
table: sla_violation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sla_violation_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| rule_key | text | YES |  |
| severity | text | YES |  |
| status | text | YES |  |
| window_start | timestamp with time zone | NO |  |
| window_end | timestamp with time zone | NO |  |
| detected_at | timestamp with time zone | YES | now() |
| resolved_at | timestamp with time zone | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (sla_violation_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sla_violation_pkey ON ops.sla_violation USING btree (sla_violation_id)
CREATE UNIQUE INDEX sla_violation_idem_idx ON ops.sla_violation USING btree (company_id, rule_key, status) WHERE (status = 'open'::text)


================================================
TABLE: planning.reservation_candidate
================================================
schema: planning
table: reservation_candidate

description: Phase4 引当候補（自動反映なし）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| reservation_candidate_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| reserve_qty | numeric | YES |  |
| source_ref | text | NO |  |
| status | text | YES | 'PENDING'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (reservation_candidate_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX reservation_candidate_pkey ON planning.reservation_candidate USING btree (reservation_candidate_id)


================================================
TABLE: purchase.purchase_quotation
================================================
schema: purchase
table: purchase_quotation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_quotation_id | bigint | YES | nextval('purchase.purchase_quotation_purchase_quotation_id_seq'::regclass) |
| company_id | uuid | YES |  |
| supplier_id | bigint | YES |  |
| quotation_no | text | YES |  |
| quotation_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'RECEIVED'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_quotation_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id)

INDEX
CREATE UNIQUE INDEX purchase_quotation_pkey ON purchase.purchase_quotation USING btree (purchase_quotation_id)


================================================
TABLE: purchase.purchase_quotation_detail
================================================
schema: purchase
table: purchase_quotation_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_quotation_detail_id | bigint | YES | nextval('purchase.purchase_quotation_detail_purchase_quotation_detail_id_seq'::regclass) |
| quotation_id | bigint | YES |  |
| line_no | integer | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| unit_price | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (purchase_quotation_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX purchase_quotation_detail_pkey ON purchase.purchase_quotation_detail USING btree (purchase_quotation_detail_id)


================================================
TABLE: purchase.purchase_receipt
================================================
schema: purchase
table: purchase_receipt

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| receipt_id | bigint | YES | nextval('purchase.purchase_receipt_receipt_id_seq'::regclass) |
| company_id | uuid | YES |  |
| purchase_order_id | bigint | YES |  |
| warehouse_id | bigint | YES |  |
| receipt_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'RECEIVED'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (receipt_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (purchase_order_id) REFERENCES purchase.purchase_order_header(purchase_order_id)

INDEX
CREATE UNIQUE INDEX purchase_receipt_pkey ON purchase.purchase_receipt USING btree (receipt_id)


================================================
TABLE: purchase.purchase_receipt_detail
================================================
schema: purchase
table: purchase_receipt_detail

description: 購買の実入荷（事実のみ・在庫確定なし）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_receipt_detail_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| receipt_date | timestamp with time zone | YES |  |
| receipt_qty | numeric | YES |  |
| source_order_detail_id | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_receipt_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX purchase_receipt_detail_pkey ON purchase.purchase_receipt_detail USING btree (purchase_receipt_detail_id)


================================================
TABLE: purchase.purchase_requisition
================================================
schema: purchase
table: purchase_requisition

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_requisition_id | bigint | YES | nextval('purchase.purchase_requisition_purchase_requisition_id_seq'::regclass) |
| company_id | uuid | YES |  |
| requisition_no | text | YES |  |
| requester_id | uuid | YES |  |
| requisition_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'DRAFT'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_requisition_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (requester_id) REFERENCES core.app_user(user_id)

INDEX
CREATE UNIQUE INDEX purchase_requisition_pkey ON purchase.purchase_requisition USING btree (purchase_requisition_id)
CREATE UNIQUE INDEX purchase_requisition_company_id_requisition_no_key ON purchase.purchase_requisition USING btree (company_id, requisition_no)


================================================
TABLE: purchase.purchase_requisition_detail
================================================
schema: purchase
table: purchase_requisition_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_requisition_detail_id | bigint | YES | nextval('purchase.purchase_requisition_detail_purchase_requisition_detail_id_seq'::regclass) |
| requisition_id | bigint | YES |  |
| line_no | integer | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| required_date | date | NO |  |

PRIMARY KEY
PRIMARY KEY (purchase_requisition_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX purchase_requisition_detail_pkey ON purchase.purchase_requisition_detail USING btree (purchase_requisition_detail_id)


================================================
TABLE: purchase.purchase_three_way_match
================================================
schema: purchase
table: purchase_three_way_match

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_three_way_match_id | bigint | YES | nextval('purchase.purchase_three_way_match_purchase_three_way_match_id_seq'::regclass) |
| company_id | uuid | YES |  |
| purchase_order_detail_id | bigint | YES |  |
| receipt_detail_id | bigint | YES |  |
| purchase_invoice_detail_id | bigint | YES |  |
| matched_at | timestamp with time zone | YES | now() |
| status_code | text | YES | 'MATCHED'::text |

PRIMARY KEY
PRIMARY KEY (purchase_three_way_match_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX purchase_three_way_match_pkey ON purchase.purchase_three_way_match USING btree (purchase_three_way_match_id)


================================================
TABLE: purchase.supplier_address
================================================
schema: purchase
table: supplier_address

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| supplier_address_id | bigint | YES | nextval('purchase.supplier_address_supplier_address_id_seq'::regclass) |
| supplier_id | bigint | YES |  |
| address_type | text | YES |  |
| postal_code | text | NO |  |
| country_code | text | YES | 'JP'::text |
| prefecture | text | NO |  |
| city | text | NO |  |
| address_line1 | text | YES |  |
| address_line2 | text | NO |  |
| is_default | boolean | YES | false |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (supplier_address_id)

FOREIGN KEYS
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX supplier_address_pkey ON purchase.supplier_address USING btree (supplier_address_id)
CREATE INDEX idx_supplier_address_supplier ON purchase.supplier_address USING btree (supplier_id)


================================================
TABLE: purchase.supplier_contact
================================================
schema: purchase
table: supplier_contact

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| supplier_contact_id | bigint | YES | nextval('purchase.supplier_contact_supplier_contact_id_seq'::regclass) |
| supplier_id | bigint | YES |  |
| contact_name | text | YES |  |
| department_name | text | NO |  |
| email | text | NO |  |
| phone | text | NO |  |
| mobile | text | NO |  |
| is_primary | boolean | YES | false |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (supplier_contact_id)

FOREIGN KEYS
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX supplier_contact_pkey ON purchase.supplier_contact USING btree (supplier_contact_id)
CREATE INDEX idx_supplier_contact_supplier ON purchase.supplier_contact USING btree (supplier_id)


================================================
TABLE: purchase.supplier_item_price
================================================
schema: purchase
table: supplier_item_price

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| supplier_item_price_id | bigint | YES | nextval('purchase.supplier_item_price_supplier_item_price_id_seq'::regclass) |
| supplier_id | bigint | YES |  |
| item_id | uuid | YES |  |
| price | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (supplier_item_price_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX supplier_item_price_pkey ON purchase.supplier_item_price USING btree (supplier_item_price_id)


================================================
TABLE: purchase.supplier_master
================================================
schema: purchase
table: supplier_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| supplier_id | bigint | YES | nextval('purchase.supplier_master_supplier_id_seq'::regclass) |
| company_id | uuid | YES |  |
| supplier_code | text | YES |  |
| supplier_name | text | YES |  |
| tax_handling | text | YES | 'EXCLUSIVE'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (supplier_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX supplier_master_pkey ON purchase.supplier_master USING btree (supplier_id)
CREATE UNIQUE INDEX supplier_master_company_id_supplier_code_key ON purchase.supplier_master USING btree (company_id, supplier_code)


================================================
TABLE: purchase.supplier_payment_term
================================================
schema: purchase
table: supplier_payment_term

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| supplier_payment_term_id | bigint | YES | nextval('purchase.supplier_payment_term_supplier_payment_term_id_seq'::regclass) |
| supplier_id | bigint | YES |  |
| payment_term_id | bigint | YES |  |
| payment_method_code | text | NO |  |
| valid_from | date | YES | CURRENT_DATE |
| valid_to | date | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (supplier_payment_term_id)

FOREIGN KEYS
FOREIGN KEY (payment_method_code) REFERENCES core.payment_method(payment_method_code)
FOREIGN KEY (payment_term_id) REFERENCES core.payment_term(payment_term_id)
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX supplier_payment_term_pkey ON purchase.supplier_payment_term USING btree (supplier_payment_term_id)
CREATE UNIQUE INDEX supplier_payment_term_supplier_id_valid_from_key ON purchase.supplier_payment_term USING btree (supplier_id, valid_from)


================================================
TABLE: purchase.system_control
================================================
schema: purchase
table: system_control

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| control_key | text | YES |  |
| control_value | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (control_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX system_control_pkey ON purchase.system_control USING btree (control_key)


================================================
TABLE: shipping.confirmed_event
================================================
schema: shipping
table: confirmed_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| confirmed_event_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| approval_request_id | uuid | YES |  |
| order_id | bigint | NO |  |
| item_id | uuid | NO |  |
| quantity | numeric | NO |  |
| confirmed_at | timestamp with time zone | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (confirmed_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX confirmed_event_pkey ON shipping.confirmed_event USING btree (confirmed_event_id)
CREATE UNIQUE INDEX uq_shipping_confirmed_once ON shipping.confirmed_event USING btree (approval_request_id)


================================================
TABLE: shipping.shipment_line
================================================
schema: shipping
table: shipment_line

description: 出荷明細の正本。在庫・会計・分析の唯一の起点。

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| shipment_line_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| approval_request_id | uuid | YES |  |
| order_id | bigint | NO |  |
| item_id | uuid | YES |  |
| quantity | numeric | YES |  |
| shipped_at | timestamp with time zone | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (shipment_line_id)

FOREIGN KEYS
FOREIGN KEY (approval_request_id) REFERENCES audit.approval_request(request_id)

INDEX
CREATE UNIQUE INDEX shipment_line_pkey ON shipping.shipment_line USING btree (shipment_line_id)
CREATE UNIQUE INDEX uq_shipping_shipment_once ON shipping.shipment_line USING btree (approval_request_id, item_id)


================================================
TABLE: staging.item_register_buffer
================================================
schema: staging
table: item_register_buffer

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_id | uuid | YES |  |
| company_id | uuid | YES |  |
| item_name | text | YES |  |
| item_type | text | YES |  |
| item_class | text | YES |  |
| category_l | text | NO |  |
| category_m | text | NO |  |
| category_s | text | NO |  |
| uom_id | text | YES |  |
| content_name | text | NO |  |
| loaded_at | timestamp with time zone | YES | now() |

PRIMARY KEY
(none)

FOREIGN KEYS
(none)

INDEX
(none)


================================================
TABLE: staging.item_status_buffer
================================================
schema: staging
table: item_status_buffer

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_id | uuid | YES |  |
| company_id | uuid | YES |  |
| target_status | text | YES |  |
| loaded_at | timestamp with time zone | YES | now() |

PRIMARY KEY
(none)

FOREIGN KEYS
(none)

INDEX
(none)


================================================
TABLE: staging.price_revision_buffer
================================================
schema: staging
table: price_revision_buffer

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_id | uuid | YES |  |
| company_id | uuid | YES |  |
| new_price | numeric | YES |  |
| effective_date | date | YES |  |
| loaded_at | timestamp with time zone | YES | now() |

PRIMARY KEY
(none)

FOREIGN KEYS
(none)

INDEX
(none)


================================================
TABLE: system.ai_agent
================================================
schema: system
table: ai_agent

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| agent_code | text | YES |  |
| agent_name | text | YES |  |
| agent_role | text | YES | 'GENERAL'::text |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (agent_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_agent_pkey ON system.ai_agent USING btree (agent_code)


================================================
TABLE: system.ai_signal
================================================
schema: system
table: ai_signal

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| signal_id | bigint | YES | nextval('system.ai_signal_signal_id_seq'::regclass) |
| signal_type | text | YES |  |
| payload | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'PENDING'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (signal_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_signal_pkey ON system.ai_signal USING btree (signal_id)
CREATE INDEX ix_ai_signal_pick ON system.ai_signal USING btree (status, created_at)


================================================
TABLE: system.ai_task
================================================
schema: system
table: ai_task

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| task_id | bigint | YES | nextval('system.ai_task_task_id_seq'::regclass) |
| agent_code | text | YES |  |
| task_type | text | YES |  |
| input_json | jsonb | YES | '{}'::jsonb |
| priority | integer | YES | 100 |
| status | text | YES | 'PENDING'::text |
| requested_by | uuid | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| started_at | timestamp with time zone | NO |  |
| completed_at | timestamp with time zone | NO |  |
| result_json | jsonb | NO |  |
| error_text | text | NO |  |

PRIMARY KEY
PRIMARY KEY (task_id)

FOREIGN KEYS
FOREIGN KEY (agent_code) REFERENCES system.ai_agent(agent_code)

INDEX
CREATE UNIQUE INDEX ai_task_pkey ON system.ai_task USING btree (task_id)
CREATE INDEX ix_ai_task_pick ON system.ai_task USING btree (status, priority, requested_at)


================================================
TABLE: system.ai_task_run
================================================
schema: system
table: ai_task_run

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| run_id | bigint | YES | nextval('system.ai_task_run_run_id_seq'::regclass) |
| task_id | bigint | YES |  |
| run_status | text | YES |  |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (run_id)

FOREIGN KEYS
FOREIGN KEY (task_id) REFERENCES system.ai_task(task_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX ai_task_run_pkey ON system.ai_task_run USING btree (run_id)


================================================
TABLE: system.business_finalize_event
================================================
schema: system
table: business_finalize_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| function_code | text | YES |  |
| requires_approval | boolean | YES |  |
| generates_document | boolean | YES |  |
| sends_document | boolean | YES |  |

PRIMARY KEY
PRIMARY KEY (function_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX business_finalize_event_pkey ON system.business_finalize_event USING btree (function_code)


================================================
TABLE: system.business_ops_map
================================================
schema: system
table: business_ops_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| function_code | text | YES |  |
| document_type_code | text | YES |  |
| generate_pdf | boolean | YES | true |
| auto_send | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (function_code)

FOREIGN KEYS
FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code)

INDEX
CREATE UNIQUE INDEX business_ops_map_pkey ON system.business_ops_map USING btree (function_code)


================================================
TABLE: system.db_session
================================================
schema: system
table: db_session

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| session_id | uuid | YES | gen_random_uuid() |
| user_id | uuid | YES |  |
| started_at | timestamp with time zone | YES | now() |
| ended_at | timestamp with time zone | NO |  |
| client_info | text | NO |  |
| started_by | uuid | NO |  |
| ended_by | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (session_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX db_session_pkey ON system.db_session USING btree (session_id)


================================================
TABLE: system.exec_command
================================================
schema: system
table: exec_command

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| command_code | text | YES |  |
| description | text | YES | ''::text |
| command_text | text | YES |  |
| run_as | text | YES | 'termux'::text |
| requires_approval | boolean | YES | true |
| is_active | boolean | YES | true |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |
| command_kind | text | YES | 'SHELL'::text |
| template_vars | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (command_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX exec_command_pkey ON system.exec_command USING btree (command_code)


================================================
TABLE: system.exec_run_request
================================================
schema: system
table: exec_run_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| request_id | bigint | YES | nextval('system.exec_run_request_request_id_seq'::regclass) |
| command_code | text | YES |  |
| args_json | jsonb | YES | '{}'::jsonb |
| priority | integer | YES | 100 |
| status | text | YES | 'PENDING'::text |
| requested_by | uuid | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| picked_by | uuid | NO |  |
| picked_at | timestamp with time zone | NO |  |
| completed_at | timestamp with time zone | NO |  |
| exit_code | integer | NO |  |
| stdout_text | text | NO |  |
| stderr_text | text | NO |  |
| rendered_command | text | NO |  |
| worker_tag | text | NO |  |

PRIMARY KEY
PRIMARY KEY (request_id)

FOREIGN KEYS
FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code)

INDEX
CREATE UNIQUE INDEX exec_run_request_pkey ON system.exec_run_request USING btree (request_id)
CREATE INDEX ix_exec_run_request_pick ON system.exec_run_request USING btree (status, priority, requested_at)


================================================
TABLE: system.function_def
================================================
schema: system
table: function_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| function_code | text | YES |  |
| module_code | text | YES |  |
| function_name | text | YES |  |
| requires_approval | boolean | YES | true |
| allow_direct | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (function_code)

FOREIGN KEYS
FOREIGN KEY (module_code) REFERENCES system.module_def(module_code)

INDEX
CREATE UNIQUE INDEX function_def_pkey ON system.function_def USING btree (function_code)


================================================
TABLE: system.loop_autotune_rule
================================================
schema: system
table: loop_autotune_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_id | bigint | YES | nextval('system.loop_autotune_rule_rule_id_seq'::regclass) |
| loop_code | text | YES |  |
| fail_ratio_threshold | numeric | YES | 0.20 |
| interval_min_sec | integer | YES | 10 |
| interval_max_sec | integer | YES | 600 |
| step_up_sec | integer | YES | 10 |
| step_down_sec | integer | YES | 5 |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX loop_autotune_rule_pkey ON system.loop_autotune_rule USING btree (rule_id)
CREATE UNIQUE INDEX loop_autotune_rule_loop_code_key ON system.loop_autotune_rule USING btree (loop_code)


================================================
TABLE: system.loop_config
================================================
schema: system
table: loop_config

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| loop_code | text | YES |  |
| command_code | text | YES |  |
| interval_sec | integer | YES | 60 |
| is_enabled | boolean | YES | true |
| jitter_sec | integer | YES | 0 |
| last_run_at | timestamp with time zone | NO |  |
| next_run_at | timestamp with time zone | NO |  |
| note | text | NO |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (loop_code)

FOREIGN KEYS
FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code)

INDEX
CREATE UNIQUE INDEX loop_config_pkey ON system.loop_config USING btree (loop_code)


================================================
TABLE: system.loop_sla_stat
================================================
schema: system
table: loop_sla_stat

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| stat_id | bigint | YES | nextval('system.loop_sla_stat_stat_id_seq'::regclass) |
| loop_code | text | YES |  |
| window_start | timestamp with time zone | YES |  |
| window_end | timestamp with time zone | YES |  |
| tick_count | integer | YES |  |
| fail_count | integer | YES |  |
| computed_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (stat_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX loop_sla_stat_pkey ON system.loop_sla_stat USING btree (stat_id)


================================================
TABLE: system.loop_tick_log
================================================
schema: system
table: loop_tick_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| tick_id | bigint | YES | nextval('system.loop_tick_log_tick_id_seq'::regclass) |
| loop_code | text | YES |  |
| tick_status | text | YES |  |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (tick_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX loop_tick_log_pkey ON system.loop_tick_log USING btree (tick_id)


================================================
TABLE: system.module_def
================================================
schema: system
table: module_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| module_code | text | YES |  |
| module_name | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (module_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX module_def_pkey ON system.module_def USING btree (module_code)


================================================
TABLE: system.notification_endpoint
================================================
schema: system
table: notification_endpoint

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| endpoint_code | text | YES |  |
| channel_type | text | YES |  |
| destination | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (endpoint_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX notification_endpoint_pkey ON system.notification_endpoint USING btree (endpoint_code)


================================================
TABLE: system.notification_subscription
================================================
schema: system
table: notification_subscription

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_type | text | YES |  |
| endpoint_code | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (event_type, endpoint_code)

FOREIGN KEYS
FOREIGN KEY (endpoint_code) REFERENCES system.notification_endpoint(endpoint_code) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX notification_subscription_pkey ON system.notification_subscription USING btree (event_type, endpoint_code)


================================================
TABLE: system.operation_log
================================================
schema: system
table: operation_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| operation_log_id | bigint | YES | nextval('system.operation_log_operation_log_id_seq'::regclass) |
| session_id | uuid | NO |  |
| role_code | text | NO |  |
| module_code | text | YES |  |
| function_code | text | YES |  |
| screen_code | text | NO |  |
| operation_type | text | YES |  |
| target_table | text | NO |  |
| target_id | text | NO |  |
| operation_status | text | YES |  |
| operated_by | uuid | NO |  |
| operated_at | timestamp with time zone | YES | now() |
| error_message | text | NO |  |

PRIMARY KEY
PRIMARY KEY (operation_log_id)

FOREIGN KEYS
FOREIGN KEY (operation_type) REFERENCES system.operation_type_def(operation_type)
FOREIGN KEY (role_code) REFERENCES system.role_def(role_code)
FOREIGN KEY (screen_code) REFERENCES system.screen_master(screen_code)
FOREIGN KEY (session_id) REFERENCES system.db_session(session_id)

INDEX
CREATE UNIQUE INDEX operation_log_pkey ON system.operation_log USING btree (operation_log_id)


================================================
TABLE: system.operation_type_def
================================================
schema: system
table: operation_type_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| operation_type | text | YES |  |
| operation_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (operation_type)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX operation_type_def_pkey ON system.operation_type_def USING btree (operation_type)


================================================
TABLE: system.role_def
================================================
schema: system
table: role_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| role_code | text | YES |  |
| role_name | text | YES |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (role_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX role_def_pkey ON system.role_def USING btree (role_code)


================================================
TABLE: system.role_screen_permission
================================================
schema: system
table: role_screen_permission

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| role_code | text | YES |  |
| screen_code | text | YES |  |
| can_view | boolean | YES | false |
| can_edit | boolean | YES | false |
| can_approve | boolean | YES | false |
| can_final | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (role_code, screen_code)

FOREIGN KEYS
FOREIGN KEY (role_code) REFERENCES system.role_def(role_code)
FOREIGN KEY (screen_code) REFERENCES system.screen_master(screen_code)

INDEX
CREATE UNIQUE INDEX role_screen_permission_pkey ON system.role_screen_permission USING btree (role_code, screen_code)


================================================
TABLE: system.runtime_killswitch
================================================
schema: system
table: runtime_killswitch

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| key | text | YES |  |
| is_enabled | boolean | YES | false |
| reason | text | NO |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX runtime_killswitch_pkey ON system.runtime_killswitch USING btree (key)


================================================
TABLE: system.screen_action_map
================================================
schema: system
table: screen_action_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| screen_code | text | YES |  |
| action_code | text | YES |  |
| target_table | text | YES |  |
| requires_confirmation | boolean | YES | true |
| requires_approval | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (screen_code, action_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX screen_action_map_pkey ON system.screen_action_map USING btree (screen_code, action_code)


================================================
TABLE: system.screen_master
================================================
schema: system
table: screen_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| screen_code | text | YES |  |
| module_code | text | YES |  |
| function_code | text | YES |  |
| screen_name | text | YES |  |
| screen_type | text | YES |  |
| sort_order | integer | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (screen_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX screen_master_pkey ON system.screen_master USING btree (screen_code)


================================================
TABLE: system.screen_rule
================================================
schema: system
table: screen_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| screen_type | text | YES |  |
| sort_order | integer | YES |  |

PRIMARY KEY
PRIMARY KEY (screen_type)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX screen_rule_pkey ON system.screen_rule USING btree (screen_type)


================================================
TABLE: tenant.company
================================================
schema: tenant
table: company

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES | gen_random_uuid() |
| company_code | text | YES |  |
| company_name | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX company_pkey ON tenant.company USING btree (company_id)
CREATE UNIQUE INDEX company_company_code_key ON tenant.company USING btree (company_code)


================================================
TABLE: tenant.company_license
================================================
schema: tenant
table: company_license

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| license_code | text | YES |  |
| is_enabled | boolean | YES | true |
| granted_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, license_code)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES tenant.company(company_id)
FOREIGN KEY (license_code) REFERENCES tenant.license_master(license_code)

INDEX
CREATE UNIQUE INDEX company_license_pkey ON tenant.company_license USING btree (company_id, license_code)


================================================
TABLE: tenant.license_master
================================================
schema: tenant
table: license_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| license_code | text | YES |  |
| description | text | YES |  |
| is_active | boolean | YES | true |
| company_id | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (license_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX license_master_pkey ON tenant.license_master USING btree (license_code)


================================================
TABLE: workflow.system_control
================================================
schema: workflow
table: system_control

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| control_key | text | YES |  |
| control_value | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (control_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX system_control_pkey ON workflow.system_control USING btree (control_key)

