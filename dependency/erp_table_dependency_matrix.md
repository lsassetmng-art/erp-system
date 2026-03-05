              ?column?              
------------------------------------
 # ERP TABLE DEPENDENCY MATRIX (FK)
(1 row)

                  ?column?                   
---------------------------------------------
 generated_at: 2026-03-03 20:44:29.682763+00
(1 row)

 ?column? 
----------
 
(1 row)

                 ?column?                 
------------------------------------------
 | child_table | parent_table | fk_name |
(1 row)

                 ?column?                 
------------------------------------------
 |-------------|--------------|---------|
(1 row)

                                                      ?column?                                                       
---------------------------------------------------------------------------------------------------------------------
 | accounting.invoice_period | billing.invoice_line | fk_invoice_period_line |
 | accounting.journal_candidate | accounting.invoice_period | fk_jc_invoice_period |
 | accounting.paper_send_fee_journal | ops.document_send_history | paper_send_fee_journal_send_history_id_fkey |
 | accounting.revenue_recognition_candidate | accounting.invoice_period | fk_rrc_invoice_period |
 | ai.ai_agent_policy_binding | ai.ai_policy_set | ai_agent_policy_binding_policy_set_id_fkey |
 | analytics.audit_ai_feedback | analytics.audit_alert_ai_judgement | audit_ai_feedback_judgement_id_fkey |
 | analytics.audit_ai_feedback | analytics.audit_alert_event | audit_ai_feedback_alert_event_id_fkey |
 | analytics.audit_ai_job | analytics.audit_alert_event | audit_ai_job_alert_event_id_fkey |
 | analytics.audit_ai_llm_result | analytics.audit_alert_event | audit_ai_llm_result_alert_event_id_fkey |
 | analytics.audit_alert_ai_judgement | analytics.audit_alert_event | audit_alert_ai_judgement_alert_event_id_fkey |
 | analytics.audit_alert_event | analytics.audit_alert_rule | audit_alert_event_rule_id_fkey |
 | analytics.audit_alert_notification | analytics.audit_alert_event | audit_alert_notification_alert_event_id_fkey |
 | analytics.fact_metric | core.company | fact_metric_company_id_fkey |
 | approval.billing_payment | approval.billing_invoice | billing_payment_invoice_id_fkey |
 | approval.company_plan | approval.plan_master | company_plan_plan_code_fkey |
 | approval.invoice_delivery_log | approval.billing_invoice | invoice_delivery_log_invoice_id_fkey |
 | approval.saas_company_map | approval.saas_subscription | saas_company_map_subscription_id_fkey |
 | approval.saas_subscription | approval.saas_plan | saas_subscription_plan_code_fkey |
 | audit.approval_log | audit.approval_request | approval_log_approval_request_id_fkey |
 | billing.checkout_session | billing.invoice | checkout_session_invoice_id_fkey |
 | billing.invoice_line | billing.invoice | invoice_line_invoice_id_fkey |
 | compliance.audit_action | compliance.audit_issue | audit_action_audit_issue_id_fkey |
 | compliance.audit_action | core.app_user | audit_action_owner_id_fkey |
 | compliance.audit_event | compliance.iso_standard | audit_event_iso_standard_id_fkey |
 | compliance.audit_event | core.company | audit_event_company_id_fkey |
 | compliance.audit_issue | compliance.audit_event | audit_issue_audit_event_id_fkey |
 | compliance.audit_issue | compliance.iso_clause | audit_issue_iso_clause_id_fkey |
 | compliance.iso_clause | compliance.iso_standard | iso_clause_iso_standard_id_fkey |
 | core.accounting_period | core.company | accounting_period_company_id_fkey |
 | core.accounts | core.company | accounts_company_id_fkey |
 | core.app_user | core.company | app_user_company_id_fkey |
 | core.company_license | core.company | company_license_company_id_fkey |
 | core.company_license | core.license_master | company_license_license_code_fkey |
 | core.company_permission | core.company | company_permission_company_id_fkey |
 | core.company_users | core.app_user | company_users_user_id_fkey |
 | core.company_users | core.company | company_users_company_id_fkey |
 | core.document_sequence | core.company | document_sequence_company_id_fkey |
 | core.entity_attribute_value | core.entity_attribute_def | entity_attribute_value_attribute_def_id_fkey |
 | core.journal_entries | core.accounting_period | journal_entries_period_id_fkey |
 | core.journal_entries | core.app_user | journal_entries_created_by_fkey |
 | core.journal_entries | core.company | journal_entries_company_id_fkey |
 | core.journal_lines | core.accounts | journal_lines_account_id_fkey |
 | core.journal_lines | core.journal_entries | journal_lines_journal_id_fkey |
 | core.journal_source_link | core.journal_entries | journal_source_link_journal_id_fkey |
 | core.login_history | core.app_user | login_history_user_id_fkey |
 | core.permission_group_permissions | core.permission_groups | permission_group_permissions_group_id_fkey |
 | core.permission_group_permissions | core.permissions | permission_group_permissions_permission_id_fkey |
 | core.permission_groups | core.company | permission_groups_company_id_fkey |
 | core.posting_profile | core.accounts | posting_profile_credit_account_id_fkey |
 | core.posting_profile | core.accounts | posting_profile_debit_account_id_fkey |
 | core.posting_profile | core.company | posting_profile_company_id_fkey |
 | core.status_history | core.app_user | status_history_changed_by_fkey |
 | core.status_history | core.company | status_history_company_id_fkey |
 | core.uom_conversion | core.uom | uom_conversion_from_uom_code_fkey |
 | core.uom_conversion | core.uom | uom_conversion_to_uom_code_fkey |
 | core.user_permissions | core.app_user | user_permissions_user_id_fkey |
 | core.user_permissions | core.permissions | user_permissions_permission_id_fkey |
 | devops.codegen_artifact | devops.codegen_run | codegen_artifact_run_id_fkey |
 | finance.bank_account | core.company | bank_account_company_id_fkey |
 | finance.bank_statement_header | finance.bank_account | bank_statement_header_bank_account_id_fkey |
 | finance.bank_statement_line | finance.bank_statement_header | bank_statement_line_bank_statement_id_fkey |
 | finance.payment | core.company | payment_company_id_fkey |
 | finance.payment | finance.bank_account | payment_bank_account_id_fkey |
 | finance.payment_allocation | finance.payment | payment_allocation_payment_id_fkey |
 | govern.approval_action_log | govern.approval_request | approval_action_req_fk |
 | governance.business_rule | core.company | business_rule_company_id_fkey |
 | governance.business_rule_action | governance.business_rule | business_rule_action_business_rule_id_fkey |
 | governance.business_rule_condition | governance.business_rule | business_rule_condition_business_rule_id_fkey |
 | governance.contract_header | core.company | contract_header_company_id_fkey |
 | governance.document_archive | core.company | document_archive_company_id_fkey |
 | governance.document_archive | governance.document_category | document_archive_document_category_id_fkey |
 | governance.policy_change_queue | analytics.audit_alert_event | policy_change_queue_source_alert_event_id_fkey |
 | hr.attendance_log | core.company | attendance_log_company_id_fkey |
 | hr.attendance_log | hr.employee | attendance_log_employee_id_fkey |
 | hr.employee | core.company | employee_company_id_fkey |
 | hr.employee | hr.hr_department | employee_department_id_fkey |
 | hr.employee | hr.hr_position | employee_position_id_fkey |
 | hr.employment_contract | core.company | employment_contract_company_id_fkey |
 | hr.employment_contract | hr.employee | employment_contract_employee_id_fkey |
 | hr.hr_department | core.company | hr_department_company_id_fkey |
 | hr.hr_position | core.company | hr_position_company_id_fkey |
 | hr.leave_request | core.app_user | leave_request_approved_by_fkey |
 | hr.leave_request | core.company | leave_request_company_id_fkey |
 | hr.leave_request | hr.employee | leave_request_employee_id_fkey |
 | hr.leave_request | hr.leave_type | leave_request_leave_type_code_fkey |
 | hr.payroll_run | core.company | payroll_run_company_id_fkey |
 | hr.payroll_slip | hr.employee | payroll_slip_employee_id_fkey |
 | hr.payroll_slip | hr.payroll_run | payroll_slip_payroll_run_id_fkey |
 | integration.api_credential | integration.external_system | api_credential_external_system_id_fkey |
 | integration.external_system | core.company | external_system_company_id_fkey |
 | integration.integration_job | integration.external_system | integration_job_external_system_id_fkey |
 | integration.integration_log | integration.integration_job | integration_log_integration_job_id_fkey |
 | integration.siem_delivery_queue | integration.siem_endpoint | siem_delivery_queue_endpoint_id_fkey |
 | inventory.reflected_event | shipping.shipment_line | fk_reflected_shipment_line |
 | licensing.company_feature | licensing.feature_master | company_feature_feature_key_fkey |
 | manufacturing.bom_detail | manufacturing.bom_header | bom_detail_bom_id_fkey |
 | manufacturing.bom_header | core.company | bom_header_company_id_fkey |
 | manufacturing.manufacturing_cost_snapshot | core.company | manufacturing_cost_snapshot_company_id_fkey |
 | manufacturing.manufacturing_execution | core.company | manufacturing_execution_company_id_fkey |
 | manufacturing.mps_run | core.company | mps_run_company_id_fkey |
 | manufacturing.mrp_run | core.company | mrp_run_company_id_fkey |
 | manufacturing.process_master | core.company | process_master_company_id_fkey |
 | manufacturing.routing_operation | manufacturing.process_master | routing_operation_process_id_fkey |
 | manufacturing.yield_metric | core.company | yield_metric_company_id_fkey |
 | manufacturing.yield_metric | manufacturing.process_master | yield_metric_process_id_fkey |
 | master.shelf | master.storage_location | shelf_storage_location_id_fkey |
 | master.storage_location | master.warehouse | storage_location_warehouse_id_fkey |
 | media.asset_link | media.asset | asset_link_asset_id_fkey |
 | notify.ai_event | notify.ai_rule | ai_event_ai_rule_id_fkey |
 | notify.approval_action_log | notify.approval_request | approval_action_log_approval_request_id_fkey |
 | ops.alert_ack | ops.alert | alert_ack_alert_id_fkey |
 | ops.document_file | ops.document_type_master | document_file_document_type_code_fkey |
 | ops.document_send_history | ops.document_type_master | document_send_history_document_type_code_fkey |
 | ops.document_send_history | ops.resend_type_master | document_send_history_resend_type_code_fkey |
 | ops.document_send_history | ops.send_channel_master | document_send_history_channel_code_fkey |
 | ops.ops_job_result | ops.ops_job_queue | ops_job_result_job_id_fkey |
 | ops.ops_job_result | ops.ops_job_queue | fk_ops_job_result_job |
 | ops.send_fee_master | ops.document_type_master | send_fee_master_document_type_code_fkey |
 | ops.send_fee_master | ops.resend_type_master | send_fee_master_resend_type_code_fkey |
 | purchase.purchase_invoice | core.company | purchase_invoice_company_id_fkey |
 | purchase.purchase_invoice | purchase.supplier_master | purchase_invoice_supplier_id_fkey |
 | purchase.purchase_order_header | core.app_user | purchase_order_header_created_by_fkey |
 | purchase.purchase_order_header | core.company | purchase_order_header_company_id_fkey |
 | purchase.purchase_order_header | purchase.supplier_master | purchase_order_header_supplier_id_fkey |
 | purchase.purchase_quotation | core.company | purchase_quotation_company_id_fkey |
 | purchase.purchase_quotation | purchase.supplier_master | purchase_quotation_supplier_id_fkey |
 | purchase.purchase_receipt | core.company | purchase_receipt_company_id_fkey |
 | purchase.purchase_receipt | purchase.purchase_order_header | purchase_receipt_purchase_order_id_fkey |
 | purchase.purchase_requisition | core.app_user | purchase_requisition_requester_id_fkey |
 | purchase.purchase_requisition | core.company | purchase_requisition_company_id_fkey |
 | purchase.purchase_three_way_match | core.company | purchase_three_way_match_company_id_fkey |
 | purchase.supplier_address | purchase.supplier_master | supplier_address_supplier_id_fkey |
 | purchase.supplier_contact | purchase.supplier_master | supplier_contact_supplier_id_fkey |
 | purchase.supplier_master | core.company | supplier_master_company_id_fkey |
 | purchase.supplier_payment_term | core.payment_method | supplier_payment_term_payment_method_code_fkey |
 | purchase.supplier_payment_term | core.payment_term | supplier_payment_term_payment_term_id_fkey |
 | purchase.supplier_payment_term | purchase.supplier_master | supplier_payment_term_supplier_id_fkey |
 | sales.billing_header | core.app_user | billing_header_created_by_fkey |
 | sales.billing_header | core.company | billing_header_company_id_fkey |
 | sales.billing_header | sales.customer | billing_header_customer_id_fkey |
 | sales.customer | core.company | customer_company_id_fkey |
 | sales.customer_address | sales.customer | customer_address_customer_id_fkey |
 | sales.customer_contact | sales.customer | customer_contact_customer_id_fkey |
 | sales.customer_payment_term | core.payment_method | customer_payment_term_payment_method_code_fkey |
 | sales.customer_payment_term | core.payment_term | customer_payment_term_payment_term_id_fkey |
 | sales.customer_payment_term | sales.customer | customer_payment_term_customer_id_fkey |
 | sales.invoice_pdf | core.company | invoice_pdf_company_id_fkey |
 | sales.invoice_pdf | sales.billing_header | invoice_pdf_billing_id_fkey |
 | sales.item_category | core.company | item_category_company_id_fkey |
 | sales.item_category | sales.item_category | item_category_parent_category_id_fkey |
 | sales.order_header | core.app_user | order_header_created_by_fkey |
 | sales.order_header | core.company | order_header_company_id_fkey |
 | sales.order_header | sales.customer | order_header_customer_id_fkey |
 | sales.return_header | core.app_user | return_header_created_by_fkey |
 | sales.return_header | core.company | return_header_company_id_fkey |
 | sales.return_header | sales.billing_header | return_header_billing_id_fkey |
 | sales.return_header | sales.shipping_header | fk_return_header_shipping |
 | sales.sales_quotation | core.app_user | sales_quotation_created_by_fkey |
 | sales.sales_quotation | core.company | sales_quotation_company_id_fkey |
 | sales.sales_quotation | sales.customer | sales_quotation_customer_id_fkey |
 | sales.shipping_header | core.app_user | shipping_header_created_by_fkey |
 | sales.shipping_header | core.company | shipping_header_company_id_fkey |
 | sales.shipping_header | sales.order_header | shipping_header_order_id_fkey |
 | shipping.shipment_line | audit.approval_request | fk_shipment_line_approval |
 | system.action_approval_map | system.approval_flow_def | action_approval_map_approval_flow_code_fkey |
 | system.ai_task | system.ai_agent | ai_task_agent_code_fkey |
 | system.ai_task_run | system.ai_task | ai_task_run_task_id_fkey |
 | system.approval_action_log | system.approval_request | approval_action_log_approval_request_id_fkey |
 | system.approval_exec_map | system.exec_command | approval_exec_map_command_code_fkey |
 | system.approval_step_def | system.approval_flow_def | approval_step_def_approval_flow_code_fkey |
 | system.business_ops_map | ops.document_type_master | fk_business_ops_document |
 | system.exec_run_request | system.exec_command | exec_run_request_command_code_fkey |
 | system.function_def | system.module_def | function_def_module_code_fkey |
 | system.loop_config | system.exec_command | loop_config_command_code_fkey |
 | system.notification_subscription | system.notification_endpoint | notification_subscription_endpoint_code_fkey |
 | system.operation_log | system.db_session | operation_log_session_id_fkey |
 | system.operation_log | system.operation_type_def | operation_log_operation_type_fkey |
 | system.operation_log | system.role_def | operation_log_role_code_fkey |
 | system.operation_log | system.screen_master | operation_log_screen_code_fkey |
 | system.role_screen_permission | system.role_def | role_screen_permission_role_code_fkey |
 | system.role_screen_permission | system.screen_master | role_screen_permission_screen_code_fkey |
 | tenant.company_license | tenant.company | company_license_company_id_fkey |
 | tenant.company_license | tenant.license_master | company_license_license_code_fkey |
(183 rows)

