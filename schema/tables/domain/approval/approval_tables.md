TABLE: ai.approval_request
================================================
schema: ai
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| ai_name | text | YES |  |
| status | USER-DEFINED | YES | 'pending'::approval_status |
| requested_at | timestamp with time zone | YES | now() |
| decided_at | timestamp with time zone | NO |  |
| decided_by | uuid | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON ai.approval_request USING btree (approval_id)


================================================
TABLE: approval.ai_improvement_proposal
================================================
schema: approval
table: ai_improvement_proposal

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| proposal_id | uuid | YES | gen_random_uuid() |
| request_id | text | YES |  |
| policy_id | text | YES |  |
| severity | text | YES |  |
| sla_minutes | numeric | YES |  |
| ai_summary | text | YES |  |
| ai_suggestion | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (proposal_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX ai_improvement_proposal_pkey ON approval.ai_improvement_proposal USING btree (proposal_id)
CREATE INDEX idx_ai_prop_request ON approval.ai_improvement_proposal USING btree (request_id)


================================================
TABLE: approval.approver
================================================
schema: approval
table: approver

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| user_id | uuid | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, user_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approver_pkey ON approval.approver USING btree (company_id, user_id)


================================================
TABLE: approval.billing_payment
================================================
schema: approval
table: billing_payment

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| payment_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| provider | text | YES |  |
| provider_ref | text | NO |  |
| amount_yen | numeric | YES |  |
| status | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (payment_id)

FOREIGN KEYS
FOREIGN KEY (invoice_id) REFERENCES approval.billing_invoice(invoice_id)

INDEX
CREATE UNIQUE INDEX billing_payment_pkey ON approval.billing_payment USING btree (payment_id)


================================================
TABLE: approval.company_cost
================================================
schema: approval
table: company_cost

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| cost_per_hour | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX company_cost_pkey ON approval.company_cost USING btree (company_id)


================================================
TABLE: approval.company_plan
================================================
schema: approval
table: company_plan

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| plan_code | text | YES |  |
| started_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id)

FOREIGN KEYS
FOREIGN KEY (plan_code) REFERENCES approval.plan_master(plan_code)

INDEX
CREATE UNIQUE INDEX company_plan_pkey ON approval.company_plan USING btree (company_id)


================================================
TABLE: approval.feature_flag
================================================
schema: approval
table: feature_flag

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| feature_key | text | YES |  |
| is_enabled | boolean | YES | false |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (company_id, feature_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX feature_flag_pkey ON approval.feature_flag USING btree (company_id, feature_key)


================================================
TABLE: approval.jsox_control
================================================
schema: approval
table: jsox_control

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| control_id | uuid | YES | gen_random_uuid() |
| control_code | text | YES |  |
| control_name | text | YES |  |
| objective | text | YES |  |
| frequency | text | YES |  |
| owner_role | text | YES |  |
| evidence | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (control_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX jsox_control_pkey ON approval.jsox_control USING btree (control_id)
CREATE UNIQUE INDEX jsox_control_control_code_key ON approval.jsox_control USING btree (control_code)


================================================
TABLE: approval.jsox_evidence_log
================================================
schema: approval
table: jsox_evidence_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| evidence_id | uuid | YES | gen_random_uuid() |
| control_code | text | YES |  |
| company_id | uuid | NO |  |
| evidence_ref | text | YES |  |
| period_from | date | NO |  |
| period_to | date | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (evidence_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX jsox_evidence_log_pkey ON approval.jsox_evidence_log USING btree (evidence_id)
CREATE INDEX idx_jsox_evidence_company_time ON approval.jsox_evidence_log USING btree (company_id, created_at DESC)


================================================
TABLE: approval.lp_copy_i18n
================================================
schema: approval
table: lp_copy_i18n

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| lang | text | YES |  |
| copy_key | text | YES |  |
| text | text | YES |  |

PRIMARY KEY
PRIMARY KEY (lang, copy_key)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX lp_copy_i18n_pkey ON approval.lp_copy_i18n USING btree (lang, copy_key)


================================================
TABLE: approval.payment_provider
================================================
schema: approval
table: payment_provider

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| provider_code | text | YES |  |
| provider_name | text | YES |  |
| webhook_hint | text | NO |  |

PRIMARY KEY
PRIMARY KEY (provider_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX payment_provider_pkey ON approval.payment_provider USING btree (provider_code)


================================================
TABLE: approval.plan_master
================================================
schema: approval
table: plan_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| plan_code | text | YES |  |
| max_companies | integer | YES |  |
| max_requests_per_month | integer | YES |  |
| max_policies | integer | YES |  |

PRIMARY KEY
PRIMARY KEY (plan_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX plan_master_pkey ON approval.plan_master USING btree (plan_code)


================================================
TABLE: approval.policy_activation_log
================================================
schema: approval
table: policy_activation_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| log_id | uuid | YES | gen_random_uuid() |
| auto_policy_id | uuid | YES |  |
| activated_at | timestamp with time zone | YES | now() |
| activated_by | text | YES | 'ai-auto'::text |

PRIMARY KEY
PRIMARY KEY (log_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_activation_log_pkey ON approval.policy_activation_log USING btree (log_id)


================================================
TABLE: approval.policy_auto_generated
================================================
schema: approval
table: policy_auto_generated

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| auto_policy_id | uuid | YES | gen_random_uuid() |
| source_policy_id | text | YES |  |
| generated_rule | jsonb | YES |  |
| confidence_score | numeric | YES |  |
| created_at | timestamp with time zone | YES | now() |
| activated | boolean | YES | false |

PRIMARY KEY
PRIMARY KEY (auto_policy_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_auto_generated_pkey ON approval.policy_auto_generated USING btree (auto_policy_id)


================================================
TABLE: approval.policy_eval_event
================================================
schema: approval
table: policy_eval_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| eval_id | uuid | YES | gen_random_uuid() |
| auto_policy_id | uuid | YES |  |
| company_id | uuid | NO |  |
| order_id | bigint | NO |  |
| entity_id | text | NO |  |
| outcome | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (eval_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_eval_event_pkey ON approval.policy_eval_event USING btree (eval_id)
CREATE INDEX idx_policy_eval_policy_time ON approval.policy_eval_event USING btree (auto_policy_id, created_at DESC)


================================================
TABLE: approval.policy_rollout
================================================
schema: approval
table: policy_rollout

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| auto_policy_id | uuid | YES |  |
| company_id | uuid | NO |  |
| rollout_percent | integer | YES | 0 |
| status | text | YES | 'staged'::text |
| min_confidence | numeric | YES | 0.85 |
| max_error_rate | numeric | YES | 0.05 |
| min_samples | integer | YES | 30 |
| created_at | timestamp with time zone | YES | now() |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (auto_policy_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_rollout_pkey ON approval.policy_rollout USING btree (auto_policy_id)


================================================
TABLE: approval.policy_rollout_log
================================================
schema: approval
table: policy_rollout_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| log_id | uuid | YES | gen_random_uuid() |
| auto_policy_id | uuid | YES |  |
| action | text | YES |  |
| from_percent | integer | NO |  |
| to_percent | integer | NO |  |
| reason | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (log_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_rollout_log_pkey ON approval.policy_rollout_log USING btree (log_id)


================================================
TABLE: approval.public_pricing
================================================
schema: approval
table: public_pricing

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| plan_code | text | YES |  |
| plan_name | text | YES |  |
| monthly_yen | numeric | YES |  |
| description | text | YES |  |
| features | text | YES |  |

PRIMARY KEY
PRIMARY KEY (plan_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX public_pricing_pkey ON approval.public_pricing USING btree (plan_code)


================================================
TABLE: approval.rework_task
================================================
schema: approval
table: rework_task

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| task_id | uuid | YES | gen_random_uuid() |
| auto_policy_id | uuid | YES |  |
| company_id | uuid | NO |  |
| order_id | bigint | NO |  |
| entity_id | text | NO |  |
| reason | text | YES |  |
| status | text | YES | 'open'::text |
| created_at | timestamp with time zone | YES | now() |
| closed_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (task_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX rework_task_pkey ON approval.rework_task USING btree (task_id)
CREATE INDEX idx_rework_open ON approval.rework_task USING btree (status, created_at DESC)


================================================
TABLE: approval.saas_company_map
================================================
schema: approval
table: saas_company_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| subscription_id | uuid | YES |  |
| company_id | uuid | YES |  |

PRIMARY KEY
PRIMARY KEY (subscription_id, company_id)

FOREIGN KEYS
FOREIGN KEY (subscription_id) REFERENCES approval.saas_subscription(subscription_id)

INDEX
CREATE UNIQUE INDEX saas_company_map_pkey ON approval.saas_company_map USING btree (subscription_id, company_id)


================================================
TABLE: approval.saas_plan
================================================
schema: approval
table: saas_plan

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| plan_code | text | YES |  |
| plan_name | text | YES |  |
| monthly_yen | numeric | YES |  |
| features | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (plan_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX saas_plan_pkey ON approval.saas_plan USING btree (plan_code)


================================================
TABLE: approval.saas_plan_limit
================================================
schema: approval
table: saas_plan_limit

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| plan_code | text | YES |  |
| max_companies | integer | NO |  |
| max_approvals_mo | integer | NO |  |
| max_users | integer | NO |  |
| price_yen_mo | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (plan_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX saas_plan_limit_pkey ON approval.saas_plan_limit USING btree (plan_code)


================================================
TABLE: approval.saas_subscription
================================================
schema: approval
table: saas_subscription

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| subscription_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| plan_code | text | YES |  |
| status | text | YES | 'active'::text |
| started_at | timestamp with time zone | YES | now() |
| ended_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (subscription_id)

FOREIGN KEYS
FOREIGN KEY (plan_code) REFERENCES approval.saas_plan(plan_code)

INDEX
CREATE UNIQUE INDEX saas_subscription_pkey ON approval.saas_subscription USING btree (subscription_id)
CREATE INDEX idx_saas_sub_company ON approval.saas_subscription USING btree (company_id, status)


================================================
TABLE: approval.saas_usage_daily
================================================
schema: approval
table: saas_usage_daily

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| company_id | uuid | YES |  |
| day | date | YES |  |
| approvals | integer | YES | 0 |
| auto_approves | integer | YES | 0 |
| rollbacks | integer | YES | 0 |

PRIMARY KEY
PRIMARY KEY (company_id, day)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX saas_usage_daily_pkey ON approval.saas_usage_daily USING btree (company_id, day)


================================================
TABLE: approval.saas_usage_monthly
================================================
schema: approval
table: saas_usage_monthly

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| subscription_id | uuid | YES |  |
| ym | text | YES |  |
| approvals_count | integer | YES | 0 |

PRIMARY KEY
PRIMARY KEY (subscription_id, ym)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX saas_usage_monthly_pkey ON approval.saas_usage_monthly USING btree (subscription_id, ym)


================================================
TABLE: approval.stripe_webhook_event
================================================
schema: approval
table: stripe_webhook_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| id | uuid | YES | gen_random_uuid() |
| event_id | text | YES |  |
| event_type | text | YES |  |
| payload | jsonb | YES |  |
| received_at | timestamp with time zone | YES | now() |
| processed_at | timestamp with time zone | NO |  |
| process_status | text | YES | 'received'::text |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX stripe_webhook_event_pkey ON approval.stripe_webhook_event USING btree (id)
CREATE UNIQUE INDEX stripe_webhook_event_event_id_key ON approval.stripe_webhook_event USING btree (event_id)


================================================
TABLE: approval.system_control
================================================
schema: approval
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
CREATE UNIQUE INDEX system_control_pkey ON approval.system_control USING btree (control_key)


================================================
TABLE: audit.approval_log
================================================
schema: audit
table: approval_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_log_id | uuid | YES | gen_random_uuid() |
| approval_request_id | uuid | YES |  |
| action | text | YES |  |
| actor | uuid | YES |  |
| note | text | NO |  |
| acted_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (approval_log_id)

FOREIGN KEYS
FOREIGN KEY (approval_request_id) REFERENCES audit.approval_request(request_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX approval_log_pkey ON audit.approval_log USING btree (approval_log_id)
CREATE INDEX idx_approval_log_request ON audit.approval_log USING btree (approval_request_id)


================================================
TABLE: audit.approval_notify_queue
================================================
schema: audit
table: approval_notify_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| notify_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | YES |  |
| payload | jsonb | YES |  |
| status | text | YES | 'queued'::text |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| sent_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (notify_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_notify_queue_pkey ON audit.approval_notify_queue USING btree (notify_id)


================================================
TABLE: audit.approval_reason_template
================================================
schema: audit
table: approval_reason_template

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| template_id | uuid | YES | gen_random_uuid() |
| domain | text | YES |  |
| template_ja | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (template_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_reason_template_pkey ON audit.approval_reason_template USING btree (template_id)


================================================
TABLE: audit.approval_request
================================================
schema: audit
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| request_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| domain | text | YES |  |
| entity_type | text | YES |  |
| entity_id | text | YES |  |
| order_id | bigint | NO |  |
| reason | text | YES |  |
| detected_at | timestamp with time zone | YES | now() |
| status | text | YES |  |
| decided_at | timestamp with time zone | NO |  |
| decided_by | uuid | NO |  |
| decision_note | text | NO |  |
| policy_id | text | NO |  |
| severity | text | NO |  |

PRIMARY KEY
PRIMARY KEY (request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON audit.approval_request USING btree (request_id)
CREATE INDEX idx_approval_request_company ON audit.approval_request USING btree (company_id)
CREATE INDEX idx_approval_request_status ON audit.approval_request USING btree (status)
CREATE INDEX idx_approval_request_domain_entity ON audit.approval_request USING btree (domain, entity_type, entity_id)
CREATE INDEX idx_approval_request_order ON audit.approval_request USING btree (order_id)


================================================
TABLE: ci.slack_approval_audit
================================================
schema: ci
table: slack_approval_audit

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_id | uuid | YES | gen_random_uuid() |
| request_id | uuid | YES |  |
| action | text | YES |  |
| actor | text | YES |  |
| source | text | YES | 'slack'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX slack_approval_audit_pkey ON ci.slack_approval_audit USING btree (audit_id)


================================================
TABLE: govern.approval_action_log
================================================
schema: govern
table: approval_action_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_action_log_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| approval_request_id | uuid | YES |  |
| action | text | YES |  |
| actor_id | uuid | NO |  |
| acted_at | timestamp with time zone | YES | now() |
| note | text | NO |  |
| detail | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (approval_action_log_id)

FOREIGN KEYS
FOREIGN KEY (approval_request_id) REFERENCES govern.approval_request(approval_request_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX approval_action_log_pkey ON govern.approval_action_log USING btree (approval_action_log_id)


================================================
TABLE: govern.approval_request
================================================
schema: govern
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_request_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| request_type | text | YES |  |
| entity_table | text | NO |  |
| entity_id | text | NO |  |
| status | text | YES | 'pending'::text |
| requested_by | uuid | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| decided_by | uuid | NO |  |
| decided_at | timestamp with time zone | NO |  |
| decision_reason | text | NO |  |
| payload | jsonb | YES | '{}'::jsonb |

PRIMARY KEY
PRIMARY KEY (approval_request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON govern.approval_request USING btree (approval_request_id)


================================================
TABLE: governance.approval_request
================================================
schema: governance
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_id | bigint | YES | nextval('governance.approval_request_approval_id_seq'::regclass) |
| company_id | uuid | YES |  |
| notification_id | bigint | YES |  |
| status | text | YES | 'pending'::text |
| requested_by | text | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| decided_by | text | NO |  |
| decided_at | timestamp with time zone | NO |  |
| reason | text | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON governance.approval_request USING btree (approval_id)
CREATE INDEX idx_approval_company_status ON governance.approval_request USING btree (company_id, status)
CREATE UNIQUE INDEX ux_approval_request_company_approved_once ON governance.approval_request USING btree (company_id) WHERE (status = 'approved'::text)
CREATE UNIQUE INDEX ux_governance_approval_request_company_approved_once ON governance.approval_request USING btree (company_id) WHERE (status = 'approved'::text)


================================================
TABLE: governance.policy_approval_queue
================================================
schema: governance
table: policy_approval_queue

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_id | bigint | YES |  |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | CURRENT_USER |
| policy_change_id | bigint | NO |  |
| title | text | YES |  |
| sql_text | text | YES |  |
| confidence | numeric | NO |  |
| risk_score | numeric | NO |  |
| dryrun_status | text | YES | 'pending'::text |
| dryrun_plan_json | jsonb | NO |  |
| dryrun_error | text | NO |  |
| status | text | YES | 'pending'::text |
| decided_at | timestamp with time zone | NO |  |
| decided_by | text | NO |  |
| decision_note | text | NO |  |
| notified_at | timestamp with time zone | NO |  |
| applied_apply_id | bigint | NO |  |
| last_error | text | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX policy_approval_queue_pkey ON governance.policy_approval_queue USING btree (approval_id)
CREATE INDEX policy_approval_queue_status_idx ON governance.policy_approval_queue USING btree (status, created_at)


================================================
TABLE: notify.approval_action_log
================================================
schema: notify
table: approval_action_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| action_log_id | bigint | YES | nextval('notify.approval_action_log_action_log_id_seq'::regclass) |
| company_id | uuid | YES |  |
| approval_request_id | bigint | YES |  |
| line_user_id | text | YES |  |
| action | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (action_log_id)

FOREIGN KEYS
FOREIGN KEY (approval_request_id) REFERENCES notify.approval_request(approval_request_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX approval_action_log_pkey ON notify.approval_action_log USING btree (action_log_id)


================================================
TABLE: notify.approval_request
================================================
schema: notify
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_request_id | bigint | YES | nextval('notify.approval_request_approval_request_id_seq'::regclass) |
| company_id | uuid | YES |  |
| request_type | text | YES |  |
| entity_id | text | YES |  |
| title | text | YES |  |
| detail | jsonb | YES | '{}'::jsonb |
| status | text | YES | 'pending'::text |
| requested_at | timestamp with time zone | YES | now() |
| decided_by_line_user_id | text | NO |  |
| decided_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON notify.approval_request USING btree (approval_request_id)
CREATE INDEX idx_approval_company_status ON notify.approval_request USING btree (company_id, status)
CREATE INDEX idx_approval_request_company_status ON notify.approval_request USING btree (company_id, status)


================================================
TABLE: ops.approval_rule
================================================
schema: ops
table: approval_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| rule_id | uuid | YES | gen_random_uuid() |
| domain | text | YES |  |
| event_type | text | YES |  |
| threshold_amount | numeric | NO |  |
| is_enabled | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (rule_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_rule_pkey ON ops.approval_rule USING btree (rule_id)
CREATE UNIQUE INDEX approval_rule_domain_event_type_key ON ops.approval_rule USING btree (domain, event_type)


================================================
TABLE: system.action_approval_map
================================================
schema: system
table: action_approval_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| action_code | text | YES |  |
| function_code | text | YES |  |
| approval_flow_code | text | YES |  |

PRIMARY KEY
PRIMARY KEY (action_code, function_code)

FOREIGN KEYS
FOREIGN KEY (approval_flow_code) REFERENCES system.approval_flow_def(approval_flow_code)

INDEX
CREATE UNIQUE INDEX action_approval_map_pkey ON system.action_approval_map USING btree (action_code, function_code)


================================================
TABLE: system.approval_action_log
================================================
schema: system
table: approval_action_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_action_id | bigint | YES | nextval('system.approval_action_log_approval_action_id_seq'::regclass) |
| approval_request_id | bigint | NO |  |
| step_no | integer | YES |  |
| action | text | YES |  |
| action_by | uuid | NO |  |
| action_at | timestamp with time zone | YES | now() |
| comment | text | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_action_id)

FOREIGN KEYS
FOREIGN KEY (approval_request_id) REFERENCES system.approval_request(approval_request_id)

INDEX
CREATE UNIQUE INDEX approval_action_log_pkey ON system.approval_action_log USING btree (approval_action_id)


================================================
TABLE: system.approval_exec_map
================================================
schema: system
table: approval_exec_map

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_flow_code | text | YES |  |
| command_code | text | YES |  |
| worker_tag | text | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_flow_code)

FOREIGN KEYS
FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code)

INDEX
CREATE UNIQUE INDEX approval_exec_map_pkey ON system.approval_exec_map USING btree (approval_flow_code)


================================================
TABLE: system.approval_finalize_rule
================================================
schema: system
table: approval_finalize_rule

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| function_code | text | YES |  |
| finalize_status | text | YES |  |

PRIMARY KEY
PRIMARY KEY (function_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_finalize_rule_pkey ON system.approval_finalize_rule USING btree (function_code)


================================================
TABLE: system.approval_flow_def
================================================
schema: system
table: approval_flow_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_flow_code | text | YES |  |
| module_code | text | YES |  |
| function_code | text | YES |  |
| flow_name | text | YES |  |
| allow_direct | boolean | YES | false |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (approval_flow_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_flow_def_pkey ON system.approval_flow_def USING btree (approval_flow_code)


================================================
TABLE: system.approval_request
================================================
schema: system
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_request_id | bigint | YES | nextval('system.approval_request_approval_request_id_seq'::regclass) |
| approval_flow_code | text | YES |  |
| function_code | text | YES |  |
| business_table | text | YES |  |
| business_id | bigint | YES |  |
| current_step | integer | YES | 1 |
| approval_status | text | YES |  |
| requested_by | uuid | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| approved_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (approval_request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON system.approval_request USING btree (approval_request_id)


================================================
TABLE: system.approval_step_def
================================================
schema: system
table: approval_step_def

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_flow_code | text | YES |  |
| step_no | integer | YES |  |
| step_name | text | YES |  |

PRIMARY KEY
PRIMARY KEY (approval_flow_code, step_no)

FOREIGN KEYS
FOREIGN KEY (approval_flow_code) REFERENCES system.approval_flow_def(approval_flow_code)

INDEX
CREATE UNIQUE INDEX approval_step_def_pkey ON system.approval_step_def USING btree (approval_flow_code, step_no)


================================================
TABLE: workflow.approval_request
================================================
schema: workflow
table: approval_request

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| approval_request_id | bigint | YES | nextval('workflow.approval_request_approval_request_id_seq'::regclass) |
| company_id | uuid | YES |  |
| request_type | text | YES |  |
| title | text | YES |  |
| body | text | NO |  |
| status | text | YES | 'pending'::text |
| requested_by | text | YES | 'system'::text |
| approved_by | text | NO |  |
| decided_at | timestamp with time zone | NO |  |
| decision_note | text | NO |  |
| ref_schema | text | NO |  |
| ref_entity | text | NO |  |
| ref_id | text | NO |  |
| detail | jsonb | YES | '{}'::jsonb |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (approval_request_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX approval_request_pkey ON workflow.approval_request USING btree (approval_request_id)
CREATE INDEX ix_approval_company_status ON workflow.approval_request USING btree (company_id, status, created_at DESC)


================================================
