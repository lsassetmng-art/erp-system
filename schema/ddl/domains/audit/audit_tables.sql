-- Name: audit; Type: SCHEMA; Schema: -; Owner: -
CREATE SCHEMA audit;
  insert into analytics.audit_alert_ai_judgement
  from analytics.audit_alert_event e
  left join analytics.audit_alert_ai_judgement j
-- Name: eval_audit_alert_rules(timestamp with time zone); Type: FUNCTION; Schema: analytics; Owner: -
CREATE FUNCTION analytics.eval_audit_alert_rules(p_now timestamp with time zone DEFAULT now()) RETURNS integer
    SELECT * FROM analytics.audit_alert_rule WHERE is_enabled
    FROM audit.audit_trail_db t
      INSERT INTO analytics.audit_alert_event
-- Name: fn_detect_audit_anomalies(integer); Type: FUNCTION; Schema: analytics; Owner: -
CREATE FUNCTION analytics.fn_detect_audit_anomalies(p_lookback_minutes integer DEFAULT 30) RETURNS void
    FROM analytics.audit_alert_rule
    FROM analytics.v_audit_with_impact at
      INSERT INTO analytics.audit_alert_event(
  insert into analytics.audit_ai_job (alert_event_id)
  from analytics.audit_alert_event e
  left join analytics.audit_ai_job j
  update analytics.audit_ai_job
    from analytics.audit_ai_job
  update analytics.audit_ai_job j
  from analytics.audit_alert_ai_judgement g
  update analytics.audit_ai_job
-- Name: trg_audit_alert_to_ai_event(); Type: FUNCTION; Schema: analytics; Owner: -
CREATE FUNCTION analytics.trg_audit_alert_to_ai_event() RETURNS trigger
    'audit_alert_event',
    'audit_alert',
  INSERT INTO analytics.audit_alert_notification(alert_event_id, channel_type, webhook_ref)
  INSERT INTO analytics.audit_alert_notification(alert_event_id, channel_type, webhook_ref)
  from approval.v_bad_candidate_audit b
  from approval.v_bad_candidate_audit b
-- Name: apply_audit_triggers(); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.apply_audit_triggers() RETURNS void
    FROM audit.audit_target_table
      AND audit_level IN ('FULL','PARTIAL')
    v_trg_name := 'trg_audit_generic__' || r.table_schema || '__' || r.table_name;
      EXECUTE FUNCTION audit.trg_audit_generic();
-- Name: approve_request(uuid, uuid, text); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.approve_request(p_request_id uuid, p_actor_id uuid, p_note text) RETURNS void
  UPDATE audit.approval_request
  INSERT INTO audit.approval_log (
-- Name: current_company_id(); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.current_company_id() RETURNS uuid
-- Name: f_apply_partial_filter(jsonb, jsonb); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.f_apply_partial_filter(p_changed jsonb, p_audited_cols jsonb) RETURNS boolean
  -- changed_columns と audited_columns が交差していれば true（監査する）
    JOIN jsonb_array_elements_text(COALESCE(p_audited_cols,'[]'::jsonb)) ac(col)
-- Name: f_changed_columns(jsonb, jsonb); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.f_changed_columns(before_row jsonb, after_row jsonb) RETURNS jsonb
-- Name: f_extract_pk_jsonb(text, text, jsonb); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.f_extract_pk_jsonb(p_schema text, p_table text, p_row jsonb) RETURNS jsonb
-- Name: f_get_company_id_from_row(jsonb); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.f_get_company_id_from_row(p_row jsonb) RETURNS uuid
-- Name: f_get_setting_uuid(text); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.f_get_setting_uuid(p_key text) RETURNS uuid
-- Name: log_event(uuid, text, text, text, text, jsonb); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.log_event(p_company_id uuid, p_event_type text, p_severity text DEFAULT 'info'::text, p_actor text DEFAULT 'system'::text, p_ref_id text DEFAULT NULL::text, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
  insert into audit.event(company_id, event_type, severity, actor, ref_id, detail)
-- Name: tg_exec_request_ins(); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.tg_exec_request_ins() RETURNS trigger
      insert into audit.exec_audit_event(request_id, event_type, detail, created_by)
-- Name: tg_exec_request_upd(); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.tg_exec_request_upd() RETURNS trigger
        insert into audit.exec_audit_event(request_id, event_type, detail, created_by)
-- Name: trg_audit_generic(); Type: FUNCTION; Schema: audit; Owner: -
CREATE FUNCTION audit.trg_audit_generic() RETURNS trigger
  SELECT at.audit_level, at.audited_columns
  FROM audit.audit_target_table at
  v_changed := audit.f_changed_columns(v_before, v_after);
    IF NOT audit.f_apply_partial_filter(v_changed, v_cols) THEN
  v_company := audit.f_get_company_id_from_row(COALESCE(v_after, v_before));
  v_req := audit.f_get_setting_uuid('audit.request_id');
  v_pk  := audit.f_extract_pk_jsonb(TG_TABLE_SCHEMA, TG_TABLE_NAME, COALESCE(v_after, v_before));
  INSERT INTO audit.audit_trail_db(
  IF to_regclass('audit.audit_trail') IS NOT NULL THEN
    INSERT INTO audit.audit_trail
-- Name: audit_schema_change_transitions(); Type: FUNCTION; Schema: ci; Owner: -
CREATE FUNCTION ci.audit_schema_change_transitions() RETURNS trigger
    PERFORM ci.try_write_audit_trail(NEW.request_id, 'review', d);
    PERFORM ci.try_write_audit_trail(NEW.request_id, NEW.status, d);
  IF to_regclass('audit.audit_trail') IS NOT NULL THEN
    INSERT INTO audit.audit_trail
-- Name: try_write_audit_trail(uuid, text, jsonb); Type: FUNCTION; Schema: ci; Owner: -
CREATE FUNCTION ci.try_write_audit_trail(p_entity_id uuid, p_action text, p_detail jsonb) RETURNS void
  IF to_regclass('audit.audit_trail') IS NOT NULL THEN
      INSERT INTO audit.audit_trail
-- Name: fn_audit_entity_id_order_detail(bigint); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_audit_entity_id_order_detail(p_order_detail_id bigint) RETURNS text
-- Name: fn_audit_entity_id_order_header(bigint); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_audit_entity_id_order_header(p_order_id bigint) RETURNS text
-- Name: fn_audit_trail(); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_audit_trail() RETURNS trigger
  INSERT INTO core.audit_trail (
-- Name: fn_calc_audit_impact(uuid, text, text, jsonb); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_calc_audit_impact(p_company_id uuid, p_entity_type text, p_action text, p_detail jsonb) RETURNS numeric
  FROM core.audit_impact_rule r
-- Name: fn_drop_old_audit_partitions(interval); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_drop_old_audit_partitions(p_keep_interval interval DEFAULT '7 years'::interval) RETURNS void
    WHERE parent.relname = 'audit_trail'
       format('core.audit_trail_%s',
-- Name: fn_ensure_audit_trail_monthly_partitions(integer, integer); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_ensure_audit_trail_monthly_partitions(p_months_back integer DEFAULT 1, p_months_ahead integer DEFAULT 6) RETURNS void
    part_name := format('audit_trail_%s', to_char(d, 'YYYY_MM'));
        'CREATE TABLE core.%I PARTITION OF core.audit_trail
-- Name: fn_insert_audit_trail(uuid, text, text, text, text, jsonb, uuid); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_insert_audit_trail(p_company_id uuid, p_entity_type text, p_entity_id text, p_action text, p_action_category text, p_detail jsonb, p_performed_by uuid) RETURNS void
  INSERT INTO core.audit_trail (
  -- READ を audit_trail に記録
  PERFORM core.fn_insert_audit_trail(
-- Name: fn_retention_audit_trail_partitions(integer); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.fn_retention_audit_trail_partitions(p_keep_months integer DEFAULT 24) RETURNS void
      AND relname ~ '^audit_trail_[0-9]{4}_[0-9]{2}$'
-- Name: trg_audit_iud(); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.trg_audit_iud() RETURNS trigger
  IF TG_TABLE_NAME LIKE 'audit_trail%' THEN
  PERFORM core.fn_insert_audit_trail(
-- Name: trg_audit_iud_compact(); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.trg_audit_iud_compact() RETURNS trigger
  PERFORM core.fn_insert_audit_trail(
-- Name: trg_audit_iud_compact_with_entity(); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.trg_audit_iud_compact_with_entity() RETURNS trigger
      v_entity_id := core.fn_audit_entity_id_order_header(OLD.order_id);
      v_entity_id := core.fn_audit_entity_id_order_header(NEW.order_id);
      v_entity_id := core.fn_audit_entity_id_order_detail(OLD.order_detail_id);
      v_entity_id := core.fn_audit_entity_id_order_detail(NEW.order_detail_id);
  PERFORM core.fn_insert_audit_trail(
-- Name: trg_audit_stmt(); Type: FUNCTION; Schema: core; Owner: -
CREATE FUNCTION core.trg_audit_stmt() RETURNS trigger
  PERFORM core.fn_insert_audit_trail(
-- Name: fn_enqueue_audit_export(interval); Type: FUNCTION; Schema: integration; Owner: -
CREATE FUNCTION integration.fn_enqueue_audit_export(p_range interval DEFAULT '1 day'::interval) RETURNS void
  INSERT INTO integration.audit_export_queue(company_id, from_time, to_time)
-- Name: fn_enqueue_siem_audit(timestamp with time zone, timestamp with time zone, bigint); Type: FUNCTION; Schema: integration; Owner: -
CREATE FUNCTION integration.fn_enqueue_siem_audit(p_from timestamp with time zone, p_to timestamp with time zone, p_endpoint_id bigint) RETURNS void
  INSERT INTO integration.siem_delivery_queue(endpoint_id, company_id, audit_trail_id)
    at.audit_trail_id
  FROM core.audit_trail at
  ON CONFLICT (endpoint_id, audit_trail_id) DO NOTHING;
  PERFORM integration.fn_enqueue_siem_audit(v_from, v_to, p_endpoint_id);
  insert into notify.audit_trail(
  insert into notify.audit_trail(
  insert into audit.ops_audit_log(
  insert into audit.event(company_id, event_type, severity, actor, detail)
    SET search_path TO 'audit', 'public'
  UPDATE audit.approval_request
  INSERT INTO audit.approval_log (
    'audit_warn_crit_24h', (select audit_warn_crit_24h from ops.v_dashboard_summary),
-- Name: api_recent_audit(uuid); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.api_recent_audit(p_company_id uuid) RETURNS jsonb
    select * from audit.v_recent_events
    SET search_path TO 'audit', 'public'
    SET search_path TO 'audit', 'public'
  INSERT INTO audit.approval_request (
    audit.current_company_id(),
-- Name: approval_request; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.approval_request (
CREATE FUNCTION public.get_approval_requests(p_limit integer DEFAULT 100) RETURNS SETOF audit.approval_request
    SET search_path TO 'audit', 'public'
  FROM audit.approval_request
-- Name: ng_event; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.ng_event (
    audit_scope text NOT NULL,
    CONSTRAINT ng_event_audit_scope_check CHECK ((audit_scope = ANY (ARRAY['internal'::text, 'external'::text, 'both'::text]))),
-- Name: TABLE ng_event; Type: COMMENT; Schema: audit; Owner: -
COMMENT ON TABLE audit.ng_event IS 'Internal audit & runtime control canonical table (event_key enabled).';
CREATE FUNCTION public.get_ng_events(p_limit integer DEFAULT 100) RETURNS SETOF audit.ng_event
    SET search_path TO 'audit', 'public'
  FROM audit.ng_event
    SET search_path TO 'audit', 'public'
-- Name: trg_v_core_audit_trail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_core_audit_trail_iud() RETURNS trigger
           INSERT INTO core.audit_trail (company_id, entity_type, entity_id, action, action_category, detail, performed_by, performed_at)
           UPDATE core.audit_trail
            WHERE audit_trail_id = OLD.audit_trail_id;
           DELETE FROM core.audit_trail
            WHERE audit_trail_id = OLD.audit_trail_id;
    perform audit.log_event(v.company_id, 'feature_applied', 'info', 'system', v.approval_request_id::text,
    perform audit.log_event(v.company_id, 'policy_applied', 'info', 'system', v.approval_request_id::text,
    perform audit.log_event(v.company_id, 'approval_apply_noop', 'warn', 'system', v.approval_request_id::text,
    insert into audit.event(
  insert into audit.event(company_id,event_type,severity,actor,ref_id,detail)
  insert into audit.event(company_id,event_type,severity,actor,ref_id,detail)
-- Name: ai_apply_audit; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.ai_apply_audit (
    audit_id uuid DEFAULT gen_random_uuid() NOT NULL,
-- Name: audit_ai_feedback; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_ai_feedback (
    CONSTRAINT audit_ai_feedback_feedback_type_check CHECK ((feedback_type = ANY (ARRAY['true_positive'::text, 'false_positive'::text, 'needs_more_info'::text])))
-- Name: audit_ai_feedback_feedback_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_ai_feedback_feedback_id_seq
-- Name: audit_ai_feedback_feedback_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_ai_feedback_feedback_id_seq OWNED BY analytics.audit_ai_feedback.feedback_id;
-- Name: audit_ai_job; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_ai_job (
    CONSTRAINT audit_ai_job_status_check CHECK ((status = ANY (ARRAY['queued'::text, 'processing'::text, 'done'::text, 'failed'::text, 'skipped'::text])))
-- Name: audit_ai_job_job_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_ai_job_job_id_seq
-- Name: audit_ai_job_job_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_ai_job_job_id_seq OWNED BY analytics.audit_ai_job.job_id;
-- Name: audit_ai_llm_result; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_ai_llm_result (
-- Name: audit_ai_llm_result_llm_result_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_ai_llm_result_llm_result_id_seq
-- Name: audit_ai_llm_result_llm_result_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_ai_llm_result_llm_result_id_seq OWNED BY analytics.audit_ai_llm_result.llm_result_id;
-- Name: audit_alert_ai_judgement; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_alert_ai_judgement (
    CONSTRAINT audit_alert_ai_judgement_confidence_check CHECK (((confidence >= (0)::numeric) AND (confidence <= (1)::numeric))),
    CONSTRAINT audit_alert_ai_judgement_decided_by_check CHECK ((decided_by = ANY (ARRAY['rule'::text, 'ai'::text, 'human'::text])))
-- Name: audit_alert_ai_judgement_judgement_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_alert_ai_judgement_judgement_id_seq
-- Name: audit_alert_ai_judgement_judgement_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_alert_ai_judgement_judgement_id_seq OWNED BY analytics.audit_alert_ai_judgement.judgement_id;
-- Name: audit_alert_event; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_alert_event (
    CONSTRAINT audit_alert_event_matched_count_check CHECK ((matched_count >= 0)),
    CONSTRAINT audit_alert_event_severity_check CHECK ((severity >= 0))
-- Name: audit_alert_event_alert_event_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_alert_event_alert_event_id_seq
-- Name: audit_alert_event_alert_event_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_alert_event_alert_event_id_seq OWNED BY analytics.audit_alert_event.alert_event_id;
-- Name: audit_alert_notification; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_alert_notification (
    CONSTRAINT audit_alert_notification_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'sent'::text, 'failed'::text, 'skipped'::text])))
-- Name: audit_alert_notification_notification_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_alert_notification_notification_id_seq
-- Name: audit_alert_notification_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_alert_notification_notification_id_seq OWNED BY analytics.audit_alert_notification.notification_id;
-- Name: audit_alert_rule; Type: TABLE; Schema: analytics; Owner: -
CREATE TABLE analytics.audit_alert_rule (
    CONSTRAINT audit_alert_rule_check CHECK ((severity_cap >= severity_base)),
    CONSTRAINT audit_alert_rule_severity_base_check CHECK ((severity_base >= 0)),
    CONSTRAINT audit_alert_rule_threshold_count_check CHECK ((threshold_count > 0)),
    CONSTRAINT audit_alert_rule_window_seconds_check CHECK ((window_seconds > 0))
-- Name: audit_alert_rule_rule_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
CREATE SEQUENCE analytics.audit_alert_rule_rule_id_seq
-- Name: audit_alert_rule_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
ALTER SEQUENCE analytics.audit_alert_rule_rule_id_seq OWNED BY analytics.audit_alert_rule.rule_id;
   FROM audit.approval_request ar
   FROM (((analytics.audit_alert_event e
     LEFT JOIN analytics.audit_alert_ai_judgement j ON ((j.alert_event_id = e.alert_event_id)))
     LEFT JOIN analytics.audit_ai_job job ON ((job.alert_event_id = e.alert_event_id)));
   FROM (analytics.audit_ai_feedback f
     JOIN analytics.audit_alert_event e ON ((e.alert_event_id = f.alert_event_id)))
   FROM (analytics.audit_ai_feedback f
     JOIN analytics.audit_alert_event e ON ((e.alert_event_id = f.alert_event_id)))
    a.audit_id,
     JOIN analytics.ai_apply_audit a ON ((a.job_id = j.job_id)))
   FROM audit.approval_request r
   FROM audit.approval_request r
-- Name: approval_log; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.approval_log (
   FROM audit.approval_log l;
   FROM audit.approval_request r;
   FROM audit.approval_request r
-- Name: audit_trail; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail (
    audit_trail_id bigint NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail FORCE ROW LEVEL SECURITY;
-- Name: v_audit_daily_count; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_daily_count AS
    (performed_at)::date AS audit_date,
   FROM core.audit_trail
-- Name: v_audit_daily_summary; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_daily_summary AS
   FROM core.audit_trail
-- Name: v_audit_dashboard; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_dashboard AS
    avg(core.fn_calc_audit_impact(company_id, entity_type, action, detail)) AS avg_impact_score,
    max(core.fn_calc_audit_impact(company_id, entity_type, action, detail)) AS max_impact_score
   FROM core.audit_trail at
-- Name: VIEW v_audit_dashboard; Type: COMMENT; Schema: analytics; Owner: -
COMMENT ON VIEW analytics.v_audit_dashboard IS '監査ログ 影響度（impact_score）ダッシュボード用集計';
-- Name: v_audit_dashboard_daily; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_dashboard_daily AS
    avg(core.fn_calc_audit_impact(company_id, entity_type, action, detail)) AS avg_impact,
    max(core.fn_calc_audit_impact(company_id, entity_type, action, detail)) AS max_impact
   FROM core.audit_trail at
-- Name: v_audit_export; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_export AS
 SELECT audit_trail_id,
   FROM core.audit_trail;
-- Name: v_audit_reason_kpi; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_reason_kpi AS
   FROM core.audit_trail
-- Name: v_audit_summary_report; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_summary_report AS
            WHEN (core.fn_calc_audit_impact(company_id, entity_type, action, detail) >= (5)::numeric) THEN 1
   FROM core.audit_trail at
-- Name: v_audit_table_rank; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_table_rank AS
   FROM core.audit_trail
-- Name: v_audit_top_impact; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_top_impact AS
 SELECT audit_trail_id,
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score,
   FROM core.audit_trail at
  ORDER BY (core.fn_calc_audit_impact(company_id, entity_type, action, detail)) DESC, performed_at DESC;
-- Name: v_audit_user_activity; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_user_activity AS
   FROM core.audit_trail
-- Name: v_audit_with_impact; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_audit_with_impact AS
 SELECT audit_trail_id,
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score
   FROM core.audit_trail at;
   FROM audit.approval_request r
           FROM audit.approval_request) s
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score,
   FROM core.audit_trail at
   FROM audit.approval_request r
   FROM audit.approval_request r
   FROM (audit.approval_request r
   FROM audit.approval_request ar
   FROM audit.approval_request ar
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score,
   FROM core.audit_trail at
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score,
   FROM core.audit_trail at
-- Name: v_sox_iso_audit_report; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_sox_iso_audit_report AS
 SELECT audit_trail_id,
    core.fn_calc_audit_impact(company_id, entity_type, action, detail) AS impact_score,
   FROM core.audit_trail at
-- Name: VIEW v_sox_iso_audit_report; Type: COMMENT; Schema: analytics; Owner: -
COMMENT ON VIEW analytics.v_sox_iso_audit_report IS 'SOX / ISO 用 監査証跡レポート正本VIEW';
-- Name: audit_trail; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.audit_trail AS
 SELECT audit_trail_id,
   FROM core.audit_trail;
-- Name: v_audit_action_classified; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_audit_action_classified AS
   FROM public.audit_trail at
-- Name: v_ai_override_audit_report; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_ai_override_audit_report AS
   FROM ((audit.approval_request ar
     JOIN approval.v_audit_action_classified ac ON ((ac.entity_id = (ar.order_id)::text)))
   FROM (audit.approval_request ar
-- Name: v_approval_audit; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_approval_audit AS
   FROM (audit.approval_request ar
     LEFT JOIN audit.approval_log al ON ((al.approval_request_id = ar.request_id)));
   FROM audit.approval_request ar
   FROM audit.approval_request ar
-- Name: v_audit_report_export; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_audit_report_export AS
   FROM approval.v_ai_override_audit_report;
             JOIN audit.approval_request ar ON (((ar.policy_id = b.policy_id) AND (ar.status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (ar.decided_at IS NOT NULL))))
-- Name: v_bad_candidate_audit; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_bad_candidate_audit AS
     JOIN audit.approval_request ar ON ((ar.order_id = pe.order_id)))
     JOIN public.audit_trail at ON ((at.entity_id = (ar.order_id)::text)))
     JOIN audit.approval_request ar ON ((ar.order_id = pe.order_id)))
 SELECT v_bad_candidate_audit.auto_policy_id,
    v_bad_candidate_audit.company_id,
    v_bad_candidate_audit.order_id,
    v_bad_candidate_audit.entity_id,
    v_bad_candidate_audit.bad_reason
   FROM approval.v_bad_candidate_audit;
-- Name: v_bad_candidate_audit_strict; Type: VIEW; Schema: approval; Owner: -
CREATE VIEW approval.v_bad_candidate_audit_strict AS
     JOIN audit.approval_request ar ON ((ar.order_id = pe.order_id)))
     JOIN approval.v_audit_action_classified ac ON ((ac.entity_id = (ar.order_id)::text)))
   FROM audit.approval_request ar
   FROM (audit.approval_request ar
   FROM (((audit.approval_request ar
           FROM (audit.approval_request ar
   FROM audit.approval_request ar
     JOIN audit.approval_request ar ON ((ar.policy_id = roi.policy_id)))
   FROM audit.approval_request
   FROM audit.approval_request
   FROM (audit.approval_request ar
   FROM approval.v_bad_candidate_audit_strict
           FROM (audit.approval_request ar
   FROM audit.approval_request ar
-- Name: approval_notify_queue; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.approval_notify_queue (
-- Name: approval_reason_template; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.approval_reason_template (
-- Name: audit_event; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.audit_event (
    audit_event_id bigint NOT NULL,
    audit_scope text NOT NULL,
    CONSTRAINT audit_event_audit_scope_check CHECK ((audit_scope = ANY (ARRAY['internal'::text, 'external'::text, 'both'::text]))),
    CONSTRAINT audit_event_severity_check CHECK ((severity = ANY (ARRAY['ok'::text, 'warn'::text, 'ng'::text, 'critical'::text])))
-- Name: audit_event_audit_event_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.audit_event_audit_event_id_seq
-- Name: audit_event_audit_event_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.audit_event_audit_event_id_seq OWNED BY audit.audit_event.audit_event_id;
-- Name: audit_reason_policy; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.audit_reason_policy (
    CONSTRAINT audit_reason_policy_default_severity_check CHECK ((default_severity = ANY (ARRAY['ok'::text, 'warn'::text, 'ng'::text, 'critical'::text])))
-- Name: audit_target_table; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.audit_target_table (
    audit_level text DEFAULT 'FULL'::text NOT NULL,
    audited_columns jsonb,
    CONSTRAINT audit_target_level_chk CHECK ((audit_level = ANY (ARRAY['FULL'::text, 'PARTIAL'::text, 'NONE'::text])))
-- Name: audit_trail_db; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.audit_trail_db (
    audit_trail_db_id bigint NOT NULL,
-- Name: audit_trail_db_audit_trail_db_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.audit_trail_db_audit_trail_db_id_seq
-- Name: audit_trail_db_audit_trail_db_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.audit_trail_db_audit_trail_db_id_seq OWNED BY audit.audit_trail_db.audit_trail_db_id;
-- Name: entity_status_history; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.entity_status_history (
-- Name: entity_status_history_status_history_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.entity_status_history_status_history_id_seq
-- Name: entity_status_history_status_history_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.entity_status_history_status_history_id_seq OWNED BY audit.entity_status_history.status_history_id;
-- Name: event; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.event (
    audit_event_id bigint NOT NULL,
-- Name: event_audit_event_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.event_audit_event_id_seq
-- Name: event_audit_event_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.event_audit_event_id_seq OWNED BY audit.event.audit_event_id;
-- Name: exec_audit_event; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.exec_audit_event (
    audit_event_id bigint NOT NULL,
    CONSTRAINT exec_audit_event_event_type_check CHECK ((event_type = ANY (ARRAY['ENQUEUE'::text, 'PICK'::text, 'DONE'::text, 'FAILED'::text])))
-- Name: exec_audit_event_audit_event_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.exec_audit_event_audit_event_id_seq
-- Name: exec_audit_event_audit_event_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.exec_audit_event_audit_event_id_seq OWNED BY audit.exec_audit_event.audit_event_id;
-- Name: ng_event_ng_event_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.ng_event_ng_event_id_seq
-- Name: ng_event_ng_event_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.ng_event_ng_event_id_seq OWNED BY audit.ng_event.ng_event_id;
-- Name: notification_channel; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.notification_channel (
-- Name: notification_delivery_log; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.notification_delivery_log (
-- Name: notification_delivery_log_delivery_log_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.notification_delivery_log_delivery_log_id_seq
-- Name: notification_delivery_log_delivery_log_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.notification_delivery_log_delivery_log_id_seq OWNED BY audit.notification_delivery_log.delivery_log_id;
-- Name: ops_audit_log; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.ops_audit_log (
    audit_id bigint NOT NULL,
-- Name: ops_audit_log_audit_id_seq; Type: SEQUENCE; Schema: audit; Owner: -
CREATE SEQUENCE audit.ops_audit_log_audit_id_seq
-- Name: ops_audit_log_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: audit; Owner: -
ALTER SEQUENCE audit.ops_audit_log_audit_id_seq OWNED BY audit.ops_audit_log.audit_id;
-- Name: slack_interaction_log; Type: TABLE; Schema: audit; Owner: -
CREATE TABLE audit.slack_interaction_log (
-- Name: v_audit_target_suggestions; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_audit_target_suggestions AS
-- Name: v_external_audit_events; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_external_audit_events AS
   FROM audit.audit_event
  WHERE (audit_scope = ANY (ARRAY['external'::text, 'both'::text]));
-- Name: VIEW v_external_audit_events; Type: COMMENT; Schema: audit; Owner: -
COMMENT ON VIEW audit.v_external_audit_events IS 'External audit view for third parties (non-technical).';
-- Name: v_external_audit_kpi_by_industry; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_external_audit_kpi_by_industry AS
   FROM audit.audit_event
  WHERE (audit_scope = ANY (ARRAY['external'::text, 'both'::text]))
-- Name: VIEW v_external_audit_kpi_by_industry; Type: COMMENT; Schema: audit; Owner: -
COMMENT ON VIEW audit.v_external_audit_kpi_by_industry IS 'External audit KPI by industry/domain.';
-- Name: v_external_audit_kpi_monthly_trend; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_external_audit_kpi_monthly_trend AS
   FROM audit.audit_event
  WHERE (audit_scope = ANY (ARRAY['external'::text, 'both'::text]))
-- Name: VIEW v_external_audit_kpi_monthly_trend; Type: COMMENT; Schema: audit; Owner: -
COMMENT ON VIEW audit.v_external_audit_kpi_monthly_trend IS 'External audit monthly KPI trend by business domain.';
-- Name: v_external_audit_kpi_summary; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_external_audit_kpi_summary AS
   FROM audit.audit_event
  WHERE (audit_scope = ANY (ARRAY['external'::text, 'both'::text]))
-- Name: v_external_audit_kpi_weekly_trend; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_external_audit_kpi_weekly_trend AS
   FROM audit.audit_event
  WHERE (audit_scope = ANY (ARRAY['external'::text, 'both'::text]))
-- Name: VIEW v_external_audit_kpi_weekly_trend; Type: COMMENT; Schema: audit; Owner: -
COMMENT ON VIEW audit.v_external_audit_kpi_weekly_trend IS 'External audit weekly KPI trend by business domain.';
-- Name: v_recent_events; Type: VIEW; Schema: audit; Owner: -
CREATE VIEW audit.v_recent_events AS
 SELECT audit_event_id,
   FROM audit.event
-- Name: invoice_send_audit; Type: TABLE; Schema: billing; Owner: -
CREATE TABLE billing.invoice_send_audit (
    audit_id uuid DEFAULT gen_random_uuid() NOT NULL,
-- Name: slack_approval_audit; Type: TABLE; Schema: ci; Owner: -
CREATE TABLE ci.slack_approval_audit (
    audit_id uuid DEFAULT gen_random_uuid() NOT NULL,
-- Name: audit_action; Type: TABLE; Schema: compliance; Owner: -
CREATE TABLE compliance.audit_action (
    audit_action_id bigint NOT NULL,
    audit_issue_id bigint NOT NULL,
-- Name: audit_action_audit_action_id_seq; Type: SEQUENCE; Schema: compliance; Owner: -
CREATE SEQUENCE compliance.audit_action_audit_action_id_seq
-- Name: audit_action_audit_action_id_seq; Type: SEQUENCE OWNED BY; Schema: compliance; Owner: -
ALTER SEQUENCE compliance.audit_action_audit_action_id_seq OWNED BY compliance.audit_action.audit_action_id;
-- Name: audit_event; Type: TABLE; Schema: compliance; Owner: -
CREATE TABLE compliance.audit_event (
    audit_event_id bigint NOT NULL,
    audit_date date NOT NULL,
    audit_type text NOT NULL,
ALTER TABLE ONLY compliance.audit_event FORCE ROW LEVEL SECURITY;
-- Name: audit_event_audit_event_id_seq; Type: SEQUENCE; Schema: compliance; Owner: -
CREATE SEQUENCE compliance.audit_event_audit_event_id_seq
-- Name: audit_event_audit_event_id_seq; Type: SEQUENCE OWNED BY; Schema: compliance; Owner: -
ALTER SEQUENCE compliance.audit_event_audit_event_id_seq OWNED BY compliance.audit_event.audit_event_id;
-- Name: audit_issue; Type: TABLE; Schema: compliance; Owner: -
CREATE TABLE compliance.audit_issue (
    audit_issue_id bigint NOT NULL,
    audit_event_id bigint NOT NULL,
-- Name: audit_issue_audit_issue_id_seq; Type: SEQUENCE; Schema: compliance; Owner: -
CREATE SEQUENCE compliance.audit_issue_audit_issue_id_seq
-- Name: audit_issue_audit_issue_id_seq; Type: SEQUENCE OWNED BY; Schema: compliance; Owner: -
ALTER SEQUENCE compliance.audit_issue_audit_issue_id_seq OWNED BY compliance.audit_issue.audit_issue_id;
-- Name: audit_column_weight; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_column_weight (
ALTER TABLE ONLY core.audit_column_weight FORCE ROW LEVEL SECURITY;
-- Name: audit_column_weight_column_weight_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.audit_column_weight_column_weight_id_seq
-- Name: audit_column_weight_column_weight_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.audit_column_weight_column_weight_id_seq OWNED BY core.audit_column_weight.column_weight_id;
-- Name: audit_entity_pk_map; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_entity_pk_map (
-- Name: audit_impact_rule; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_impact_rule (
ALTER TABLE ONLY core.audit_impact_rule FORCE ROW LEVEL SECURITY;
-- Name: audit_impact_rule_rule_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.audit_impact_rule_rule_id_seq
-- Name: audit_impact_rule_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.audit_impact_rule_rule_id_seq OWNED BY core.audit_impact_rule.rule_id;
-- Name: audit_trail_audit_trail_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.audit_trail_audit_trail_id_seq
-- Name: audit_trail_audit_trail_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.audit_trail_audit_trail_id_seq OWNED BY core.audit_trail.audit_trail_id;
-- Name: audit_trail_2025_12; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2025_12 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2025_12 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_01; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_01 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_01 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_02; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_02 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_02 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_03; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_03 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_03 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_04; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_04 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_04 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_05; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_05 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_05 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_06; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_06 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_06 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_07; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_07 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
ALTER TABLE ONLY core.audit_trail_2026_07 FORCE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_08; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.audit_trail_2026_08 (
    audit_trail_id bigint DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass) NOT NULL,
    CONSTRAINT audit_trail_action_category_check CHECK ((action_category = ANY (ARRAY['READ'::text, 'WRITE'::text, 'ADMIN'::text])))
-- Name: v_audit_diff_only; Type: VIEW; Schema: core; Owner: -
CREATE VIEW core.v_audit_diff_only AS
 SELECT audit_trail_id,
   FROM ( SELECT at.audit_trail_id,
           FROM core.audit_trail at,
  GROUP BY audit_trail_id, company_id, entity_type, entity_id, action, performed_at, performed_by;
 SELECT audit_trail_id,
   FROM core.audit_trail;
 SELECT audit_trail_id,
   FROM core.audit_trail
-- Name: audit_export_queue; Type: TABLE; Schema: integration; Owner: -
CREATE TABLE integration.audit_export_queue (
    CONSTRAINT audit_export_queue_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'RUNNING'::text, 'DONE'::text, 'FAILED'::text])))
ALTER TABLE ONLY integration.audit_export_queue FORCE ROW LEVEL SECURITY;
-- Name: audit_export_queue_export_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
CREATE SEQUENCE integration.audit_export_queue_export_id_seq
-- Name: audit_export_queue_export_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
ALTER SEQUENCE integration.audit_export_queue_export_id_seq OWNED BY integration.audit_export_queue.export_id;
    audit_trail_id bigint NOT NULL,
-- Name: v_audit_export_payload; Type: VIEW; Schema: integration; Owner: -
CREATE VIEW integration.v_audit_export_payload AS
 SELECT audit_trail_id,
   FROM core.audit_trail;
    at.audit_trail_id,
    core.fn_calc_audit_impact(at.company_id, at.entity_type, at.action, at.detail) AS impact_score,
     JOIN core.audit_trail at ON ((at.audit_trail_id = q.audit_trail_id)))
 SELECT audit_trail_id,
   FROM core.audit_trail
-- Name: audit_trail; Type: TABLE; Schema: notify; Owner: -
CREATE TABLE notify.audit_trail (
    audit_id bigint NOT NULL,
-- Name: audit_trail_audit_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
CREATE SEQUENCE notify.audit_trail_audit_id_seq
-- Name: audit_trail_audit_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
ALTER SEQUENCE notify.audit_trail_audit_id_seq OWNED BY notify.audit_trail.audit_id;
-- Name: v_audit_recent; Type: VIEW; Schema: notify; Owner: -
CREATE VIEW notify.v_audit_recent AS
 SELECT audit_id,
   FROM notify.audit_trail
           FROM audit.event
           FROM audit.event
   FROM audit.approval_request
   FROM audit.approval_request ar;
   FROM audit.approval_request r
   FROM audit.approval_request
   FROM audit.approval_request
   FROM audit.approval_log;
   FROM audit.approval_request r
   FROM audit.approval_request r
   FROM audit.approval_request;
   FROM audit.approval_request
   FROM audit.approval_request
-- Name: v_audit_approval_log_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_approval_log_read AS
   FROM audit.approval_log
-- Name: v_audit_approval_request_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_approval_request_read AS
   FROM audit.approval_request
-- Name: v_audit_event_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_event_read AS
 SELECT audit_event_id,
    audit_scope,
   FROM audit.audit_event
-- Name: v_audit_kpi_summary; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_kpi_summary AS
    audit_scope,
   FROM audit.ng_event
  GROUP BY company_id, business_domain, audit_scope, severity;
-- Name: v_audit_kpi_weekly; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_kpi_weekly AS
   FROM audit.ng_event
-- Name: v_audit_ng_event_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_audit_ng_event_read AS
    audit_scope,
   FROM audit.ng_event
-- Name: v_core_audit_trail; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_core_audit_trail AS
 SELECT audit_trail_id,
   FROM core.audit_trail;
 SELECT audit_trail_id,
   FROM audit.ng_event
    audit_scope,
   FROM audit.ng_event;
    audit_scope,
   FROM audit.ng_event;
   FROM audit.ng_event
   FROM audit.ng_event
 SELECT audit_trail_id,
   FROM core.audit_trail
 SELECT audit_trail_id,
   FROM core.audit_trail
-- Name: v_operation_log_audit; Type: VIEW; Schema: system; Owner: -
CREATE VIEW system.v_operation_log_audit AS
-- Name: audit_trail_2025_12; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2025_12 FOR VALUES FROM ('2025-12-01 00:00:00+00') TO ('2026-01-01 00:00:00+00');
-- Name: audit_trail_2026_01; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_01 FOR VALUES FROM ('2026-01-01 00:00:00+00') TO ('2026-02-01 00:00:00+00');
-- Name: audit_trail_2026_02; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_02 FOR VALUES FROM ('2026-02-01 00:00:00+00') TO ('2026-03-01 00:00:00+00');
-- Name: audit_trail_2026_03; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_03 FOR VALUES FROM ('2026-03-01 00:00:00+00') TO ('2026-04-01 00:00:00+00');
-- Name: audit_trail_2026_04; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_04 FOR VALUES FROM ('2026-04-01 00:00:00+00') TO ('2026-05-01 00:00:00+00');
-- Name: audit_trail_2026_05; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_05 FOR VALUES FROM ('2026-05-01 00:00:00+00') TO ('2026-06-01 00:00:00+00');
-- Name: audit_trail_2026_06; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_06 FOR VALUES FROM ('2026-06-01 00:00:00+00') TO ('2026-07-01 00:00:00+00');
-- Name: audit_trail_2026_07; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_07 FOR VALUES FROM ('2026-07-01 00:00:00+00') TO ('2026-08-01 00:00:00+00');
-- Name: audit_trail_2026_08; Type: TABLE ATTACH; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ATTACH PARTITION core.audit_trail_2026_08 FOR VALUES FROM ('2026-08-01 00:00:00+00') TO ('2026-09-01 00:00:00+00');
-- Name: audit_ai_feedback feedback_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_feedback ALTER COLUMN feedback_id SET DEFAULT nextval('analytics.audit_ai_feedback_feedback_id_seq'::regclass);
-- Name: audit_ai_job job_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_job ALTER COLUMN job_id SET DEFAULT nextval('analytics.audit_ai_job_job_id_seq'::regclass);
-- Name: audit_ai_llm_result llm_result_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_llm_result ALTER COLUMN llm_result_id SET DEFAULT nextval('analytics.audit_ai_llm_result_llm_result_id_seq'::regclass);
-- Name: audit_alert_ai_judgement judgement_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_ai_judgement ALTER COLUMN judgement_id SET DEFAULT nextval('analytics.audit_alert_ai_judgement_judgement_id_seq'::regclass);
-- Name: audit_alert_event alert_event_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_event ALTER COLUMN alert_event_id SET DEFAULT nextval('analytics.audit_alert_event_alert_event_id_seq'::regclass);
-- Name: audit_alert_notification notification_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_notification ALTER COLUMN notification_id SET DEFAULT nextval('analytics.audit_alert_notification_notification_id_seq'::regclass);
-- Name: audit_alert_rule rule_id; Type: DEFAULT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_rule ALTER COLUMN rule_id SET DEFAULT nextval('analytics.audit_alert_rule_rule_id_seq'::regclass);
-- Name: audit_event audit_event_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_event ALTER COLUMN audit_event_id SET DEFAULT nextval('audit.audit_event_audit_event_id_seq'::regclass);
-- Name: audit_trail_db audit_trail_db_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_trail_db ALTER COLUMN audit_trail_db_id SET DEFAULT nextval('audit.audit_trail_db_audit_trail_db_id_seq'::regclass);
-- Name: entity_status_history status_history_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.entity_status_history ALTER COLUMN status_history_id SET DEFAULT nextval('audit.entity_status_history_status_history_id_seq'::regclass);
-- Name: event audit_event_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.event ALTER COLUMN audit_event_id SET DEFAULT nextval('audit.event_audit_event_id_seq'::regclass);
-- Name: exec_audit_event audit_event_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.exec_audit_event ALTER COLUMN audit_event_id SET DEFAULT nextval('audit.exec_audit_event_audit_event_id_seq'::regclass);
-- Name: ng_event ng_event_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.ng_event ALTER COLUMN ng_event_id SET DEFAULT nextval('audit.ng_event_ng_event_id_seq'::regclass);
-- Name: notification_delivery_log delivery_log_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.notification_delivery_log ALTER COLUMN delivery_log_id SET DEFAULT nextval('audit.notification_delivery_log_delivery_log_id_seq'::regclass);
-- Name: ops_audit_log audit_id; Type: DEFAULT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.ops_audit_log ALTER COLUMN audit_id SET DEFAULT nextval('audit.ops_audit_log_audit_id_seq'::regclass);
-- Name: audit_action audit_action_id; Type: DEFAULT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_action ALTER COLUMN audit_action_id SET DEFAULT nextval('compliance.audit_action_audit_action_id_seq'::regclass);
-- Name: audit_event audit_event_id; Type: DEFAULT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_event ALTER COLUMN audit_event_id SET DEFAULT nextval('compliance.audit_event_audit_event_id_seq'::regclass);
-- Name: audit_issue audit_issue_id; Type: DEFAULT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_issue ALTER COLUMN audit_issue_id SET DEFAULT nextval('compliance.audit_issue_audit_issue_id_seq'::regclass);
-- Name: audit_column_weight column_weight_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_column_weight ALTER COLUMN column_weight_id SET DEFAULT nextval('core.audit_column_weight_column_weight_id_seq'::regclass);
-- Name: audit_impact_rule rule_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_impact_rule ALTER COLUMN rule_id SET DEFAULT nextval('core.audit_impact_rule_rule_id_seq'::regclass);
-- Name: audit_trail audit_trail_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail ALTER COLUMN audit_trail_id SET DEFAULT nextval('core.audit_trail_audit_trail_id_seq'::regclass);
-- Name: audit_export_queue export_id; Type: DEFAULT; Schema: integration; Owner: -
ALTER TABLE ONLY integration.audit_export_queue ALTER COLUMN export_id SET DEFAULT nextval('integration.audit_export_queue_export_id_seq'::regclass);
-- Name: audit_trail audit_id; Type: DEFAULT; Schema: notify; Owner: -
ALTER TABLE ONLY notify.audit_trail ALTER COLUMN audit_id SET DEFAULT nextval('notify.audit_trail_audit_id_seq'::regclass);
-- Name: ai_apply_audit ai_apply_audit_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.ai_apply_audit
    ADD CONSTRAINT ai_apply_audit_pkey PRIMARY KEY (audit_id);
-- Name: audit_ai_feedback audit_ai_feedback_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_feedback
    ADD CONSTRAINT audit_ai_feedback_pkey PRIMARY KEY (feedback_id);
-- Name: audit_ai_job audit_ai_job_alert_event_id_key; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_job
    ADD CONSTRAINT audit_ai_job_alert_event_id_key UNIQUE (alert_event_id);
-- Name: audit_ai_job audit_ai_job_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_job
    ADD CONSTRAINT audit_ai_job_pkey PRIMARY KEY (job_id);
-- Name: audit_ai_llm_result audit_ai_llm_result_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_llm_result
    ADD CONSTRAINT audit_ai_llm_result_pkey PRIMARY KEY (llm_result_id);
-- Name: audit_alert_ai_judgement audit_alert_ai_judgement_alert_event_id_key; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_ai_judgement
    ADD CONSTRAINT audit_alert_ai_judgement_alert_event_id_key UNIQUE (alert_event_id);
-- Name: audit_alert_ai_judgement audit_alert_ai_judgement_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_ai_judgement
    ADD CONSTRAINT audit_alert_ai_judgement_pkey PRIMARY KEY (judgement_id);
-- Name: audit_alert_event audit_alert_event_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_event
    ADD CONSTRAINT audit_alert_event_pkey PRIMARY KEY (alert_event_id);
-- Name: audit_alert_notification audit_alert_notification_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_notification
    ADD CONSTRAINT audit_alert_notification_pkey PRIMARY KEY (notification_id);
-- Name: audit_alert_rule audit_alert_rule_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_rule
    ADD CONSTRAINT audit_alert_rule_pkey PRIMARY KEY (rule_id);
-- Name: approval_log approval_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.approval_log
-- Name: approval_notify_queue approval_notify_queue_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.approval_notify_queue
-- Name: approval_reason_template approval_reason_template_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.approval_reason_template
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.approval_request
-- Name: audit_event audit_event_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_event
    ADD CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id);
-- Name: audit_reason_policy audit_reason_policy_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_reason_policy
    ADD CONSTRAINT audit_reason_policy_pkey PRIMARY KEY (reason_code);
-- Name: audit_target_table audit_target_table_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_target_table
    ADD CONSTRAINT audit_target_table_pkey PRIMARY KEY (table_schema, table_name);
-- Name: audit_trail_db audit_trail_db_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.audit_trail_db
    ADD CONSTRAINT audit_trail_db_pkey PRIMARY KEY (audit_trail_db_id);
-- Name: entity_status_history entity_status_history_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.entity_status_history
-- Name: event event_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.event
    ADD CONSTRAINT event_pkey PRIMARY KEY (audit_event_id);
-- Name: exec_audit_event exec_audit_event_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.exec_audit_event
    ADD CONSTRAINT exec_audit_event_pkey PRIMARY KEY (audit_event_id);
-- Name: ng_event ng_event_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.ng_event
-- Name: notification_channel notification_channel_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.notification_channel
-- Name: notification_delivery_log notification_delivery_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.notification_delivery_log
-- Name: ops_audit_log ops_audit_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.ops_audit_log
    ADD CONSTRAINT ops_audit_log_pkey PRIMARY KEY (audit_id);
-- Name: slack_interaction_log slack_interaction_log_pkey; Type: CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.slack_interaction_log
-- Name: invoice_send_audit invoice_send_audit_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
ALTER TABLE ONLY billing.invoice_send_audit
    ADD CONSTRAINT invoice_send_audit_pkey PRIMARY KEY (audit_id);
-- Name: slack_approval_audit slack_approval_audit_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
ALTER TABLE ONLY ci.slack_approval_audit
    ADD CONSTRAINT slack_approval_audit_pkey PRIMARY KEY (audit_id);
-- Name: audit_action audit_action_pkey; Type: CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_action
    ADD CONSTRAINT audit_action_pkey PRIMARY KEY (audit_action_id);
-- Name: audit_event audit_event_pkey; Type: CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_event
    ADD CONSTRAINT audit_event_pkey PRIMARY KEY (audit_event_id);
-- Name: audit_issue audit_issue_pkey; Type: CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_issue
    ADD CONSTRAINT audit_issue_pkey PRIMARY KEY (audit_issue_id);
-- Name: audit_column_weight audit_column_weight_company_id_entity_type_like_column_name_key; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_column_weight
    ADD CONSTRAINT audit_column_weight_company_id_entity_type_like_column_name_key UNIQUE (company_id, entity_type_like, column_name);
-- Name: audit_column_weight audit_column_weight_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_column_weight
    ADD CONSTRAINT audit_column_weight_pkey PRIMARY KEY (column_weight_id);
-- Name: audit_entity_pk_map audit_entity_pk_map_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_entity_pk_map
    ADD CONSTRAINT audit_entity_pk_map_pkey PRIMARY KEY (schema_name, table_name);
-- Name: audit_impact_rule audit_impact_rule_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_impact_rule
    ADD CONSTRAINT audit_impact_rule_pkey PRIMARY KEY (rule_id);
-- Name: audit_trail audit_trail_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail
    ADD CONSTRAINT audit_trail_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2025_12 audit_trail_2025_12_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2025_12
    ADD CONSTRAINT audit_trail_2025_12_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_01 audit_trail_2026_01_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_01
    ADD CONSTRAINT audit_trail_2026_01_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_02 audit_trail_2026_02_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_02
    ADD CONSTRAINT audit_trail_2026_02_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_03 audit_trail_2026_03_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_03
    ADD CONSTRAINT audit_trail_2026_03_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_04 audit_trail_2026_04_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_04
    ADD CONSTRAINT audit_trail_2026_04_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_05 audit_trail_2026_05_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_05
    ADD CONSTRAINT audit_trail_2026_05_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_06 audit_trail_2026_06_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_06
    ADD CONSTRAINT audit_trail_2026_06_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_07 audit_trail_2026_07_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_07
    ADD CONSTRAINT audit_trail_2026_07_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_trail_2026_08 audit_trail_2026_08_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.audit_trail_2026_08
    ADD CONSTRAINT audit_trail_2026_08_pkey PRIMARY KEY (audit_trail_id, performed_at);
-- Name: audit_export_queue audit_export_queue_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
ALTER TABLE ONLY integration.audit_export_queue
    ADD CONSTRAINT audit_export_queue_pkey PRIMARY KEY (export_id);
-- Name: siem_delivery_queue siem_delivery_queue_endpoint_id_audit_trail_id_key; Type: CONSTRAINT; Schema: integration; Owner: -
    ADD CONSTRAINT siem_delivery_queue_endpoint_id_audit_trail_id_key UNIQUE (endpoint_id, audit_trail_id);
-- Name: audit_trail audit_trail_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
ALTER TABLE ONLY notify.audit_trail
    ADD CONSTRAINT audit_trail_pkey PRIMARY KEY (audit_id);
CREATE INDEX ix_alert_notification_status ON analytics.audit_alert_notification USING btree (status, created_at);
-- Name: ix_audit_alert_rule_company; Type: INDEX; Schema: analytics; Owner: -
CREATE INDEX ix_audit_alert_rule_company ON analytics.audit_alert_rule USING btree (company_id, is_enabled);
CREATE UNIQUE INDEX ux_alert_event_dedupe ON analytics.audit_alert_event USING btree (rule_id, company_id, window_end);
-- Name: idx_approval_log_request; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_approval_log_request ON audit.approval_log USING btree (approval_request_id);
-- Name: idx_approval_request_company; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_approval_request_company ON audit.approval_request USING btree (company_id);
-- Name: idx_approval_request_domain_entity; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_approval_request_domain_entity ON audit.approval_request USING btree (domain, entity_type, entity_id);
-- Name: idx_approval_request_order; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_approval_request_order ON audit.approval_request USING btree (order_id);
-- Name: idx_approval_request_status; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_approval_request_status ON audit.approval_request USING btree (status);
-- Name: idx_delivery_log_nid; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_delivery_log_nid ON audit.notification_delivery_log USING btree (notification_id);
-- Name: idx_entity_status_history_company; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_entity_status_history_company ON audit.entity_status_history USING btree (company_id);
-- Name: idx_entity_status_history_entity; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_entity_status_history_entity ON audit.entity_status_history USING btree (entity_type, entity_id);
-- Name: idx_ng_event_company_time; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_ng_event_company_time ON audit.ng_event USING btree (company_id, occurred_at DESC);
-- Name: idx_ng_event_event_key; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_ng_event_event_key ON audit.ng_event USING btree (event_key);
-- Name: idx_ng_event_quarantined; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_ng_event_quarantined ON audit.ng_event USING btree (quarantined) WHERE (quarantined = true);
-- Name: idx_ng_event_scope_severity; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX idx_ng_event_scope_severity ON audit.ng_event USING btree (audit_scope, severity);
-- Name: ix_audit_event_company_time; Type: INDEX; Schema: audit; Owner: -
CREATE INDEX ix_audit_event_company_time ON audit.event USING btree (company_id, created_at DESC);
-- Name: ux_audit_event_unique; Type: INDEX; Schema: audit; Owner: -
CREATE UNIQUE INDEX ux_audit_event_unique ON audit.audit_event USING btree (company_id, occurred_at, business_domain, event_key, reason_code);
-- Name: idx_invoice_send_audit_invoice; Type: INDEX; Schema: billing; Owner: -
CREATE INDEX idx_invoice_send_audit_invoice ON billing.invoice_send_audit USING btree (invoice_id, created_at DESC);
-- Name: idx_audit_trail_company_entity; Type: INDEX; Schema: core; Owner: -
CREATE INDEX idx_audit_trail_company_entity ON ONLY core.audit_trail USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2025_12_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2025_12_company_id_entity_type_entity_id_idx ON core.audit_trail_2025_12 USING btree (company_id, entity_type, entity_id);
-- Name: idx_audit_trail_company_time; Type: INDEX; Schema: core; Owner: -
CREATE INDEX idx_audit_trail_company_time ON ONLY core.audit_trail USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2025_12_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2025_12_company_id_performed_at_idx ON core.audit_trail_2025_12 USING btree (company_id, performed_at DESC);
-- Name: idx_audit_trail_entity; Type: INDEX; Schema: core; Owner: -
CREATE INDEX idx_audit_trail_entity ON ONLY core.audit_trail USING btree (entity_type, entity_id);
-- Name: audit_trail_2025_12_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2025_12_entity_type_entity_id_idx ON core.audit_trail_2025_12 USING btree (entity_type, entity_id);
-- Name: idx_audit_trail_entity_time; Type: INDEX; Schema: core; Owner: -
CREATE INDEX idx_audit_trail_entity_time ON ONLY core.audit_trail USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2025_12_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2025_12_entity_type_entity_id_performed_at_idx ON core.audit_trail_2025_12 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_01_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_01_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_01 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_01_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_01_company_id_performed_at_idx ON core.audit_trail_2026_01 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_01_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_01_entity_type_entity_id_idx ON core.audit_trail_2026_01 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_01_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_01_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_01 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_02_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_02_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_02 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_02_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_02_company_id_performed_at_idx ON core.audit_trail_2026_02 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_02_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_02_entity_type_entity_id_idx ON core.audit_trail_2026_02 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_02_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_02_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_02 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_03_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_03_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_03 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_03_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_03_company_id_performed_at_idx ON core.audit_trail_2026_03 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_03_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_03_entity_type_entity_id_idx ON core.audit_trail_2026_03 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_03_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_03_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_03 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_04_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_04_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_04 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_04_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_04_company_id_performed_at_idx ON core.audit_trail_2026_04 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_04_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_04_entity_type_entity_id_idx ON core.audit_trail_2026_04 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_04_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_04_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_04 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_05_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_05_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_05 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_05_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_05_company_id_performed_at_idx ON core.audit_trail_2026_05 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_05_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_05_entity_type_entity_id_idx ON core.audit_trail_2026_05 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_05_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_05_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_05 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_06_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_06_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_06 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_06_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_06_company_id_performed_at_idx ON core.audit_trail_2026_06 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_06_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_06_entity_type_entity_id_idx ON core.audit_trail_2026_06 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_06_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_06_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_06 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_07_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_07_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_07 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_07_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_07_company_id_performed_at_idx ON core.audit_trail_2026_07 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_07_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_07_entity_type_entity_id_idx ON core.audit_trail_2026_07 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_07_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_07_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_07 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: audit_trail_2026_08_company_id_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_08_company_id_entity_type_entity_id_idx ON core.audit_trail_2026_08 USING btree (company_id, entity_type, entity_id);
-- Name: audit_trail_2026_08_company_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_08_company_id_performed_at_idx ON core.audit_trail_2026_08 USING btree (company_id, performed_at DESC);
-- Name: audit_trail_2026_08_entity_type_entity_id_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_08_entity_type_entity_id_idx ON core.audit_trail_2026_08 USING btree (entity_type, entity_id);
-- Name: audit_trail_2026_08_entity_type_entity_id_performed_at_idx; Type: INDEX; Schema: core; Owner: -
CREATE INDEX audit_trail_2026_08_entity_type_entity_id_performed_at_idx ON core.audit_trail_2026_08 USING btree (entity_type, entity_id, performed_at DESC);
-- Name: idx_audit_impact_rule_lookup; Type: INDEX; Schema: core; Owner: -
CREATE INDEX idx_audit_impact_rule_lookup ON core.audit_impact_rule USING btree (company_id, action, priority);
-- Name: idx_audit_export_queue_status; Type: INDEX; Schema: integration; Owner: -
CREATE INDEX idx_audit_export_queue_status ON integration.audit_export_queue USING btree (status, created_at);
-- Name: idx_audit_company_created; Type: INDEX; Schema: notify; Owner: -
CREATE INDEX idx_audit_company_created ON notify.audit_trail USING btree (company_id, created_at);
-- Name: idx_audit_trail_company_created; Type: INDEX; Schema: notify; Owner: -
CREATE INDEX idx_audit_trail_company_created ON notify.audit_trail USING btree (company_id, created_at);
-- Name: audit_trail_2025_12_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2025_12_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2025_12_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2025_12_company_id_performed_at_idx;
-- Name: audit_trail_2025_12_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2025_12_entity_type_entity_id_idx;
-- Name: audit_trail_2025_12_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2025_12_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2025_12_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2025_12_pkey;
-- Name: audit_trail_2026_01_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_01_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_01_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_01_company_id_performed_at_idx;
-- Name: audit_trail_2026_01_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_01_entity_type_entity_id_idx;
-- Name: audit_trail_2026_01_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_01_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_01_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_01_pkey;
-- Name: audit_trail_2026_02_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_02_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_02_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_02_company_id_performed_at_idx;
-- Name: audit_trail_2026_02_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_02_entity_type_entity_id_idx;
-- Name: audit_trail_2026_02_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_02_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_02_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_02_pkey;
-- Name: audit_trail_2026_03_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_03_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_03_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_03_company_id_performed_at_idx;
-- Name: audit_trail_2026_03_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_03_entity_type_entity_id_idx;
-- Name: audit_trail_2026_03_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_03_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_03_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_03_pkey;
-- Name: audit_trail_2026_04_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_04_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_04_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_04_company_id_performed_at_idx;
-- Name: audit_trail_2026_04_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_04_entity_type_entity_id_idx;
-- Name: audit_trail_2026_04_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_04_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_04_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_04_pkey;
-- Name: audit_trail_2026_05_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_05_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_05_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_05_company_id_performed_at_idx;
-- Name: audit_trail_2026_05_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_05_entity_type_entity_id_idx;
-- Name: audit_trail_2026_05_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_05_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_05_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_05_pkey;
-- Name: audit_trail_2026_06_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_06_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_06_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_06_company_id_performed_at_idx;
-- Name: audit_trail_2026_06_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_06_entity_type_entity_id_idx;
-- Name: audit_trail_2026_06_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_06_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_06_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_06_pkey;
-- Name: audit_trail_2026_07_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_07_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_07_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_07_company_id_performed_at_idx;
-- Name: audit_trail_2026_07_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_07_entity_type_entity_id_idx;
-- Name: audit_trail_2026_07_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_07_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_07_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_07_pkey;
-- Name: audit_trail_2026_08_company_id_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_entity ATTACH PARTITION core.audit_trail_2026_08_company_id_entity_type_entity_id_idx;
-- Name: audit_trail_2026_08_company_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_company_time ATTACH PARTITION core.audit_trail_2026_08_company_id_performed_at_idx;
-- Name: audit_trail_2026_08_entity_type_entity_id_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity ATTACH PARTITION core.audit_trail_2026_08_entity_type_entity_id_idx;
-- Name: audit_trail_2026_08_entity_type_entity_id_performed_at_idx; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.idx_audit_trail_entity_time ATTACH PARTITION core.audit_trail_2026_08_entity_type_entity_id_performed_at_idx;
-- Name: audit_trail_2026_08_pkey; Type: INDEX ATTACH; Schema: core; Owner: -
ALTER INDEX core.audit_trail_pkey ATTACH PARTITION core.audit_trail_2026_08_pkey;
-- Name: audit_alert_event trg_audit_alert_to_ai_event; Type: TRIGGER; Schema: analytics; Owner: -
CREATE TRIGGER trg_audit_alert_to_ai_event AFTER INSERT ON analytics.audit_alert_event FOR EACH ROW EXECUTE FUNCTION analytics.trg_audit_alert_to_ai_event();
-- Name: approval_request trg_set_policy_and_severity; Type: TRIGGER; Schema: audit; Owner: -
CREATE TRIGGER trg_set_policy_and_severity BEFORE INSERT ON audit.approval_request FOR EACH ROW EXECUTE FUNCTION approval.set_policy_and_severity();
-- Name: schema_change_request trg_audit_schema_change_transitions; Type: TRIGGER; Schema: ci; Owner: -
CREATE TRIGGER trg_audit_schema_change_transitions AFTER UPDATE ON ci.schema_change_request FOR EACH ROW EXECUTE FUNCTION ci.audit_schema_change_transitions();
-- Name: accounts trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.accounts FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: app_user trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.app_user FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_entity_pk_map trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_entity_pk_map FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2025_12 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2025_12 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_01 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_01 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_02 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_02 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_03 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_03 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_04 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_04 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_05 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_05 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_06 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_06 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: audit_trail_2026_07 trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.audit_trail_2026_07 FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: company trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.company FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: company_license trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.company_license FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: company_users trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.company_users FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: document_sequence trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.document_sequence FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: entity_attribute_def trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.entity_attribute_def FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: entity_attribute_value trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.entity_attribute_value FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: journal_entries trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.journal_entries FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: journal_lines trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.journal_lines FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: journal_source_link trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.journal_source_link FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: license_master trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.license_master FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: login_history trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.login_history FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payment_method trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.payment_method FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payment_term trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.payment_term FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: posting_profile trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.posting_profile FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: status_history trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.status_history FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: status_master trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.status_master FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: sync_queue trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.sync_queue FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: uom trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.uom FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: uom_conversion trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.uom_conversion FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: company trg_core_company_audit; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_core_company_audit AFTER INSERT OR DELETE OR UPDATE ON core.company FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: company_license trg_core_company_license_audit; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_core_company_license_audit AFTER INSERT OR DELETE OR UPDATE ON core.company_license FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: posting_profile trg_core_posting_profile_audit; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_core_posting_profile_audit AFTER INSERT OR DELETE OR UPDATE ON core.posting_profile FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: status_history trg_core_status_history_audit; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_core_status_history_audit AFTER INSERT OR DELETE OR UPDATE ON core.status_history FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: bank_account trg_audit_iud; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON finance.bank_account FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: bank_statement_header trg_audit_iud; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON finance.bank_statement_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: bank_statement_line trg_audit_iud; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON finance.bank_statement_line FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payment trg_audit_iud; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON finance.payment FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payment_allocation trg_audit_iud; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON finance.payment_allocation FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: bank_account trg_finance_bank_account_audit; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_finance_bank_account_audit AFTER INSERT OR DELETE OR UPDATE ON finance.bank_account FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: payment trg_finance_payment_audit; Type: TRIGGER; Schema: finance; Owner: -
CREATE TRIGGER trg_finance_payment_audit AFTER INSERT OR DELETE OR UPDATE ON finance.payment FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: attendance_log trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.attendance_log FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: employee trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.employee FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: employment_contract trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.employment_contract FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: hr_department trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.hr_department FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: hr_position trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.hr_position FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: leave_request trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.leave_request FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: leave_type trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.leave_type FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payroll_run trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.payroll_run FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: payroll_slip trg_audit_iud; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON hr.payroll_slip FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: attendance_log trg_hr_attendance_log_audit; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_hr_attendance_log_audit AFTER INSERT OR DELETE OR UPDATE ON hr.attendance_log FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: employee trg_hr_employee_audit; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_hr_employee_audit AFTER INSERT OR DELETE OR UPDATE ON hr.employee FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: employment_contract trg_hr_employment_contract_audit; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_hr_employment_contract_audit AFTER INSERT OR DELETE OR UPDATE ON hr.employment_contract FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: leave_request trg_hr_leave_request_audit; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_hr_leave_request_audit AFTER INSERT OR DELETE OR UPDATE ON hr.leave_request FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: payroll_run trg_hr_payroll_run_audit; Type: TRIGGER; Schema: hr; Owner: -
CREATE TRIGGER trg_hr_payroll_run_audit AFTER INSERT OR DELETE OR UPDATE ON hr.payroll_run FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: bom_detail trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.bom_detail FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: bom_header trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.bom_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: manufacturing_cost_snapshot trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.manufacturing_cost_snapshot FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: manufacturing_execution trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.manufacturing_execution FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: mps_run trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.mps_run FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: mrp_allocation trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.mrp_allocation FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: mrp_run trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.mrp_run FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: process_master trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.process_master FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: routing_operation trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.routing_operation FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: yield_metric trg_audit_iud; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON manufacturing.yield_metric FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: manufacturing_cost_snapshot trg_manufacturing_manufacturing_cost_snapshot_audit; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_manufacturing_manufacturing_cost_snapshot_audit AFTER INSERT OR DELETE OR UPDATE ON manufacturing.manufacturing_cost_snapshot FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: mps_run trg_manufacturing_mps_run_audit; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_manufacturing_mps_run_audit AFTER INSERT OR DELETE OR UPDATE ON manufacturing.mps_run FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: mrp_run trg_manufacturing_mrp_run_audit; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_manufacturing_mrp_run_audit AFTER INSERT OR DELETE OR UPDATE ON manufacturing.mrp_run FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: yield_metric trg_manufacturing_yield_metric_audit; Type: TRIGGER; Schema: manufacturing; Owner: -
CREATE TRIGGER trg_manufacturing_yield_metric_audit AFTER INSERT OR DELETE OR UPDATE ON manufacturing.yield_metric FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: v_core_audit_trail trg_core_audit_trail_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_core_audit_trail_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_audit_trail FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_audit_trail_iud();
-- Name: purchase_invoice trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_invoice FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_order_header trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_order_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_quotation trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_quotation FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_receipt trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_receipt FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_requisition trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_requisition FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_three_way_match trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_three_way_match FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: supplier_address trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.supplier_address FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: supplier_contact trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.supplier_contact FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: supplier_master trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.supplier_master FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: supplier_payment_term trg_audit_iud; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON purchase.supplier_payment_term FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: purchase_invoice trg_purchase_purchase_invoice_audit; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_purchase_purchase_invoice_audit AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_invoice FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: purchase_quotation trg_purchase_purchase_quotation_audit; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_purchase_purchase_quotation_audit AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_quotation FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: purchase_requisition trg_purchase_purchase_requisition_audit; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_purchase_purchase_requisition_audit AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_requisition FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: purchase_three_way_match trg_purchase_purchase_three_way_match_audit; Type: TRIGGER; Schema: purchase; Owner: -
CREATE TRIGGER trg_purchase_purchase_three_way_match_audit AFTER INSERT OR DELETE OR UPDATE ON purchase.purchase_three_way_match FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: billing_header trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.billing_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: customer trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.customer FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: customer_address trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.customer_address FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: customer_contact trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.customer_contact FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: customer_payment_term trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.customer_payment_term FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: invoice_pdf trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.invoice_pdf FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: item_category trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.item_category FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: order_header trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.order_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: return_header trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.return_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: shipping_header trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.shipping_header FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: exec_run_request trg_exec_request_audit_ins; Type: TRIGGER; Schema: system; Owner: -
CREATE TRIGGER trg_exec_request_audit_ins AFTER INSERT ON system.exec_run_request FOR EACH ROW EXECUTE FUNCTION audit.tg_exec_request_ins();
-- Name: exec_run_request trg_exec_request_audit_upd; Type: TRIGGER; Schema: system; Owner: -
CREATE TRIGGER trg_exec_request_audit_upd AFTER UPDATE ON system.exec_run_request FOR EACH ROW EXECUTE FUNCTION audit.tg_exec_request_upd();
-- Name: audit_ai_feedback audit_ai_feedback_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_feedback
    ADD CONSTRAINT audit_ai_feedback_alert_event_id_fkey FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE;
-- Name: audit_ai_feedback audit_ai_feedback_judgement_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_feedback
    ADD CONSTRAINT audit_ai_feedback_judgement_id_fkey FOREIGN KEY (judgement_id) REFERENCES analytics.audit_alert_ai_judgement(judgement_id) ON DELETE SET NULL;
-- Name: audit_ai_job audit_ai_job_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_job
    ADD CONSTRAINT audit_ai_job_alert_event_id_fkey FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE;
-- Name: audit_ai_llm_result audit_ai_llm_result_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_ai_llm_result
    ADD CONSTRAINT audit_ai_llm_result_alert_event_id_fkey FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE;
-- Name: audit_alert_ai_judgement audit_alert_ai_judgement_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_ai_judgement
    ADD CONSTRAINT audit_alert_ai_judgement_alert_event_id_fkey FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE;
-- Name: audit_alert_event audit_alert_event_rule_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_event
    ADD CONSTRAINT audit_alert_event_rule_id_fkey FOREIGN KEY (rule_id) REFERENCES analytics.audit_alert_rule(rule_id) ON DELETE CASCADE;
-- Name: audit_alert_notification audit_alert_notification_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
ALTER TABLE ONLY analytics.audit_alert_notification
    ADD CONSTRAINT audit_alert_notification_alert_event_id_fkey FOREIGN KEY (alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id) ON DELETE CASCADE;
-- Name: approval_log approval_log_approval_request_id_fkey; Type: FK CONSTRAINT; Schema: audit; Owner: -
ALTER TABLE ONLY audit.approval_log
    ADD CONSTRAINT approval_log_approval_request_id_fkey FOREIGN KEY (approval_request_id) REFERENCES audit.approval_request(request_id) ON DELETE CASCADE;
-- Name: audit_action audit_action_audit_issue_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_action
    ADD CONSTRAINT audit_action_audit_issue_id_fkey FOREIGN KEY (audit_issue_id) REFERENCES compliance.audit_issue(audit_issue_id) ON DELETE CASCADE;
-- Name: audit_action audit_action_owner_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_action
    ADD CONSTRAINT audit_action_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES core.app_user(user_id);
-- Name: audit_event audit_event_company_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_event
    ADD CONSTRAINT audit_event_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;
-- Name: audit_event audit_event_iso_standard_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_event
    ADD CONSTRAINT audit_event_iso_standard_id_fkey FOREIGN KEY (iso_standard_id) REFERENCES compliance.iso_standard(iso_standard_id);
-- Name: audit_issue audit_issue_audit_event_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_issue
    ADD CONSTRAINT audit_issue_audit_event_id_fkey FOREIGN KEY (audit_event_id) REFERENCES compliance.audit_event(audit_event_id) ON DELETE CASCADE;
-- Name: audit_issue audit_issue_iso_clause_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
ALTER TABLE ONLY compliance.audit_issue
    ADD CONSTRAINT audit_issue_iso_clause_id_fkey FOREIGN KEY (iso_clause_id) REFERENCES compliance.iso_clause(iso_clause_id);
    ADD CONSTRAINT policy_change_queue_source_alert_event_id_fkey FOREIGN KEY (source_alert_event_id) REFERENCES analytics.audit_alert_event(alert_event_id);
    ADD CONSTRAINT fk_shipment_line_approval FOREIGN KEY (approval_request_id) REFERENCES audit.approval_request(request_id);
-- Name: ai_apply_audit; Type: ROW SECURITY; Schema: analytics; Owner: -
ALTER TABLE analytics.ai_apply_audit ENABLE ROW LEVEL SECURITY;
-- Name: audit_alert_ai_judgement; Type: ROW SECURITY; Schema: analytics; Owner: -
ALTER TABLE analytics.audit_alert_ai_judgement ENABLE ROW LEVEL SECURITY;
-- Name: audit_alert_event; Type: ROW SECURITY; Schema: analytics; Owner: -
ALTER TABLE analytics.audit_alert_event ENABLE ROW LEVEL SECURITY;
-- Name: audit_alert_rule; Type: ROW SECURITY; Schema: analytics; Owner: -
ALTER TABLE analytics.audit_alert_rule ENABLE ROW LEVEL SECURITY;
-- Name: ai_apply_audit p_analytics_ai_apply_audit_company; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_ai_apply_audit_company ON analytics.ai_apply_audit TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_alert_event p_analytics_audit_alert_event_company; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_audit_alert_event_company ON analytics.audit_alert_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_alert_rule p_analytics_audit_alert_rule_company; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_analytics_audit_alert_rule_company ON analytics.audit_alert_rule TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_alert_ai_judgement p_judge_select; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_judge_select ON analytics.audit_alert_ai_judgement FOR SELECT TO authenticated USING (true);
-- Name: audit_alert_ai_judgement p_judge_update_admin; Type: POLICY; Schema: analytics; Owner: -
CREATE POLICY p_judge_update_admin ON analytics.audit_alert_ai_judgement FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());
-- Name: approval_log; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.approval_log ENABLE ROW LEVEL SECURITY;
-- Name: approval_request; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.approval_request ENABLE ROW LEVEL SECURITY;
-- Name: audit_event; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.audit_event ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_db; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.audit_trail_db ENABLE ROW LEVEL SECURITY;
-- Name: entity_status_history; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.entity_status_history ENABLE ROW LEVEL SECURITY;
-- Name: exec_audit_event; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.exec_audit_event ENABLE ROW LEVEL SECURITY;
-- Name: ng_event; Type: ROW SECURITY; Schema: audit; Owner: -
ALTER TABLE audit.ng_event ENABLE ROW LEVEL SECURITY;
-- Name: approval_log p_al_insert_approver; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_al_insert_approver ON audit.approval_log FOR INSERT WITH CHECK ((EXISTS ( SELECT 1
   FROM (audit.approval_request ar
-- Name: approval_log p_al_select_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_al_select_company ON audit.approval_log FOR SELECT USING ((EXISTS ( SELECT 1
   FROM audit.approval_request ar
-- Name: approval_log p_approval_log_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_approval_log_company ON audit.approval_log USING ((EXISTS ( SELECT 1
   FROM audit.approval_request r
  WHERE ((r.request_id = approval_log.approval_request_id) AND (r.company_id = audit.current_company_id()))))) WITH CHECK ((EXISTS ( SELECT 1
   FROM audit.approval_request r
  WHERE ((r.request_id = approval_log.approval_request_id) AND (r.company_id = audit.current_company_id())))));
-- Name: approval_request p_approval_request_approver_update; Type: POLICY; Schema: audit; Owner: -
-- Name: approval_request p_approval_request_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_approval_request_company ON audit.approval_request USING ((company_id = audit.current_company_id())) WITH CHECK ((company_id = audit.current_company_id()));
-- Name: approval_request p_approval_request_insert; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_approval_request_insert ON audit.approval_request FOR INSERT WITH CHECK ((company_id = public.my_company_id()));
-- Name: approval_request p_ar_insert_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_ar_insert_company ON audit.approval_request FOR INSERT WITH CHECK ((company_id = public.my_company_id()));
-- Name: approval_request p_ar_select_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_ar_select_company ON audit.approval_request FOR SELECT USING ((company_id = public.my_company_id()));
-- Name: approval_request p_ar_update_approver; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_ar_update_approver ON audit.approval_request FOR UPDATE USING (((company_id = public.my_company_id()) AND (EXISTS ( SELECT 1
-- Name: approval_request p_audit_approval_request_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_approval_request_company ON audit.approval_request TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_event p_audit_audit_event_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_audit_event_company ON audit.audit_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_db p_audit_audit_trail_db_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_audit_trail_db_company ON audit.audit_trail_db TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: entity_status_history p_audit_entity_status_history_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_entity_status_history_company ON audit.entity_status_history TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: exec_audit_event p_audit_exec_audit_event_owner; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_exec_audit_event_owner ON audit.exec_audit_event USING ((created_by = auth.uid())) WITH CHECK ((created_by = auth.uid()));
-- Name: ng_event p_audit_ng_event_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_audit_ng_event_company ON audit.ng_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: entity_status_history p_entity_status_history_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_entity_status_history_company ON audit.entity_status_history USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: ng_event p_ng_event_company; Type: POLICY; Schema: audit; Owner: -
CREATE POLICY p_ng_event_company ON audit.ng_event USING ((company_id = audit.current_company_id())) WITH CHECK ((company_id = audit.current_company_id()));
-- Name: invoice_send_audit; Type: ROW SECURITY; Schema: billing; Owner: -
ALTER TABLE billing.invoice_send_audit ENABLE ROW LEVEL SECURITY;
-- Name: invoice_send_audit p_billing_invoice_send_audit_company; Type: POLICY; Schema: billing; Owner: -
CREATE POLICY p_billing_invoice_send_audit_company ON billing.invoice_send_audit TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_event; Type: ROW SECURITY; Schema: compliance; Owner: -
ALTER TABLE compliance.audit_event ENABLE ROW LEVEL SECURITY;
-- Name: audit_event p_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
-- Name: audit_action p_compliance_audit_action_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
-- Name: audit_event p_compliance_audit_event_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
-- Name: audit_event p_compliance_audit_event_company; Type: POLICY; Schema: compliance; Owner: -
CREATE POLICY p_compliance_audit_event_company ON compliance.audit_event USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_issue p_compliance_audit_issue_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
-- Name: audit_column_weight; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_column_weight ENABLE ROW LEVEL SECURITY;
-- Name: audit_impact_rule; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_impact_rule ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2025_12; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2025_12 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_01; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_01 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_02; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_02 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_03; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_03 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_04; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_04 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_05; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_05 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_06; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_06 ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail_2026_07; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.audit_trail_2026_07 ENABLE ROW LEVEL SECURITY;
-- Name: audit_column_weight p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_impact_rule p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2025_12 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_01 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_02 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_03 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_04 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_05 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_06 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail_2026_07 p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: audit_trail p_audit_trail_read; Type: POLICY; Schema: core; Owner: -
-- Name: audit_column_weight p_core_audit_column_weight_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_column_weight_company ON core.audit_column_weight USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_column_weight p_core_audit_column_weight_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_column_weight_company_rls ON core.audit_column_weight USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_impact_rule p_core_audit_impact_rule_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_impact_rule_company ON core.audit_impact_rule USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_impact_rule p_core_audit_impact_rule_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_impact_rule_company_rls ON core.audit_impact_rule USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2025_12 p_core_audit_trail_2025_12_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2025_12_company ON core.audit_trail_2025_12 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2025_12 p_core_audit_trail_2025_12_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2025_12_company_rls ON core.audit_trail_2025_12 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_01 p_core_audit_trail_2026_01_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_01_company ON core.audit_trail_2026_01 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_01 p_core_audit_trail_2026_01_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_01_company_rls ON core.audit_trail_2026_01 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_02 p_core_audit_trail_2026_02_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_02_company ON core.audit_trail_2026_02 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_02 p_core_audit_trail_2026_02_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_02_company_rls ON core.audit_trail_2026_02 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_03 p_core_audit_trail_2026_03_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_03_company ON core.audit_trail_2026_03 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_03 p_core_audit_trail_2026_03_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_03_company_rls ON core.audit_trail_2026_03 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_04 p_core_audit_trail_2026_04_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_04_company ON core.audit_trail_2026_04 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_04 p_core_audit_trail_2026_04_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_04_company_rls ON core.audit_trail_2026_04 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_05 p_core_audit_trail_2026_05_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_05_company ON core.audit_trail_2026_05 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_05 p_core_audit_trail_2026_05_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_05_company_rls ON core.audit_trail_2026_05 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_06 p_core_audit_trail_2026_06_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_06_company ON core.audit_trail_2026_06 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_06 p_core_audit_trail_2026_06_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_06_company_rls ON core.audit_trail_2026_06 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_07 p_core_audit_trail_2026_07_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_07_company ON core.audit_trail_2026_07 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail_2026_07 p_core_audit_trail_2026_07_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_2026_07_company_rls ON core.audit_trail_2026_07 USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail p_core_audit_trail_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_company ON core.audit_trail USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail p_core_audit_trail_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_audit_trail_company_rls ON core.audit_trail USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_export_queue; Type: ROW SECURITY; Schema: integration; Owner: -
ALTER TABLE integration.audit_export_queue ENABLE ROW LEVEL SECURITY;
-- Name: audit_export_queue p_admin_bypass; Type: POLICY; Schema: integration; Owner: -
-- Name: audit_export_queue p_integration_audit_export_queue_company; Type: POLICY; Schema: integration; Owner: -
CREATE POLICY p_integration_audit_export_queue_company ON integration.audit_export_queue USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: audit_trail; Type: ROW SECURITY; Schema: notify; Owner: -
ALTER TABLE notify.audit_trail ENABLE ROW LEVEL SECURITY;
-- Name: audit_trail p_notify_audit_trail_company; Type: POLICY; Schema: notify; Owner: -
CREATE POLICY p_notify_audit_trail_company ON notify.audit_trail TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));

