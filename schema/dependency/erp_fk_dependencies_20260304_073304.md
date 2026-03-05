# ERP TABLE DEPENDENCY MAP

generated_at: 2026-03-04T07:33:05+09:00

## FK Relationship List

```
auth.refresh_tokens|session_id|auth.sessions|id
auth.identities|user_id|auth.users|id
auth.sessions|user_id|auth.users|id
auth.sessions|oauth_client_id|auth.oauth_clients|id
auth.mfa_factors|user_id|auth.users|id
auth.mfa_challenges|factor_id|auth.mfa_factors|id
auth.mfa_amr_claims|session_id|auth.sessions|id
auth.sso_domains|sso_provider_id|auth.sso_providers|id
auth.saml_providers|sso_provider_id|auth.sso_providers|id
auth.saml_relay_states|sso_provider_id|auth.sso_providers|id
auth.saml_relay_states|flow_state_id|auth.flow_state|id
auth.one_time_tokens|user_id|auth.users|id
auth.oauth_authorizations|user_id|auth.users|id
auth.oauth_authorizations|client_id|auth.oauth_clients|id
auth.oauth_consents|user_id|auth.users|id
auth.oauth_consents|client_id|auth.oauth_clients|id
storage.objects|bucket_id|storage.buckets|id
storage.s3_multipart_uploads|bucket_id|storage.buckets|id
storage.s3_multipart_uploads_parts|bucket_id|storage.buckets|id
storage.s3_multipart_uploads_parts|upload_id|storage.s3_multipart_uploads|id
storage.vector_indexes|bucket_id|storage.buckets_vectors|id
core.app_user|company_id|core.company|company_id
core.company_users|company_id|core.company|company_id
core.company_users|user_id|core.app_user|user_id
core.company_license|company_id|core.company|company_id
core.company_license|license_code|core.license_master|code
core.permission_groups|company_id|core.company|company_id
core.permission_group_permissions|permission_id|core.permissions|permission_id
core.permission_group_permissions|group_id|core.permission_groups|group_id
core.company_permission|company_id|core.company|company_id
core.user_permissions|user_id|core.app_user|user_id
core.user_permissions|permission_id|core.permissions|permission_id
core.login_history|user_id|core.app_user|user_id
core.status_history|company_id|core.company|company_id
core.status_history|changed_by|core.app_user|user_id
core.document_sequence|company_id|core.company|company_id
core.accounting_period|company_id|core.company|company_id
core.accounts|company_id|core.company|company_id
core.journal_entries|company_id|core.company|company_id
core.journal_entries|created_by|core.app_user|user_id
core.journal_entries|period_id|core.accounting_period|period_id
core.journal_lines|account_id|core.accounts|account_id
core.journal_lines|journal_id|core.journal_entries|journal_id
sales.customer|company_id|core.company|company_id
sales.item_category|company_id|core.company|company_id
sales.item_category|parent_category_id|sales.item_category|item_category_id
sales.sales_quotation|company_id|core.company|company_id
sales.sales_quotation|created_by|core.app_user|user_id
sales.sales_quotation|customer_id|sales.customer|customer_id
sales.order_header|company_id|core.company|company_id
sales.order_header|created_by|core.app_user|user_id
sales.order_header|customer_id|sales.customer|customer_id
sales.shipping_header|company_id|core.company|company_id
sales.shipping_header|created_by|core.app_user|user_id
sales.shipping_header|order_id|sales.order_header|order_id
sales.billing_header|company_id|core.company|company_id
sales.billing_header|created_by|core.app_user|user_id
sales.billing_header|customer_id|sales.customer|customer_id
sales.return_header|company_id|core.company|company_id
sales.return_header|created_by|core.app_user|user_id
sales.return_header|shipping_id|sales.shipping_header|shipping_id
sales.return_header|billing_id|sales.billing_header|billing_id
sales.invoice_pdf|company_id|core.company|company_id
sales.invoice_pdf|billing_id|sales.billing_header|billing_id
purchase.supplier_master|company_id|core.company|company_id
purchase.purchase_requisition|company_id|core.company|company_id
purchase.purchase_requisition|requester_id|core.app_user|user_id
purchase.purchase_quotation|company_id|core.company|company_id
purchase.purchase_quotation|supplier_id|purchase.supplier_master|supplier_id
purchase.purchase_order_header|company_id|core.company|company_id
purchase.purchase_order_header|created_by|core.app_user|user_id
purchase.purchase_order_header|supplier_id|purchase.supplier_master|supplier_id
purchase.purchase_receipt|company_id|core.company|company_id
purchase.purchase_receipt|purchase_order_id|purchase.purchase_order_header|purchase_order_id
purchase.purchase_invoice|company_id|core.company|company_id
purchase.purchase_invoice|supplier_id|purchase.supplier_master|supplier_id
purchase.purchase_three_way_match|company_id|core.company|company_id
manufacturing.process_master|company_id|core.company|company_id
manufacturing.bom_header|company_id|core.company|company_id
manufacturing.bom_detail|bom_id|manufacturing.bom_header|bom_id
manufacturing.routing_operation|process_id|manufacturing.process_master|process_id
manufacturing.manufacturing_execution|company_id|core.company|company_id
manufacturing.mps_run|company_id|core.company|company_id
manufacturing.mrp_run|company_id|core.company|company_id
manufacturing.manufacturing_cost_snapshot|company_id|core.company|company_id
manufacturing.yield_metric|company_id|core.company|company_id
manufacturing.yield_metric|process_id|manufacturing.process_master|process_id
hr.hr_department|company_id|core.company|company_id
hr.hr_position|company_id|core.company|company_id
hr.employee|company_id|core.company|company_id
hr.employee|department_id|hr.hr_department|department_id
hr.employee|position_id|hr.hr_position|position_id
hr.employment_contract|company_id|core.company|company_id
hr.employment_contract|employee_id|hr.employee|employee_id
hr.leave_request|company_id|core.company|company_id
hr.leave_request|approved_by|core.app_user|user_id
hr.leave_request|employee_id|hr.employee|employee_id
hr.leave_request|leave_type_code|hr.leave_type|leave_type_code
hr.attendance_log|company_id|core.company|company_id
hr.attendance_log|employee_id|hr.employee|employee_id
hr.payroll_run|company_id|core.company|company_id
hr.payroll_slip|employee_id|hr.employee|employee_id
hr.payroll_slip|payroll_run_id|hr.payroll_run|payroll_run_id
compliance.iso_clause|iso_standard_id|compliance.iso_standard|iso_standard_id
compliance.audit_event|company_id|core.company|company_id
compliance.audit_event|iso_standard_id|compliance.iso_standard|iso_standard_id
compliance.audit_issue|iso_clause_id|compliance.iso_clause|iso_clause_id
compliance.audit_issue|audit_event_id|compliance.audit_event|audit_event_id
compliance.audit_action|owner_id|core.app_user|user_id
compliance.audit_action|audit_issue_id|compliance.audit_issue|audit_issue_id
integration.external_system|company_id|core.company|company_id
integration.api_credential|external_system_id|integration.external_system|external_system_id
integration.integration_job|external_system_id|integration.external_system|external_system_id
integration.integration_log|integration_job_id|integration.integration_job|integration_job_id
governance.business_rule|company_id|core.company|company_id
governance.business_rule_condition|business_rule_id|governance.business_rule|business_rule_id
governance.business_rule_action|business_rule_id|governance.business_rule|business_rule_id
governance.contract_header|company_id|core.company|company_id
governance.document_archive|company_id|core.company|company_id
governance.document_archive|document_category_id|governance.document_category|document_category_id
analytics.fact_metric|company_id|core.company|company_id
sales.customer_address|customer_id|sales.customer|customer_id
sales.customer_contact|customer_id|sales.customer|customer_id
purchase.supplier_address|supplier_id|purchase.supplier_master|supplier_id
purchase.supplier_contact|supplier_id|purchase.supplier_master|supplier_id
sales.customer_payment_term|customer_id|sales.customer|customer_id
sales.customer_payment_term|payment_term_id|core.payment_term|payment_term_id
sales.customer_payment_term|payment_method_code|core.payment_method|payment_method_code
purchase.supplier_payment_term|supplier_id|purchase.supplier_master|supplier_id
purchase.supplier_payment_term|payment_term_id|core.payment_term|payment_term_id
purchase.supplier_payment_term|payment_method_code|core.payment_method|payment_method_code
finance.bank_account|company_id|core.company|company_id
finance.bank_statement_header|bank_account_id|finance.bank_account|bank_account_id
finance.bank_statement_line|bank_statement_id|finance.bank_statement_header|bank_statement_id
finance.payment|company_id|core.company|company_id
finance.payment|bank_account_id|finance.bank_account|bank_account_id
finance.payment_allocation|payment_id|finance.payment|payment_id
core.uom_conversion|to_uom_code|core.uom|uom_code
core.uom_conversion|from_uom_code|core.uom|uom_code
core.journal_source_link|journal_id|core.journal_entries|journal_id
core.posting_profile|company_id|core.company|company_id
core.posting_profile|credit_account_id|core.accounts|account_id
core.posting_profile|debit_account_id|core.accounts|account_id
core.entity_attribute_value|attribute_def_id|core.entity_attribute_def|attribute_def_id
integration.siem_delivery_queue|endpoint_id|integration.siem_endpoint|endpoint_id
analytics.audit_alert_event|rule_id|analytics.audit_alert_rule|rule_id
analytics.audit_alert_ai_judgement|alert_event_id|analytics.audit_alert_event|alert_event_id
analytics.audit_alert_notification|alert_event_id|analytics.audit_alert_event|alert_event_id
governance.policy_change_queue|source_alert_event_id|analytics.audit_alert_event|alert_event_id
analytics.audit_ai_feedback|alert_event_id|analytics.audit_alert_event|alert_event_id
analytics.audit_ai_feedback|judgement_id|analytics.audit_alert_ai_judgement|judgement_id
analytics.audit_ai_llm_result|alert_event_id|analytics.audit_alert_event|alert_event_id
analytics.audit_ai_job|alert_event_id|analytics.audit_alert_event|alert_event_id
audit.approval_log|approval_request_id|audit.approval_request|request_id
approval.saas_subscription|plan_code|approval.saas_plan|plan_code
approval.saas_company_map|subscription_id|approval.saas_subscription|subscription_id
approval.billing_payment|invoice_id|approval.billing_invoice|invoice_id
approval.invoice_delivery_log|invoice_id|approval.billing_invoice|invoice_id
approval.company_plan|plan_code|approval.plan_master|plan_code
billing.invoice_line|invoice_id|billing.invoice|invoice_id
billing.checkout_session|invoice_id|billing.invoice|invoice_id
tenant.company_license|company_id|tenant.company|company_id
tenant.company_license|license_code|tenant.license_master|license_code
devops.codegen_artifact|run_id|devops.codegen_run|run_id
ops.send_fee_master|document_type_code|ops.document_type_master|document_type_code
ops.send_fee_master|resend_type_code|ops.resend_type_master|resend_type_code
ops.document_send_history|document_type_code|ops.document_type_master|document_type_code
ops.document_send_history|channel_code|ops.send_channel_master|channel_code
ops.document_send_history|resend_type_code|ops.resend_type_master|resend_type_code
ops.document_file|document_type_code|ops.document_type_master|document_type_code
accounting.paper_send_fee_journal|send_history_id|ops.document_send_history|send_history_id
system.function_def|module_code|system.module_def|module_code
system.role_screen_permission|screen_code|system.screen_master|screen_code
system.role_screen_permission|role_code|system.role_def|role_code
system.operation_log|screen_code|system.screen_master|screen_code
system.operation_log|role_code|system.role_def|role_code
system.operation_log|operation_type|system.operation_type_def|operation_type
system.operation_log|session_id|system.db_session|session_id
system.business_ops_map|document_type_code|ops.document_type_master|document_type_code
system.approval_step_def|approval_flow_code|system.approval_flow_def|approval_flow_code
system.action_approval_map|approval_flow_code|system.approval_flow_def|approval_flow_code
system.approval_action_log|approval_request_id|system.approval_request|approval_request_id
ops.ops_job_result|job_id|ops.ops_job_queue|job_id
ops.ops_job_result|job_id|ops.ops_job_queue|job_id
media.asset_link|asset_id|media.asset|asset_id
system.loop_config|command_code|system.exec_command|command_code
system.exec_run_request|command_code|system.exec_command|command_code
system.approval_exec_map|command_code|system.exec_command|command_code
system.ai_task|agent_code|system.ai_agent|agent_code
system.ai_task_run|task_id|system.ai_task|task_id
system.notification_subscription|endpoint_code|system.notification_endpoint|endpoint_code
notify.approval_action_log|approval_request_id|notify.approval_request|approval_request_id
notify.ai_event|ai_rule_id|notify.ai_rule|ai_rule_id
ai.ai_agent_policy_binding|policy_set_id|ai.ai_policy_set|policy_set_id
licensing.company_feature|feature_key|licensing.feature_master|feature_key
ops.alert_ack|alert_id|ops.alert|alert_id
govern.approval_action_log|approval_request_id|govern.approval_request|approval_request_id
accounting.invoice_period|invoice_line_id|billing.invoice_line|invoice_line_id
accounting.revenue_recognition_candidate|invoice_period_id|accounting.invoice_period|invoice_period_id
accounting.journal_candidate|invoice_period_id|accounting.invoice_period|invoice_period_id
master.storage_location|warehouse_id|master.warehouse|warehouse_id
master.shelf|storage_location_id|master.storage_location|storage_location_id
shipping.shipment_line|approval_request_id|audit.approval_request|request_id
inventory.reflected_event|shipment_line_id|shipping.shipment_line|shipment_line_id
```

## Dependency Graph (Mermaid)

```mermaid
graph LR
  auth.refresh_tokens --> auth.sessions
  auth.identities --> auth.users
  auth.sessions --> auth.users
  auth.sessions --> auth.oauth_clients
  auth.mfa_factors --> auth.users
  auth.mfa_challenges --> auth.mfa_factors
  auth.mfa_amr_claims --> auth.sessions
  auth.sso_domains --> auth.sso_providers
  auth.saml_providers --> auth.sso_providers
  auth.saml_relay_states --> auth.sso_providers
  auth.saml_relay_states --> auth.flow_state
  auth.one_time_tokens --> auth.users
  auth.oauth_authorizations --> auth.users
  auth.oauth_authorizations --> auth.oauth_clients
  auth.oauth_consents --> auth.users
  auth.oauth_consents --> auth.oauth_clients
  storage.objects --> storage.buckets
  storage.s3_multipart_uploads --> storage.buckets
  storage.s3_multipart_uploads_parts --> storage.buckets
  storage.s3_multipart_uploads_parts --> storage.s3_multipart_uploads
  storage.vector_indexes --> storage.buckets_vectors
  core.app_user --> core.company
  core.company_users --> core.company
  core.company_users --> core.app_user
  core.company_license --> core.company
  core.company_license --> core.license_master
  core.permission_groups --> core.company
  core.permission_group_permissions --> core.permissions
  core.permission_group_permissions --> core.permission_groups
  core.company_permission --> core.company
  core.user_permissions --> core.app_user
  core.user_permissions --> core.permissions
  core.login_history --> core.app_user
  core.status_history --> core.company
  core.status_history --> core.app_user
  core.document_sequence --> core.company
  core.accounting_period --> core.company
  core.accounts --> core.company
  core.journal_entries --> core.company
  core.journal_entries --> core.app_user
  core.journal_entries --> core.accounting_period
  core.journal_lines --> core.accounts
  core.journal_lines --> core.journal_entries
  sales.customer --> core.company
  sales.item_category --> core.company
  sales.item_category --> sales.item_category
  sales.sales_quotation --> core.company
  sales.sales_quotation --> core.app_user
  sales.sales_quotation --> sales.customer
  sales.order_header --> core.company
  sales.order_header --> core.app_user
  sales.order_header --> sales.customer
  sales.shipping_header --> core.company
  sales.shipping_header --> core.app_user
  sales.shipping_header --> sales.order_header
  sales.billing_header --> core.company
  sales.billing_header --> core.app_user
  sales.billing_header --> sales.customer
  sales.return_header --> core.company
  sales.return_header --> core.app_user
  sales.return_header --> sales.shipping_header
  sales.return_header --> sales.billing_header
  sales.invoice_pdf --> core.company
  sales.invoice_pdf --> sales.billing_header
  purchase.supplier_master --> core.company
  purchase.purchase_requisition --> core.company
  purchase.purchase_requisition --> core.app_user
  purchase.purchase_quotation --> core.company
  purchase.purchase_quotation --> purchase.supplier_master
  purchase.purchase_order_header --> core.company
  purchase.purchase_order_header --> core.app_user
  purchase.purchase_order_header --> purchase.supplier_master
  purchase.purchase_receipt --> core.company
  purchase.purchase_receipt --> purchase.purchase_order_header
  purchase.purchase_invoice --> core.company
  purchase.purchase_invoice --> purchase.supplier_master
  purchase.purchase_three_way_match --> core.company
  manufacturing.process_master --> core.company
  manufacturing.bom_header --> core.company
  manufacturing.bom_detail --> manufacturing.bom_header
  manufacturing.routing_operation --> manufacturing.process_master
  manufacturing.manufacturing_execution --> core.company
  manufacturing.mps_run --> core.company
  manufacturing.mrp_run --> core.company
  manufacturing.manufacturing_cost_snapshot --> core.company
  manufacturing.yield_metric --> core.company
  manufacturing.yield_metric --> manufacturing.process_master
  hr.hr_department --> core.company
  hr.hr_position --> core.company
  hr.employee --> core.company
  hr.employee --> hr.hr_department
  hr.employee --> hr.hr_position
  hr.employment_contract --> core.company
  hr.employment_contract --> hr.employee
  hr.leave_request --> core.company
  hr.leave_request --> core.app_user
  hr.leave_request --> hr.employee
  hr.leave_request --> hr.leave_type
  hr.attendance_log --> core.company
  hr.attendance_log --> hr.employee
  hr.payroll_run --> core.company
  hr.payroll_slip --> hr.employee
  hr.payroll_slip --> hr.payroll_run
  compliance.iso_clause --> compliance.iso_standard
  compliance.audit_event --> core.company
  compliance.audit_event --> compliance.iso_standard
  compliance.audit_issue --> compliance.iso_clause
  compliance.audit_issue --> compliance.audit_event
  compliance.audit_action --> core.app_user
  compliance.audit_action --> compliance.audit_issue
  integration.external_system --> core.company
  integration.api_credential --> integration.external_system
  integration.integration_job --> integration.external_system
  integration.integration_log --> integration.integration_job
  governance.business_rule --> core.company
  governance.business_rule_condition --> governance.business_rule
  governance.business_rule_action --> governance.business_rule
  governance.contract_header --> core.company
  governance.document_archive --> core.company
  governance.document_archive --> governance.document_category
  analytics.fact_metric --> core.company
  sales.customer_address --> sales.customer
  sales.customer_contact --> sales.customer
  purchase.supplier_address --> purchase.supplier_master
  purchase.supplier_contact --> purchase.supplier_master
  sales.customer_payment_term --> sales.customer
  sales.customer_payment_term --> core.payment_term
  sales.customer_payment_term --> core.payment_method
  purchase.supplier_payment_term --> purchase.supplier_master
  purchase.supplier_payment_term --> core.payment_term
  purchase.supplier_payment_term --> core.payment_method
  finance.bank_account --> core.company
  finance.bank_statement_header --> finance.bank_account
  finance.bank_statement_line --> finance.bank_statement_header
  finance.payment --> core.company
  finance.payment --> finance.bank_account
  finance.payment_allocation --> finance.payment
  core.uom_conversion --> core.uom
  core.uom_conversion --> core.uom
  core.journal_source_link --> core.journal_entries
  core.posting_profile --> core.company
  core.posting_profile --> core.accounts
  core.posting_profile --> core.accounts
  core.entity_attribute_value --> core.entity_attribute_def
  integration.siem_delivery_queue --> integration.siem_endpoint
  analytics.audit_alert_event --> analytics.audit_alert_rule
  analytics.audit_alert_ai_judgement --> analytics.audit_alert_event
  analytics.audit_alert_notification --> analytics.audit_alert_event
  governance.policy_change_queue --> analytics.audit_alert_event
  analytics.audit_ai_feedback --> analytics.audit_alert_event
  analytics.audit_ai_feedback --> analytics.audit_alert_ai_judgement
  analytics.audit_ai_llm_result --> analytics.audit_alert_event
  analytics.audit_ai_job --> analytics.audit_alert_event
  audit.approval_log --> audit.approval_request
  approval.saas_subscription --> approval.saas_plan
  approval.saas_company_map --> approval.saas_subscription
  approval.billing_payment --> approval.billing_invoice
  approval.invoice_delivery_log --> approval.billing_invoice
  approval.company_plan --> approval.plan_master
  billing.invoice_line --> billing.invoice
  billing.checkout_session --> billing.invoice
  tenant.company_license --> tenant.company
  tenant.company_license --> tenant.license_master
  devops.codegen_artifact --> devops.codegen_run
  ops.send_fee_master --> ops.document_type_master
  ops.send_fee_master --> ops.resend_type_master
  ops.document_send_history --> ops.document_type_master
  ops.document_send_history --> ops.send_channel_master
  ops.document_send_history --> ops.resend_type_master
  ops.document_file --> ops.document_type_master
  accounting.paper_send_fee_journal --> ops.document_send_history
  system.function_def --> system.module_def
  system.role_screen_permission --> system.screen_master
  system.role_screen_permission --> system.role_def
  system.operation_log --> system.screen_master
  system.operation_log --> system.role_def
  system.operation_log --> system.operation_type_def
  system.operation_log --> system.db_session
  system.business_ops_map --> ops.document_type_master
  system.approval_step_def --> system.approval_flow_def
  system.action_approval_map --> system.approval_flow_def
  system.approval_action_log --> system.approval_request
  ops.ops_job_result --> ops.ops_job_queue
  ops.ops_job_result --> ops.ops_job_queue
  media.asset_link --> media.asset
  system.loop_config --> system.exec_command
  system.exec_run_request --> system.exec_command
  system.approval_exec_map --> system.exec_command
  system.ai_task --> system.ai_agent
  system.ai_task_run --> system.ai_task
  system.notification_subscription --> system.notification_endpoint
  notify.approval_action_log --> notify.approval_request
  notify.ai_event --> notify.ai_rule
  ai.ai_agent_policy_binding --> ai.ai_policy_set
  licensing.company_feature --> licensing.feature_master
  ops.alert_ack --> ops.alert
  govern.approval_action_log --> govern.approval_request
  accounting.invoice_period --> billing.invoice_line
  accounting.revenue_recognition_candidate --> accounting.invoice_period
  accounting.journal_candidate --> accounting.invoice_period
  master.storage_location --> master.warehouse
  master.shelf --> master.storage_location
  shipping.shipment_line --> audit.approval_request
  inventory.reflected_event --> shipping.shipment_line
```

Notes:
- child_table → parent_table
- indicates foreign-key dependency
- used for migration order / domain understanding

