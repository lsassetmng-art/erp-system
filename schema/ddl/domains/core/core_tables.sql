-- Name: tenant; Type: SCHEMA; Schema: -; Owner: -
CREATE SCHEMA tenant;
CREATE FUNCTION media.link_asset(p_asset_id bigint, p_entity_table text, p_entity_id bigint, p_role text, p_is_primary boolean DEFAULT false, p_sort_order integer DEFAULT 1) RETURNS void
  insert into media.asset_link(asset_id, entity_table, entity_id, role, is_primary, sort_order, created_by)
  values (p_asset_id, p_entity_table, p_entity_id, p_role, coalesce(p_is_primary,false), coalesce(p_sort_order,1), auth.uid())
  on conflict (asset_id, entity_table, entity_id, role) do update
CREATE FUNCTION media.unset_primary(p_entity_table text, p_entity_id bigint, p_role text) RETURNS void
     and role        = p_role
    (auth.jwt() -> 'app_metadata' ->> 'role') = 'admin',
-- Name: trg_v_core_company_permission_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_core_company_permission_iud() RETURNS trigger
           INSERT INTO core.company_permission (company_id, permission_code, enabled, created_at)
           VALUES (my_company_id(), NEW.permission_code, NEW.enabled, NEW.created_at)
           UPDATE core.company_permission
              SET permission_code = NEW.permission_code, enabled = NEW.enabled, created_at = NEW.created_at
            WHERE company_permission_id = OLD.company_permission_id;
           DELETE FROM core.company_permission
            WHERE company_permission_id = OLD.company_permission_id;
CREATE FUNCTION system.log_operation(p_session_id uuid, p_role_code text, p_module_code text, p_function_code text, p_screen_code text, p_operation_type text, p_target_table text DEFAULT NULL::text, p_target_id text DEFAULT NULL::text, p_operation_status text DEFAULT 'SUCCESS'::text, p_error_message text DEFAULT NULL::text) RETURNS void
    role_code,
    p_role_code,
-- Name: company; Type: TABLE; Schema: tenant; Owner: -
CREATE TABLE tenant.company (
     LEFT JOIN tenant.company c ON ((c.company_id = j.company_id)))
  WHERE ((entity_type ~~ 'core.permission%'::text) OR (entity_type ~~ 'core.user_%'::text) OR (entity_type ~~ 'core.company_%'::text))
  WHERE ((entity_type ~~ 'finance.%'::text) OR (entity_type ~~ 'core.permission%'::text) OR (entity_type ~~ 'hr.%'::text) OR (entity_type ~~ 'core.company%'::text) OR (entity_type ~~ 'sales.%'::text) OR (entity_type ~~ 'purchase.%'::text));
    owner_role text NOT NULL,
    c.owner_role,
  GROUP BY c.control_code, c.control_name, c.objective, c.frequency, c.owner_role, c.evidence;
-- Name: company_permission; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.company_permission (
    company_permission_id bigint NOT NULL,
    permission_code text NOT NULL,
ALTER TABLE ONLY core.company_permission FORCE ROW LEVEL SECURITY;
-- Name: company_permission_company_permission_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.company_permission_company_permission_id_seq
-- Name: company_permission_company_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.company_permission_company_permission_id_seq OWNED BY core.company_permission.company_permission_id;
    role_code text,
-- Name: permission_group_permissions; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.permission_group_permissions (
    permission_id bigint NOT NULL
-- Name: permission_groups; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.permission_groups (
ALTER TABLE ONLY core.permission_groups FORCE ROW LEVEL SECURITY;
-- Name: permission_groups_group_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.permission_groups_group_id_seq
-- Name: permission_groups_group_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.permission_groups_group_id_seq OWNED BY core.permission_groups.group_id;
-- Name: permissions; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.permissions (
    permission_id bigint NOT NULL,
ALTER TABLE ONLY core.permissions FORCE ROW LEVEL SECURITY;
-- Name: permissions_permission_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.permissions_permission_id_seq
-- Name: permissions_permission_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.permissions_permission_id_seq OWNED BY core.permissions.permission_id;
-- Name: user_permissions; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.user_permissions (
    permission_id bigint NOT NULL,
-- Name: role; Type: TABLE; Schema: governance; Owner: -
CREATE TABLE governance.role (
    role_id uuid DEFAULT gen_random_uuid() NOT NULL,
    role_code text NOT NULL,
-- Name: role_permission; Type: TABLE; Schema: governance; Owner: -
CREATE TABLE governance.role_permission (
    role_code text NOT NULL,
    permission text NOT NULL
    role text NOT NULL,
  WHERE ((l.entity_table = 'sales.shipping_header'::text) AND (l.role = 'PACKAGE_PHOTO'::text));
    role_code,
-- Name: permission_groups; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.permission_groups AS
   FROM core.permission_groups;
-- Name: permissions; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.permissions AS
 SELECT permission_id,
   FROM core.permissions;
-- Name: user_permissions; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.user_permissions AS
    permission_id,
   FROM core.user_permissions;
-- Name: v_core_company_permission; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_core_company_permission AS
 SELECT company_permission_id,
    permission_code,
   FROM core.company_permission;
    agent_role text DEFAULT 'GENERAL'::text NOT NULL,
    role_code text,
-- Name: role_def; Type: TABLE; Schema: system; Owner: -
CREATE TABLE system.role_def (
    role_code text NOT NULL,
    role_name text NOT NULL,
-- Name: role_screen_permission; Type: TABLE; Schema: system; Owner: -
CREATE TABLE system.role_screen_permission (
    role_code text NOT NULL,
    r.role_name,
     LEFT JOIN system.role_def r ON ((r.role_code = o.role_code)))
-- Name: company_license; Type: TABLE; Schema: tenant; Owner: -
CREATE TABLE tenant.company_license (
-- Name: license_master; Type: TABLE; Schema: tenant; Owner: -
CREATE TABLE tenant.license_master (
-- Name: company_permission company_permission_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.company_permission ALTER COLUMN company_permission_id SET DEFAULT nextval('core.company_permission_company_permission_id_seq'::regclass);
-- Name: permission_groups group_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_groups ALTER COLUMN group_id SET DEFAULT nextval('core.permission_groups_group_id_seq'::regclass);
-- Name: permissions permission_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.permissions ALTER COLUMN permission_id SET DEFAULT nextval('core.permissions_permission_id_seq'::regclass);
-- Name: company_permission company_permission_company_id_permission_code_key; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.company_permission
    ADD CONSTRAINT company_permission_company_id_permission_code_key UNIQUE (company_id, permission_code);
-- Name: company_permission company_permission_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.company_permission
    ADD CONSTRAINT company_permission_pkey PRIMARY KEY (company_permission_id);
-- Name: permission_group_permissions permission_group_permissions_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_group_permissions
    ADD CONSTRAINT permission_group_permissions_pkey PRIMARY KEY (group_id, permission_id);
-- Name: permission_groups permission_groups_company_id_group_code_key; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_groups
    ADD CONSTRAINT permission_groups_company_id_group_code_key UNIQUE (company_id, group_code);
-- Name: permission_groups permission_groups_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_groups
    ADD CONSTRAINT permission_groups_pkey PRIMARY KEY (group_id);
-- Name: permissions permissions_company_id_code_key; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permissions
    ADD CONSTRAINT permissions_company_id_code_key UNIQUE (company_id, code);
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (permission_id);
-- Name: user_permissions user_permissions_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.user_permissions
    ADD CONSTRAINT user_permissions_pkey PRIMARY KEY (user_id, permission_id);
-- Name: role_permission role_permission_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
ALTER TABLE ONLY governance.role_permission
    ADD CONSTRAINT role_permission_pkey PRIMARY KEY (role_code, permission);
-- Name: role role_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
ALTER TABLE ONLY governance.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (role_id);
-- Name: role role_role_code_key; Type: CONSTRAINT; Schema: governance; Owner: -
ALTER TABLE ONLY governance.role
    ADD CONSTRAINT role_role_code_key UNIQUE (role_code);
    ADD CONSTRAINT asset_link_pkey PRIMARY KEY (asset_id, entity_table, entity_id, role);
-- Name: role_def role_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
ALTER TABLE ONLY system.role_def
    ADD CONSTRAINT role_def_pkey PRIMARY KEY (role_code);
-- Name: role_screen_permission role_screen_permission_pkey; Type: CONSTRAINT; Schema: system; Owner: -
ALTER TABLE ONLY system.role_screen_permission
    ADD CONSTRAINT role_screen_permission_pkey PRIMARY KEY (role_code, screen_code);
-- Name: company company_company_code_key; Type: CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.company
-- Name: company_license company_license_pkey; Type: CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.company_license
-- Name: company company_pkey; Type: CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.company
-- Name: license_master license_master_pkey; Type: CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.license_master
-- Name: ix_asset_link_entity_role; Type: INDEX; Schema: media; Owner: -
CREATE INDEX ix_asset_link_entity_role ON media.asset_link USING btree (entity_table, entity_id, role, sort_order);
CREATE INDEX ix_asset_link_primary ON media.asset_link USING btree (entity_table, entity_id, role, is_primary);
-- Name: company_permission trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.company_permission FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: permission_group_permissions trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.permission_group_permissions FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: permission_groups trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.permission_groups FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: permissions trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.permissions FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: user_permissions trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.user_permissions FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: company_permission trg_core_company_permission_audit; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_core_company_permission_audit AFTER INSERT OR DELETE OR UPDATE ON core.company_permission FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: v_core_company_permission trg_core_company_permission_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_core_company_permission_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_company_permission FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_company_permission_iud();
-- Name: company_permission company_permission_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.company_permission
    ADD CONSTRAINT company_permission_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;
-- Name: permission_group_permissions permission_group_permissions_group_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_group_permissions
    ADD CONSTRAINT permission_group_permissions_group_id_fkey FOREIGN KEY (group_id) REFERENCES core.permission_groups(group_id) ON DELETE CASCADE;
-- Name: permission_group_permissions permission_group_permissions_permission_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_group_permissions
    ADD CONSTRAINT permission_group_permissions_permission_id_fkey FOREIGN KEY (permission_id) REFERENCES core.permissions(permission_id) ON DELETE CASCADE;
-- Name: permission_groups permission_groups_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.permission_groups
    ADD CONSTRAINT permission_groups_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;
-- Name: user_permissions user_permissions_permission_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.user_permissions
    ADD CONSTRAINT user_permissions_permission_id_fkey FOREIGN KEY (permission_id) REFERENCES core.permissions(permission_id) ON DELETE CASCADE;
-- Name: user_permissions user_permissions_user_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.user_permissions
    ADD CONSTRAINT user_permissions_user_id_fkey FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE;
-- Name: operation_log operation_log_role_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
    ADD CONSTRAINT operation_log_role_code_fkey FOREIGN KEY (role_code) REFERENCES system.role_def(role_code);
-- Name: role_screen_permission role_screen_permission_role_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
ALTER TABLE ONLY system.role_screen_permission
    ADD CONSTRAINT role_screen_permission_role_code_fkey FOREIGN KEY (role_code) REFERENCES system.role_def(role_code);
-- Name: role_screen_permission role_screen_permission_screen_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
ALTER TABLE ONLY system.role_screen_permission
    ADD CONSTRAINT role_screen_permission_screen_code_fkey FOREIGN KEY (screen_code) REFERENCES system.screen_master(screen_code);
-- Name: company_license company_license_company_id_fkey; Type: FK CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.company_license
    ADD CONSTRAINT company_license_company_id_fkey FOREIGN KEY (company_id) REFERENCES tenant.company(company_id);
-- Name: company_license company_license_license_code_fkey; Type: FK CONSTRAINT; Schema: tenant; Owner: -
ALTER TABLE ONLY tenant.company_license
    ADD CONSTRAINT company_license_license_code_fkey FOREIGN KEY (license_code) REFERENCES tenant.license_master(license_code);
-- Name: ai_apply_audit p_analytics_ai_apply_audit_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_ai_apply_audit_service_role_all ON analytics.ai_apply_audit TO service_role USING (true) WITH CHECK (true);
-- Name: ai_event p_analytics_ai_event_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_ai_event_service_role_all ON analytics.ai_event TO service_role USING (true) WITH CHECK (true);
-- Name: ai_insight_job p_analytics_ai_insight_job_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_ai_insight_job_service_role_all ON analytics.ai_insight_job TO service_role USING (true) WITH CHECK (true);
-- Name: ai_job p_analytics_ai_job_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_ai_job_service_role_all ON analytics.ai_job TO service_role USING (true) WITH CHECK (true);
-- Name: audit_alert_event p_analytics_audit_alert_event_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_audit_alert_event_service_role_all ON analytics.audit_alert_event TO service_role USING (true) WITH CHECK (true);
-- Name: audit_alert_rule p_analytics_audit_alert_rule_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_audit_alert_rule_service_role_all ON analytics.audit_alert_rule TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_analytics_fact_metric_admin_bypass ON analytics.fact_metric USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: fact_metric p_analytics_fact_metric_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_fact_metric_service_role_all ON analytics.fact_metric TO service_role USING (true) WITH CHECK (true);
-- Name: notification_queue p_analytics_notification_queue_service_role_all; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_notification_queue_service_role_all ON analytics.notification_queue TO service_role USING (true) WITH CHECK (true);
-- Name: approver p_approval_approver_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_approver_service_role_all ON approval.approver TO service_role USING (true) WITH CHECK (true);
-- Name: company_cost p_approval_company_cost_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_company_cost_service_role_all ON approval.company_cost TO service_role USING (true) WITH CHECK (true);
-- Name: company_plan p_approval_company_plan_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_company_plan_service_role_all ON approval.company_plan TO service_role USING (true) WITH CHECK (true);
-- Name: feature_flag p_approval_feature_flag_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_feature_flag_service_role_all ON approval.feature_flag TO service_role USING (true) WITH CHECK (true);
-- Name: jsox_evidence_log p_approval_jsox_evidence_log_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_jsox_evidence_log_service_role_all ON approval.jsox_evidence_log TO service_role USING (true) WITH CHECK (true);
-- Name: policy_eval_event p_approval_policy_eval_event_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_policy_eval_event_service_role_all ON approval.policy_eval_event TO service_role USING (true) WITH CHECK (true);
-- Name: policy_rollout p_approval_policy_rollout_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_policy_rollout_service_role_all ON approval.policy_rollout TO service_role USING (true) WITH CHECK (true);
-- Name: rework_task p_approval_rework_task_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_rework_task_service_role_all ON approval.rework_task TO service_role USING (true) WITH CHECK (true);
-- Name: saas_company_map p_approval_saas_company_map_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_saas_company_map_service_role_all ON approval.saas_company_map TO service_role USING (true) WITH CHECK (true);
-- Name: saas_subscription p_approval_saas_subscription_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_saas_subscription_service_role_all ON approval.saas_subscription TO service_role USING (true) WITH CHECK (true);
-- Name: saas_usage_daily p_approval_saas_usage_daily_service_role_all; Type: POLICY; Schema: approval; Owner: -
CREATE POLICY p_approval_saas_usage_daily_service_role_all ON approval.saas_usage_daily TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_approval_request_approver_update ON audit.approval_request FOR UPDATE USING (((company_id = public.my_company_id()) AND ((auth.jwt() ->> 'role'::text) = 'approver'::text))) WITH CHECK ((status = ANY (ARRAY['approved'::text, 'rejected'::text])));
-- Name: approval_request p_audit_approval_request_service_role_all; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_approval_request_service_role_all ON audit.approval_request TO service_role USING (true) WITH CHECK (true);
-- Name: audit_event p_audit_audit_event_service_role_all; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_audit_event_service_role_all ON audit.audit_event TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_db p_audit_audit_trail_db_service_role_all; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_audit_trail_db_service_role_all ON audit.audit_trail_db TO service_role USING (true) WITH CHECK (true);
-- Name: entity_status_history p_audit_entity_status_history_service_role_all; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_entity_status_history_service_role_all ON audit.entity_status_history TO service_role USING (true) WITH CHECK (true);
-- Name: ng_event p_audit_ng_event_service_role_all; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_ng_event_service_role_all ON audit.ng_event TO service_role USING (true) WITH CHECK (true);
-- Name: checkout_session p_billing_checkout_session_service_role_all; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_checkout_session_service_role_all ON billing.checkout_session TO service_role USING (true) WITH CHECK (true);
-- Name: invoice_send_audit p_billing_invoice_send_audit_service_role_all; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_invoice_send_audit_service_role_all ON billing.invoice_send_audit TO service_role USING (true) WITH CHECK (true);
-- Name: invoice_send_retry p_billing_invoice_send_retry_service_role_all; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_invoice_send_retry_service_role_all ON billing.invoice_send_retry TO service_role USING (true) WITH CHECK (true);
-- Name: invoice p_billing_invoice_service_role_all; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_invoice_service_role_all ON billing.invoice TO service_role USING (true) WITH CHECK (true);
-- Name: issuer_profile p_billing_issuer_profile_service_role_all; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_issuer_profile_service_role_all ON billing.issuer_profile TO service_role USING (true) WITH CHECK (true);
-- Name: schema_change_request p_ci_schema_change_request_service_role_all; Type: POLICY; Schema: ci; Owner: -
CREATE POLICY p_ci_schema_change_request_service_role_all ON ci.schema_change_request TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON compliance.audit_event USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_compliance_audit_action_admin_bypass ON compliance.audit_action USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_compliance_audit_event_admin_bypass ON compliance.audit_event USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: audit_event p_compliance_audit_event_service_role_all; Type: POLICY; Schema: compliance; Owner: -
CREATE POLICY p_compliance_audit_event_service_role_all ON compliance.audit_event TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_compliance_audit_issue_admin_bypass ON compliance.audit_issue USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_compliance_iso_clause_admin_bypass ON compliance.iso_clause USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_compliance_iso_standard_admin_bypass ON compliance.iso_standard USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: company_permission; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.company_permission ENABLE ROW LEVEL SECURITY;
CREATE POLICY p_admin_bypass ON core.accounting_period USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.accounts USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.app_user USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_column_weight USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_impact_rule USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2025_12 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_01 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_02 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_03 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_04 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_05 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_06 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.audit_trail_2026_07 USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.company USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.company_license USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: company_permission p_admin_bypass; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_admin_bypass ON core.company_permission USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.company_users USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.document_sequence USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.journal_entries USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: permission_groups p_admin_bypass; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_admin_bypass ON core.permission_groups USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: permissions p_admin_bypass; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_admin_bypass ON core.permissions USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.posting_profile USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.status_history USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON core.sync_queue USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_audit_trail_read ON core.audit_trail FOR SELECT USING (((company_id = public.my_company_id()) OR (auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text]))));
-- Name: accounting_period p_core_accounting_period_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_accounting_period_service_role_all ON core.accounting_period TO service_role USING (true) WITH CHECK (true);
-- Name: accounts p_core_accounts_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_accounts_service_role_all ON core.accounts TO service_role USING (true) WITH CHECK (true);
-- Name: app_user p_core_app_user_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_app_user_service_role_all ON core.app_user TO service_role USING (true) WITH CHECK (true);
-- Name: audit_column_weight p_core_audit_column_weight_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_column_weight_service_role_all ON core.audit_column_weight TO service_role USING (true) WITH CHECK (true);
-- Name: audit_impact_rule p_core_audit_impact_rule_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_impact_rule_service_role_all ON core.audit_impact_rule TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2025_12 p_core_audit_trail_2025_12_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2025_12_service_role_all ON core.audit_trail_2025_12 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_01 p_core_audit_trail_2026_01_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_01_service_role_all ON core.audit_trail_2026_01 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_02 p_core_audit_trail_2026_02_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_02_service_role_all ON core.audit_trail_2026_02 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_03 p_core_audit_trail_2026_03_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_03_service_role_all ON core.audit_trail_2026_03 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_04 p_core_audit_trail_2026_04_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_04_service_role_all ON core.audit_trail_2026_04 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_05 p_core_audit_trail_2026_05_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_05_service_role_all ON core.audit_trail_2026_05 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_06 p_core_audit_trail_2026_06_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_06_service_role_all ON core.audit_trail_2026_06 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail_2026_07 p_core_audit_trail_2026_07_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_07_service_role_all ON core.audit_trail_2026_07 TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail p_core_audit_trail_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_service_role_all ON core.audit_trail TO service_role USING (true) WITH CHECK (true);
-- Name: company_license p_core_company_license_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_license_service_role_all ON core.company_license TO service_role USING (true) WITH CHECK (true);
-- Name: company_permission p_core_company_permission_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_permission_company ON core.company_permission USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: company_permission p_core_company_permission_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_permission_company_rls ON core.company_permission USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: company_permission p_core_company_permission_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_permission_service_role_all ON core.company_permission TO service_role USING (true) WITH CHECK (true);
-- Name: company p_core_company_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_service_role_all ON core.company TO service_role USING (true) WITH CHECK (true);
-- Name: company_users p_core_company_users_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_company_users_service_role_all ON core.company_users TO service_role USING (true) WITH CHECK (true);
-- Name: document_sequence p_core_document_sequence_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_document_sequence_service_role_all ON core.document_sequence TO service_role USING (true) WITH CHECK (true);
-- Name: journal_entries p_core_journal_entries_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_journal_entries_service_role_all ON core.journal_entries TO service_role USING (true) WITH CHECK (true);
-- Name: permission_groups p_core_permission_groups_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permission_groups_company ON core.permission_groups USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: permission_groups p_core_permission_groups_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permission_groups_company_rls ON core.permission_groups USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: permission_groups p_core_permission_groups_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permission_groups_service_role_all ON core.permission_groups TO service_role USING (true) WITH CHECK (true);
-- Name: permissions p_core_permissions_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permissions_company ON core.permissions USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: permissions p_core_permissions_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permissions_company_rls ON core.permissions USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: permissions p_core_permissions_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_permissions_service_role_all ON core.permissions TO service_role USING (true) WITH CHECK (true);
-- Name: posting_profile p_core_posting_profile_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_posting_profile_service_role_all ON core.posting_profile TO service_role USING (true) WITH CHECK (true);
-- Name: status_history p_core_status_history_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_status_history_service_role_all ON core.status_history TO service_role USING (true) WITH CHECK (true);
-- Name: sync_queue p_core_sync_queue_service_role_all; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_sync_queue_service_role_all ON core.sync_queue TO service_role USING (true) WITH CHECK (true);
-- Name: permission_groups; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.permission_groups ENABLE ROW LEVEL SECURITY;
-- Name: permissions; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.permissions ENABLE ROW LEVEL SECURITY;
CREATE POLICY p_admin_bypass ON finance.bank_account USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON finance.payment USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: bank_account p_finance_bank_account_service_role_all; Type: POLICY; Schema: finance; Owner: -
CREATE POLICY p_finance_bank_account_service_role_all ON finance.bank_account TO service_role USING (true) WITH CHECK (true);
-- Name: payment p_finance_payment_service_role_all; Type: POLICY; Schema: finance; Owner: -
CREATE POLICY p_finance_payment_service_role_all ON finance.payment TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON governance.business_rule USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON governance.contract_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON governance.document_archive USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_governance_business_rule_action_admin_bypass ON governance.business_rule_action USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_governance_business_rule_admin_bypass ON governance.business_rule USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_governance_business_rule_condition_admin_bypass ON governance.business_rule_condition USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: business_rule p_governance_business_rule_service_role_all; Type: POLICY; Schema: governance; Owner: -
CREATE POLICY p_governance_business_rule_service_role_all ON governance.business_rule TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_governance_contract_header_admin_bypass ON governance.contract_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: contract_header p_governance_contract_header_service_role_all; Type: POLICY; Schema: governance; Owner: -
CREATE POLICY p_governance_contract_header_service_role_all ON governance.contract_header TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_governance_document_archive_admin_bypass ON governance.document_archive USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: document_archive p_governance_document_archive_service_role_all; Type: POLICY; Schema: governance; Owner: -
CREATE POLICY p_governance_document_archive_service_role_all ON governance.document_archive TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_governance_document_category_admin_bypass ON governance.document_category USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.attendance_log USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.employee USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.employment_contract USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.hr_department USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.hr_position USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.leave_request USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON hr.payroll_run USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: attendance_log p_hr_attendance_log_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_attendance_log_service_role_all ON hr.attendance_log TO service_role USING (true) WITH CHECK (true);
-- Name: employee p_hr_employee_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_employee_service_role_all ON hr.employee TO service_role USING (true) WITH CHECK (true);
-- Name: employment_contract p_hr_employment_contract_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_employment_contract_service_role_all ON hr.employment_contract TO service_role USING (true) WITH CHECK (true);
-- Name: hr_department p_hr_hr_department_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_hr_department_service_role_all ON hr.hr_department TO service_role USING (true) WITH CHECK (true);
-- Name: hr_position p_hr_hr_position_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_hr_position_service_role_all ON hr.hr_position TO service_role USING (true) WITH CHECK (true);
-- Name: leave_request p_hr_leave_request_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_leave_request_service_role_all ON hr.leave_request TO service_role USING (true) WITH CHECK (true);
-- Name: payroll_run p_hr_payroll_run_service_role_all; Type: POLICY; Schema: hr; Owner: -
CREATE POLICY p_hr_payroll_run_service_role_all ON hr.payroll_run TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON integration.audit_export_queue USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON integration.external_system USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON integration.siem_delivery_queue USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON integration.siem_endpoint USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_integration_api_credential_admin_bypass ON integration.api_credential USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: audit_export_queue p_integration_audit_export_queue_service_role_all; Type: POLICY; Schema: integration; Owner: -
CREATE POLICY p_integration_audit_export_queue_service_role_all ON integration.audit_export_queue TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_integration_external_system_admin_bypass ON integration.external_system USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: external_system p_integration_external_system_service_role_all; Type: POLICY; Schema: integration; Owner: -
CREATE POLICY p_integration_external_system_service_role_all ON integration.external_system TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_integration_integration_job_admin_bypass ON integration.integration_job USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_integration_integration_log_admin_bypass ON integration.integration_log USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: siem_delivery_queue p_integration_siem_delivery_queue_service_role_all; Type: POLICY; Schema: integration; Owner: -
CREATE POLICY p_integration_siem_delivery_queue_service_role_all ON integration.siem_delivery_queue TO service_role USING (true) WITH CHECK (true);
-- Name: siem_endpoint p_integration_siem_endpoint_service_role_all; Type: POLICY; Schema: integration; Owner: -
CREATE POLICY p_integration_siem_endpoint_service_role_all ON integration.siem_endpoint TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON manufacturing.bom_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.manufacturing_cost_snapshot USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.manufacturing_execution USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.mps_run USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.mrp_run USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.process_master USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON manufacturing.yield_metric USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: bom_header p_manufacturing_bom_header_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_bom_header_service_role_all ON manufacturing.bom_header TO service_role USING (true) WITH CHECK (true);
-- Name: manufacturing_cost_snapshot p_manufacturing_manufacturing_cost_snapshot_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_manufacturing_cost_snapshot_service_role_all ON manufacturing.manufacturing_cost_snapshot TO service_role USING (true) WITH CHECK (true);
-- Name: manufacturing_execution p_manufacturing_manufacturing_execution_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_manufacturing_execution_service_role_all ON manufacturing.manufacturing_execution TO service_role USING (true) WITH CHECK (true);
-- Name: mps_run p_manufacturing_mps_run_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_mps_run_service_role_all ON manufacturing.mps_run TO service_role USING (true) WITH CHECK (true);
-- Name: mrp_run p_manufacturing_mrp_run_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_mrp_run_service_role_all ON manufacturing.mrp_run TO service_role USING (true) WITH CHECK (true);
-- Name: process_master p_manufacturing_process_master_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_process_master_service_role_all ON manufacturing.process_master TO service_role USING (true) WITH CHECK (true);
-- Name: yield_metric p_manufacturing_yield_metric_service_role_all; Type: POLICY; Schema: manufacturing; Owner: -
CREATE POLICY p_manufacturing_yield_metric_service_role_all ON manufacturing.yield_metric TO service_role USING (true) WITH CHECK (true);
-- Name: ai_event p_notify_ai_event_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_ai_event_service_role_all ON notify.ai_event TO service_role USING (true) WITH CHECK (true);
-- Name: ai_rule p_notify_ai_rule_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_ai_rule_service_role_all ON notify.ai_rule TO service_role USING (true) WITH CHECK (true);
-- Name: approval_action_log p_notify_approval_action_log_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_approval_action_log_service_role_all ON notify.approval_action_log TO service_role USING (true) WITH CHECK (true);
-- Name: approval_request p_notify_approval_request_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_approval_request_service_role_all ON notify.approval_request TO service_role USING (true) WITH CHECK (true);
-- Name: audit_trail p_notify_audit_trail_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_audit_trail_service_role_all ON notify.audit_trail TO service_role USING (true) WITH CHECK (true);
-- Name: notification_log p_notify_notification_log_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_notification_log_service_role_all ON notify.notification_log TO service_role USING (true) WITH CHECK (true);
-- Name: notification_route p_notify_notification_route_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_notification_route_service_role_all ON notify.notification_route TO service_role USING (true) WITH CHECK (true);
-- Name: notification_template p_notify_notification_template_service_role_all; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_notification_template_service_role_all ON notify.notification_template TO service_role USING (true) WITH CHECK (true);
-- Name: business_event p_ops_business_event_service_role_all; Type: POLICY; Schema: ops; Owner: -
CREATE POLICY p_ops_business_event_service_role_all ON ops.business_event TO service_role USING (true) WITH CHECK (true);
-- Name: document_send_history p_ops_document_send_history_service_role_all; Type: POLICY; Schema: ops; Owner: -
CREATE POLICY p_ops_document_send_history_service_role_all ON ops.document_send_history TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON purchase.purchase_invoice USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.purchase_order_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.purchase_quotation USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.purchase_receipt USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.purchase_requisition USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.purchase_three_way_match USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON purchase.supplier_master USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: purchase_invoice p_purchase_purchase_invoice_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_invoice_service_role_all ON purchase.purchase_invoice TO service_role USING (true) WITH CHECK (true);
-- Name: purchase_order_header p_purchase_purchase_order_header_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_order_header_service_role_all ON purchase.purchase_order_header TO service_role USING (true) WITH CHECK (true);
-- Name: purchase_quotation p_purchase_purchase_quotation_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_quotation_service_role_all ON purchase.purchase_quotation TO service_role USING (true) WITH CHECK (true);
-- Name: purchase_receipt p_purchase_purchase_receipt_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_receipt_service_role_all ON purchase.purchase_receipt TO service_role USING (true) WITH CHECK (true);
-- Name: purchase_requisition p_purchase_purchase_requisition_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_requisition_service_role_all ON purchase.purchase_requisition TO service_role USING (true) WITH CHECK (true);
-- Name: purchase_three_way_match p_purchase_purchase_three_way_match_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_purchase_three_way_match_service_role_all ON purchase.purchase_three_way_match TO service_role USING (true) WITH CHECK (true);
-- Name: supplier_master p_purchase_supplier_master_service_role_all; Type: POLICY; Schema: purchase; Owner: -
CREATE POLICY p_purchase_supplier_master_service_role_all ON purchase.supplier_master TO service_role USING (true) WITH CHECK (true);
CREATE POLICY p_admin_bypass ON sales.billing_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.customer USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.invoice_pdf USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.item_category USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.order_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.return_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.sales_quotation USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
CREATE POLICY p_admin_bypass ON sales.shipping_header USING ((auth.role() = ANY (ARRAY['service_role'::text, 'postgres'::text])));
-- Name: billing_header p_sales_billing_header_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_billing_header_service_role_all ON sales.billing_header TO service_role USING (true) WITH CHECK (true);
-- Name: customer p_sales_customer_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_customer_service_role_all ON sales.customer TO service_role USING (true) WITH CHECK (true);
-- Name: invoice_pdf p_sales_invoice_pdf_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_invoice_pdf_service_role_all ON sales.invoice_pdf TO service_role USING (true) WITH CHECK (true);
-- Name: item_category p_sales_item_category_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_item_category_service_role_all ON sales.item_category TO service_role USING (true) WITH CHECK (true);
-- Name: order_header p_sales_order_header_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_order_header_service_role_all ON sales.order_header TO service_role USING (true) WITH CHECK (true);
-- Name: quotation_order_link p_sales_quotation_order_link_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_quotation_order_link_service_role_all ON sales.quotation_order_link TO service_role USING (true) WITH CHECK (true);
-- Name: return_header p_sales_return_header_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_return_header_service_role_all ON sales.return_header TO service_role USING (true) WITH CHECK (true);
-- Name: sales_quotation p_sales_sales_quotation_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_sales_quotation_service_role_all ON sales.sales_quotation TO service_role USING (true) WITH CHECK (true);
-- Name: shipping_header p_sales_shipping_header_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_shipping_header_service_role_all ON sales.shipping_header TO service_role USING (true) WITH CHECK (true);
-- Name: shipping_revision p_sales_shipping_revision_service_role_all; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_shipping_revision_service_role_all ON sales.shipping_revision TO service_role USING (true) WITH CHECK (true);
-- Name: company; Type: ROW SECURITY; Schema: tenant; Owner: -
ALTER TABLE tenant.company ENABLE ROW LEVEL SECURITY;
-- Name: company_license; Type: ROW SECURITY; Schema: tenant; Owner: -
ALTER TABLE tenant.company_license ENABLE ROW LEVEL SECURITY;
-- Name: license_master; Type: ROW SECURITY; Schema: tenant; Owner: -
ALTER TABLE tenant.license_master ENABLE ROW LEVEL SECURITY;
-- Name: company p_tenant_company_company; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_company_company ON tenant.company TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: company_license p_tenant_company_license_company; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_company_license_company ON tenant.company_license TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: company_license p_tenant_company_license_service_role_all; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_company_license_service_role_all ON tenant.company_license TO service_role USING (true) WITH CHECK (true);
-- Name: company p_tenant_company_service_role_all; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_company_service_role_all ON tenant.company TO service_role USING (true) WITH CHECK (true);
-- Name: license_master p_tenant_license_master_company; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_license_master_company ON tenant.license_master TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: license_master p_tenant_license_master_service_role_all; Type: POLICY; Schema: tenant; Owner: -
CREATE POLICY p_tenant_license_master_service_role_all ON tenant.license_master TO service_role USING (true) WITH CHECK (true);

