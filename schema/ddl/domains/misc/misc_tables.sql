--
-- PostgreSQL database dump
--

\restrict qq4MFVTP4RPPei7tSmc2EDgNrRthOCI2DJGsFqVA9XN2TnKVeem2vq8TozYrWKB

-- Dumped from database version 17.6
-- Dumped by pg_dump version 18.1

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: accounting; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA accounting;


--
-- Name: ai; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA ai;


--
-- Name: analytics; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA analytics;


--
-- Name: approval; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA approval;


--
--



--
-- Name: billing; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA billing;


--
-- Name: ci; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA ci;


--
-- Name: compliance; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA compliance;


--
-- Name: core; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA core;


--
-- Name: pg_cron; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_cron WITH SCHEMA pg_catalog;


--
-- Name: EXTENSION pg_cron; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_cron IS 'Job scheduler for PostgreSQL';


--
-- Name: devops; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA devops;


--
-- Name: finance; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA finance;


--
-- Name: govern; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA govern;


--
-- Name: governance; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA governance;


--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql;


--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA graphql_public;


--
-- Name: hr; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA hr;


--
-- Name: integration; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA integration;


--
-- Name: inventory; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA inventory;


--
-- Name: licensing; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA licensing;


--
-- Name: manufacturing; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA manufacturing;


--
-- Name: master; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA master;


--
-- Name: media; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA media;


--
-- Name: pg_net; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA public;


--
-- Name: EXTENSION pg_net; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_net IS 'Async HTTP';


--
-- Name: notify; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA notify;


--
-- Name: ops; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA ops;


--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA pgbouncer;


--
-- Name: planning; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA planning;


--
-- Name: purchase; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA purchase;


--
-- Name: sales; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA sales;


--
-- Name: shipping; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA shipping;


--
-- Name: staging; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA staging;


--
-- Name: system; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA system;


--
--



--
--



--
-- Name: pg_graphql; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_graphql WITH SCHEMA graphql;


--
-- Name: EXTENSION pg_graphql; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_graphql IS 'pg_graphql: GraphQL support';


--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: ai_mode; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.ai_mode AS ENUM (
    'auto',
    'approval_required',
    'quarantine',
    'killed'
);


--
-- Name: ai_result; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.ai_result AS ENUM (
    'ok',
    'ng',
    'partial',
    'skipped'
);


--
-- Name: approval_status; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.approval_status AS ENUM (
    'pending',
    'approved',
    'rejected',
    'on_hold'
);


--
-- Name: apply_quarantine(); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.apply_quarantine() RETURNS void
    LANGUAGE sql
    AS $$
UPDATE ai.ai_notification_event
SET status='quarantined',
    quarantined_at=now()
WHERE status='failed'
  AND retry_count >= 5;
$$;


--
-- Name: discard_notification(bigint, text); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.discard_notification(p_notification_id bigint, p_by text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  UPDATE ai.ai_notification_event
  SET status='discarded', locked_at=null, locked_by=null, last_error='discarded'
  WHERE notification_id=p_notification_id;
END;
$$;


--
-- Name: enqueue_notification(uuid, text, jsonb, boolean, text); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.enqueue_notification(p_company_id uuid, p_event_type text, p_payload jsonb, p_requires_approval boolean DEFAULT false, p_channel_type text DEFAULT 'line_push'::text) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_id bigint;
BEGIN
  INSERT INTO ai.ai_notification_event(company_id, event_type, payload, status, retry_count, requires_approval, channel_type, created_at)
  VALUES (
    p_company_id,
    p_event_type,
    p_payload,
    CASE WHEN p_requires_approval THEN 'pending_approval' ELSE 'pending' END,
    0,
    p_requires_approval,
    p_channel_type,
    now()
  )
  RETURNING notification_id INTO v_id;

  IF p_requires_approval THEN
    INSERT INTO governance.approval_request(company_id, notification_id, status, requested_at)
    VALUES (p_company_id, v_id, 'pending', now());
  END IF;

  RETURN v_id;
END;
$$;


--
-- Name: fn_enqueue_notifications_from_decision(); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.fn_enqueue_notifications_from_decision() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_payload jsonb;
BEGIN
  v_payload := jsonb_build_object(
    'decision_id', NEW.decision_id,
    'mode', NEW.mode,
    'result', NEW.result,
    'risk_after', NEW.risk_after,
    'confidence_after', NEW.confidence_after,
    'exit_code', NEW.exit_code,
    'created_at', NEW.created_at
  );

  -- quarantine (exit_code=20想定)
  IF NEW.exit_code = 20 THEN
    INSERT INTO ai.ai_notification_event(company_id, ai_name, event_type, payload)
    VALUES (NEW.company_id, NEW.ai_name, 'quarantine', v_payload);
  END IF;

  -- risk_high (>=0.90)
  IF NEW.risk_after >= 0.90 THEN
    INSERT INTO ai.ai_notification_event(company_id, ai_name, event_type, payload)
    VALUES (NEW.company_id, NEW.ai_name, 'risk_high', v_payload);
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: get_notify_config(); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.get_notify_config() RETURNS jsonb
    LANGUAGE sql
    AS $$
  SELECT (SELECT value FROM ai.notify_config WHERE key='notify');
$$;


--
-- Name: log_eval(text, text, text, numeric, jsonb); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.log_eval(p_run_id text, p_policy_key text, p_verdict text, p_score numeric DEFAULT NULL::numeric, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ai.eval_result(run_id, policy_key, verdict, score, detail)
  values (p_run_id, p_policy_key, p_verdict, p_score, coalesce(p_detail,'{}'::jsonb));
end;
$$;


--
-- Name: log_feedback(text, text, text, text, jsonb); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.log_feedback(p_run_id text, p_policy_key text, p_verdict text, p_message text, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ai.feedback(run_id, policy_key, verdict, message, detail)
  values (p_run_id, p_policy_key, p_verdict, p_message, coalesce(p_detail,'{}'::jsonb));
end;
$$;


--
-- Name: requeue_notification(bigint, text); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.requeue_notification(p_notification_id bigint, p_by text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  UPDATE ai.ai_notification_event
  SET status='pending', next_retry_at=null, locked_at=null, locked_by=null, last_error='requeued'
  WHERE notification_id=p_notification_id;
END;
$$;


--
-- Name: update_scores(uuid, text, public.ai_result); Type: FUNCTION; Schema: ai; Owner: -
--

CREATE FUNCTION ai.update_scores(p_company uuid, p_ai text, p_result public.ai_result) RETURNS TABLE(confidence numeric, risk numeric)
    LANGUAGE plpgsql
    AS $$
DECLARE
  c numeric;
  r numeric;
BEGIN
  INSERT INTO ai.ai_confidence_state(company_id, ai_name)
    VALUES (p_company, p_ai)
    ON CONFLICT DO NOTHING;
  INSERT INTO ai.ai_risk_state(company_id, ai_name)
    VALUES (p_company, p_ai)
    ON CONFLICT DO NOTHING;

  SELECT confidence INTO c FROM ai.ai_confidence_state
    WHERE company_id=p_company AND ai_name=p_ai;
  SELECT risk INTO r FROM ai.ai_risk_state
    WHERE company_id=p_company AND ai_name=p_ai;

  IF p_result='ok' THEN
    c := c + 0.05; r := r - 0.03;
  ELSIF p_result='ng' THEN
    c := c - 0.10; r := r + 0.15;
  END IF;

  c := LEAST(GREATEST(c,0),1);
  r := LEAST(GREATEST(r,0),1);

  UPDATE ai.ai_confidence_state
    SET confidence=c, updated_at=now()
    WHERE company_id=p_company AND ai_name=p_ai;
  UPDATE ai.ai_risk_state
    SET risk=r, updated_at=now()
    WHERE company_id=p_company AND ai_name=p_ai;

  RETURN QUERY SELECT c,r;
END$$;


--
-- Name: enqueue_ai_event(uuid, text, bigint, text, text, jsonb); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.enqueue_ai_event(p_company_id uuid, p_source_table text, p_source_id bigint, p_event_type text, p_severity text, p_payload jsonb) RETURNS void
    LANGUAGE sql
    AS $$
  insert into analytics.ai_event
    (company_id, source_table, source_id, event_type, severity, payload)
  values
    (p_company_id, p_source_table, p_source_id, p_event_type, p_severity,
     coalesce(p_payload,'{}'::jsonb));
$$;


--
-- Name: enqueue_ai_insights(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.enqueue_ai_insights() RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO analytics.ai_insight_job
    (company_id, insight_type, target_key, context)
  SELECT
    company_id,
    'approval_opt',
    schema_name,
    jsonb_build_object('approved_count', approved_count)
  FROM analytics.v_ai_approval_opt_candidate;

  INSERT INTO analytics.ai_insight_job
    (company_id, insight_type, target_key, context)
  SELECT
    NULL,
    'sla_risk',
    domain,
    jsonb_build_object('p90_seconds', p90_seconds)
  FROM analytics.v_ai_sla_risk;

  INSERT INTO analytics.ai_insight_job
    (company_id, insight_type, target_key, context)
  SELECT
    NULL,
    'rule_suggest',
    domain,
    jsonb_build_object('reject_rate', reject_rate)
  FROM analytics.v_ai_rule_suggest;
END;
$$;


--
-- Name: eval_ai_judgement_db(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.eval_ai_judgement_db() RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
    (alert_event_id, is_anomaly, confidence, judgement_reason, decided_by)
  select
    e.alert_event_id,
    (e.severity >= 4 or (e.severity = 3 and e.matched_count >= 5)),
    case
      when e.severity >= 4 then 0.90
      when e.severity = 3 then 0.70
      else 0.40
    end,
    format(
      'DB-AI判定: severity=%s, matched_count=%s',
      e.severity,
      e.matched_count
    ),
    'rule'
    on j.alert_event_id = e.alert_event_id
  where j.alert_event_id is null;
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE
  r record;
  window_start timestamptz;
  hit_count integer;
  sev integer;
  inserted integer := 0;
BEGIN
  FOR r IN
  LOOP
    window_start := p_now - make_interval(secs => r.window_seconds);

    SELECT count(*) INTO hit_count
    WHERE t.company_id = r.company_id
      AND t.occurred_at > window_start
      AND t.occurred_at <= p_now
      AND (r.table_name_like IS NULL OR t.table_name ILIKE r.table_name_like)
      AND (r.actions IS NULL OR t.action = ANY(r.actions));

    IF hit_count >= r.threshold_count THEN
      sev := LEAST(
        r.severity_cap,
        r.severity_base + (hit_count / r.threshold_count)
      );

        (rule_id, company_id, window_start, window_end, matched_count, severity)
      VALUES
        (r.rule_id, r.company_id, window_start, p_now, hit_count, sev)
      ON CONFLICT DO NOTHING;

      inserted := inserted + 1;
    END IF;
  END LOOP;

  RETURN inserted;
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  r record;
  v_window_end timestamptz;
  v_from timestamptz;
  v_cnt int;
  v_samples text[];
BEGIN
  v_window_end := date_trunc('minute', now());

  FOR r IN
    SELECT *
    WHERE is_active
  LOOP
    v_from := v_window_end - make_interval(secs => r.window_seconds);

    SELECT count(*),
           array_agg(DISTINCT at.entity_type) FILTER (WHERE at.entity_type IS NOT NULL)
      INTO v_cnt, v_samples
    WHERE at.performed_at >= v_from
      AND at.performed_at <  v_window_end
      AND (r.company_id IS NULL OR at.company_id = r.company_id)
      AND at.entity_type LIKE r.entity_type_like
      AND at.action = ANY (r.actions)
      AND at.impact_score >= r.min_impact_score;

    IF v_cnt >= r.threshold THEN
        rule_id, company_id, entity_type_like, actions,
        window_seconds, threshold, min_impact_score, severity,
        window_end, matched_count, sample_entity_types
      )
      VALUES (
        r.rule_id, r.company_id, r.entity_type_like, r.actions,
        r.window_seconds, r.threshold, r.min_impact_score, r.severity,
        v_window_end, v_cnt, COALESCE(v_samples, ARRAY[]::text[])
      )
      ON CONFLICT (rule_id, window_end) DO NOTHING;
    END IF;
  END LOOP;
END;
$$;


--
-- Name: run_ai_job_cycle(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.run_ai_job_cycle() RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  -- ① AI対象を queued に積む（severity >= 3）
  select e.alert_event_id
    on j.alert_event_id = e.alert_event_id
  where j.alert_event_id is null
    and e.severity >= 3;

  -- ② queued -> processing（最大10件）
  set
    status = 'processing',
    started_at = now()
  where job_id in (
    select job_id
    where status = 'queued'
    order by created_at
    limit 10
  );

  -- ③ processing -> done（judgement 作成済み）
  set
    status = 'done',
    finished_at = now()
  where g.alert_event_id = j.alert_event_id
    and j.status = 'processing';

  -- ④ failed -> queued（再実行）
  set
    status = 'queued',
    retry_count = retry_count + 1,
    last_error = null,
    started_at = null,
    finished_at = null
  where status = 'failed'
    and retry_count < 3
    and started_at < now() - interval '10 minutes';
end;
$$;


--
-- Name: sweep_ai_event(uuid, integer); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.sweep_ai_event(p_company_id uuid, p_keep_days integer DEFAULT 30) RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  v_deleted int;
begin
  if p_company_id is null then
    raise exception 'company_id is required';
  end if;

  delete from analytics.ai_event
   where company_id = p_company_id
     and severity in ('info','warn')
     and created_at < now() - make_interval(days => p_keep_days);

  get diagnostics v_deleted = row_count;
  return v_deleted;
end;
$$;


--
-- Name: FUNCTION sweep_ai_event(p_company_id uuid, p_keep_days integer); Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON FUNCTION analytics.sweep_ai_event(p_company_id uuid, p_keep_days integer) IS 'Phase9: cleanup old ai_event (info/warn) by company_id';


--
-- Name: sweep_ai_event_phase9(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.sweep_ai_event_phase9() RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  v_count integer;
begin
  update analytics.ai_event
     set status   = 'swept',
         swept_at = now()
   where status = 'pending'
     and is_active = true;

  get diagnostics v_count = row_count;
  return v_count;
end;
$$;


--
-- Name: trg_ai_job_apply_master(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.trg_ai_job_apply_master() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
  m analytics.ai_job_type_master%rowtype;
begin
  select * into m
    from analytics.ai_job_type_master
   where job_type = NEW.job_type;

  -- 未登録job_typeはそのまま（Runner側でunknown扱いにできる）
  if not found then
    return NEW;
  end if;

  -- 無効job_typeは pending に残す（実行させない）
  if m.is_enabled = false then
    NEW.requires_approval := true;
    return NEW;
  end if;

  -- マスタが approval 推奨なら、requires_approval=false を true に引き上げる
  if m.default_requires_approval and NEW.requires_approval = false then
    NEW.requires_approval := true;
  end if;

  return NEW;
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
begin
  perform analytics.enqueue_ai_event(
    NEW.company_id,
    NEW.alert_event_id,
    NEW.severity,
    to_jsonb(NEW)
  );
  return NEW;
end;
$$;


--
-- Name: trg_enqueue_alert_notifications(); Type: FUNCTION; Schema: analytics; Owner: -
--

CREATE FUNCTION analytics.trg_enqueue_alert_notifications() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
  VALUES (NEW.alert_event_id, 'SLACK', 'SLACK_WEBHOOK_URL')
  ON CONFLICT DO NOTHING;

  VALUES (NEW.alert_event_id, 'TEAMS', 'TEAMS_WEBHOOK_URL')
  ON CONFLICT DO NOTHING;

  RETURN NEW;
END;
$$;


--
-- Name: approve_request(uuid, uuid, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.approve_request(p_request_id uuid, p_actor uuid, p_note text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update approval_request
     set status='approved',
         decided_at=now(),
         decided_by=p_actor,
         decision_note=p_note
   where request_id=p_request_id
     and status='pending';

  insert into approval_log
    (approval_request_id, action, actor, note)
  values
    (p_request_id, 'approve', p_actor, p_note);
end;
$$;


--
-- Name: assert_saas_limit(uuid); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.assert_saas_limit(p_company_id uuid) RETURNS void
    LANGUAGE plpgsql
    AS $$
declare
  v record;
begin
  select *
    into v
  from approval.v_saas_limit_status ls
  join approval.saas_company_map scm
    on scm.subscription_id = ls.subscription_id
   and scm.company_id = p_company_id
  limit 1;

  if not found then
    raise exception 'No active subscription for company %', p_company_id;
  end if;

  if v.max_companies is not null and v.used_companies > v.max_companies then
    raise exception 'Company limit exceeded';
  end if;

  if v.max_approvals_mo is not null and v.used_approvals >= v.max_approvals_mo then
    raise exception 'Monthly approval limit exceeded';
  end if;
end;
$$;


--
-- Name: check_plan_limit(uuid); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.check_plan_limit(p_company_id uuid) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
declare
  v_plan text;
  v_limit integer;
  v_used integer;
begin
  select cp.plan_code
    into v_plan
  from approval.company_plan cp
  where cp.company_id = p_company_id;

  select pm.max_requests_per_month
    into v_limit
  from approval.plan_master pm
  where pm.plan_code = v_plan;

  select coalesce(m.request_count, 0)
    into v_used
  from approval.v_monthly_request_count m
  where m.company_id = p_company_id
    and m.month = date_trunc('month', now());

  return v_used < v_limit;
end;
$$;


--
-- Name: decide_approval(uuid, text, uuid, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.decide_approval(p_request_id uuid, p_decision text, p_decided_by uuid, p_note text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
declare
  v_order_id bigint;
begin
  update approval_request
     set status        = p_decision,
         decided_at    = now(),
         decided_by    = p_decided_by,
         decision_note = p_note
   where request_id = p_request_id
   returning order_id into v_order_id;

  -- sales.order_header へ反映
  if p_decision = 'approved' then
    update sales.order_header
       set status_code = 'approved'
     where order_id = v_order_id;
  else
    update sales.order_header
       set status_code = 'rejected'
     where order_id = v_order_id;
  end if;
end;
$$;


--
-- Name: decide_request(uuid, text, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.decide_request(p_request_id uuid, p_decision text, p_note text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'approval'
    AS $$
declare
  v_company_id uuid;
  v_order_id bigint;
begin
  if p_decision not in ('approved','rejected') then
    raise exception 'invalid decision';
  end if;

  select company_id, order_id
    into v_company_id, v_order_id
  from approval_request
  where request_id = p_request_id;

  if not exists (
    select 1 from approval.approver
     where company_id = v_company_id
       and user_id = auth.uid()
  ) then
    raise exception 'not approver';
  end if;

  update approval_request
     set status = p_decision,
         decided_at = now(),
         decided_by = auth.uid(),
         decision_note = p_note
   where request_id = p_request_id
     and status = 'pending';

  insert into approval_log(approval_request_id, action, actor, note)
  values (
    p_request_id,
    case when p_decision='approved' then 'approve' else 'reject' end,
    auth.uid(),
    p_note
  );

  if v_order_id is not null then
    update sales.order_header
       set status_code = p_decision
     where order_id = v_order_id;
  end if;
end;
$$;


--
-- Name: enqueue_rework_from_bad(); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.enqueue_rework_from_bad() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'approval'
    AS $$
declare
  v_count integer := 0;
begin
  insert into approval.policy_eval_event
    (auto_policy_id, company_id, order_id, entity_id, outcome)
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    'bad'
  where not exists (
    select 1
    from approval.policy_eval_event e
    where e.auto_policy_id = b.auto_policy_id
      and e.order_id = b.order_id
      and e.outcome = 'bad'
  );

  get diagnostics v_count = row_count;

  insert into approval.rework_task
    (auto_policy_id, company_id, order_id, entity_id, reason)
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    b.bad_reason
  where not exists (
    select 1
    from approval.rework_task t
    where t.auto_policy_id = b.auto_policy_id
      and t.order_id = b.order_id
      and t.status = 'open'
  );

  return v_count;
end;
$$;


--
-- Name: enqueue_rework_from_bad_all(); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.enqueue_rework_from_bad_all() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'approval'
    AS $$
declare
  v_count integer := 0;
begin
  insert into approval.policy_eval_event(
    auto_policy_id, company_id, order_id, entity_id, outcome
  )
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    'bad'
  from approval.v_bad_candidate_all b
  where not exists (
    select 1
    from approval.policy_eval_event pe2
    where pe2.auto_policy_id = b.auto_policy_id
      and pe2.order_id = b.order_id
      and pe2.outcome = 'bad'
  );

  get diagnostics v_count = row_count;

  insert into approval.rework_task(
    auto_policy_id, company_id, order_id, entity_id, reason
  )
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    b.bad_reason
  from approval.v_bad_candidate_all b
  where not exists (
    select 1
    from approval.rework_task t
    where t.auto_policy_id = b.auto_policy_id
      and t.order_id = b.order_id
      and t.status = 'open'
  );

  return v_count;
end;
$$;


--
-- Name: enqueue_rework_from_bad_extended(); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.enqueue_rework_from_bad_extended() RETURNS integer
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public', 'approval'
    AS $$
declare
  v_count integer := 0;
begin
  -- bad イベント（重複防止）
  insert into approval.policy_eval_event(
    auto_policy_id, company_id, order_id, entity_id, outcome
  )
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    'bad'
  from approval.v_bad_candidate_extended b
  where not exists (
    select 1
    from approval.policy_eval_event pe2
    where pe2.auto_policy_id = b.auto_policy_id
      and pe2.order_id = b.order_id
      and pe2.outcome = 'bad'
  );

  get diagnostics v_count = row_count;

  -- 再修正タスク（open がなければ作成）
  insert into approval.rework_task(
    auto_policy_id, company_id, order_id, entity_id, reason
  )
  select
    b.auto_policy_id,
    b.company_id,
    b.order_id,
    b.entity_id,
    b.bad_reason
  from approval.v_bad_candidate_extended b
  where not exists (
    select 1
    from approval.rework_task t
    where t.auto_policy_id = b.auto_policy_id
      and t.order_id = b.order_id
      and t.status = 'open'
  );

  return v_count;
end;
$$;


--
-- Name: is_in_rollout(integer, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.is_in_rollout(p_rollout_percent integer, p_seed text) RETURNS boolean
    LANGUAGE sql IMMUTABLE
    AS $$
  select (abs(('x' || substr(md5(coalesce(p_seed,'')), 1, 8))::bit(32)::int) % 100) < p_rollout_percent;
$$;


--
-- Name: mark_invoice_paid(uuid); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.mark_invoice_paid(p_invoice_id uuid) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update approval.billing_invoice
     set status='paid'
   where invoice_id=p_invoice_id
     and status <> 'paid';
end;
$$;


--
-- Name: reject_request(uuid, uuid, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.reject_request(p_request_id uuid, p_actor uuid, p_note text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update approval_request
     set status='rejected',
         decided_at=now(),
         decided_by=p_actor,
         decision_note=p_note
   where request_id=p_request_id
     and status='pending';

  insert into approval_log
    (approval_request_id, action, actor, note)
  values
    (p_request_id, 'reject', p_actor, p_note);
end;
$$;


--
-- Name: safe_request_approval(uuid, bigint, text, text); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.safe_request_approval(p_company_id uuid, p_order_id bigint, p_policy_id text, p_reason text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  if not approval.check_plan_limit(p_company_id) then
    raise exception 'plan_limit_exceeded';
  end if;

  insert into approval_request (
    request_id,
    company_id,
    order_id,
    policy_id,
    reason,
    status,
    detected_at
  ) values (
    gen_random_uuid()::text,
    p_company_id,
    p_order_id,
    p_policy_id,
    p_reason,
    'pending',
    now()
  );
end;
$$;


--
-- Name: set_policy_and_severity(); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.set_policy_and_severity() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  -- policy_id が未指定ならデフォルト
  if new.policy_id is null then
    new.policy_id := 'p_default';
  end if;

  -- severity が未指定なら policy_id から決定
  if new.severity is null then
    new.severity :=
      case
        when new.policy_id like '%external_impact%' then 'high'
        when new.policy_id like '%amount%'          then 'medium'
        else 'low'
      end;
  end if;

  return new;
end;
$$;


--
-- Name: touch_updated_at(); Type: FUNCTION; Schema: approval; Owner: -
--

CREATE FUNCTION approval.touch_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  new.updated_at := now();
  return new;
end; $$;


--
--

    LANGUAGE plpgsql
    AS $_$
DECLARE
  r record;
  v_trg_name text;
  v_sql text;
BEGIN
  FOR r IN
    SELECT table_schema, table_name
    WHERE is_enabled = true
      AND table_schema NOT IN ('pg_catalog','information_schema')
  LOOP

    -- 既存チェック
    IF EXISTS (
      SELECT 1
      FROM pg_trigger t
      JOIN pg_class c ON c.oid = t.tgrelid
      JOIN pg_namespace n ON n.oid = c.relnamespace
      WHERE t.tgname = v_trg_name
        AND n.nspname = r.table_schema
        AND c.relname = r.table_name
        AND NOT t.tgisinternal
    ) THEN
      CONTINUE;
    END IF;

    v_sql := format($f$
      CREATE TRIGGER %I
      AFTER INSERT OR UPDATE OR DELETE ON %I.%I
      FOR EACH ROW
    $f$, v_trg_name, r.table_schema, r.table_name);

    EXECUTE v_sql;
  END LOOP;
END;
$_$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
  SET
    status        = 'approved',
    decided_at    = now(),
    decided_by    = p_actor_id,
    decision_note = p_note
  WHERE request_id = p_request_id
    AND status = 'pending';

    approval_log_id,
    approval_request_id,
    action,
    actor,
    acted_at,
    note
  )
  VALUES (
    gen_random_uuid(),
    p_request_id,
    'approve',
    p_actor_id,
    now(),
    p_note
  );
END;
$$;


--
--

    LANGUAGE sql STABLE
    AS $$
  SELECT NULLIF(current_setting('request.jwt.claim.company_id', true), '')::uuid;
$$;


--
--

    LANGUAGE sql
    AS $$
  SELECT EXISTS (
    SELECT 1
    FROM jsonb_array_elements_text(COALESCE(p_changed,'[]'::jsonb)) ch(col)
      ON ac.col = ch.col
  );
$$;


--
--

    LANGUAGE sql
    AS $$
  SELECT COALESCE(
    (
      SELECT jsonb_agg(k)
      FROM (
        SELECT k
        FROM (
          SELECT jsonb_object_keys(COALESCE(after_row, '{}'::jsonb)) AS k
          UNION
          SELECT jsonb_object_keys(COALESCE(before_row,'{}'::jsonb)) AS k
        ) u
        WHERE COALESCE(before_row->u.k, 'null'::jsonb) IS DISTINCT FROM COALESCE(after_row->u.k, 'null'::jsonb)
      ) diff
    ),
    '[]'::jsonb
  );
$$;


--
--

    LANGUAGE sql
    AS $$
  SELECT CASE
    WHEN EXISTS (
      SELECT 1
      FROM information_schema.table_constraints tc
      JOIN information_schema.key_column_usage kcu
        ON kcu.constraint_name = tc.constraint_name
       AND kcu.table_schema = tc.table_schema
       AND kcu.table_name = tc.table_name
      WHERE tc.constraint_type = 'PRIMARY KEY'
        AND tc.table_schema = p_schema
        AND tc.table_name = p_table
    )
    THEN (
      SELECT jsonb_object_agg(kcu.column_name, p_row -> kcu.column_name)
      FROM information_schema.table_constraints tc
      JOIN information_schema.key_column_usage kcu
        ON kcu.constraint_name = tc.constraint_name
       AND kcu.table_schema = tc.table_schema
       AND kcu.table_name = tc.table_name
      WHERE tc.constraint_type = 'PRIMARY KEY'
        AND tc.table_schema = p_schema
        AND tc.table_name = p_table
    )
    ELSE NULL
  END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE v text;
BEGIN
  IF p_row ? 'company_id' THEN
    v := p_row->>'company_id';
    IF v IS NULL OR v = '' THEN
      RETURN NULL;
    END IF;
    RETURN v::uuid;
  END IF;
  RETURN NULL;
EXCEPTION WHEN others THEN
  RETURN NULL;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE v text;
BEGIN
  v := current_setting(p_key, true);
  IF v IS NULL OR v = '' THEN
    RETURN NULL;
  END IF;
  RETURN v::uuid;
EXCEPTION WHEN others THEN
  RETURN NULL;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
begin
  values (p_company_id, p_event_type, coalesce(p_severity,'info'), coalesce(p_actor,'system'), p_ref_id, coalesce(p_detail,'{}'::jsonb));
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
    begin
      values (new.request_id, 'ENQUEUE',
              jsonb_build_object('command_code', new.command_code, 'priority', new.priority, 'worker_tag', new.worker_tag),
              auth.uid());
      return new;
    end;
    $$;


--
--

    LANGUAGE plpgsql
    AS $$
    begin
      if new.status is distinct from old.status then
        values (
          new.request_id,
          case
            when new.status='RUNNING' then 'PICK'
            when new.status='DONE' then 'DONE'
            when new.status='FAILED' then 'FAILED'
            else 'ENQUEUE'
          end,
          jsonb_build_object('from', old.status, 'to', new.status, 'exit_code', new.exit_code),
          auth.uid()
        );
      end if;
      return new;
    end;
    $$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE
  v_level text;
  v_cols  jsonb;
  v_before jsonb;
  v_after  jsonb;
  v_changed jsonb;
  v_company uuid;
  v_req uuid;
  v_pk jsonb;
BEGIN
    INTO v_level, v_cols
  WHERE at.table_schema = TG_TABLE_SCHEMA
    AND at.table_name   = TG_TABLE_NAME
    AND at.is_enabled   = true
  LIMIT 1;

  IF v_level IS NULL OR v_level = 'NONE' THEN
    RETURN COALESCE(NEW, OLD);
  END IF;

  IF TG_OP = 'INSERT' THEN
    v_before := NULL;
    v_after  := to_jsonb(NEW);
  ELSIF TG_OP = 'UPDATE' THEN
    v_before := to_jsonb(OLD);
    v_after  := to_jsonb(NEW);
  ELSIF TG_OP = 'DELETE' THEN
    v_before := to_jsonb(OLD);
    v_after  := NULL;
  ELSE
    RETURN COALESCE(NEW, OLD);
  END IF;


  -- UPDATE で差分が無いならスキップ（無駄ログ防止）
  IF TG_OP = 'UPDATE' AND jsonb_array_length(COALESCE(v_changed,'[]'::jsonb)) = 0 THEN
    RETURN NEW;
  END IF;

  -- PARTIAL：対象カラムに関係ない変更ならスキップ
  IF v_level = 'PARTIAL' THEN
      RETURN COALESCE(NEW, OLD);
    END IF;
  END IF;


    company_id,
    table_schema,
    table_name,
    action,
    pk,
    row_before,
    row_after,
    changed_columns,
    actor,
    request_id
  )
  VALUES (
    v_company,
    TG_TABLE_SCHEMA,
    TG_TABLE_NAME,
    TG_OP,
    v_pk,
    v_before,
    v_after,
    v_changed,
    current_user,
    v_req
  );

  RETURN COALESCE(NEW, OLD);
END;
$$;


--
-- Name: approve_schema_change(uuid, text); Type: FUNCTION; Schema: ci; Owner: -
--

CREATE FUNCTION ci.approve_schema_change(p_request_id uuid, p_approved_by text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  UPDATE ci.schema_change_request
     SET status = 'approved',
         approved_by = p_approved_by,
         approved_at = now()
   WHERE request_id = p_request_id
     AND status = 'pending'
     AND review_status = 'ok';

  -- 監査（存在する場合のみ）
      (company_id, entity_type, entity_id, action, detail, performed_by, performed_at)
    VALUES
      (NULL, 'schema', p_request_id, 'approve',
       jsonb_build_object('by', p_approved_by),
       p_approved_by, now());
  END IF;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE
  d jsonb;
BEGIN
  -- review_status が変わった
  IF (TG_OP = 'UPDATE') AND (NEW.review_status IS DISTINCT FROM OLD.review_status) THEN
    d := jsonb_build_object(
      'schema_name', NEW.schema_name,
      'review_status', NEW.review_status,
      'review_summary', NEW.review_summary
    );
  END IF;

  -- status が変わった（approve/reject）
  IF (TG_OP = 'UPDATE') AND (NEW.status IS DISTINCT FROM OLD.status) THEN
    d := jsonb_build_object(
      'schema_name', NEW.schema_name,
      'status', NEW.status,
      'approved_by', NEW.approved_by,
      'diff_summary', NEW.diff_summary
    );
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: build_schema_review_prompt(text, text, text); Type: FUNCTION; Schema: ci; Owner: -
--

CREATE FUNCTION ci.build_schema_review_prompt(p_domain text, p_schema_name text, p_diff_summary text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
  prefix text;
BEGIN
  SELECT t.prompt_prefix
    INTO prefix
  FROM ci.schema_review_prompt_template t
  WHERE t.is_enabled = true
    AND t.domain = COALESCE(p_domain, t.domain)
    AND t.schema_name = p_schema_name
  ORDER BY (t.domain = p_domain) DESC, t.updated_at DESC
  LIMIT 1;

  IF prefix IS NULL THEN
    prefix := 'You are a strict reviewer for schema changes. Evaluate risk and compatibility.';
  END IF;

  RETURN concat(
    prefix, E'\n',
    '必ず JSON で返答する：{judgement:"ok|ng", reasons:[...], recommended_actions:[...]}', E'\n',
    '--- domain --- ', COALESCE(p_domain, 'unknown'), E'\n',
    '--- schema_name --- ', p_schema_name, E'\n',
    '--- diff_summary --- ', p_diff_summary
  );
END;
$$;


--
-- Name: enqueue_schema_ai_review(); Type: FUNCTION; Schema: ci; Owner: -
--

CREATE FUNCTION ci.enqueue_schema_ai_review() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  p text;
BEGIN
  p := ci.build_schema_review_prompt(NEW.domain, NEW.schema_name, NEW.diff_summary);

  INSERT INTO ci.schema_ai_review_job (request_id, prompt)
  VALUES (NEW.request_id, p)
  ON CONFLICT (request_id) DO NOTHING;

  RETURN NEW;
END;
$$;


--
-- Name: reject_schema_change(uuid, text, text); Type: FUNCTION; Schema: ci; Owner: -
--

CREATE FUNCTION ci.reject_schema_change(p_request_id uuid, p_rejected_by text, p_reason text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  UPDATE ci.schema_change_request
     SET status = 'rejected',
         approved_by = p_rejected_by,
         approved_at = now()
   WHERE request_id = p_request_id
     AND status = 'pending';

      (company_id, entity_type, entity_id, action, detail, performed_by, performed_at)
    VALUES
      (NULL, 'schema', p_request_id, 'reject',
       jsonb_build_object('by', p_rejected_by, 'reason', p_reason),
       p_rejected_by, now());
  END IF;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $_$
BEGIN
    EXECUTE $SQL$
      (company_id, entity_type, entity_id, action, detail, performed_by, performed_at)
      VALUES
      (NULL, 'schema', $1, $2, $3, 'system', now())
    $SQL$ USING p_entity_id, p_action, p_detail;
  END IF;
END;
$_$;


--
-- Name: assert_os_enabled(text); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.assert_os_enabled(p_schema text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    v_enabled text;
BEGIN
    -- system_control の存在確認
    PERFORM 1
    FROM information_schema.tables
    WHERE table_schema = p_schema
      AND table_name = 'system_control';

    IF NOT FOUND THEN
        RAISE EXCEPTION 'system_control not found for schema %', p_schema
        USING ERRCODE = 'P0001';
    END IF;

    -- os_enabled 取得
    EXECUTE format(
        'SELECT control_value FROM %I.system_control WHERE control_key = ''os_enabled''',
        p_schema
    )
    INTO v_enabled;

    -- 停止判定（fail-closed）
    IF v_enabled IS NULL OR v_enabled <> '1' THEN
        RAISE EXCEPTION 'OS % is disabled', p_schema
        USING ERRCODE = 'P0001';
    END IF;

END;
$$;


--
--

    LANGUAGE sql IMMUTABLE
    AS $$
  SELECT p_order_detail_id::text
$$;


--
--

    LANGUAGE sql IMMUTABLE
    AS $$
  SELECT p_order_id::text
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
DECLARE
  v_action text;
  v_entity_id text;
  v_detail jsonb;
BEGIN
  IF TG_OP = 'INSERT' THEN
    v_action := 'INSERT';
    v_entity_id := NEW.*::jsonb ->> (TG_TABLE_NAME || '_id');
    v_detail := jsonb_build_object(
      'after', to_jsonb(NEW)
    );

  ELSIF TG_OP = 'UPDATE' THEN
    v_action := 'UPDATE';
    v_entity_id := NEW.*::jsonb ->> (TG_TABLE_NAME || '_id');
    v_detail := jsonb_build_object(
      'before', to_jsonb(OLD),
      'after',  to_jsonb(NEW)
    );

  ELSIF TG_OP = 'DELETE' THEN
    v_action := 'DELETE';
    v_entity_id := OLD.*::jsonb ->> (TG_TABLE_NAME || '_id');
    v_detail := jsonb_build_object(
      'before', to_jsonb(OLD)
    );
  END IF;

    company_id,
    entity_type,
    entity_id,
    action,
    detail,
    performed_by,
    performed_at
  )
  VALUES (
    COALESCE(
      (NEW.*::jsonb ->> 'company_id')::uuid,
      (OLD.*::jsonb ->> 'company_id')::uuid
    ),
    TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME,
    v_entity_id,
    v_action,
    v_detail,
    auth.uid(),
    now()
  );

  RETURN NULL;
END;
$$;


--
--

    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
  v_base numeric := 1.0;
  v_col_count int := 0;
  v_size_factor numeric := 1.0;
  v_before jsonb;
  v_after jsonb;
BEGIN
  SELECT r.base_weight
  INTO v_base
  WHERE r.is_active
    AND r.action = p_action
    AND p_entity_type LIKE r.entity_type_like
    AND (r.company_id IS NULL OR r.company_id = p_company_id)
  ORDER BY (r.company_id IS NULL), r.priority
  LIMIT 1;

  v_before := COALESCE(p_detail->'before','{}'::jsonb);
  v_after  := COALESCE(p_detail->'after','{}'::jsonb);

  IF p_action = 'UPDATE' THEN
    SELECT count(*) INTO v_col_count
    FROM jsonb_object_keys(v_after) k
    WHERE (v_before->k) IS DISTINCT FROM (v_after->k);
  ELSE
    v_col_count := GREATEST(
      jsonb_object_length(v_before),
      jsonb_object_length(v_after)
    );
  END IF;

  v_size_factor :=
    1.0 + LEAST(5.0, octet_length(p_detail::text)::numeric / 2000.0);

  RETURN round(
    COALESCE(v_base,1.0)
    * (1.0 + 0.15 * v_col_count)
    * v_size_factor
  ,4);
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  r record;
BEGIN
  FOR r IN
    SELECT inhrelid::regclass AS partition_name
    FROM pg_inherits
    JOIN pg_class parent ON pg_inherits.inhparent = parent.oid
  LOOP
    IF r.partition_name::text <
              to_char(now() - p_keep_interval, 'YYYY_MM')) THEN
      EXECUTE format('DROP TABLE IF EXISTS %s', r.partition_name);
    END IF;
  END LOOP;
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  d date;
  d_start date;
  d_end date;
  part_name text;
BEGIN
  d_start := date_trunc('month', now())::date
             - make_interval(months => p_months_back);
  d_end   := date_trunc('month', now())::date
             + make_interval(months => p_months_ahead);

  d := d_start;

  WHILE d <= d_end LOOP

    IF to_regclass(format('core.%I', part_name)) IS NULL THEN
      EXECUTE format(
         FOR VALUES FROM (%L) TO (%L);',
        part_name,
        d,
        (d + interval '1 month')
      );
    END IF;

    d := (d + interval '1 month')::date;
  END LOOP;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
BEGIN
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
  ) VALUES (
    p_company_id,
    p_entity_type,
    p_entity_id,
    p_action,
    p_action_category,
    p_detail,
    p_performed_by,
    now()
  );
END;
$$;


--
-- Name: fn_jsonb_changed_pairs(jsonb, jsonb); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.fn_jsonb_changed_pairs(old_j jsonb, new_j jsonb) RETURNS jsonb
    LANGUAGE sql IMMUTABLE
    AS $$
  SELECT COALESCE(
    jsonb_object_agg(
      k,
      jsonb_build_object('before', v_old, 'after', v_new)
    ),
    '{}'::jsonb
  )
  FROM (
    SELECT
      COALESCE(n.key, o.key) AS k,
      o.value AS v_old,
      n.value AS v_new
    FROM jsonb_each(COALESCE(old_j,'{}')) o
    FULL JOIN jsonb_each(COALESCE(new_j,'{}')) n
      ON n.key = o.key
  ) s
  WHERE v_old IS DISTINCT FROM v_new
$$;


--
-- Name: fn_jsonb_diff(jsonb, jsonb); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.fn_jsonb_diff(old_j jsonb, new_j jsonb) RETURNS jsonb
    LANGUAGE sql IMMUTABLE
    AS $$
  SELECT COALESCE(
    jsonb_object_agg(k, v_new),
    '{}'::jsonb
  )
  FROM (
    SELECT
      COALESCE(n.key, o.key) AS k,
      o.value AS v_old,
      n.value AS v_new
    FROM jsonb_each(COALESCE(old_j,'{}')) o
    FULL JOIN jsonb_each(COALESCE(new_j,'{}')) n
      ON n.key = o.key
  ) s
  WHERE v_old IS DISTINCT FROM v_new
$$;


--
-- Name: fn_log_read_event(uuid, text, text, jsonb); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.fn_log_read_event(p_company_id uuid, p_entity_type text, p_entity_id text, p_context jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
    p_company_id,
    p_entity_type,
    p_entity_id,
    'SELECT',
    'READ',
    COALESCE(p_context, '{}'::jsonb),
    auth.uid()
  );
END;
$$;


--
-- Name: fn_resolve_entity_ref(text, text); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.fn_resolve_entity_ref(p_entity_type text, p_entity_id text) RETURNS TABLE(schema_name text, table_name text, pk_value text)
    LANGUAGE plpgsql
    AS $$
BEGIN
  schema_name := split_part(p_entity_type, '.', 1);
  table_name  := split_part(p_entity_type, '.', 2);
  pk_value    := p_entity_id;
  RETURN NEXT;
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $_$
DECLARE
  r record;
  part_month date;
  cutoff date;
BEGIN
  cutoff :=
    (date_trunc('month', now())::date
     - (p_keep_months || ' months')::interval)::date;

  FOR r IN
    SELECT relname
    FROM pg_class c
    JOIN pg_namespace n ON n.oid = c.relnamespace
    WHERE n.nspname = 'core'
      AND c.relkind = 'r'
  LOOP
    part_month := to_date(substr(r.relname, 12, 7), 'YYYY_MM');

    IF part_month < cutoff THEN
      EXECUTE format('DROP TABLE IF EXISTS core.%I;', r.relname);
    END IF;
  END LOOP;
END;
$_$;


--
-- Name: fn_validate_reason_code(text, text); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.fn_validate_reason_code(p_reason_code text, p_op text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF p_reason_code IS NULL THEN
    RAISE EXCEPTION 'reason_code is required';
  END IF;

  IF NOT EXISTS (
    SELECT 1
    FROM core.reason_code_master r
    WHERE r.reason_code = p_reason_code
      AND r.is_active
      AND p_op = ANY (r.target_ops)
      AND CURRENT_DATE BETWEEN r.valid_from
                          AND COALESCE(r.valid_to, CURRENT_DATE)
  ) THEN
    RAISE EXCEPTION
      'invalid reason_code: %, operation: %',
      p_reason_code, p_op;
  END IF;
END;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
DECLARE
  v_company_id uuid;
  v_entity_type text;
  v_entity_id text;
  v_detail jsonb;
  j_new jsonb;
  j_old jsonb;
BEGIN
  -- ============================================================
  -- ★ ガード：監査テーブル自身は監査しない（再帰防止）
  -- ============================================================
    RETURN COALESCE(NEW, OLD);
  END IF;

  j_new := to_jsonb(NEW);
  j_old := to_jsonb(OLD);

  v_company_id := COALESCE(
    (j_new ->> 'company_id')::uuid,
    (j_old ->> 'company_id')::uuid
  );

  v_entity_type := TG_TABLE_NAME;

  v_entity_id := COALESCE(
    j_new ->> 'id',
    j_new ->> 'approval_id',
    j_new ->> 'approval_request_id',
    j_new ->> 'notification_id',
    j_old ->> 'id',
    j_old ->> 'approval_id',
    j_old ->> 'approval_request_id',
    j_old ->> 'notification_id',
    TG_TABLE_NAME || ':' || now()::text
  );

  v_detail := jsonb_build_object(
    'op', TG_OP,
    'table', TG_TABLE_NAME
  );

    v_company_id,
    v_entity_type,
    v_entity_id,
    TG_OP,
    'WRITE',   -- CHECK 制約準拠
    v_detail,
    auth.uid()
  );

  RETURN COALESCE(NEW, OLD);
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_company_id uuid;
  v_detail jsonb;
BEGIN
  IF TG_OP = 'INSERT' THEN
    v_company_id := COALESCE(NEW.company_id, public.my_company_id());
    v_detail := jsonb_build_object('after', to_jsonb(NEW));

  ELSIF TG_OP = 'UPDATE' THEN
    v_company_id := COALESCE(NEW.company_id, OLD.company_id, public.my_company_id());
    v_detail := core.fn_jsonb_changed_pairs(to_jsonb(OLD), to_jsonb(NEW));
    IF v_detail = '{}'::jsonb THEN
      RETURN NEW;
    END IF;

  ELSE
    v_company_id := COALESCE(OLD.company_id, public.my_company_id());
    v_detail := jsonb_build_object('before', to_jsonb(OLD));
  END IF;

    v_company_id,
    TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME,
    '',
    TG_OP,
    'WRITE',
    v_detail,
    auth.uid()
  );

  RETURN COALESCE(NEW, OLD);
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_company_id uuid;
  v_detail jsonb;
  v_entity_id text := '';
BEGIN
  -- entity_id をテーブル別に決める（代表テーブルのみ）
  IF TG_TABLE_SCHEMA = 'sales' AND TG_TABLE_NAME = 'order_header' THEN
    IF TG_OP = 'DELETE' THEN
    ELSE
    END IF;

  ELSIF TG_TABLE_SCHEMA = 'sales' AND TG_TABLE_NAME = 'order_detail' THEN
    IF TG_OP = 'DELETE' THEN
    ELSE
    END IF;
  END IF;

  IF TG_OP = 'INSERT' THEN
    v_company_id := COALESCE(NEW.company_id, public.my_company_id());
    v_detail := jsonb_build_object('after', to_jsonb(NEW));

  ELSIF TG_OP = 'UPDATE' THEN
    v_company_id := COALESCE(NEW.company_id, OLD.company_id, public.my_company_id());
    v_detail := core.fn_jsonb_changed_pairs(to_jsonb(OLD), to_jsonb(NEW));
    IF v_detail = '{}'::jsonb THEN
      RETURN NEW;
    END IF;

  ELSE
    v_company_id := COALESCE(OLD.company_id, public.my_company_id());
    v_detail := jsonb_build_object('before', to_jsonb(OLD));
  END IF;

    v_company_id,
    TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME,
    v_entity_id,
    TG_OP,
    'WRITE',
    v_detail,
    auth.uid()
  );

  RETURN COALESCE(NEW, OLD);
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_company_id uuid;
  v_detail jsonb;
BEGIN
  SELECT COALESCE(company_id, public.my_company_id())
    INTO v_company_id
    FROM new_rows LIMIT 1;

  v_detail := jsonb_build_object(
    'before', (SELECT jsonb_agg(to_jsonb(t)) FROM old_rows t),
    'after',  (SELECT jsonb_agg(to_jsonb(t)) FROM new_rows t)
  );

    v_company_id,
    TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME,
    '',
    TG_OP || '_STMT',
    'WRITE',
    v_detail,
    auth.uid()
  );

  RETURN NULL;
END;
$$;


--
-- Name: trg_require_reason_code(); Type: FUNCTION; Schema: core; Owner: -
--

CREATE FUNCTION core.trg_require_reason_code() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_reason text;
BEGIN
  IF TG_OP IN ('UPDATE','DELETE') THEN
    v_reason := current_setting('app.reason_code', true);
    PERFORM core.fn_validate_reason_code(v_reason, TG_OP);
  END IF;

  RETURN COALESCE(NEW, OLD);
END;
$$;


--
-- Name: approve_notification(bigint, text); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.approve_notification(p_approval_id bigint, p_decided_by text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_nid bigint;
BEGIN
  SELECT notification_id INTO v_nid
  FROM governance.approval_request
  WHERE approval_id=p_approval_id;

  IF v_nid IS NULL THEN
    RAISE EXCEPTION 'approval not found';
  END IF;

  UPDATE governance.approval_request
  SET status='approved', decided_at=now(), decided_by=p_decided_by
  WHERE approval_id=p_approval_id AND status='pending';

  UPDATE ai.ai_notification_event
  SET status='pending', requires_approval=false
  WHERE notification_id=v_nid AND status='pending_approval';
END;
$$;


--
-- Name: auto_approve_and_enqueue(integer); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.auto_approve_and_enqueue(limit_n integer DEFAULT 5) RETURNS integer
    LANGUAGE plpgsql
    AS $_$
DECLARE
  v_mode text;
  v_min_conf numeric;
  v_max_risk numeric;
  v_need_dryrun boolean;
  v_cnt int := 0;

  has_sql_text boolean;
  has_apply_sql boolean;
  sql_col text;
BEGIN
  SELECT autonomy_mode, min_confidence, max_risk_score, require_dryrun_ok
    INTO v_mode, v_min_conf, v_max_risk, v_need_dryrun
  FROM governance.get_autonomy();

  IF v_mode IS DISTINCT FROM 'auto' THEN
    RETURN 0;
  END IF;

  IF to_regclass('governance.policy_approval_queue') IS NULL THEN
    RETURN 0;
  END IF;

  SELECT EXISTS(
    SELECT 1 FROM information_schema.columns
     WHERE table_schema='governance' AND table_name='policy_approval_queue' AND column_name='sql_text'
  ) INTO has_sql_text;

  SELECT EXISTS(
    SELECT 1 FROM information_schema.columns
     WHERE table_schema='governance' AND table_name='policy_approval_queue' AND column_name='apply_sql'
  ) INTO has_apply_sql;

  IF has_sql_text THEN
    sql_col := 'sql_text';
  ELSIF has_apply_sql THEN
    sql_col := 'apply_sql';
  ELSE
    -- 実SQL列が無いなら自動処理できない
    RETURN 0;
  END IF;

  -- pending のうち条件を満たすものを limited に処理
  EXECUTE format($q$
    WITH picked AS (
      SELECT approval_id, title, %1$I AS sql_text, confidence, risk_score, dryrun_status, created_at
      FROM governance.policy_approval_queue
      WHERE status = 'pending'
        AND confidence >= $1
        AND risk_score <= $2
        AND (NOT $3 OR coalesce(dryrun_status,'') IN ('ok','passed','pass'))
      ORDER BY created_at
      FOR UPDATE SKIP LOCKED
      LIMIT $4
    ),
    upd AS (
      UPDATE governance.policy_approval_queue q
        SET status='approved'
      FROM picked p
      WHERE q.approval_id = p.approval_id
      RETURNING p.approval_id, p.title, p.sql_text
    )
    INSERT INTO governance.policy_apply_queue(title, sql_text, source_policy_change_id)
      SELECT title, sql_text, NULL
      FROM upd
    RETURNING 1
  $q$, sql_col)
  USING v_min_conf, v_max_risk, v_need_dryrun, limit_n;

  GET DIAGNOSTICS v_cnt = ROW_COUNT;
  RETURN v_cnt;
END $_$;


--
-- Name: get_autonomy(); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.get_autonomy() RETURNS TABLE(autonomy_mode text, min_confidence numeric, max_risk_score numeric, require_dryrun_ok boolean)
    LANGUAGE sql STABLE
    AS $$
  SELECT
    (SELECT autonomy_mode FROM governance.autonomy_config ORDER BY updated_at DESC LIMIT 1),
    (SELECT min_confidence FROM governance.autonomy_config ORDER BY updated_at DESC LIMIT 1),
    (SELECT max_risk_score FROM governance.autonomy_config ORDER BY updated_at DESC LIMIT 1),
    (SELECT require_dryrun_ok FROM governance.autonomy_config ORDER BY updated_at DESC LIMIT 1)
$$;


--
-- Name: is_frozen(); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.is_frozen() RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  SELECT coalesce((SELECT enabled FROM governance.freeze_state ORDER BY updated_at DESC LIMIT 1), false);
$$;


--
-- Name: refresh_autonomy_thresholds(integer); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.refresh_autonomy_thresholds(window_n integer DEFAULT 50) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  before_min numeric;
  before_risk numeric;
  after_min numeric;
  after_risk numeric;
  applied_n int;
  failed_n int;
BEGIN
  SELECT min_confidence, max_risk_score INTO before_min, before_risk
  FROM governance.autonomy_config ORDER BY updated_at DESC LIMIT 1;

  SELECT
    count(*) FILTER (WHERE status='applied'),
    count(*) FILTER (WHERE status='rejected')
  INTO applied_n, failed_n
  FROM (
    SELECT status
    FROM governance.policy_apply_queue
    WHERE status IN ('applied','rejected')
    ORDER BY requested_at DESC
    LIMIT window_n
  ) s;

  -- 失敗が多いほど厳しく、成功が続けば緩める（ただし緩め過ぎない）
  after_min := before_min;
  after_risk := before_risk;

  IF failed_n >= 5 THEN
    after_min := LEAST(0.990, before_min + 0.020);
    after_risk := GREATEST(0.050, before_risk - 0.050);
  ELSIF failed_n = 0 AND applied_n >= 20 THEN
    after_min := GREATEST(0.800, before_min - 0.010);
    after_risk := LEAST(1.000, before_risk + 0.020);
  END IF;

  IF after_min IS DISTINCT FROM before_min OR after_risk IS DISTINCT FROM before_risk THEN
    UPDATE governance.autonomy_config
      SET min_confidence=after_min,
          max_risk_score=after_risk,
          updated_at=now();
    INSERT INTO governance.autonomy_tuning_log(
      before_min_conf, before_max_risk, after_min_conf, after_max_risk,
      window_applied, window_failed, note
    ) VALUES (
      before_min, before_risk, after_min, after_risk,
      applied_n, failed_n,
      'auto-tune by last window'
    );
  END IF;
END $$;


--
-- Name: reject_notification(bigint, text, text); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.reject_notification(p_approval_id bigint, p_decided_by text DEFAULT NULL::text, p_reason text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_nid bigint;
BEGIN
  SELECT notification_id INTO v_nid
  FROM governance.approval_request
  WHERE approval_id=p_approval_id;

  IF v_nid IS NULL THEN
    RAISE EXCEPTION 'approval not found';
  END IF;

  UPDATE governance.approval_request
  SET status='rejected', decided_at=now(), decided_by=p_decided_by, reason=p_reason
  WHERE approval_id=p_approval_id AND status='pending';

  UPDATE ai.ai_notification_event
  SET status='rejected', last_error='rejected'
  WHERE notification_id=v_nid AND status='pending_approval';
END;
$$;


--
-- Name: release_lock(text, text); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.release_lock(p_lock_key text, p_holder text) RETURNS void
    LANGUAGE sql
    AS $$
  DELETE FROM governance.execution_lock WHERE lock_key=p_lock_key AND holder=p_holder;
$$;


--
-- Name: risk_score(text); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.risk_score(p_sql text) RETURNS numeric
    LANGUAGE plpgsql
    AS $$
DECLARE
  s text := lower(coalesce(p_sql,''));
  score numeric := 0.000;
BEGIN
  -- very rough heuristic
  IF s ~ '\bdrop\b' THEN score := greatest(score, 0.950); END IF;
  IF s ~ '\balter\s+table\b' THEN score := greatest(score, 0.700); END IF;
  IF s ~ '\bcreate\s+index\b' THEN score := greatest(score, 0.450); END IF;
  IF s ~ '\btruncate\b' THEN score := greatest(score, 0.950); END IF;
  IF s ~ '\bdelete\b' THEN score := greatest(score, 0.650); END IF;
  IF s ~ '\bupdate\b' THEN score := greatest(score, 0.550); END IF;
  IF s ~ '\binsert\b' THEN score := greatest(score, 0.350); END IF;
  IF s ~ '\bgrant\b|\brevoke\b|\bcreate\s+policy\b|\balter\s+policy\b|\bdrop\s+policy\b' THEN
    score := greatest(score, 0.600);
  END IF;
  IF s ~ '\bcreate\s+table\b' THEN score := greatest(score, 0.500); END IF;
  IF s ~ '\bselect\b' AND score < 0.200 THEN score := greatest(score, 0.100); END IF;
  RETURN score;
END $$;


--
-- Name: try_acquire_lock(text, text, integer); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.try_acquire_lock(p_lock_key text, p_holder text, p_ttl_sec integer DEFAULT 60) RETURNS boolean
    LANGUAGE plpgsql
    AS $$
BEGIN
  -- purge expired lock
  DELETE FROM governance.execution_lock
   WHERE lock_key = p_lock_key
     AND acquired_at + make_interval(secs => ttl_sec) < now();

  -- try insert
  INSERT INTO governance.execution_lock(lock_key, holder, acquired_at, ttl_sec)
  VALUES (p_lock_key, p_holder, now(), greatest(p_ttl_sec, 5))
  ON CONFLICT (lock_key) DO NOTHING;

  RETURN EXISTS (SELECT 1 FROM governance.execution_lock WHERE lock_key=p_lock_key AND holder=p_holder);
END $$;


--
-- Name: try_dryrun_explain(text); Type: FUNCTION; Schema: governance; Owner: -
--

CREATE FUNCTION governance.try_dryrun_explain(p_sql text) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
DECLARE
  s text := ltrim(coalesce(p_sql,''));
  head text := lower(coalesce(substring(s from '^[a-zA-Z]+'), ''));
  v_plan json;
BEGIN
  IF head IN ('select','insert','update','delete') THEN
    BEGIN
      EXECUTE 'EXPLAIN (FORMAT JSON) ' || p_sql INTO v_plan;
      RETURN jsonb_build_object('status','ok','plan', to_jsonb(v_plan));
    EXCEPTION WHEN OTHERS THEN
      RETURN jsonb_build_object('status','failed','error', SQLERRM);
    END;
  ELSE
    RETURN jsonb_build_object('status','skipped','reason','ddl_or_unknown');
  END IF;
END $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_to   timestamptz := date_trunc('hour', now());
  v_from timestamptz := v_to - p_range;
  v_company_id uuid := public.my_company_id();
BEGIN
  VALUES (v_company_id, v_from, v_to);
END;
$$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_company_id uuid := my_company_id();
BEGIN
  SELECT
    p_endpoint_id,
    v_company_id,
  WHERE at.company_id = v_company_id
    AND at.performed_at >= p_from
    AND at.performed_at <  p_to
END;
$$;


--
-- Name: fn_enqueue_siem_recent(bigint, integer); Type: FUNCTION; Schema: integration; Owner: -
--

CREATE FUNCTION integration.fn_enqueue_siem_recent(p_endpoint_id bigint, p_minutes integer DEFAULT 15) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_to   timestamptz := date_trunc('minute', now());
  v_from timestamptz := v_to - make_interval(mins => p_minutes);
BEGIN
END;
$$;


--
-- Name: fn_siem_mark_failed(bigint, text); Type: FUNCTION; Schema: integration; Owner: -
--

CREATE FUNCTION integration.fn_siem_mark_failed(p_delivery_id bigint, p_error text) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    AS $$
  UPDATE integration.siem_delivery_queue
  SET status='FAILED',
      retry_count = retry_count + 1,
      last_error = left(p_error, 2000)
  WHERE delivery_id = p_delivery_id;
$$;


--
-- Name: fn_siem_mark_sent(bigint); Type: FUNCTION; Schema: integration; Owner: -
--

CREATE FUNCTION integration.fn_siem_mark_sent(p_delivery_id bigint) RETURNS void
    LANGUAGE sql SECURITY DEFINER
    AS $$
  UPDATE integration.siem_delivery_queue
  SET status='SENT', sent_at=now(), last_error=NULL
  WHERE delivery_id = p_delivery_id;
$$;


--
-- Name: set_updated_at(); Type: FUNCTION; Schema: integration; Owner: -
--

CREATE FUNCTION integration.set_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  new.updated_at = now();
  return new;
end;
$$;


--
-- Name: is_feature_enabled(uuid, text); Type: FUNCTION; Schema: licensing; Owner: -
--

CREATE FUNCTION licensing.is_feature_enabled(p_company_id uuid, p_feature_key text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  select coalesce((
    select cf.enabled
    from licensing.company_feature cf
    join licensing.feature_master fm on fm.feature_key = cf.feature_key
    where cf.company_id = p_company_id
      and cf.feature_key = p_feature_key
      and fm.is_active = true
      and (cf.starts_at is null or cf.starts_at <= now())
      and (cf.ends_at   is null or cf.ends_at   >  now())
    limit 1
  ), false);
$$;


--
-- Name: add_item_image(text, bigint, bigint, boolean, integer); Type: FUNCTION; Schema: media; Owner: -
--

CREATE FUNCTION media.add_item_image(p_item_entity_table text, p_item_id bigint, p_asset_id bigint, p_is_primary boolean DEFAULT false, p_sort_order integer DEFAULT 1) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  if coalesce(p_is_primary,false) then
    perform media.unset_primary(p_item_entity_table, p_item_id, 'ITEM_IMAGE');
  end if;

  perform media.link_asset(
    p_asset_id,
    p_item_entity_table,
    p_item_id,
    'ITEM_IMAGE',
    coalesce(p_is_primary,false),
    coalesce(p_sort_order,1)
  );
end;
$$;


--
-- Name: link_asset(bigint, text, bigint, text, boolean, integer); Type: FUNCTION; Schema: media; Owner: -
--

    LANGUAGE plpgsql
    AS $$
begin
    set is_primary = excluded.is_primary,
        sort_order = excluded.sort_order;
end;
$$;


--
-- Name: unset_primary(text, bigint, text); Type: FUNCTION; Schema: media; Owner: -
--

    LANGUAGE plpgsql
    AS $$
begin
  update media.asset_link
     set is_primary = false
   where entity_table = p_entity_table
     and entity_id   = p_entity_id
     and is_primary  = true;
end;
$$;


--
-- Name: rpc_decide_approval(uuid, bigint, text, text, text, jsonb); Type: FUNCTION; Schema: notify; Owner: -
--

CREATE FUNCTION notify.rpc_decide_approval(p_company_id uuid, p_approval_request_id bigint, p_line_user_id text, p_action text, p_note text DEFAULT NULL::text, p_payload jsonb DEFAULT '{}'::jsonb) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
declare
  v_new_status text;
begin
  if p_action not in ('approve','reject') then
    raise exception 'invalid action: %', p_action;
  end if;

  v_new_status := case
    when p_action='approve' then 'approved'
    else 'rejected'
  end;

  update notify.approval_request
     set status = v_new_status,
         decided_by_line_user_id = p_line_user_id,
         decided_at = now(),
         decision_note = p_note
   where approval_request_id = p_approval_request_id
     and company_id = p_company_id
     and status = 'pending';

  if not found then
    return jsonb_build_object('ok', false, 'reason', 'not_pending');
  end if;

  insert into notify.approval_action_log(
    company_id, approval_request_id, line_user_id, action, payload
  ) values (
    p_company_id, p_approval_request_id, p_line_user_id, p_action,
    coalesce(p_payload,'{}'::jsonb)
  );

    company_id, actor_line_user_id, actor, action,
    entity_type, entity_id, detail
  ) values (
    p_company_id, p_line_user_id, 'user', p_action,
    'approval_request', p_approval_request_id::text,
    jsonb_build_object('note', p_note)
  );

  return jsonb_build_object('ok', true, 'status', v_new_status);
end$$;


--
-- Name: rpc_mark_ai_event_notified(uuid, bigint); Type: FUNCTION; Schema: notify; Owner: -
--

CREATE FUNCTION notify.rpc_mark_ai_event_notified(p_company_id uuid, p_ai_event_id bigint) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
begin
  update notify.ai_event
     set status = 'notified'
   where ai_event_id = p_ai_event_id
     and company_id = p_company_id
     and status = 'open';

  if not found then
    return jsonb_build_object('ok', false, 'reason', 'not_open');
  end if;

  return jsonb_build_object('ok', true);
end$$;


--
-- Name: rpc_register_line_user(uuid, text, text); Type: FUNCTION; Schema: notify; Owner: -
--

CREATE FUNCTION notify.rpc_register_line_user(p_company_id uuid, p_route_key text, p_line_user_id text) RETURNS jsonb
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
begin
  insert into notify.notification_route(
    company_id, route_key, line_user_id, is_active
  ) values (
    p_company_id, p_route_key, p_line_user_id, true
  )
  on conflict (company_id, route_key, line_user_id)
  do update set is_active = true;

    company_id, actor_line_user_id, actor, action,
    entity_type, entity_id, detail
  ) values (
    p_company_id, p_line_user_id, 'user', 'route_register',
    'route', p_route_key,
    jsonb_build_object('line_user_id', p_line_user_id)
  );

  return jsonb_build_object('ok', true);
end$$;


--
-- Name: add_shipping_package_photo(bigint, bigint, boolean, integer); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.add_shipping_package_photo(p_shipping_id bigint, p_asset_id bigint, p_is_primary boolean DEFAULT false, p_sort_order integer DEFAULT 1) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  if coalesce(p_is_primary,false) then
    perform media.unset_primary('sales.shipping_header', p_shipping_id, 'PACKAGE_PHOTO');
  end if;

  perform media.link_asset(
    p_asset_id,
    'sales.shipping_header',
    p_shipping_id,
    'PACKAGE_PHOTO',
    coalesce(p_is_primary,false),
    coalesce(p_sort_order,1)
  );
end;
$$;


--
-- Name: cancel_job(bigint, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.cancel_job(p_job_id bigint, p_reason text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update ops.ops_job_queue
     set status = 'CANCELLED',
         last_error = coalesce(p_reason, last_error),
         locked_at = null,
         locked_by = null
   where job_id = p_job_id;

  insert into ops.ops_job_result(job_id, result_status, result)
  values (p_job_id, 'CANCELLED', jsonb_build_object('reason', p_reason));
end;
$$;


--
-- Name: complete_job(bigint, jsonb); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.complete_job(p_job_id bigint, p_result jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO ops.ops_job_result (
    job_id,
    result_payload,
    status,
    created_at
  )
  VALUES (
    p_job_id,
    p_result,
    'SUCCESS',
    now()
  );

  UPDATE ops.ops_job_queue
     SET status      = 'SUCCESS',
         finished_at = now()
   WHERE job_id = p_job_id;
END;
$$;


--
-- Name: complete_job(bigint, text, jsonb); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.complete_job(p_job_id bigint, p_result_status text, p_result_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
declare
  v_job ops.ops_job_queue%rowtype;
begin
  select * into v_job
    from ops.ops_job_queue
   where job_id = p_job_id
   for update;

  if not found then
    raise exception 'job_id % not found', p_job_id;
  end if;

  insert into ops.ops_job_result(job_id, result_status, result_detail, completed_at)
  values (p_job_id, p_result_status, coalesce(p_result_detail,'{}'::jsonb), now())
  on conflict (job_id) do update
    set result_status = excluded.result_status,
        result_detail = excluded.result_detail,
        completed_at  = excluded.completed_at;

  update ops.ops_job_queue
     set status = p_result_status,
         locked_at = null,
         updated_at = now()
   where job_id = p_job_id;
end;
$$;


--
-- Name: complete_notification(bigint, boolean, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.complete_notification(p_outbox_id bigint, p_ok boolean, p_error text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  if coalesce(p_ok,false) then
    update ops.notification_outbox
       set status='SENT',
           sent_at=now(),
           last_error=null
     where outbox_id=p_outbox_id;
  else
    update ops.notification_outbox
       set status='PENDING',
           retry_count=retry_count+1,
           last_error=left(coalesce(p_error,'unknown'), 2000)
     where outbox_id=p_outbox_id;
    -- 失敗が上限に達したら FAILED に固定
    update ops.notification_outbox
       set status='FAILED'
     where outbox_id=p_outbox_id
       and retry_count >= max_retry;
  end if;
end;
$$;


--
-- Name: dequeue_jobs(text, integer); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.dequeue_jobs(p_worker text, p_limit integer DEFAULT 1) RETURNS TABLE(job_id bigint, job_type text, payload jsonb, attempts integer, max_attempts integer)
    LANGUAGE plpgsql
    AS $$
begin
  return query
  with picked as (
    select q.job_id
    from ops.ops_job_queue q
    where q.status = 'PENDING'
      and q.run_after <= now()
      and q.locked_at is null
    order by q.priority asc, q.job_id asc
    for update skip locked
    limit greatest(p_limit, 1)
  )
  update ops.ops_job_queue q
     set status   = 'RUNNING',
         locked_at = now(),
         locked_by = p_worker
    from picked
   where q.job_id = picked.job_id
  returning q.job_id, q.job_type, q.payload, q.attempts, q.max_attempts;
end;
$$;


--
-- Name: dequeue_ops_job(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.dequeue_ops_job() RETURNS TABLE(job_id bigint, job_type text, function_code text, payload jsonb)
    LANGUAGE sql
    AS $$
  update ops.ops_job_queue
     set locked_at = now()
   where job_id = (
     select job_id
       from ops.ops_job_queue
      where locked_at is null
      order by created_at
      limit 1
      for update skip locked
   )
   returning job_id, job_type, function_code, payload;
$$;


--
-- Name: enqueue_business_approval(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_business_approval() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  need_approval boolean := false;
  th numeric;
BEGIN
  SELECT threshold_amount
    INTO th
  FROM ops.approval_rule
  WHERE domain = NEW.domain
    AND event_type = NEW.event_type
    AND is_enabled = true;

  IF th IS NULL THEN
    need_approval := true;
  ELSIF NEW.amount IS NOT NULL AND NEW.amount >= th THEN
    need_approval := true;
  END IF;

  IF need_approval THEN
    INSERT INTO ci.schema_change_request
      (domain, schema_name, diff_summary, requested_by)
    VALUES
      (NEW.domain,
       NEW.entity_type,
       jsonb_build_object(
         'entity_id', NEW.entity_id,
         'event_type', NEW.event_type,
         'amount', NEW.amount
       )::text,
       NEW.created_by);
  END IF;

  RETURN NEW;
END;
$$;


--
-- Name: enqueue_generate_pdf(text, text, text, bigint, jsonb, integer); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_generate_pdf(p_function_code text, p_document_type_code text, p_business_table text, p_business_id bigint, p_payload jsonb DEFAULT '{}'::jsonb, p_priority integer DEFAULT 100) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_job_id bigint;
BEGIN
  INSERT INTO ops.ops_job_queue(
    job_type, function_code, document_type_code,
    business_table, business_id,
    status, payload, priority, retry_count, max_retry,
    created_at
  )
  VALUES (
    'GENERATE_PDF', p_function_code, p_document_type_code,
    p_business_table, p_business_id,
    'PENDING', COALESCE(p_payload,'{}'::jsonb), COALESCE(p_priority,100), 0, 3,
    now()
  )
  RETURNING job_id INTO v_job_id;

  RETURN v_job_id;
END;
$$;


--
-- Name: enqueue_job(text, jsonb, timestamp with time zone, integer, integer, uuid); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_job(p_job_type text, p_payload jsonb DEFAULT '{}'::jsonb, p_run_after timestamp with time zone DEFAULT now(), p_priority integer DEFAULT 100, p_max_attempts integer DEFAULT 3, p_created_by uuid DEFAULT auth.uid()) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  v_job_id bigint;
begin
  insert into ops.ops_job_queue(job_type, payload, run_after, priority, max_attempts, created_by)
  values (p_job_type, coalesce(p_payload,'{}'::jsonb), coalesce(p_run_after, now()), coalesce(p_priority,100), coalesce(p_max_attempts,3), p_created_by)
  returning job_id into v_job_id;

  return v_job_id;
end;
$$;


--
-- Name: enqueue_job(text, text, text, text, bigint, jsonb, integer); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_job(p_job_type text, p_function_code text, p_document_type_code text, p_business_table text, p_business_id bigint, p_payload jsonb DEFAULT '{}'::jsonb, p_priority integer DEFAULT 100) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  v_job_id bigint;
begin
  insert into ops.ops_job_queue(
    job_type,
    function_code,
    document_type_code,
    business_table,
    business_id,
    status,
    payload,
    priority,
    retry_count,
    max_retry,
    locked_at,
    picked_at,
    last_error,
    updated_at
  ) values (
    p_job_type,
    p_function_code,
    p_document_type_code,
    p_business_table,
    p_business_id,
    'PENDING',
    coalesce(p_payload, '{}'::jsonb),
    coalesce(p_priority, 100),
    0,
    3,
    null,
    null,
    null,
    now()
  )
  returning job_id into v_job_id;

  return v_job_id;
end;
$$;


--
-- Name: enqueue_line_notify(uuid, text, text, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_line_notify(p_company_id uuid, p_title text, p_body text, p_severity text DEFAULT 'info'::text) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare v_id bigint;
begin
  insert into ops.notify_queue(company_id, channel, title, body, severity, status, next_retry_at)
  values (p_company_id, 'line', coalesce(p_title,''), coalesce(p_body,''), coalesce(p_severity,'info'), 'queued', now())
  returning notify_id into v_id;
  return v_id;
end;
$$;


--
-- Name: enqueue_notification(uuid, text, text, jsonb); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_notification(p_company_id uuid, p_channel text, p_destination text, p_payload jsonb) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare v_id bigint;
begin
  insert into ops.notification_outbox(company_id, channel, destination, payload, status)
  values (p_company_id, p_channel, p_destination, p_payload, 'queued')
  returning outbox_id into v_id;
  return v_id;
end;
$$;


--
-- Name: enqueue_notification(text, text, text, jsonb, timestamp with time zone, uuid); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_notification(p_channel_code text, p_destination text, p_message text, p_payload jsonb DEFAULT '{}'::jsonb, p_run_after timestamp with time zone DEFAULT now(), p_created_by uuid DEFAULT auth.uid()) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  v_id bigint;
begin
  insert into ops.notification_outbox(channel_code, destination, message, payload, run_after, created_by)
  values (p_channel_code, p_destination, p_message, coalesce(p_payload,'{}'::jsonb), coalesce(p_run_after, now()), p_created_by)
  returning notification_id into v_id;
  return v_id;
end;
$$;


--
-- Name: enqueue_notify_job_for_failed_job(bigint); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_notify_job_for_failed_job(p_job_id bigint) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  v_payload jsonb;
begin
  select jsonb_build_object(
    'job_id', q.job_id,
    'job_type', q.job_type,
    'attempts', q.attempts,
    'max_attempts', q.max_attempts,
    'last_error', q.last_error
  ) into v_payload
  from ops.ops_job_queue q
  where q.job_id = p_job_id;

  return ops.enqueue_job('NOTIFY', v_payload, now(), 10, 3, auth.uid());
end;
$$;


--
-- Name: enqueue_ops_job(text, text, text, text, bigint); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_ops_job(p_job_type text, p_function_code text, p_document_type_code text, p_business_table text, p_business_id bigint) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  jid bigint;
  ikey text;
begin
  ikey := p_job_type || ':' || p_business_table || ':' || p_business_id;

  -- 冪等チェック
  if exists (
    select 1 from ops.ops_idempotency where idempotency_key = ikey
  ) then
    return null;
  end if;

  insert into ops.ops_job_queue(
    job_type, function_code, document_type_code,
    business_table, business_id
  )
  values (
    p_job_type, p_function_code, p_document_type_code,
    p_business_table, p_business_id
  )
  returning job_id into jid;

  insert into ops.ops_idempotency(
    idempotency_key, job_type, business_table, business_id
  )
  values (ikey, p_job_type, p_business_table, p_business_id);

    job_id, event_type, detail
  )
  values (
    jid,
    'ENQUEUED',
    jsonb_build_object(
      'job_type', p_job_type,
      'function_code', p_function_code
    )
  );

  return jid;
end;
$$;


--
-- Name: enqueue_send_document(text, text, text, bigint, jsonb, integer); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.enqueue_send_document(p_function_code text, p_document_type_code text, p_business_table text, p_business_id bigint, p_payload jsonb DEFAULT '{}'::jsonb, p_priority integer DEFAULT 90) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_job_id bigint;
BEGIN
  INSERT INTO ops.ops_job_queue(
    job_type, function_code, document_type_code,
    business_table, business_id,
    status, payload, priority, retry_count, max_retry,
    created_at
  )
  VALUES (
    'SEND_DOCUMENT', p_function_code, p_document_type_code,
    p_business_table, p_business_id,
    'PENDING', COALESCE(p_payload,'{}'::jsonb), COALESCE(p_priority,90), 0, 3,
    now()
  )
  RETURNING job_id INTO v_job_id;

  RETURN v_job_id;
END;
$$;


--
-- Name: fail_job(bigint, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.fail_job(p_job_id bigint, p_error text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_retry int;
BEGIN
  SELECT retry_count
    INTO v_retry
    FROM ops.ops_job_queue
   WHERE job_id = p_job_id;

  IF v_retry < 3 THEN
    UPDATE ops.ops_job_queue
       SET retry_count = retry_count + 1,
           status      = 'PENDING',
           locked_at   = NULL,
           picked_at   = NULL
     WHERE job_id = p_job_id;
  ELSE
    INSERT INTO ops.ops_job_result (
      job_id,
      result_payload,
      status,
      created_at
    )
    VALUES (
      p_job_id,
      jsonb_build_object('error', p_error),
      'FAILED',
      now()
    );

    UPDATE ops.ops_job_queue
       SET status      = 'FAILED',
           finished_at = now()
     WHERE job_id = p_job_id;
  END IF;
END;
$$;


--
-- Name: fail_job(bigint, text, jsonb); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.fail_job(p_job_id bigint, p_error text, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
declare
  v_retry int;
  v_max int;
  v_next_status text;
begin
  select retry_count, max_retry into v_retry, v_max
    from ops.ops_job_queue
   where job_id = p_job_id
   for update;

  if not found then
    raise exception 'job_id % not found', p_job_id;
  end if;

  v_retry := coalesce(v_retry,0) + 1;

  if v_retry < coalesce(v_max,3) then
    v_next_status := 'PENDING';
  else
    v_next_status := 'FAILED';
  end if;

  update ops.ops_job_queue
     set retry_count = v_retry,
         status = v_next_status,
         locked_at = null,
         last_error = left(coalesce(p_error,''), 4000),
         updated_at = now()
   where job_id = p_job_id;

  -- store latest failure snapshot
  insert into ops.ops_job_result(job_id, result_status, result_detail, completed_at)
  values (p_job_id, 'FAILED', jsonb_build_object('error', p_error, 'detail', coalesce(p_detail,'{}'::jsonb)), now())
  on conflict (job_id) do update
    set result_status = excluded.result_status,
        result_detail = excluded.result_detail,
        completed_at  = excluded.completed_at;
end;
$$;


--
-- Name: get_kill_switch(uuid); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.get_kill_switch(p_company_id uuid) RETURNS TABLE(is_on boolean, reason text, updated_at timestamp with time zone)
    LANGUAGE sql STABLE
    AS $$
  select k.is_on, k.reason, k.updated_at
  from ops.kill_switch k
  where k.company_id = p_company_id;
$$;


--
-- Name: log_healthcheck(text, text, integer, boolean, text, text, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.log_healthcheck(p_run_id text, p_inet_server_addr text, p_inet_server_port integer, p_ssl_on boolean, p_db_version text, p_status text, p_error_text text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ops.healthcheck_log(
    run_id, inet_server_addr, inet_server_port, ssl_on, db_version, status, error_text
  ) values (
    p_run_id, nullif(p_inet_server_addr,'')::inet, p_inet_server_port, p_ssl_on, p_db_version, p_status, p_error_text
  );
end;
$$;


--
-- Name: log_run(text, text, text, text, jsonb); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.log_run(p_run_id text, p_runner text, p_phase text, p_status text, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ops.run_log(run_id, runner, phase, status, detail)
  values (p_run_id, coalesce(p_runner,'termux'), p_phase, p_status, coalesce(p_detail,'{}'::jsonb));
end;
$$;


--
-- Name: mark_notification_failed(bigint, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.mark_notification_failed(p_outbox_id bigint, p_error text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update ops.notification_outbox
     set status='failed', retry_count=retry_count+1, last_error=left(coalesce(p_error,'unknown'),2000)
   where outbox_id=p_outbox_id;
end;
$$;


--
-- Name: mark_notification_sent(bigint); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.mark_notification_sent(p_outbox_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update ops.notification_outbox set status='sent', sent_at=now() where outbox_id=p_outbox_id;
end;
$$;


--
-- Name: mark_notify_failed(bigint, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.mark_notify_failed(p_notify_id bigint, p_err text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update ops.notify_queue
     set status='queued',
         retry_count = retry_count + 1,
         last_error = left(coalesce(p_err,''), 2000),
         next_retry_at = now() + (interval '10 seconds' * greatest(1, least(30, retry_count + 1)))
   where notify_id=p_notify_id;
end;
$$;


--
-- Name: mark_notify_sent(bigint); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.mark_notify_sent(p_notify_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update ops.notify_queue
     set status='sent', sent_at=now(), last_error=null, next_retry_at=null
   where notify_id=p_notify_id;
end;
$$;


--
-- Name: ops_send_dispatch(bigint); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.ops_send_dispatch(p_send_history_id bigint) RETURNS text
    LANGUAGE plpgsql
    AS $$
declare
  v_channel text;
  v_status text;
begin
  select channel_code into v_channel
    from ops.document_send_history
   where send_history_id = p_send_history_id;

  if v_channel in ('EMAIL','FAX','PAPER') then
    v_status := 'SUCCESS';
  else
    v_status := 'FAILED';
  end if;

  update ops.document_send_history
     set send_status = v_status,
         sent_at = now()
   where send_history_id = p_send_history_id;

  return v_status;
end;
$$;


--
-- Name: FUNCTION ops_send_dispatch(p_send_history_id bigint); Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON FUNCTION ops.ops_send_dispatch(p_send_history_id bigint) IS '送付実行（模擬）: チャネル別に送付結果を更新';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ops_job_queue; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.ops_job_queue (
    job_id bigint NOT NULL,
    job_type text NOT NULL,
    function_code text NOT NULL,
    document_type_code text NOT NULL,
    business_table text NOT NULL,
    business_id bigint NOT NULL,
    job_status text DEFAULT 'PENDING'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    max_retry integer DEFAULT 3 NOT NULL,
    locked_at timestamp with time zone,
    locked_by text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    executed_at timestamp with time zone,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    priority integer DEFAULT 100 NOT NULL,
    run_after timestamp with time zone DEFAULT now() NOT NULL,
    attempts integer DEFAULT 0 NOT NULL,
    max_attempts integer DEFAULT 3 NOT NULL,
    last_error text,
    created_by uuid,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    picked_at timestamp with time zone,
    finished_at timestamp with time zone,
    CONSTRAINT ops_job_queue_job_type_check CHECK ((job_type = ANY (ARRAY['GENERATE_PDF'::text, 'SEND_DOCUMENT'::text]))),
    CONSTRAINT ops_job_queue_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'PROCESSING'::text, 'SUCCESS'::text, 'FAILED'::text, 'CANCELLED'::text])))
);


--
-- Name: pick_next_job(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.pick_next_job() RETURNS ops.ops_job_queue
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_job ops.ops_job_queue;
BEGIN
  SELECT *
    INTO v_job
    FROM ops.ops_job_queue
   WHERE status = 'PENDING'
     AND locked_at IS NULL
   ORDER BY priority DESC, created_at
   FOR UPDATE SKIP LOCKED
   LIMIT 1;

  IF NOT FOUND THEN
    RETURN NULL;
  END IF;

  UPDATE ops.ops_job_queue
     SET locked_at = now(),
         picked_at = now(),
         status    = 'PROCESSING'
   WHERE job_id = v_job.job_id;

  RETURN v_job;
END;
$$;


--
-- Name: pick_next_job(text, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.pick_next_job(p_job_type text DEFAULT NULL::text, p_function_code text DEFAULT NULL::text) RETURNS TABLE(job_id bigint, job_type text, function_code text, document_type_code text, business_table text, business_id bigint, status text, priority integer, retry_count integer, max_retry integer, locked_at timestamp with time zone, picked_at timestamp with time zone, payload jsonb, last_error text, created_at timestamp with time zone, updated_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $$
begin
  return query
  with picked as (
    select q.job_id
    from ops.ops_job_queue q
    where q.status = 'PENDING'
      and (p_job_type is null or q.job_type = p_job_type)
      and (p_function_code is null or q.function_code = p_function_code)
      and (q.locked_at is null)  -- free
    order by q.priority desc, q.job_id asc
    for update skip locked
    limit 1
  )
  update ops.ops_job_queue q
     set status   = 'PROCESSING',
         locked_at = now(),
         picked_at = now(),
         updated_at = now()
    from picked
   where q.job_id = picked.job_id
  returning
    q.job_id, q.job_type, q.function_code, q.document_type_code,
    q.business_table, q.business_id, q.status, q.priority,
    q.retry_count, q.max_retry, q.locked_at, q.picked_at,
    q.payload, q.last_error, q.created_at, q.updated_at;
end;
$$;


--
-- Name: pick_next_notification(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.pick_next_notification() RETURNS TABLE(outbox_id bigint, channel_type text, destination text, payload_text text, retry_count integer, max_retry integer)
    LANGUAGE plpgsql
    AS $$
begin
  return query
  with picked as (
    select o.outbox_id
      from ops.notification_outbox o
     where o.status = 'PENDING'
       and o.retry_count < o.max_retry
     order by o.created_at asc
     for update skip locked
     limit 1
  )
  update ops.notification_outbox o
     set status = 'PENDING' -- keep
    from picked
   where o.outbox_id = picked.outbox_id
  returning
    o.outbox_id, o.channel_type, o.destination, o.payload::text, o.retry_count, o.max_retry;
end;
$$;


--
-- Name: pop_notify_queue(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.pop_notify_queue() RETURNS TABLE(notify_id bigint, company_id uuid, title text, body text, severity text)
    LANGUAGE plpgsql
    AS $$
begin
  return query
  with cte as (
    select q.notify_id
    from ops.notify_queue q
    where q.status='queued'
      and (q.next_retry_at is null or q.next_retry_at <= now())
    order by q.created_at asc
    for update skip locked
    limit 1
  )
  update ops.notify_queue q
     set status='sending',
         locked_at=now(),
         locked_by='worker'
  from cte
  where q.notify_id = cte.notify_id
  returning q.notify_id, q.company_id, q.title, q.body, q.severity;
end;
$$;


--
-- Name: retry_failed_document_send(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.retry_failed_document_send() RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  r record;
  retried int := 0;
begin
  for r in
    select send_history_id
      from ops.document_send_history
     where send_status = 'FAILED'
       and retry_count < 3
  loop
    update ops.document_send_history
       set retry_count = retry_count + 1
     where send_history_id = r.send_history_id;
    retried := retried + 1;
  end loop;
  return retried;
end;
$$;


--
-- Name: set_kill_switch(uuid, boolean, text); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.set_kill_switch(p_company_id uuid, p_is_on boolean, p_reason text DEFAULT ''::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ops.kill_switch(company_id, is_on, reason, updated_at)
  values (p_company_id, p_is_on, coalesce(p_reason,''), now())
  on conflict (company_id) do update
    set is_on = excluded.is_on,
        reason = excluded.reason,
        updated_at = now();

  values (p_company_id, 'kill_switch',
          case when p_is_on then 'critical' else 'info' end,
          'system',
          jsonb_build_object('is_on', p_is_on, 'reason', coalesce(p_reason,'')));

  perform ops.enqueue_line_notify(
    p_company_id,
    case when p_is_on then '[KILL SWITCH] ON' else '[KILL SWITCH] OFF' end,
    coalesce(p_reason,''),
    case when p_is_on then 'critical' else 'info' end
  );
end;
$$;


--
-- Name: snapshot_ops_structure(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.snapshot_ops_structure() RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into ops.document_type_master
  select * from ops.document_type_master on conflict do nothing;
  insert into ops.send_channel_master
  select * from ops.send_channel_master on conflict do nothing;
  insert into ops.resend_type_master
  select * from ops.resend_type_master on conflict do nothing;
  insert into ops.send_fee_master
  select * from ops.send_fee_master on conflict do nothing;
end;
$$;


--
-- Name: FUNCTION snapshot_ops_structure(); Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON FUNCTION ops.snapshot_ops_structure() IS 'OPSスキーマの静的マスタ再挿入（冪等）';


--
-- Name: tg_alert_enqueue_notify(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.tg_alert_enqueue_notify() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
  v_title text;
  v_body  text;
begin
  v_title := '[ALERT] ' || new.alert_type || ' / ' || new.severity;
  v_body  := coalesce(new.detail::text,'{}');
  perform ops.enqueue_line_notify(new.company_id, v_title, v_body, new.severity);
  return new;
end;
$$;


--
-- Name: tg_touch_updated_at(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.tg_touch_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  new.updated_at := now();
  return new;
end;
$$;


--
-- Name: trg_after_job_result(); Type: FUNCTION; Schema: ops; Owner: -
--

CREATE FUNCTION ops.trg_after_job_result() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
  vq ops.ops_job_queue%rowtype;
  v_new_job_id bigint;
begin
  select * into vq
    from ops.ops_job_queue
   where job_id = new.job_id;

  if not found then
    return new;
  end if;

  -- SUCCESS chain: GENERATE_PDF -> SEND_DOCUMENT
  if new.result_status = 'SUCCESS' and vq.job_type = 'GENERATE_PDF' then
    v_new_job_id := ops.enqueue_job(
      'SEND_DOCUMENT',
      vq.function_code,
      vq.document_type_code,
      vq.business_table,
      vq.business_id,
      jsonb_build_object(
        'from_job_id', vq.job_id,
        'doc', vq.document_type_code
      ),
      greatest(coalesce(vq.priority,100), 100)
    );
    return new;
  end if;

  -- FAILED notify
  if new.result_status = 'FAILED' then
    insert into ops.notification_outbox(job_id, channel, destination, payload, status)
    values (
      new.job_id,
      'WEBHOOK',
      null,
      jsonb_build_object(
        'job_id', new.job_id,
        'job_type', vq.job_type,
        'function_code', vq.function_code,
        'document_type_code', vq.document_type_code,
        'business_table', vq.business_table,
        'business_id', vq.business_id,
        'result_detail', new.result_detail
      ),
      'PENDING'
    );
    return new;
  end if;

  return new;
end;
$$;


--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: -
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


--
-- Name: act_approval(uuid, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.act_approval(p_request_id uuid, p_action text, p_note text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
  SET
    status =
      CASE
        WHEN p_action = 'approve' THEN 'approved'
        WHEN p_action = 'reject'  THEN 'rejected'
        ELSE status
      END,
    decided_by   = current_user,
    decided_at   = now(),
    decision_note = p_note
  WHERE request_id = p_request_id;

    approval_request_id,
    action,
    actor,
    note,
    acted_at
  )
  VALUES (
    p_request_id,
    p_action,
    current_user,
    p_note,
    now()
  );
END;
$$;


--
-- Name: api_dashboard_summary(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.api_dashboard_summary(p_company_id uuid) RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select jsonb_build_object(
    'asof', (select asof from ops.v_dashboard_summary),
    'hc_24h', (select hc_24h from ops.v_dashboard_summary),
    'hc_ng_24h', (select hc_ng_24h from ops.v_dashboard_summary),
    'approvals_pending', (select approvals_pending from ops.v_dashboard_summary),
    'notifications_queued', (select notifications_queued from ops.v_dashboard_summary)
  );
$$;


--
-- Name: api_decide_and_apply(uuid, bigint, text, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.api_decide_and_apply(p_company_id uuid, p_approval_request_id bigint, p_decision text, p_approved_by text, p_note text DEFAULT NULL::text) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
begin

  if p_decision = 'approved' then
  end if;

  return jsonb_build_object('ok', true, 'approval_request_id', p_approval_request_id, 'decision', p_decision);
end;
$$;


--
-- Name: api_pending_approvals(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.api_pending_approvals(p_company_id uuid) RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select coalesce(jsonb_agg(to_jsonb(t)), '[]'::jsonb)
  from (
    where company_id = p_company_id
  ) t;
$$;


--
-- Name: api_propose_policy_change(uuid, text, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.api_propose_policy_change(p_company_id uuid, p_policy_key text, p_policy_yaml text, p_requested_by text DEFAULT 'ai'::text) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
declare v_id bigint;
begin
    p_company_id,
    'policy_change',
    'AI policy update proposal: ' || p_policy_key,
    'Proposed by AI. Requires approval.',
    p_requested_by,
    'ai',
    'policy',
    p_policy_key,
    jsonb_build_object('policy_key', p_policy_key, 'policy_yaml', p_policy_yaml)
  );

  return jsonb_build_object('ok', true, 'approval_request_id', v_id);
end;
$$;


--
--

    LANGUAGE sql STABLE
    AS $$
  select coalesce(jsonb_agg(to_jsonb(t)), '[]'::jsonb)
  from (
    where company_id = p_company_id or company_id is null
  ) t;
$$;


--
-- Name: api_recent_healthcheck(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.api_recent_healthcheck(p_company_id uuid) RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select coalesce(jsonb_agg(to_jsonb(t)), '[]'::jsonb)
  from (
    select * from ops.v_recent_healthcheck
  ) t;
$$;


--
-- Name: approve_request(uuid, uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.approve_request(p_request_id uuid, p_actor_id uuid, p_note text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
  UPDATE approval_request
  SET
    status        = 'approved',
    decided_at    = now(),
    decided_by    = p_actor_id,
    decision_note = p_note
  WHERE request_id = p_request_id
    AND status = 'pending';

  INSERT INTO approval_log (
    approval_log_id,
    approval_request_id,
    action,
    actor,
    acted_at,
    note
  )
  VALUES (
    gen_random_uuid(),
    p_request_id,
    'approve',
    p_actor_id,
    now(),
    p_note
  );
END;
$$;


--
-- Name: create_ai_job(uuid, text, jsonb, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.create_ai_job(p_company_id uuid, p_job_type text, p_params jsonb, p_decided_by text) RETURNS bigint
    LANGUAGE sql
    AS $$
  insert into analytics.ai_job (company_id, job_type, params, decided_by)
  values (p_company_id, p_job_type, coalesce(p_params,'{}'::jsonb), p_decided_by)
  returning ai_job_id;
$$;


--
-- Name: create_approval_request(text, text, text, text, text, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.create_approval_request(p_domain text, p_entity_type text, p_entity_id text, p_reason text, p_severity text DEFAULT NULL::text, p_policy_id text DEFAULT NULL::text) RETURNS uuid
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_id uuid;
BEGIN
    company_id,
    domain,
    entity_type,
    entity_id,
    reason,
    severity,
    policy_id,
    detected_at,
    status
  )
  VALUES (
    p_domain,
    p_entity_type,
    p_entity_id,
    p_reason,
    p_severity,
    p_policy_id,
    now(),
    'pending'
  )
  RETURNING request_id INTO v_id;

  RETURN v_id;
END;
$$;


--
-- Name: enqueue_notification(uuid, text, text, jsonb); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.enqueue_notification(p_company_id uuid, p_channel text, p_destination text, p_payload jsonb) RETURNS void
    LANGUAGE sql
    AS $$
  insert into analytics.notification_queue
    (company_id, channel, destination, payload)
  values
    (p_company_id, p_channel, p_destination, coalesce(p_payload,'{}'::jsonb));
$$;


--
--

    request_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    domain text NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    order_id bigint,
    reason text NOT NULL,
    detected_at timestamp with time zone DEFAULT now() NOT NULL,
    status text NOT NULL,
    decided_at timestamp with time zone,
    decided_by uuid,
    decision_note text,
    policy_id text,
    severity text,
    CONSTRAINT approval_request_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'approved'::text, 'rejected'::text])))
);


--
-- Name: get_approval_requests(integer); Type: FUNCTION; Schema: public; Owner: -
--

    LANGUAGE sql STABLE SECURITY DEFINER
    AS $$
  SELECT *
  ORDER BY detected_at DESC
  LIMIT p_limit;
$$;


--
--

    ng_event_id bigint NOT NULL,
    company_id uuid NOT NULL,
    occurred_at timestamp with time zone DEFAULT now() NOT NULL,
    event_key text NOT NULL,
    task_name text,
    severity text NOT NULL,
    reason_code text NOT NULL,
    phase text,
    retry_count integer DEFAULT 0 NOT NULL,
    auto_fixed boolean DEFAULT false NOT NULL,
    quarantined boolean DEFAULT false NOT NULL,
    approval_required boolean DEFAULT false NOT NULL,
    approved_by uuid,
    approved_at timestamp with time zone,
    business_domain text,
    context jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT ng_event_severity_check CHECK ((severity = ANY (ARRAY['ok'::text, 'warn'::text, 'ng'::text, 'critical'::text])))
);


--
--



--
-- Name: get_ng_events(integer); Type: FUNCTION; Schema: public; Owner: -
--

    LANGUAGE sql STABLE SECURITY DEFINER
    AS $$
  SELECT *
  ORDER BY occurred_at DESC
  LIMIT p_limit;
$$;


--
-- Name: ai_event; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_event (
    ai_event_id bigint NOT NULL,
    company_id uuid NOT NULL,
    source_table text NOT NULL,
    source_id bigint NOT NULL,
    event_type text NOT NULL,
    severity text DEFAULT 'info'::text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    swept_at timestamp with time zone,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: get_ng_events(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_ng_events(p_company_id uuid) RETURNS SETOF analytics.ai_event
    LANGUAGE sql STABLE
    AS $$
  select *
    from analytics.ai_event
   where company_id = p_company_id
     and status = 'pending'
   order by created_at
   limit 100;
$$;


--
-- Name: get_ng_events_all(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_ng_events_all() RETURNS SETOF analytics.ai_event
    LANGUAGE sql STABLE
    AS $$
  select *
  from analytics.ai_event
  where status = 'pending'
  order by created_at
  limit 100;
$$;


--
-- Name: ai_job; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_job (
    ai_job_id bigint NOT NULL,
    company_id uuid NOT NULL,
    job_type text NOT NULL,
    params jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    decided_by text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    started_at timestamp with time zone,
    finished_at timestamp with time zone,
    last_error text,
    requires_approval boolean DEFAULT false NOT NULL
);


--
-- Name: get_pending_ai_jobs(uuid); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_pending_ai_jobs(p_company_id uuid) RETURNS SETOF analytics.ai_job
    LANGUAGE sql STABLE
    AS $$
  select * from analytics.ai_job
   where company_id = p_company_id
     and status = 'pending'
   order by created_at
   limit 50;
$$;


--
-- Name: get_pending_ai_jobs_all(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_pending_ai_jobs_all() RETURNS SETOF analytics.ai_job
    LANGUAGE sql STABLE
    AS $$
  select *
  from analytics.ai_job
  where status='pending'
  order by created_at
  limit 100;
$$;


--
-- Name: notification_queue; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.notification_queue (
    notification_id bigint NOT NULL,
    company_id uuid NOT NULL,
    channel text NOT NULL,
    destination text NOT NULL,
    payload jsonb NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
    last_error text
);


--
-- Name: get_pending_notifications(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.get_pending_notifications() RETURNS SETOF analytics.notification_queue
    LANGUAGE sql STABLE
    AS $$
  select *
  from analytics.notification_queue
  where status='pending'
  order by created_at
  limit 100;
$$;


--
-- Name: is_admin(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_admin() RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  select coalesce(
    false
  );
$$;


--
-- Name: is_ai_enabled(text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.is_ai_enabled(p_scope text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  select coalesce(
    (select is_enabled from analytics.ai_kill_switch where scope=p_scope),
    true
  );
$$;


--
-- Name: mark_ai_event_swept(bigint); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_ai_event_swept(p_ai_event_id bigint) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.ai_event
     set status='swept', swept_at=now()
   where ai_event_id=p_ai_event_id;
$$;


--
-- Name: mark_ai_job_done(bigint); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_ai_job_done(p_ai_job_id bigint) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.ai_job
     set status='done', finished_at=now()
   where ai_job_id=p_ai_job_id;
$$;


--
-- Name: mark_ai_job_failed(bigint, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_ai_job_failed(p_ai_job_id bigint, p_err text) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.ai_job
     set status='failed', finished_at=now(), last_error=p_err
   where ai_job_id=p_ai_job_id;
$$;


--
-- Name: mark_ai_job_running(bigint); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_ai_job_running(p_ai_job_id bigint) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.ai_job
     set status='running', started_at=now()
   where ai_job_id=p_ai_job_id and status='pending';
$$;


--
-- Name: mark_notification_failed(bigint, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_notification_failed(p_id bigint, p_err text) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.notification_queue
     set status='failed', last_error=p_err
   where notification_id=p_id;
$$;


--
-- Name: mark_notification_sent(bigint); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.mark_notification_sent(p_id bigint) RETURNS void
    LANGUAGE sql
    AS $$
  update analytics.notification_queue
     set status='sent', sent_at=now()
   where notification_id=p_id;
$$;


--
-- Name: my_company_id(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.my_company_id() RETURNS uuid
    LANGUAGE sql STABLE SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
  SELECT cu.company_id
  FROM core.company_users cu
  WHERE cu.user_id = auth.uid()
  LIMIT 1;
$$;


--
-- Name: reject_request(uuid, uuid, text); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.reject_request(p_request_id uuid, p_actor_id uuid, p_note text) RETURNS void
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
BEGIN
  -- 却下（pending → rejected）
  UPDATE approval_request
  SET
    status        = 'rejected',
    decided_at    = now(),
    decided_by    = p_actor_id,
    decision_note = p_note
  WHERE request_id = p_request_id
    AND status = 'pending';

  -- 決裁ログ（reject）
  INSERT INTO approval_log (
    approval_log_id,
    approval_request_id,
    action,
    actor,
    acted_at,
    note
  )
  VALUES (
    gen_random_uuid(),
    p_request_id,
    'reject',
    p_actor_id,
    now(),
    p_note
  );
END;
$$;


--
-- Name: sweep_ai_event(uuid, integer); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.sweep_ai_event(p_company_id uuid, p_keep_days integer DEFAULT 30) RETURNS integer
    LANGUAGE sql SECURITY DEFINER
    AS $$
  select analytics.sweep_ai_event(p_company_id, p_keep_days);
$$;


--
-- Name: FUNCTION sweep_ai_event(p_company_id uuid, p_keep_days integer); Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON FUNCTION public.sweep_ai_event(p_company_id uuid, p_keep_days integer) IS 'RPC bridge: public -> analytics.sweep_ai_event';


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           VALUES (my_company_id(), NEW.entity_type, NEW.entity_id, NEW.action, NEW.action_category, NEW.detail, NEW.performed_by, NEW.performed_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
              SET entity_type = NEW.entity_type, entity_id = NEW.entity_id, action = NEW.action, action_category = NEW.action_category, detail = NEW.detail, performed_by = NEW.performed_by, performed_at = NEW.performed_at
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_company_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_company_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.company (company_code, company_name, currency_code, timezone, is_active, created_at, updated_at)
           VALUES (NEW.company_code, NEW.company_name, NEW.currency_code, NEW.timezone, NEW.is_active, NEW.created_at, NEW.updated_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.company
              SET company_code = NEW.company_code, company_name = NEW.company_name, currency_code = NEW.currency_code, timezone = NEW.timezone, is_active = NEW.is_active, created_at = NEW.created_at, updated_at = NEW.updated_at
            WHERE company_id = OLD.company_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.company
            WHERE company_id = OLD.company_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_company_license_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_company_license_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.company_license (company_id, license_code, purchased_at, expires_at, is_active)
           VALUES (my_company_id(), NEW.license_code, NEW.purchased_at, NEW.expires_at, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.company_license
              SET license_code = NEW.license_code, purchased_at = NEW.purchased_at, expires_at = NEW.expires_at, is_active = NEW.is_active
            WHERE company_license_id = OLD.company_license_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.company_license
            WHERE company_license_id = OLD.company_license_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_journal_source_link_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_journal_source_link_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.journal_source_link (journal_id, source_type, source_id, created_at)
           VALUES (NEW.journal_id, NEW.source_type, NEW.source_id, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.journal_source_link
              SET journal_id = NEW.journal_id, source_type = NEW.source_type, source_id = NEW.source_id, created_at = NEW.created_at
            WHERE journal_source_link_id = OLD.journal_source_link_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.journal_source_link
            WHERE journal_source_link_id = OLD.journal_source_link_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_payment_term_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_payment_term_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.payment_term (term_code, term_name, closing_day, payment_offset_month, payment_day, description, is_active)
           VALUES (NEW.term_code, NEW.term_name, NEW.closing_day, NEW.payment_offset_month, NEW.payment_day, NEW.description, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.payment_term
              SET term_code = NEW.term_code, term_name = NEW.term_name, closing_day = NEW.closing_day, payment_offset_month = NEW.payment_offset_month, payment_day = NEW.payment_day, description = NEW.description, is_active = NEW.is_active
            WHERE payment_term_id = OLD.payment_term_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.payment_term
            WHERE payment_term_id = OLD.payment_term_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_posting_profile_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_posting_profile_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.posting_profile (company_id, profile_code, source_type, debit_account_id, credit_account_id, description, is_active)
           VALUES (my_company_id(), NEW.profile_code, NEW.source_type, NEW.debit_account_id, NEW.credit_account_id, NEW.description, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.posting_profile
              SET profile_code = NEW.profile_code, source_type = NEW.source_type, debit_account_id = NEW.debit_account_id, credit_account_id = NEW.credit_account_id, description = NEW.description, is_active = NEW.is_active
            WHERE posting_profile_id = OLD.posting_profile_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.posting_profile
            WHERE posting_profile_id = OLD.posting_profile_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_core_status_history_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_core_status_history_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'core', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO core.status_history (company_id, entity_type, entity_id, from_status_code, to_status_code, changed_by, changed_at, reason)
           VALUES (my_company_id(), NEW.entity_type, NEW.entity_id, NEW.from_status_code, NEW.to_status_code, NEW.changed_by, NEW.changed_at, NEW.reason)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE core.status_history
              SET entity_type = NEW.entity_type, entity_id = NEW.entity_id, from_status_code = NEW.from_status_code, to_status_code = NEW.to_status_code, changed_by = NEW.changed_by, changed_at = NEW.changed_at, reason = NEW.reason
            WHERE status_history_id = OLD.status_history_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM core.status_history
            WHERE status_history_id = OLD.status_history_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_finance_bank_account_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_finance_bank_account_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'finance', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO finance.bank_account (company_id, bank_name, branch_name, account_type, account_number, account_name, currency_code, is_active)
           VALUES (my_company_id(), NEW.bank_name, NEW.branch_name, NEW.account_type, NEW.account_number, NEW.account_name, NEW.currency_code, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE finance.bank_account
              SET bank_name = NEW.bank_name, branch_name = NEW.branch_name, account_type = NEW.account_type, account_number = NEW.account_number, account_name = NEW.account_name, currency_code = NEW.currency_code, is_active = NEW.is_active
            WHERE bank_account_id = OLD.bank_account_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM finance.bank_account
            WHERE bank_account_id = OLD.bank_account_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_finance_bank_statement_line_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_finance_bank_statement_line_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'finance', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO finance.bank_statement_line (bank_statement_id, line_no, transaction_date, description, debit_amount, credit_amount, balance_amount)
           VALUES (NEW.bank_statement_id, NEW.line_no, NEW.transaction_date, NEW.description, NEW.debit_amount, NEW.credit_amount, NEW.balance_amount)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE finance.bank_statement_line
              SET bank_statement_id = NEW.bank_statement_id, line_no = NEW.line_no, transaction_date = NEW.transaction_date, description = NEW.description, debit_amount = NEW.debit_amount, credit_amount = NEW.credit_amount, balance_amount = NEW.balance_amount
            WHERE bank_statement_line_id = OLD.bank_statement_line_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM finance.bank_statement_line
            WHERE bank_statement_line_id = OLD.bank_statement_line_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_finance_payment_allocation_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_finance_payment_allocation_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'finance', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO finance.payment_allocation (payment_id, source_type, source_id, allocated_amount, allocated_at)
           VALUES (NEW.payment_id, NEW.source_type, NEW.source_id, NEW.allocated_amount, NEW.allocated_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE finance.payment_allocation
              SET payment_id = NEW.payment_id, source_type = NEW.source_type, source_id = NEW.source_id, allocated_amount = NEW.allocated_amount, allocated_at = NEW.allocated_at
            WHERE payment_allocation_id = OLD.payment_allocation_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM finance.payment_allocation
            WHERE payment_allocation_id = OLD.payment_allocation_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_finance_payment_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_finance_payment_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'finance', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO finance.payment (company_id, payment_type, partner_type, partner_id, payment_date, amount, bank_account_id, status_code, created_at)
           VALUES (my_company_id(), NEW.payment_type, NEW.partner_type, NEW.partner_id, NEW.payment_date, NEW.amount, NEW.bank_account_id, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE finance.payment
              SET payment_type = NEW.payment_type, partner_type = NEW.partner_type, partner_id = NEW.partner_id, payment_date = NEW.payment_date, amount = NEW.amount, bank_account_id = NEW.bank_account_id, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE payment_id = OLD.payment_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM finance.payment
            WHERE payment_id = OLD.payment_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_attendance_log_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_attendance_log_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.attendance_log (company_id, employee_id, work_date, clock_in, clock_out, work_minutes)
           VALUES (my_company_id(), NEW.employee_id, NEW.work_date, NEW.clock_in, NEW.clock_out, NEW.work_minutes)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.attendance_log
              SET employee_id = NEW.employee_id, work_date = NEW.work_date, clock_in = NEW.clock_in, clock_out = NEW.clock_out, work_minutes = NEW.work_minutes
            WHERE attendance_log_id = OLD.attendance_log_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.attendance_log
            WHERE attendance_log_id = OLD.attendance_log_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_employee_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_employee_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.employee (company_id, employee_code, employee_name, department_id, position_id, hired_date, is_active)
           VALUES (my_company_id(), NEW.employee_code, NEW.employee_name, NEW.department_id, NEW.position_id, NEW.hired_date, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.employee
              SET employee_code = NEW.employee_code, employee_name = NEW.employee_name, department_id = NEW.department_id, position_id = NEW.position_id, hired_date = NEW.hired_date, is_active = NEW.is_active
            WHERE employee_id = OLD.employee_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.employee
            WHERE employee_id = OLD.employee_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_employment_contract_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_employment_contract_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.employment_contract (company_id, employee_id, employment_type, start_date, end_date, base_salary, created_at)
           VALUES (my_company_id(), NEW.employee_id, NEW.employment_type, NEW.start_date, NEW.end_date, NEW.base_salary, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.employment_contract
              SET employee_id = NEW.employee_id, employment_type = NEW.employment_type, start_date = NEW.start_date, end_date = NEW.end_date, base_salary = NEW.base_salary, created_at = NEW.created_at
            WHERE employment_contract_id = OLD.employment_contract_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.employment_contract
            WHERE employment_contract_id = OLD.employment_contract_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_leave_request_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_leave_request_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.leave_request (company_id, employee_id, leave_type_code, start_date, end_date, status_code, approved_by, created_at)
           VALUES (my_company_id(), NEW.employee_id, NEW.leave_type_code, NEW.start_date, NEW.end_date, NEW.status_code, NEW.approved_by, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.leave_request
              SET employee_id = NEW.employee_id, leave_type_code = NEW.leave_type_code, start_date = NEW.start_date, end_date = NEW.end_date, status_code = NEW.status_code, approved_by = NEW.approved_by, created_at = NEW.created_at
            WHERE leave_request_id = OLD.leave_request_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.leave_request
            WHERE leave_request_id = OLD.leave_request_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_payroll_run_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_payroll_run_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.payroll_run (company_id, pay_month, status_code, created_at)
           VALUES (my_company_id(), NEW.pay_month, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.payroll_run
              SET pay_month = NEW.pay_month, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE payroll_run_id = OLD.payroll_run_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.payroll_run
            WHERE payroll_run_id = OLD.payroll_run_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_hr_payroll_slip_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_hr_payroll_slip_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'hr', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO hr.payroll_slip (payroll_run_id, employee_id, gross_pay, net_pay, created_at)
           VALUES (NEW.payroll_run_id, NEW.employee_id, NEW.gross_pay, NEW.net_pay, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE hr.payroll_slip
              SET payroll_run_id = NEW.payroll_run_id, employee_id = NEW.employee_id, gross_pay = NEW.gross_pay, net_pay = NEW.net_pay, created_at = NEW.created_at
            WHERE payroll_slip_id = OLD.payroll_slip_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM hr.payroll_slip
            WHERE payroll_slip_id = OLD.payroll_slip_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           VALUES (my_company_id(), NEW.item_id, NEW.valuation_date, NEW.method, NEW.unit_cost, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
              SET item_id = NEW.item_id, valuation_date = NEW.valuation_date, method = NEW.method, unit_cost = NEW.unit_cost, created_at = NEW.created_at
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stock_balance (company_id, warehouse_id, location_id, bin_id, item_id, qty_on_hand, qty_reserved, updated_at)
           VALUES (my_company_id(), NEW.warehouse_id, NEW.location_id, NEW.bin_id, NEW.item_id, NEW.qty_on_hand, NEW.qty_reserved, NEW.updated_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stock_balance
              SET warehouse_id = NEW.warehouse_id, location_id = NEW.location_id, bin_id = NEW.bin_id, item_id = NEW.item_id, qty_on_hand = NEW.qty_on_hand, qty_reserved = NEW.qty_reserved, updated_at = NEW.updated_at
            WHERE stock_balance_id = OLD.stock_balance_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stock_balance
            WHERE stock_balance_id = OLD.stock_balance_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stock_lot_balance (company_id, warehouse_id, location_id, bin_id, item_id, stock_lot_id, qty_on_hand, qty_reserved, updated_at)
           VALUES (my_company_id(), NEW.warehouse_id, NEW.location_id, NEW.bin_id, NEW.item_id, NEW.stock_lot_id, NEW.qty_on_hand, NEW.qty_reserved, NEW.updated_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stock_lot_balance
              SET warehouse_id = NEW.warehouse_id, location_id = NEW.location_id, bin_id = NEW.bin_id, item_id = NEW.item_id, stock_lot_id = NEW.stock_lot_id, qty_on_hand = NEW.qty_on_hand, qty_reserved = NEW.qty_reserved, updated_at = NEW.updated_at
            WHERE stock_lot_balance_id = OLD.stock_lot_balance_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stock_lot_balance
            WHERE stock_lot_balance_id = OLD.stock_lot_balance_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stock_lot (company_id, item_id, lot_no, serial_no, expiry_date)
           VALUES (my_company_id(), NEW.item_id, NEW.lot_no, NEW.serial_no, NEW.expiry_date)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stock_lot
              SET item_id = NEW.item_id, lot_no = NEW.lot_no, serial_no = NEW.serial_no, expiry_date = NEW.expiry_date
            WHERE stock_lot_id = OLD.stock_lot_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stock_lot
            WHERE stock_lot_id = OLD.stock_lot_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stock_reservation (company_id, entity_type, entity_id, item_id, stock_lot_id, qty_reserved, reserved_at)
           VALUES (my_company_id(), NEW.entity_type, NEW.entity_id, NEW.item_id, NEW.stock_lot_id, NEW.qty_reserved, NEW.reserved_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stock_reservation
              SET entity_type = NEW.entity_type, entity_id = NEW.entity_id, item_id = NEW.item_id, stock_lot_id = NEW.stock_lot_id, qty_reserved = NEW.qty_reserved, reserved_at = NEW.reserved_at
            WHERE stock_reservation_id = OLD.stock_reservation_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stock_reservation
            WHERE stock_reservation_id = OLD.stock_reservation_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stock_transfer_detail (stock_transfer_id, line_no, item_id, qty, from_location_id, to_location_id, from_bin_id, to_bin_id, stock_lot_id)
           VALUES (NEW.stock_transfer_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.from_location_id, NEW.to_location_id, NEW.from_bin_id, NEW.to_bin_id, NEW.stock_lot_id)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stock_transfer_detail
              SET stock_transfer_id = NEW.stock_transfer_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, from_location_id = NEW.from_location_id, to_location_id = NEW.to_location_id, from_bin_id = NEW.from_bin_id, to_bin_id = NEW.to_bin_id, stock_lot_id = NEW.stock_lot_id
            WHERE stock_transfer_detail_id = OLD.stock_transfer_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stock_transfer_detail
            WHERE stock_transfer_detail_id = OLD.stock_transfer_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stocktaking_plan (company_id, warehouse_id, plan_date, status_code, created_at)
           VALUES (my_company_id(), NEW.warehouse_id, NEW.plan_date, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stocktaking_plan
              SET warehouse_id = NEW.warehouse_id, plan_date = NEW.plan_date, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE stocktaking_plan_id = OLD.stocktaking_plan_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stocktaking_plan
            WHERE stocktaking_plan_id = OLD.stocktaking_plan_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.stocktaking_result (stocktaking_plan_id, company_id, bin_id, item_id, counted_qty, system_qty, difference_qty, created_at)
           VALUES (NEW.stocktaking_plan_id, my_company_id(), NEW.bin_id, NEW.item_id, NEW.counted_qty, NEW.system_qty, NEW.difference_qty, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.stocktaking_result
              SET stocktaking_plan_id = NEW.stocktaking_plan_id, bin_id = NEW.bin_id, item_id = NEW.item_id, counted_qty = NEW.counted_qty, system_qty = NEW.system_qty, difference_qty = NEW.difference_qty, created_at = NEW.created_at
            WHERE stocktaking_result_id = OLD.stocktaking_result_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.stocktaking_result
            WHERE stocktaking_result_id = OLD.stocktaking_result_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'inventory', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO inventory.warehouse (company_id, warehouse_code, warehouse_name, is_active, created_at)
           VALUES (my_company_id(), NEW.warehouse_code, NEW.warehouse_name, NEW.is_active, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE inventory.warehouse
              SET warehouse_code = NEW.warehouse_code, warehouse_name = NEW.warehouse_name, is_active = NEW.is_active, created_at = NEW.created_at
            WHERE warehouse_id = OLD.warehouse_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM inventory.warehouse
            WHERE warehouse_id = OLD.warehouse_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_bom_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_bom_detail_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.bom_detail (bom_id, component_item_id, qty_per, issue_method, created_at)
           VALUES (NEW.bom_id, NEW.component_item_id, NEW.qty_per, NEW.issue_method, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.bom_detail
              SET bom_id = NEW.bom_id, component_item_id = NEW.component_item_id, qty_per = NEW.qty_per, issue_method = NEW.issue_method, created_at = NEW.created_at
            WHERE bom_detail_id = OLD.bom_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.bom_detail
            WHERE bom_detail_id = OLD.bom_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_manufacturing_cost_snapshot_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_manufacturing_cost_snapshot_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.manufacturing_cost_snapshot (company_id, work_order_id, total_cost, snapshot_at)
           VALUES (my_company_id(), NEW.work_order_id, NEW.total_cost, NEW.snapshot_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.manufacturing_cost_snapshot
              SET work_order_id = NEW.work_order_id, total_cost = NEW.total_cost, snapshot_at = NEW.snapshot_at
            WHERE manufacturing_cost_snapshot_id = OLD.manufacturing_cost_snapshot_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.manufacturing_cost_snapshot
            WHERE manufacturing_cost_snapshot_id = OLD.manufacturing_cost_snapshot_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_mps_plan_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_mps_plan_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.mps_plan (mps_run_id, item_id, plan_date, plan_qty)
           VALUES (NEW.mps_run_id, NEW.item_id, NEW.plan_date, NEW.plan_qty)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.mps_plan
              SET mps_run_id = NEW.mps_run_id, item_id = NEW.item_id, plan_date = NEW.plan_date, plan_qty = NEW.plan_qty
            WHERE mps_plan_id = OLD.mps_plan_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.mps_plan
            WHERE mps_plan_id = OLD.mps_plan_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_mps_run_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_mps_run_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.mps_run (company_id, run_type, run_at)
           VALUES (my_company_id(), NEW.run_type, NEW.run_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.mps_run
              SET run_type = NEW.run_type, run_at = NEW.run_at
            WHERE mps_run_id = OLD.mps_run_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.mps_run
            WHERE mps_run_id = OLD.mps_run_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_mrp_allocation_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_mrp_allocation_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.mrp_allocation (mrp_requirement_id, source_type, source_id, qty_allocated)
           VALUES (NEW.mrp_requirement_id, NEW.source_type, NEW.source_id, NEW.qty_allocated)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.mrp_allocation
              SET mrp_requirement_id = NEW.mrp_requirement_id, source_type = NEW.source_type, source_id = NEW.source_id, qty_allocated = NEW.qty_allocated
            WHERE mrp_allocation_id = OLD.mrp_allocation_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.mrp_allocation
            WHERE mrp_allocation_id = OLD.mrp_allocation_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_mrp_requirement_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_mrp_requirement_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.mrp_requirement (mrp_run_id, item_id, requirement_date, qty_required, supply_type)
           VALUES (NEW.mrp_run_id, NEW.item_id, NEW.requirement_date, NEW.qty_required, NEW.supply_type)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.mrp_requirement
              SET mrp_run_id = NEW.mrp_run_id, item_id = NEW.item_id, requirement_date = NEW.requirement_date, qty_required = NEW.qty_required, supply_type = NEW.supply_type
            WHERE mrp_requirement_id = OLD.mrp_requirement_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.mrp_requirement
            WHERE mrp_requirement_id = OLD.mrp_requirement_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_mrp_run_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_mrp_run_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.mrp_run (company_id, run_type, run_at)
           VALUES (my_company_id(), NEW.run_type, NEW.run_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.mrp_run
              SET run_type = NEW.run_type, run_at = NEW.run_at
            WHERE mrp_run_id = OLD.mrp_run_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.mrp_run
            WHERE mrp_run_id = OLD.mrp_run_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_routing_operation_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_routing_operation_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.routing_operation (routing_id, operation_no, process_id, std_time_minutes)
           VALUES (NEW.routing_id, NEW.operation_no, NEW.process_id, NEW.std_time_minutes)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.routing_operation
              SET routing_id = NEW.routing_id, operation_no = NEW.operation_no, process_id = NEW.process_id, std_time_minutes = NEW.std_time_minutes
            WHERE routing_operation_id = OLD.routing_operation_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.routing_operation
            WHERE routing_operation_id = OLD.routing_operation_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_work_order_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_work_order_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.work_order (company_id, wo_no, item_id, bom_id, routing_id, warehouse_id, plan_qty, plan_start_date, plan_end_date, status_code, created_at)
           VALUES (my_company_id(), NEW.wo_no, NEW.item_id, NEW.bom_id, NEW.routing_id, NEW.warehouse_id, NEW.plan_qty, NEW.plan_start_date, NEW.plan_end_date, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.work_order
              SET wo_no = NEW.wo_no, item_id = NEW.item_id, bom_id = NEW.bom_id, routing_id = NEW.routing_id, warehouse_id = NEW.warehouse_id, plan_qty = NEW.plan_qty, plan_start_date = NEW.plan_start_date, plan_end_date = NEW.plan_end_date, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE work_order_id = OLD.work_order_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.work_order
            WHERE work_order_id = OLD.work_order_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_manufacturing_yield_metric_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_manufacturing_yield_metric_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'manufacturing', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO manufacturing.yield_metric (company_id, process_id, metric_date, yield_rate)
           VALUES (my_company_id(), NEW.process_id, NEW.metric_date, NEW.yield_rate)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE manufacturing.yield_metric
              SET process_id = NEW.process_id, metric_date = NEW.metric_date, yield_rate = NEW.yield_rate
            WHERE yield_metric_id = OLD.yield_metric_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM manufacturing.yield_metric
            WHERE yield_metric_id = OLD.yield_metric_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_invoice_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_invoice_detail_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_invoice_detail (purchase_invoice_id, line_no, item_id, qty, unit_price, amount, receipt_detail_id, purchase_order_detail_id)
           VALUES (NEW.purchase_invoice_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount, NEW.receipt_detail_id, NEW.purchase_order_detail_id)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_invoice_detail
              SET purchase_invoice_id = NEW.purchase_invoice_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount, receipt_detail_id = NEW.receipt_detail_id, purchase_order_detail_id = NEW.purchase_order_detail_id
            WHERE purchase_invoice_detail_id = OLD.purchase_invoice_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_invoice_detail
            WHERE purchase_invoice_detail_id = OLD.purchase_invoice_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_invoice_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_invoice_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_invoice (company_id, supplier_id, invoice_no, invoice_date, status_code, total_amount, created_at)
           VALUES (my_company_id(), NEW.supplier_id, NEW.invoice_no, NEW.invoice_date, NEW.status_code, NEW.total_amount, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_invoice
              SET supplier_id = NEW.supplier_id, invoice_no = NEW.invoice_no, invoice_date = NEW.invoice_date, status_code = NEW.status_code, total_amount = NEW.total_amount, created_at = NEW.created_at
            WHERE purchase_invoice_id = OLD.purchase_invoice_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_invoice
            WHERE purchase_invoice_id = OLD.purchase_invoice_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_order_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_order_detail_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_order_detail (purchase_order_id, line_no, item_id, qty, unit_price, amount, promised_date)
           VALUES (NEW.purchase_order_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount, NEW.promised_date)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_order_detail
              SET purchase_order_id = NEW.purchase_order_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount, promised_date = NEW.promised_date
            WHERE purchase_order_detail_id = OLD.purchase_order_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_order_detail
            WHERE purchase_order_detail_id = OLD.purchase_order_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_quotation_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_quotation_detail_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_quotation_detail (purchase_quotation_id, line_no, item_id, qty, unit_price, amount)
           VALUES (NEW.purchase_quotation_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_quotation_detail
              SET purchase_quotation_id = NEW.purchase_quotation_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount
            WHERE purchase_quotation_detail_id = OLD.purchase_quotation_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_quotation_detail
            WHERE purchase_quotation_detail_id = OLD.purchase_quotation_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_quotation_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_quotation_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_quotation (company_id, supplier_id, quotation_no, quotation_date, status_code, created_at)
           VALUES (my_company_id(), NEW.supplier_id, NEW.quotation_no, NEW.quotation_date, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_quotation
              SET supplier_id = NEW.supplier_id, quotation_no = NEW.quotation_no, quotation_date = NEW.quotation_date, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE purchase_quotation_id = OLD.purchase_quotation_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_quotation
            WHERE purchase_quotation_id = OLD.purchase_quotation_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_requisition_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_requisition_detail_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_requisition_detail (purchase_requisition_id, line_no, item_id, qty, required_date)
           VALUES (NEW.purchase_requisition_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.required_date)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_requisition_detail
              SET purchase_requisition_id = NEW.purchase_requisition_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, required_date = NEW.required_date
            WHERE purchase_requisition_detail_id = OLD.purchase_requisition_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_requisition_detail
            WHERE purchase_requisition_detail_id = OLD.purchase_requisition_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_requisition_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_requisition_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_requisition (company_id, requisition_no, requester_id, requisition_date, status_code, created_at)
           VALUES (my_company_id(), NEW.requisition_no, NEW.requester_id, NEW.requisition_date, NEW.status_code, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_requisition
              SET requisition_no = NEW.requisition_no, requester_id = NEW.requester_id, requisition_date = NEW.requisition_date, status_code = NEW.status_code, created_at = NEW.created_at
            WHERE purchase_requisition_id = OLD.purchase_requisition_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_requisition
            WHERE purchase_requisition_id = OLD.purchase_requisition_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_purchase_three_way_match_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_purchase_three_way_match_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.purchase_three_way_match (company_id, purchase_order_detail_id, receipt_detail_id, purchase_invoice_detail_id, matched_at, status_code)
           VALUES (my_company_id(), NEW.purchase_order_detail_id, NEW.receipt_detail_id, NEW.purchase_invoice_detail_id, NEW.matched_at, NEW.status_code)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.purchase_three_way_match
              SET purchase_order_detail_id = NEW.purchase_order_detail_id, receipt_detail_id = NEW.receipt_detail_id, purchase_invoice_detail_id = NEW.purchase_invoice_detail_id, matched_at = NEW.matched_at, status_code = NEW.status_code
            WHERE purchase_three_way_match_id = OLD.purchase_three_way_match_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.purchase_three_way_match
            WHERE purchase_three_way_match_id = OLD.purchase_three_way_match_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_supplier_address_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_supplier_address_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.supplier_address (supplier_id, address_type, postal_code, country_code, prefecture, city, address_line1, address_line2, is_default, created_at)
           VALUES (NEW.supplier_id, NEW.address_type, NEW.postal_code, NEW.country_code, NEW.prefecture, NEW.city, NEW.address_line1, NEW.address_line2, NEW.is_default, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.supplier_address
              SET supplier_id = NEW.supplier_id, address_type = NEW.address_type, postal_code = NEW.postal_code, country_code = NEW.country_code, prefecture = NEW.prefecture, city = NEW.city, address_line1 = NEW.address_line1, address_line2 = NEW.address_line2, is_default = NEW.is_default, created_at = NEW.created_at
            WHERE supplier_address_id = OLD.supplier_address_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.supplier_address
            WHERE supplier_address_id = OLD.supplier_address_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_supplier_contact_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_supplier_contact_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.supplier_contact (supplier_id, contact_name, department_name, email, phone, mobile, is_primary, is_active, created_at)
           VALUES (NEW.supplier_id, NEW.contact_name, NEW.department_name, NEW.email, NEW.phone, NEW.mobile, NEW.is_primary, NEW.is_active, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.supplier_contact
              SET supplier_id = NEW.supplier_id, contact_name = NEW.contact_name, department_name = NEW.department_name, email = NEW.email, phone = NEW.phone, mobile = NEW.mobile, is_primary = NEW.is_primary, is_active = NEW.is_active, created_at = NEW.created_at
            WHERE supplier_contact_id = OLD.supplier_contact_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.supplier_contact
            WHERE supplier_contact_id = OLD.supplier_contact_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_supplier_item_price_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_supplier_item_price_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.supplier_item_price (company_id, supplier_id, item_id, price, currency_code, valid_from, valid_to, is_active)
           VALUES (my_company_id(), NEW.supplier_id, NEW.item_id, NEW.price, NEW.currency_code, NEW.valid_from, NEW.valid_to, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.supplier_item_price
              SET supplier_id = NEW.supplier_id, item_id = NEW.item_id, price = NEW.price, currency_code = NEW.currency_code, valid_from = NEW.valid_from, valid_to = NEW.valid_to, is_active = NEW.is_active
            WHERE supplier_item_price_id = OLD.supplier_item_price_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.supplier_item_price
            WHERE supplier_item_price_id = OLD.supplier_item_price_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: trg_v_purchase_supplier_payment_term_iud(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.trg_v_purchase_supplier_payment_term_iud() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'purchase', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO purchase.supplier_payment_term (supplier_id, payment_term_id, payment_method_code, valid_from, valid_to, is_active)
           VALUES (NEW.supplier_id, NEW.payment_term_id, NEW.payment_method_code, NEW.valid_from, NEW.valid_to, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE purchase.supplier_payment_term
              SET supplier_id = NEW.supplier_id, payment_term_id = NEW.payment_term_id, payment_method_code = NEW.payment_method_code, valid_from = NEW.valid_from, valid_to = NEW.valid_to, is_active = NEW.is_active
            WHERE supplier_payment_term_id = OLD.supplier_payment_term_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM purchase.supplier_payment_term
            WHERE supplier_payment_term_id = OLD.supplier_payment_term_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.billing_detail (billing_id, line_no, item_id, qty, unit_price, amount, tax_category_code)
           VALUES (NEW.billing_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount, NEW.tax_category_code)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.billing_detail
              SET billing_id = NEW.billing_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount, tax_category_code = NEW.tax_category_code
            WHERE billing_detail_id = OLD.billing_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.billing_detail
            WHERE billing_detail_id = OLD.billing_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.customer_address (customer_id, address_type, postal_code, country_code, prefecture, city, address_line1, address_line2, is_default, created_at)
           VALUES (NEW.customer_id, NEW.address_type, NEW.postal_code, NEW.country_code, NEW.prefecture, NEW.city, NEW.address_line1, NEW.address_line2, NEW.is_default, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.customer_address
              SET customer_id = NEW.customer_id, address_type = NEW.address_type, postal_code = NEW.postal_code, country_code = NEW.country_code, prefecture = NEW.prefecture, city = NEW.city, address_line1 = NEW.address_line1, address_line2 = NEW.address_line2, is_default = NEW.is_default, created_at = NEW.created_at
            WHERE customer_address_id = OLD.customer_address_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.customer_address
            WHERE customer_address_id = OLD.customer_address_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.customer_contact (customer_id, contact_name, department_name, email, phone, mobile, is_primary, is_active, created_at)
           VALUES (NEW.customer_id, NEW.contact_name, NEW.department_name, NEW.email, NEW.phone, NEW.mobile, NEW.is_primary, NEW.is_active, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.customer_contact
              SET customer_id = NEW.customer_id, contact_name = NEW.contact_name, department_name = NEW.department_name, email = NEW.email, phone = NEW.phone, mobile = NEW.mobile, is_primary = NEW.is_primary, is_active = NEW.is_active, created_at = NEW.created_at
            WHERE customer_contact_id = OLD.customer_contact_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.customer_contact
            WHERE customer_contact_id = OLD.customer_contact_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.customer (company_id, customer_code, customer_name, billing_address, shipping_address, payment_term, credit_limit, is_active, created_at)
           VALUES (my_company_id(), NEW.customer_code, NEW.customer_name, NEW.billing_address, NEW.shipping_address, NEW.payment_term, NEW.credit_limit, NEW.is_active, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.customer
              SET customer_code = NEW.customer_code, customer_name = NEW.customer_name, billing_address = NEW.billing_address, shipping_address = NEW.shipping_address, payment_term = NEW.payment_term, credit_limit = NEW.credit_limit, is_active = NEW.is_active, created_at = NEW.created_at
            WHERE customer_id = OLD.customer_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.customer
            WHERE customer_id = OLD.customer_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.customer_payment_term (customer_id, payment_term_id, payment_method_code, valid_from, valid_to, is_active)
           VALUES (NEW.customer_id, NEW.payment_term_id, NEW.payment_method_code, NEW.valid_from, NEW.valid_to, NEW.is_active)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.customer_payment_term
              SET customer_id = NEW.customer_id, payment_term_id = NEW.payment_term_id, payment_method_code = NEW.payment_method_code, valid_from = NEW.valid_from, valid_to = NEW.valid_to, is_active = NEW.is_active
            WHERE customer_payment_term_id = OLD.customer_payment_term_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.customer_payment_term
            WHERE customer_payment_term_id = OLD.customer_payment_term_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.invoice_pdf (company_id, billing_id, file_path, created_at)
           VALUES (my_company_id(), NEW.billing_id, NEW.file_path, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.invoice_pdf
              SET billing_id = NEW.billing_id, file_path = NEW.file_path, created_at = NEW.created_at
            WHERE invoice_pdf_id = OLD.invoice_pdf_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.invoice_pdf
            WHERE invoice_pdf_id = OLD.invoice_pdf_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.item_category (company_id, category_code, category_name, parent_category_id, category_level)
           VALUES (my_company_id(), NEW.category_code, NEW.category_name, NEW.parent_category_id, NEW.category_level)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.item_category
              SET category_code = NEW.category_code, category_name = NEW.category_name, parent_category_id = NEW.parent_category_id, category_level = NEW.category_level
            WHERE item_category_id = OLD.item_category_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.item_category
            WHERE item_category_id = OLD.item_category_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.item (company_id, item_code, item_name, item_category_id, uom, is_active, created_at)
           VALUES (my_company_id(), NEW.item_code, NEW.item_name, NEW.item_category_id, NEW.uom, NEW.is_active, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.item
              SET item_code = NEW.item_code, item_name = NEW.item_name, item_category_id = NEW.item_category_id, uom = NEW.uom, is_active = NEW.is_active, created_at = NEW.created_at
            WHERE item_id = OLD.item_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.item
            WHERE item_id = OLD.item_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.item_uom (item_id, uom_code, usage_type, is_primary)
           VALUES (NEW.item_id, NEW.uom_code, NEW.usage_type, NEW.is_primary)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.item_uom
              SET item_id = NEW.item_id, uom_code = NEW.uom_code, usage_type = NEW.usage_type, is_primary = NEW.is_primary
            WHERE item_uom_id = OLD.item_uom_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.item_uom
            WHERE item_uom_id = OLD.item_uom_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.order_detail (order_id, line_no, item_id, qty, unit_price, amount, requested_ship_date)
           VALUES (NEW.order_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount, NEW.requested_ship_date)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.order_detail
              SET order_id = NEW.order_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount, requested_ship_date = NEW.requested_ship_date
            WHERE order_detail_id = OLD.order_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.order_detail
            WHERE order_detail_id = OLD.order_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.return_detail (return_id, line_no, item_id, qty, reason_code)
           VALUES (NEW.return_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.reason_code)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.return_detail
              SET return_id = NEW.return_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, reason_code = NEW.reason_code
            WHERE return_detail_id = OLD.return_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.return_detail
            WHERE return_detail_id = OLD.return_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           VALUES (my_company_id(), NEW.quotation_no, NEW.customer_id, NEW.quotation_date, NEW.status_code, NEW.created_by, NEW.created_at)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
              SET quotation_no = NEW.quotation_no, customer_id = NEW.customer_id, quotation_date = NEW.quotation_date, status_code = NEW.status_code, created_by = NEW.created_by, created_at = NEW.created_at
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
--

    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'sales', 'public'
    AS $$
       BEGIN
         IF TG_OP = 'INSERT' THEN
           INSERT INTO sales.shipping_detail (shipping_id, order_detail_id, line_no, item_id, qty)
           VALUES (NEW.shipping_id, NEW.order_detail_id, NEW.line_no, NEW.item_id, NEW.qty)
           RETURNING * INTO NEW;
           RETURN NEW;

         ELSIF TG_OP = 'UPDATE' THEN
           UPDATE sales.shipping_detail
              SET shipping_id = NEW.shipping_id, order_detail_id = NEW.order_detail_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty
            WHERE shipping_detail_id = OLD.shipping_detail_id;
           RETURN NEW;

         ELSIF TG_OP = 'DELETE' THEN
           DELETE FROM sales.shipping_detail
            WHERE shipping_detail_id = OLD.shipping_detail_id;
           RETURN OLD;
         END IF;

         RETURN NULL;
       END;
       $$;


--
-- Name: request_order_approval(uuid, bigint, text, text, text); Type: FUNCTION; Schema: sales; Owner: -
--

CREATE FUNCTION sales.request_order_approval(p_company_id uuid, p_order_id bigint, p_order_no text, p_policy_id text, p_reason text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update sales.order_header
     set status_code = 'pending_approval'
   where order_id = p_order_id;

  insert into approval_request (
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    reason,
    status
  ) values (
    p_company_id,
    'sales',
    'order',
    p_order_no,
    p_order_id,
    p_reason,
    'pending'
  );
end;
$$;


--
-- Name: request_order_approval_safe(uuid, bigint, text, text, text); Type: FUNCTION; Schema: sales; Owner: -
--

CREATE FUNCTION sales.request_order_approval_safe(p_company_id uuid, p_order_id bigint, p_order_no text, p_policy_id text, p_reason text) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN

  -- =====================================================
  -- 🔥 ERP OS GUARD（Fail-Closed）
  -- =====================================================
  PERFORM core.assert_os_enabled('sales');

  -- 既存ロジック
  IF EXISTS (
    SELECT 1
      FROM approval_request
     WHERE domain = 'sales'
       AND entity_type = 'order'
       AND order_id = p_order_id
       AND status = 'pending'
  ) THEN
    RETURN;
  END IF;

  UPDATE sales.order_header
     SET status_code = 'pending_approval'
   WHERE order_id = p_order_id;

  INSERT INTO approval_request (
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    reason,
    status
  )
  VALUES (
    p_company_id,
    'sales',
    'order',
    p_order_no,
    p_order_id,
    p_reason,
    'pending'
  );

END;
$$;


--
-- Name: order_header; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.order_header (
    order_id bigint NOT NULL,
    company_id uuid NOT NULL,
    order_no text NOT NULL,
    customer_id bigint NOT NULL,
    order_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'OPEN'::text NOT NULL,
    remarks text,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_order_status CHECK ((status_code = ANY (ARRAY['draft'::text, 'confirmed'::text, 'pending_approval'::text, 'approved'::text, 'rejected'::text, 'cancelled'::text])))
);

ALTER TABLE ONLY sales.order_header FORCE ROW LEVEL SECURITY;


--
-- Name: rpc_list_orders(date, date); Type: FUNCTION; Schema: sales; Owner: -
--

CREATE FUNCTION sales.rpc_list_orders(p_from date DEFAULT NULL::date, p_to date DEFAULT NULL::date) RETURNS SETOF sales.order_header
    LANGUAGE plpgsql SECURITY DEFINER
    AS $$
DECLARE
  v_company_id uuid := public.my_company_id();
BEGIN
  PERFORM core.fn_log_read_event(
    v_company_id,
    'sales.order_header',
    '',
    jsonb_build_object('from', p_from, 'to', p_to)
  );

  RETURN QUERY
  SELECT *
  FROM sales.order_header
  WHERE company_id = v_company_id
    AND (p_from IS NULL OR order_date >= p_from)
    AND (p_to   IS NULL OR order_date <= p_to)
  ORDER BY order_date DESC, order_id DESC;
END;
$$;


--
-- Name: ai_optimize_runtime(integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.ai_optimize_runtime(p_window_min integer DEFAULT 10) RETURNS TABLE(kind text, code text, old_val integer, new_val integer, reason text)
    LANGUAGE plpgsql
    AS $$
declare
  win interval := (coalesce(p_window_min,10) || ' minutes')::interval;
  min_i int := 10;
  max_i int := 600;
begin
  return query
  with backlog as (
    select r.command_code, count(*) as pending_cnt
      from system.exec_run_request r
     where r.status='PENDING'
     group by r.command_code
  ),
  stats as (
    select
      r.command_code,
      count(*) filter (where r.completed_at >= now()-win and r.status='DONE') as ok_cnt,
      count(*) filter (where r.completed_at >= now()-win and r.status='FAILED') as ng_cnt
    from system.exec_run_request r
    group by r.command_code
  ),
  lc as (
    select loop_code, command_code, interval_sec
      from system.loop_config
     where is_enabled=true
  ),
  j as (
    select
      lc.loop_code,
      lc.command_code,
      lc.interval_sec as old_interval,
      coalesce(b.pending_cnt,0) as pending_cnt,
      coalesce(s.ok_cnt,0) as ok_cnt,
      coalesce(s.ng_cnt,0) as ng_cnt
    from lc
    left join backlog b on b.command_code = lc.command_code
    left join stats s on s.command_code = lc.command_code
  ),
  d as (
    select
      j.loop_code,
      j.command_code,
      j.old_interval,
      case
        when (j.ok_cnt + j.ng_cnt) = 0 and j.pending_cnt >= 50 then least(max_i, j.old_interval * 2)
        when (j.ok_cnt + j.ng_cnt) > 0 and (j.ng_cnt::numeric / (j.ok_cnt + j.ng_cnt)) >= 0.5 then least(max_i, j.old_interval * 2)
        when j.pending_cnt >= 200 then least(max_i, j.old_interval * 2)
        when j.pending_cnt <= 5 and (j.ok_cnt + j.ng_cnt) > 0 and (j.ok_cnt::numeric / (j.ok_cnt + j.ng_cnt)) >= 0.9 then greatest(min_i, (j.old_interval * 8 / 10))
        else j.old_interval
      end as new_interval,
      case
        when (j.ok_cnt + j.ng_cnt) = 0 and j.pending_cnt >= 50 then 'no stats + backlog high -> slow'
        when (j.ok_cnt + j.ng_cnt) > 0 and (j.ng_cnt::numeric / (j.ok_cnt + j.ng_cnt)) >= 0.5 then 'fail rate high -> slow'
        when j.pending_cnt >= 200 then 'backlog huge -> slow'
        when j.pending_cnt <= 5 and (j.ok_cnt + j.ng_cnt) > 0 and (j.ok_cnt::numeric / (j.ok_cnt + j.ng_cnt)) >= 0.9 then 'mostly ok + low backlog -> speed'
        else 'keep'
      end as reason
    from j
  )
  update system.loop_config lc
     set interval_sec = d.new_interval
    from d
   where lc.loop_code = d.loop_code
     and d.new_interval <> d.old_interval
  returning 'loop_interval'::text, lc.loop_code::text, d.old_interval::int, d.new_interval::int, d.reason::text;
end;
$$;


--
-- Name: approve_request_and_enqueue(bigint, text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.approve_request_and_enqueue(p_approval_request_id bigint, p_comment text DEFAULT NULL::text) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  rid bigint;
begin
  update system.approval_request
     set approval_status = 'APPROVED',
         approved_at = now()
   where approval_request_id = p_approval_request_id;

  insert into system.approval_action_log(approval_request_id, step_no, action, action_by, comment)
  values (p_approval_request_id, 1, 'APPROVE', auth.uid(), p_comment);

  rid := system.enqueue_exec_from_approval(p_approval_request_id);
  return rid;
end;
$$;


--
-- Name: autotune_loop_config(integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.autotune_loop_config(p_window_min integer DEFAULT 10) RETURNS TABLE(loop_code text, old_interval integer, new_interval integer, reason text)
    LANGUAGE plpgsql
    AS $$
declare
  win interval := (coalesce(p_window_min,10) || ' minutes')::interval;
  min_i int := 10;
  max_i int := 600;
begin
  return query
  with base as (
    select lc.loop_code, lc.interval_sec, lc.command_code
      from system.loop_config lc
     where lc.is_enabled = true
  ),
  stats as (
    select
      r.command_code,
      count(*) filter (where r.completed_at >= now()-win and r.status='DONE') as ok_cnt,
      count(*) filter (where r.completed_at >= now()-win and r.status='FAILED') as ng_cnt
    from system.exec_run_request r
    group by r.command_code
  ),
  joined as (
    select
      b.loop_code,
      b.interval_sec as old_interval,
      coalesce(s.ok_cnt,0) as ok_cnt,
      coalesce(s.ng_cnt,0) as ng_cnt
    from base b
    left join stats s on s.command_code = b.command_code
  ),
  decision as (
    select
      j.loop_code,
      j.old_interval,
      case
        when (j.ok_cnt + j.ng_cnt) = 0 then j.old_interval
        when j.ng_cnt * 1.0 / (j.ok_cnt + j.ng_cnt) >= 0.5 then least(max_i, greatest(min_i, (j.old_interval * 2)))
        when j.ok_cnt * 1.0 / (j.ok_cnt + j.ng_cnt) >= 0.9 then greatest(min_i, (j.old_interval * 8 / 10))
        else j.old_interval
      end as new_interval,
      case
        when (j.ok_cnt + j.ng_cnt) = 0 then 'no recent jobs'
        when j.ng_cnt * 1.0 / (j.ok_cnt + j.ng_cnt) >= 0.5 then 'too many failures -> slow down'
        when j.ok_cnt * 1.0 / (j.ok_cnt + j.ng_cnt) >= 0.9 then 'mostly ok -> speed up'
        else 'keep'
      end as reason
    from joined j
  )
  update system.loop_config lc
     set interval_sec = d.new_interval
    from decision d
   where lc.loop_code = d.loop_code
     and d.new_interval <> d.old_interval
  returning d.loop_code, d.old_interval, d.new_interval, d.reason;
end;
$$;


--
-- Name: autotune_loops(timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.autotune_loops(p_start timestamp with time zone, p_end timestamp with time zone) RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  s record;
  r record;
  ratio numeric;
  new_interval int;
  changed int := 0;
begin
  -- compute stats first (idempotent-ish: duplicates allowed; acceptable as history)
  perform system.compute_loop_sla(p_start, p_end);

  for s in
    select distinct on (loop_code)
      loop_code, tick_count, fail_count
    from system.loop_sla_stat
    where window_start = p_start and window_end = p_end
    order by loop_code, computed_at desc
  loop
    select * into r
      from system.loop_autotune_rule
     where loop_code = s.loop_code
       and is_active = true;

    if r.rule_id is null then
      continue;
    end if;

    if s.tick_count <= 0 then
      continue;
    end if;

    ratio := (s.fail_count::numeric / s.tick_count::numeric);

    select interval_sec into new_interval
      from system.loop_config
     where loop_code = s.loop_code;

    if new_interval is null then
      continue;
    end if;

    if ratio >= r.fail_ratio_threshold then
      new_interval := least(r.interval_max_sec, new_interval + r.step_up_sec);
    else
      new_interval := greatest(r.interval_min_sec, new_interval - r.step_down_sec);
    end if;

    update system.loop_config
       set interval_sec = new_interval,
           updated_at = now()
     where loop_code = s.loop_code;

    changed := changed + 1;
  end loop;

  return changed;
end;
$$;


--
-- Name: calc_next_run_at(timestamp with time zone, integer, integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.calc_next_run_at(p_from timestamp with time zone, p_interval_sec integer, p_jitter_sec integer) RETURNS timestamp with time zone
    LANGUAGE sql
    AS $$
  select
    coalesce(p_from, now())
    + make_interval(secs => greatest(coalesce(p_interval_sec,60),1))
    + make_interval(secs => (case when coalesce(p_jitter_sec,0) <= 0 then 0
                                  else (floor(random() * (p_jitter_sec+1)))::int end));
$$;


--
-- Name: complete_ai_task(bigint, boolean, jsonb, text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.complete_ai_task(p_task_id bigint, p_success boolean, p_result jsonb DEFAULT NULL::jsonb, p_error text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update system.ai_task
     set status = case when p_success then 'DONE' else 'FAILED' end,
         completed_at = now(),
         result_json = p_result,
         error_text = p_error
   where task_id = p_task_id;

  insert into system.ai_task_run(task_id, run_status, note)
  values (p_task_id, case when p_success then 'DONE' else 'FAIL' end,
          case when p_success then null else coalesce(p_error,'') end);
end;
$$;


--
-- Name: complete_exec_request(bigint, integer, text, text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.complete_exec_request(p_request_id bigint, p_exit_code integer, p_stdout text, p_stderr text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update system.exec_run_request
     set status = case when coalesce(p_exit_code,1)=0 then 'DONE' else 'FAILED' end,
         completed_at = now(),
         exit_code = p_exit_code,
         stdout_text = p_stdout,
         stderr_text = p_stderr
   where request_id = p_request_id;
end;
$$;


--
-- Name: compute_loop_sla(timestamp with time zone, timestamp with time zone); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.compute_loop_sla(p_start timestamp with time zone, p_end timestamp with time zone) RETURNS integer
    LANGUAGE plpgsql
    AS $$
declare
  rec record;
  n int := 0;
begin
  for rec in
    select
      loop_code,
      count(*) filter (where tick_status in ('DONE','FAIL')) as tick_count,
      count(*) filter (where tick_status = 'FAIL') as fail_count
    from system.loop_tick_log
    where created_at >= p_start
      and created_at <  p_end
    group by loop_code
  loop
    insert into system.loop_sla_stat(loop_code, window_start, window_end, tick_count, fail_count)
    values (rec.loop_code, p_start, p_end, rec.tick_count::int, rec.fail_count::int);
    n := n + 1;
  end loop;

  return n;
end;
$$;


--
-- Name: enqueue_exec_from_approval(bigint); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.enqueue_exec_from_approval(p_approval_request_id bigint) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  ar record;
  mp record;
  rid bigint;
begin
  select * into ar
    from system.approval_request
   where approval_request_id = p_approval_request_id;

  if ar.approval_request_id is null then
    raise exception 'approval_request not found: %', p_approval_request_id;
  end if;

  if ar.approval_status <> 'APPROVED' then
    raise exception 'approval_status is not APPROVED: %', ar.approval_status;
  end if;

  select * into mp
    from system.approval_exec_map
   where approval_flow_code = ar.approval_flow_code;

  if mp.approval_flow_code is null then
    raise exception 'approval_exec_map missing for flow: %', ar.approval_flow_code;
  end if;

  insert into system.exec_run_request(command_code, args_json, priority, status, requested_by, worker_tag)
  values (
    mp.command_code,
    jsonb_build_object(
      'approval_request_id', ar.approval_request_id::text,
      'business_table', ar.business_table,
      'business_id', ar.business_id::text
    ),
    100,
    'PENDING',
    auth.uid(),
    mp.worker_tag
  )
  returning request_id into rid;

  return rid;
end;
$$;


--
-- Name: enqueue_notification(text, jsonb); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.enqueue_notification(p_event_type text, p_payload jsonb) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  rid bigint;
begin
  insert into ops.notification_outbox(channel_type, destination, payload)
  select e.channel_type, e.destination,
         jsonb_build_object(
           'event_type', p_event_type,
           'ts', now(),
           'payload', coalesce(p_payload,'{}'::jsonb)
         )
    from system.notification_subscription s
    join system.notification_endpoint e on e.endpoint_code = s.endpoint_code
   where s.event_type = p_event_type
     and s.is_active = true
     and e.is_active = true;

  -- last inserted id is not deterministic if multiple rows; return 0 for "ok"
  rid := 0;
  return rid;
end;
$$;


--
-- Name: enqueue_ops_for_finalized(text, text, bigint, jsonb); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.enqueue_ops_for_finalized(p_function_code text, p_business_table text, p_business_id bigint, p_payload jsonb DEFAULT '{}'::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
DECLARE
  v_doc text;
  v_gen boolean;
  v_send boolean;
  v_job_pdf bigint;
  v_job_send bigint;
BEGIN
  SELECT document_type_code, generate_pdf, auto_send
    INTO v_doc, v_gen, v_send
    FROM system.business_ops_map
   WHERE function_code = p_function_code;

  IF NOT FOUND THEN
    RETURN jsonb_build_object(
      'enqueued', false,
      'reason', 'no business_ops_map for function_code',
      'function_code', p_function_code
    );
  END IF;

  IF v_gen THEN
    v_job_pdf := ops.enqueue_generate_pdf(
      p_function_code, v_doc, p_business_table, p_business_id,
      jsonb_build_object('doc', v_doc, 'business_table', p_business_table, 'business_id', p_business_id) || COALESCE(p_payload,'{}'::jsonb),
      100
    );
  END IF;

  IF v_send THEN
    v_job_send := ops.enqueue_send_document(
      p_function_code, v_doc, p_business_table, p_business_table::text, -- placeholder? NO: must be bigint; use p_business_id
      '{}'::jsonb, 90
    );
    -- ↑ ここは誤り防止のため、正しい insert を再実行で上書きする
    --    （既に入ってしまうのを防ぐため、直下で正しい enqueue を作り直す）
    DELETE FROM ops.ops_job_queue
     WHERE job_id = v_job_send AND business_id IS NULL;

    v_job_send := ops.enqueue_send_document(
      p_function_code, v_doc, p_business_table, p_business_id,
      jsonb_build_object('doc', v_doc, 'business_table', p_business_table, 'business_id', p_business_id) || COALESCE(p_payload,'{}'::jsonb),
      90
    );
  END IF;

  RETURN jsonb_build_object(
    'enqueued', true,
    'function_code', p_function_code,
    'document_type_code', v_doc,
    'job_generate_pdf', v_job_pdf,
    'job_send_document', v_job_send
  );
END;
$$;


--
-- Name: enqueue_ops_for_finalized_business(text, bigint, text, uuid); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.enqueue_ops_for_finalized_business(p_function_code text, p_document_id bigint, p_business_table text, p_actor uuid DEFAULT auth.uid()) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
declare
  v_doc_type text;
  v_gen boolean;
  v_send boolean;
  v_job_pdf bigint;
  v_job_send bigint;
begin
  select document_type_code, generate_pdf, auto_send
    into v_doc_type, v_gen, v_send
    from system.business_ops_map
   where function_code = p_function_code;

  if v_doc_type is null then
    return jsonb_build_object('ok', false, 'reason', 'business_ops_map_not_found', 'function_code', p_function_code);
  end if;

  -- PDFジョブ
  if v_gen then
    v_job_pdf := ops.enqueue_job(
      'GENERATE_PDF',
      jsonb_build_object(
        'function_code', p_function_code,
        'document_type_code', v_doc_type,
        'document_id', p_document_id,
        'business_table', p_business_table
      ),
      now(), 50, 3, p_actor
    );
  end if;

  -- 送付ジョブ（PDF後でも/並列でもOK。ワーカー側で依存を見る想定）
  if v_send then
    v_job_send := ops.enqueue_job(
      'SEND_DOCUMENT',
      jsonb_build_object(
        'function_code', p_function_code,
        'document_type_code', v_doc_type,
        'document_id', p_document_id,
        'business_table', p_business_table,
        'channels', jsonb_build_array('EMAIL','LINE')  -- 既定（後で変更可）
      ),
      now(), 60, 3, p_actor
    );
  end if;

  return jsonb_build_object(
    'ok', true,
    'pdf_job_id', v_job_pdf,
    'send_job_id', v_job_send
  );
end;
$$;


--
-- Name: finalize_business(text, text, bigint); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.finalize_business(p_function_code text, p_target_table text, p_business_id bigint) RETURNS void
    LANGUAGE plpgsql
    AS $_$
declare
  v_flow_code text;
begin
  -- 承認フロー取得
  select m.approval_flow_code
    into v_flow_code
    from system.action_approval_map m
   where m.action_code = 'FINALIZE'
     and m.function_code = p_function_code;

  if v_flow_code is not null then
    insert into system.approval_request(
      approval_flow_code,
      business_table,
      business_id,
      approval_status,
      requested_by
    ) values (
      v_flow_code,
      p_target_table,
      p_business_id,
      'REQUESTED',
      auth.uid()
    );
  else
    execute format(
      'update %s set status = %L where id = $1',
      p_target_table, 'FINALIZED'
    ) using p_business_id;
  end if;

  perform system.log_operation(
    'FINALIZE_REQUEST',
    p_target_table,
    jsonb_build_object('id', p_business_id)
  );
end;
$_$;


--
-- Name: get_active_loop_configs(); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.get_active_loop_configs() RETURNS TABLE(loop_code text, command_code text, interval_sec integer, jitter_sec integer, command_text text, next_run_at timestamp with time zone)
    LANGUAGE sql
    AS $$
  select
    lc.loop_code,
    lc.command_code,
    lc.interval_sec,
    lc.jitter_sec,
    c.command_text,
    lc.next_run_at
  from system.loop_config lc
  join system.exec_command c on c.command_code = lc.command_code
  where lc.is_enabled = true
    and c.is_active = true;
$$;


--
-- Name: get_due_loops(); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.get_due_loops() RETURNS TABLE(loop_code text, command_code text, interval_sec integer, jitter_sec integer, command_text text)
    LANGUAGE sql
    AS $$
  select
    lc.loop_code,
    lc.command_code,
    lc.interval_sec,
    lc.jitter_sec,
    c.command_text
  from system.loop_config lc
  join system.exec_command c on c.command_code = lc.command_code
  where lc.is_enabled = true
    and c.is_active = true
    and coalesce((select is_enabled from system.runtime_killswitch where key='GLOBAL'), false) = false
    and (
      lc.next_run_at is null
      or lc.next_run_at <= now()
    );
$$;


--
-- Name: get_due_loops(timestamp with time zone); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.get_due_loops(p_now timestamp with time zone DEFAULT now()) RETURNS TABLE(loop_code text, command_code text, interval_sec integer, jitter_sec integer, command_text text)
    LANGUAGE sql
    AS $$
  select
    lc.loop_code,
    lc.command_code,
    lc.interval_sec,
    lc.jitter_sec,
    c.command_text
  from system.loop_config lc
  join system.exec_command c on c.command_code = lc.command_code
  where lc.is_enabled = true
    and c.is_active = true
    and (lc.next_run_at is null or lc.next_run_at <= p_now);
$$;


--
-- Name: log_operation(uuid, text, text, text, text, text, text, text, text, text); Type: FUNCTION; Schema: system; Owner: -
--

    LANGUAGE plpgsql
    AS $$
begin
  insert into system.operation_log (
    session_id,
    module_code,
    function_code,
    screen_code,
    operation_type,
    target_table,
    target_id,
    operation_status,
    operated_by,
    error_message
  )
  values (
    p_session_id,
    p_module_code,
    p_function_code,
    p_screen_code,
    p_operation_type,
    p_target_table,
    p_target_id,
    p_operation_status,
    auth.uid(),
    p_error_message
  );
end;
$$;


--
-- Name: loop_mark_done(text, text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.loop_mark_done(p_loop_code text, p_note text DEFAULT NULL::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  update system.loop_config
     set last_run_at = now(),
         next_run_at = system.calc_next_run_at(now(), interval_sec, jitter_sec),
         updated_at = now()
   where loop_code = p_loop_code;

  insert into system.loop_tick_log(loop_code, tick_status, note) values (p_loop_code,'DONE',p_note);
end;
$$;


--
-- Name: loop_mark_start(text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.loop_mark_start(p_loop_code text) RETURNS void
    LANGUAGE plpgsql
    AS $$
begin
  insert into system.loop_tick_log(loop_code, tick_status) values (p_loop_code,'START');
end;
$$;


--
-- Name: mark_loop_ran(text, integer, integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.mark_loop_ran(p_loop_code text, p_interval_sec integer, p_jitter_sec integer) RETURNS void
    LANGUAGE plpgsql
    AS $$
declare
  j int;
begin
  j := greatest(coalesce(p_jitter_sec,0),0);
  update system.loop_config
     set last_run_at = now(),
         next_run_at = now()
           + (coalesce(p_interval_sec,60) || ' seconds')::interval
           + ((floor(random()*(j+1))::int) || ' seconds')::interval
   where loop_code = p_loop_code;
end;
$$;


--
-- Name: pick_next_ai_task(text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.pick_next_ai_task(p_agent_code text) RETURNS TABLE(task_id bigint, task_type text, input_json jsonb)
    LANGUAGE plpgsql
    AS $$
declare
  r record;
begin
  for r in
    select *
      from system.ai_task
     where status='PENDING'
       and agent_code=p_agent_code
     order by priority asc, requested_at asc
     for update skip locked
     limit 1
  loop
    update system.ai_task
       set status='RUNNING', started_at=now()
     where task_id=r.task_id;

    insert into system.ai_task_run(task_id, run_status, note)
    values (r.task_id, 'START', null);

    task_id := r.task_id;
    task_type := r.task_type;
    input_json := r.input_json;
    return next;
    return;
  end loop;

  return;
end;
$$;


--
-- Name: pick_next_exec_request(uuid); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.pick_next_exec_request(p_worker_id uuid) RETURNS TABLE(request_id bigint, command_code text, command_text text, args_json_text text, priority integer)
    LANGUAGE plpgsql
    AS $$
begin
  if coalesce((select is_enabled from system.runtime_killswitch where key='GLOBAL'), false) then
    return;
  end if;

  return query
  with picked as (
    select r.request_id
      from system.exec_run_request r
     where r.status = 'PENDING'
     order by r.priority asc, r.requested_at asc
     for update skip locked
     limit 1
  )
  update system.exec_run_request r
     set status='RUNNING',
         picked_by = p_worker_id,
         picked_at = now()
    from picked
   where r.request_id = picked.request_id
  returning
    r.request_id,
    r.command_code,
    (select c.command_text from system.exec_command c where c.command_code=r.command_code),
    r.args_json::text,
    r.priority;
end;
$$;


--
-- Name: pick_next_exec_request(text, text); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.pick_next_exec_request(p_worker_tag text DEFAULT NULL::text, p_command_code text DEFAULT NULL::text) RETURNS TABLE(request_id bigint, command_code text, args_json jsonb, priority integer, rendered_command text)
    LANGUAGE plpgsql
    AS $$
declare
  r record;
  cmd_text text;
begin
  for r in
    select *
      from system.exec_run_request
     where status = 'PENDING'
       and (p_worker_tag is null or worker_tag is null or worker_tag = p_worker_tag)
       and (p_command_code is null or command_code = p_command_code)
     order by priority asc, requested_at asc
     for update skip locked
     limit 1
  loop
    select c.command_text into cmd_text
      from system.exec_command c
     where c.command_code = r.command_code
       and c.is_active = true;

    cmd_text := system.render_command(cmd_text, r.args_json);

    update system.exec_run_request
       set status = 'RUNNING',
           picked_by = auth.uid(),
           picked_at = now(),
           rendered_command = cmd_text
     where request_id = r.request_id;

    request_id := r.request_id;
    command_code := r.command_code;
    args_json := r.args_json;
    priority := r.priority;
    rendered_command := cmd_text;
    return next;
    return;
  end loop;

  return;
end;
$$;


--
-- Name: render_command(text, jsonb); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.render_command(p_command_text text, p_args jsonb) RETURNS text
    LANGUAGE plpgsql
    AS $$
declare
  k text;
  v text;
  out_text text := coalesce(p_command_text,'');
begin
  if p_args is null then
    return out_text;
  end if;

  for k in
    select jsonb_object_keys(p_args)
  loop
    v := coalesce(p_args->>k,'');
    -- replace {{k}} occurrences
    out_text := replace(out_text, '{{' || k || '}}', v);
  end loop;

  return out_text;
end;
$$;


--
-- Name: request_exec(text, jsonb, integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.request_exec(p_command_code text, p_args jsonb DEFAULT '{}'::jsonb, p_priority integer DEFAULT 100) RETURNS bigint
    LANGUAGE plpgsql
    AS $$
declare
  rid bigint;
begin
  insert into system.exec_run_request(command_code, args_json, priority, requested_by)
  values (p_command_code, coalesce(p_args,'{}'::jsonb), coalesce(p_priority,100), auth.uid())
  returning request_id into rid;

  return rid;
end;
$$;


--
-- Name: request_exec_simple(text, jsonb, integer); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.request_exec_simple(p_command_code text, p_args jsonb DEFAULT '{}'::jsonb, p_priority integer DEFAULT 100) RETURNS bigint
    LANGUAGE sql
    AS $$
  select system.request_exec(p_command_code, coalesce(p_args,'{}'::jsonb), coalesce(p_priority,100));
$$;


--
-- Name: tg_exec_run_notify(); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.tg_exec_run_notify() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
  if (tg_op = 'UPDATE') then
    if (old.status is distinct from new.status) then
      if new.status = 'DONE' then
        perform system.enqueue_notification(
          'EXEC_DONE',
          jsonb_build_object(
            'request_id', new.request_id,
            'command_code', new.command_code,
            'exit_code', new.exit_code
          )
        );
      elsif new.status = 'FAILED' then
        perform system.enqueue_notification(
          'EXEC_FAILED',
          jsonb_build_object(
            'request_id', new.request_id,
            'command_code', new.command_code,
            'exit_code', new.exit_code,
            'stderr_head', left(coalesce(new.stderr_text,''), 500)
          )
        );
      end if;
    end if;
  end if;
  return new;
end;
$$;


--
-- Name: tg_set_updated_at(); Type: FUNCTION; Schema: system; Owner: -
--

CREATE FUNCTION system.tg_set_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
    begin
      new.updated_at := now();
      return new;
    end;
    $$;


--
--

    LANGUAGE plpgsql
    AS $$
declare
  v_feature_key text;
  v_enabled boolean;
  v_policy_key text;
  v_policy_yaml text;
begin
  select * into v
   where approval_request_id = p_approval_request_id
     and status = 'approved';

  if not found then
    return;
  end if;

  if v.request_type = 'feature_change' then
    v_feature_key := v.detail->>'feature_key';
    v_enabled := coalesce((v.detail->>'enabled')::boolean, false);

    insert into licensing.company_feature(company_id, feature_key, enabled)
    values (v.company_id, v_feature_key, v_enabled)
    on conflict (company_id, feature_key)
    do update set enabled = excluded.enabled;

      jsonb_build_object('feature_key', v_feature_key, 'enabled', v_enabled));

  elsif v.request_type = 'policy_change' then
    v_policy_key := v.detail->>'policy_key';
    v_policy_yaml := v.detail->>'policy_yaml';

    update ai.policy
       set policy_yaml = v_policy_yaml,
           version = version + 1,
           updated_at = now(),
           is_active = true
     where policy_key = v_policy_key;

      jsonb_build_object('policy_key', v_policy_key, 'version_bumped', true));

  else
    -- unknown request_type: no-op
      jsonb_build_object('request_type', v.request_type));
  end if;

     set status = 'applied'
   where approval_request_id = p_approval_request_id
     and status = 'approved';
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
begin
  if new.status = 'approved' then

    -- feature 有効化
    if new.request_type = 'feature_enable' then
      update licensing.company_feature
         set enabled = true
       where company_id = new.company_id
         and feature_key = new.ref_entity;
    end if;

    -- policy 有効化（version up 想定）
    if new.request_type = 'policy_change' then
      update ai.policy
         set is_active = true,
             updated_at = now()
       where policy_key = new.ref_entity;
    end if;

      company_id, event_type, severity, actor, ref_id, detail
    ) values (
      new.company_id,
      'approval_applied',
      'info',
      'system',
      new.approval_request_id::text,
      jsonb_build_object('type', new.request_type)
    );
  end if;

  return new;
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
declare
begin
  if not found then raise exception 'approval_request not found: %', p_id; end if;

     set status='approved', decided_by=p_decided_by, decided_at=now()
   where approval_request_id=p_id;

  if r.request_type='feature_enable' then
    insert into licensing.company_feature(company_id, feature_key, enabled, created_at)
    values (r.company_id, r.ref_entity, true, now())
    on conflict (company_id, feature_key) do update set enabled=true;
  elsif r.request_type='policy_change' then
    update ai.policy set is_active=true, updated_at=now() where policy_key=r.ref_entity;
  elsif r.request_type='kill_switch' then
    perform ops.set_kill_switch(r.company_id, true, coalesce(r.title,'approved'));
  end if;

  values (r.company_id,'approval_applied','info','system',p_id::text,
          jsonb_build_object('type',r.request_type,'ref',r.ref_entity));

  perform ops.enqueue_line_notify(
    r.company_id,
    '[APPROVAL] approved',
    jsonb_build_object('id',p_id,'type',r.request_type,'ref',r.ref_entity)::text,
    'info'
  );
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
begin
     set status = p_decision,
         approved_by = p_approved_by,
         decided_at = now(),
         decision_note = p_note
   where approval_request_id = p_approval_request_id
     and status = 'pending';
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
declare
begin
  if not found then raise exception 'approval_request not found: %', p_id; end if;

     set status='rejected', decided_by=p_decided_by, decided_at=now(),
         detail = r.detail || jsonb_build_object('reject_reason', p_reason)
   where approval_request_id=p_id;

  values (r.company_id,'approval_rejected','warn','system',p_id::text,
          jsonb_build_object('reason',p_reason,'type',r.request_type,'ref',r.ref_entity));

  perform ops.enqueue_line_notify(
    r.company_id,
    '[APPROVAL] rejected',
    jsonb_build_object('id',p_id,'reason',p_reason,'type',r.request_type,'ref',r.ref_entity)::text,
    'warn'
  );
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
declare v_id bigint;
begin
    company_id, request_type, title, body, status, requested_by,
    ref_schema, ref_entity, ref_id, detail
  ) values (
    p_company_id, p_request_type, p_title, p_body, 'pending', coalesce(p_requested_by,'system'),
    p_ref_schema, p_ref_entity, p_ref_id, coalesce(p_detail,'{}'::jsonb)
  )
  returning approval_request_id into v_id;

  return v_id;
end;
$$;


--
--

    LANGUAGE plpgsql
    AS $$
declare
  v_title text;
  v_body  text;
begin
  v_title := '[APPROVAL] ' || new.request_type || ' / pending';
  v_body  := coalesce(new.title,'') || E'\n' || coalesce(new.body,'');
  perform ops.enqueue_line_notify(new.company_id, v_title, v_body, 'warn');
  return new;
end;
$$;


--
-- Name: account_dictionary; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.account_dictionary (
    account_dictionary_id uuid DEFAULT gen_random_uuid() NOT NULL,
    account_code text NOT NULL,
    account_name text NOT NULL,
    account_type text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT 'system'::text NOT NULL,
    CONSTRAINT account_dictionary_account_type_check CHECK ((account_type = ANY (ARRAY['asset'::text, 'liability'::text, 'equity'::text, 'revenue'::text, 'expense'::text])))
);


--
--

    company_id uuid NOT NULL,
    source_ref text NOT NULL,
    amount numeric,
    currency text DEFAULT 'JPY'::text,
    status text DEFAULT 'PENDING'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--



--
-- Name: invoice_period; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.invoice_period (
    invoice_period_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_line_id uuid NOT NULL,
    period_from date NOT NULL,
    period_to date NOT NULL,
    period_type text NOT NULL,
    amount numeric(18,2) NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT 'system'::text NOT NULL,
    CONSTRAINT chk_invoice_period_range CHECK ((period_from <= period_to)),
    CONSTRAINT invoice_period_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT invoice_period_period_type_check CHECK ((period_type = ANY (ARRAY['service'::text, 'subscription'::text, 'adjustment'::text])))
);


--
-- Name: journal_candidate; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.journal_candidate (
    journal_candidate_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_period_id uuid NOT NULL,
    revenue_bucket text NOT NULL,
    debit_account text NOT NULL,
    credit_account text NOT NULL,
    amount numeric(18,2) NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT 'system'::text NOT NULL,
    CONSTRAINT journal_candidate_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT journal_candidate_revenue_bucket_check CHECK ((revenue_bucket = ANY (ARRAY['unearned'::text, 'current'::text, 'deferred'::text])))
);


--
-- Name: journal_draft; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.journal_draft (
    journal_draft_id uuid NOT NULL,
    company_id uuid NOT NULL,
    source_domain text NOT NULL,
    source_event_id text NOT NULL,
    source_view text NOT NULL,
    draft_type text NOT NULL,
    amount numeric NOT NULL,
    currency text DEFAULT 'JPY'::text NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    generated_at timestamp with time zone DEFAULT now() NOT NULL,
    status text NOT NULL,
    note text,
    CONSTRAINT journal_draft_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'discarded'::text, 'approved-ready'::text])))
);


--
-- Name: TABLE journal_draft; Type: COMMENT; Schema: accounting; Owner: -
--

COMMENT ON TABLE accounting.journal_draft IS 'Phase11: 会計ドラフト（裁定前）。仕訳・元帳には一切反映されない。';


--
-- Name: COLUMN journal_draft.source_domain; Type: COMMENT; Schema: accounting; Owner: -
--

COMMENT ON COLUMN accounting.journal_draft.source_domain IS '元事実の業務ドメイン（sales / inventory 等）';


--
-- Name: COLUMN journal_draft.source_event_id; Type: COMMENT; Schema: accounting; Owner: -
--

COMMENT ON COLUMN accounting.journal_draft.source_event_id IS '元事実の識別子（文字列化）';


--
-- Name: COLUMN journal_draft.source_view; Type: COMMENT; Schema: accounting; Owner: -
--

COMMENT ON COLUMN accounting.journal_draft.source_view IS '参照元READ ONLY VIEW名';


--
-- Name: COLUMN journal_draft.status; Type: COMMENT; Schema: accounting; Owner: -
--

COMMENT ON COLUMN accounting.journal_draft.status IS 'draft=未裁定 / discarded=棄却 / approved-ready=反映候補（未反映）';


--
-- Name: paper_send_fee_journal; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.paper_send_fee_journal (
    journal_id bigint NOT NULL,
    send_history_id bigint NOT NULL,
    journal_date date DEFAULT CURRENT_DATE NOT NULL,
    document_type_code text NOT NULL,
    fee_amount numeric NOT NULL,
    currency_code text DEFAULT 'JPY'::text NOT NULL,
    account_code text DEFAULT '8001'::text NOT NULL,
    description text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: paper_send_fee_journal_journal_id_seq; Type: SEQUENCE; Schema: accounting; Owner: -
--

CREATE SEQUENCE accounting.paper_send_fee_journal_journal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: paper_send_fee_journal_journal_id_seq; Type: SEQUENCE OWNED BY; Schema: accounting; Owner: -
--

ALTER SEQUENCE accounting.paper_send_fee_journal_journal_id_seq OWNED BY accounting.paper_send_fee_journal.journal_id;


--
-- Name: revenue_recognition_candidate; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.revenue_recognition_candidate (
    revenue_recognition_candidate_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_period_id uuid NOT NULL,
    revenue_bucket text NOT NULL,
    target_fiscal_month character(7) NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT 'system'::text NOT NULL,
    CONSTRAINT revenue_recognition_candidate_revenue_bucket_check CHECK ((revenue_bucket = ANY (ARRAY['unearned'::text, 'current'::text, 'deferred'::text])))
);


--
-- Name: system_control; Type: TABLE; Schema: accounting; Owner: -
--

CREATE TABLE accounting.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: document_send_history; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.document_send_history (
    send_history_id bigint NOT NULL,
    document_type_code text NOT NULL,
    document_id bigint NOT NULL,
    channel_code text NOT NULL,
    resend_type_code text NOT NULL,
    send_fee_amount numeric DEFAULT 0 NOT NULL,
    currency_code text DEFAULT 'JPY'::text NOT NULL,
    send_status text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    sent_at timestamp with time zone,
    notified_at timestamp with time zone,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    company_id uuid,
    CONSTRAINT document_send_history_send_status_check CHECK ((send_status = ANY (ARRAY['SUCCESS'::text, 'FAILED'::text])))
);


--
-- Name: send_channel_master; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.send_channel_master (
    channel_code text NOT NULL,
    channel_name text NOT NULL,
    is_paper boolean NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_paper_send_fee_posting; Type: VIEW; Schema: accounting; Owner: -
--

CREATE VIEW accounting.v_paper_send_fee_posting AS
 SELECT h.send_history_id,
    h.company_id,
    h.document_type_code,
    h.send_fee_amount AS fee_amount,
    h.currency_code,
    h.created_at AS source_created_at
   FROM (ops.document_send_history h
     JOIN ops.send_channel_master c ON ((c.channel_code = h.channel_code)))
  WHERE ((c.is_paper = true) AND (h.send_fee_amount > (0)::numeric) AND (h.send_status = 'SUCCESS'::text));


--
-- Name: ai_agent; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_agent (
    company_id uuid NOT NULL,
    ai_name text NOT NULL,
    version text DEFAULT 'v1'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_agent_policy_binding; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_agent_policy_binding (
    company_id uuid NOT NULL,
    ai_name text NOT NULL,
    policy_set_id bigint NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    effective_from timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_confidence_state; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_confidence_state (
    company_id uuid NOT NULL,
    ai_name text DEFAULT 'mother'::text NOT NULL,
    confidence numeric(5,4) DEFAULT 0.5000 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_decision_log; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_decision_log (
    decision_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    ai_name text NOT NULL,
    mode public.ai_mode NOT NULL,
    result public.ai_result NOT NULL,
    confidence_before numeric(5,4),
    risk_before numeric(5,4),
    confidence_after numeric(5,4),
    risk_after numeric(5,4),
    exit_code integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_eval_event; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_eval_event (
    eval_event_id bigint NOT NULL,
    company_id uuid NOT NULL,
    ai_name text DEFAULT 'mother'::text NOT NULL,
    occurred_at timestamp with time zone DEFAULT now() NOT NULL,
    entity_type text DEFAULT 'unknown'::text NOT NULL,
    entity_id text DEFAULT ''::text NOT NULL,
    predicted_label text NOT NULL,
    actual_label text NOT NULL,
    note text,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT ai_eval_event_actual_label_check CHECK ((actual_label = ANY (ARRAY['ok'::text, 'ng'::text]))),
    CONSTRAINT ai_eval_event_predicted_label_check CHECK ((predicted_label = ANY (ARRAY['ok'::text, 'ng'::text])))
);


--
-- Name: ai_eval_event_eval_event_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.ai_eval_event_eval_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_eval_event_eval_event_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.ai_eval_event_eval_event_id_seq OWNED BY ai.ai_eval_event.eval_event_id;


--
-- Name: ai_notification_event; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_notification_event (
    notification_id bigint NOT NULL,
    company_id uuid NOT NULL,
    ai_name text DEFAULT 'mother'::text NOT NULL,
    event_type text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
    requires_approval boolean DEFAULT false NOT NULL,
    next_retry_at timestamp with time zone,
    locked_at timestamp with time zone,
    locked_by text,
    last_http_status integer,
    channel_type text DEFAULT 'line_push'::text NOT NULL,
    quarantined_at timestamp with time zone,
    quarantine_reason text,
    payload_normalized jsonb
);


--
-- Name: ai_notification_event_notification_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.ai_notification_event_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_notification_event_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.ai_notification_event_notification_id_seq OWNED BY ai.ai_notification_event.notification_id;


--
-- Name: ai_policy_set; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_policy_set (
    policy_set_id bigint NOT NULL,
    company_id uuid NOT NULL,
    name text NOT NULL,
    policy_yaml text DEFAULT ''::text NOT NULL,
    policy_json jsonb DEFAULT '{}'::jsonb NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_policy_set_policy_set_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.ai_policy_set_policy_set_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_policy_set_policy_set_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.ai_policy_set_policy_set_id_seq OWNED BY ai.ai_policy_set.policy_set_id;


--
-- Name: ai_risk_state; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.ai_risk_state (
    company_id uuid NOT NULL,
    ai_name text DEFAULT 'mother'::text NOT NULL,
    risk numeric(5,4) DEFAULT 0.5000 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: approval_request; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.approval_request (
    approval_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    ai_name text NOT NULL,
    status public.approval_status DEFAULT 'pending'::public.approval_status NOT NULL,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    decided_at timestamp with time zone,
    decided_by uuid
);


--
-- Name: eval_result; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.eval_result (
    eval_id bigint NOT NULL,
    run_id text NOT NULL,
    policy_key text NOT NULL,
    verdict text NOT NULL,
    score numeric(10,4),
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: eval_result_eval_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.eval_result_eval_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eval_result_eval_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.eval_result_eval_id_seq OWNED BY ai.eval_result.eval_id;


--
-- Name: feedback; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.feedback (
    feedback_id bigint NOT NULL,
    run_id text NOT NULL,
    policy_key text,
    verdict text,
    message text,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: feedback_feedback_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.feedback_feedback_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: feedback_feedback_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.feedback_feedback_id_seq OWNED BY ai.feedback.feedback_id;


--
-- Name: notify_config; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.notify_config (
    key text NOT NULL,
    value jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: policy; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.policy (
    policy_id bigint NOT NULL,
    policy_key text NOT NULL,
    policy_yaml text NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    self_improvable boolean DEFAULT false NOT NULL
);


--
-- Name: policy_policy_id_seq; Type: SEQUENCE; Schema: ai; Owner: -
--

CREATE SEQUENCE ai.policy_policy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: policy_policy_id_seq; Type: SEQUENCE OWNED BY; Schema: ai; Owner: -
--

ALTER SEQUENCE ai.policy_policy_id_seq OWNED BY ai.policy.policy_id;


--
-- Name: policy_state; Type: TABLE; Schema: ai; Owner: -
--

CREATE TABLE ai.policy_state (
    company_id uuid NOT NULL,
    ai_name text DEFAULT 'mother'::text NOT NULL,
    reason text NOT NULL,
    weight numeric(6,4) DEFAULT 0.0000 NOT NULL,
    last_seen_at timestamp with time zone DEFAULT now() NOT NULL,
    metric text DEFAULT 'ng_rate'::text NOT NULL,
    policy_set_id bigint
);


--
-- Name: v_confidence_risk_history; Type: VIEW; Schema: ai; Owner: -
--

CREATE VIEW ai.v_confidence_risk_history AS
 SELECT company_id,
    ai_name,
    created_at,
    confidence_after AS confidence,
    risk_after AS risk
   FROM ai.ai_decision_log
  ORDER BY created_at;


--
-- Name: v_effective_policy; Type: VIEW; Schema: ai; Owner: -
--

CREATE VIEW ai.v_effective_policy AS
 SELECT DISTINCT ON (b.company_id, b.ai_name) b.company_id,
    b.ai_name,
    s.policy_set_id,
    s.name,
    s.policy_yaml,
    s.policy_json,
    b.effective_from
   FROM (ai.ai_agent_policy_binding b
     JOIN ai.ai_policy_set s ON ((s.policy_set_id = b.policy_set_id)))
  WHERE ((b.is_active = true) AND (s.is_active = true))
  ORDER BY b.company_id, b.ai_name, b.effective_from DESC, s.created_at DESC;


--
-- Name: v_eval_metrics; Type: VIEW; Schema: ai; Owner: -
--

CREATE VIEW ai.v_eval_metrics AS
 SELECT company_id,
    ai_name,
    date_trunc('day'::text, occurred_at) AS bucket_day,
    count(*) AS total,
    count(*) FILTER (WHERE ((predicted_label = 'ng'::text) AND (actual_label = 'ng'::text))) AS tp,
    count(*) FILTER (WHERE ((predicted_label = 'ng'::text) AND (actual_label = 'ok'::text))) AS fp,
    count(*) FILTER (WHERE ((predicted_label = 'ok'::text) AND (actual_label = 'ng'::text))) AS fn,
    count(*) FILTER (WHERE ((predicted_label = 'ok'::text) AND (actual_label = 'ok'::text))) AS tn,
    round(((count(*) FILTER (WHERE ((predicted_label = 'ng'::text) AND (actual_label = 'ng'::text))))::numeric / (NULLIF(count(*) FILTER (WHERE (predicted_label = 'ng'::text)), 0))::numeric), 4) AS precision_ng,
    round(((count(*) FILTER (WHERE ((predicted_label = 'ng'::text) AND (actual_label = 'ng'::text))))::numeric / (NULLIF(count(*) FILTER (WHERE (actual_label = 'ng'::text)), 0))::numeric), 4) AS recall_ng
   FROM ai.ai_eval_event
  GROUP BY company_id, ai_name, (date_trunc('day'::text, occurred_at));


--
-- Name: v_sla_dashboard; Type: VIEW; Schema: ai; Owner: -
--

CREATE VIEW ai.v_sla_dashboard AS
 WITH base AS (
         SELECT ai_decision_log.company_id,
            ai_decision_log.ai_name,
            ai_decision_log.created_at,
            ai_decision_log.result,
            ai_decision_log.exit_code
           FROM ai.ai_decision_log
        ), hourly AS (
         SELECT base.company_id,
            base.ai_name,
            date_trunc('hour'::text, base.created_at) AS bucket,
            count(*) AS total_runs,
            count(*) FILTER (WHERE (base.result = 'ng'::public.ai_result)) AS ng_count,
            max(base.exit_code) FILTER (WHERE (base.exit_code = 20)) AS quarantined
           FROM base
          GROUP BY base.company_id, base.ai_name, (date_trunc('hour'::text, base.created_at))
        ), streak AS (
         SELECT base.company_id,
            base.ai_name,
            base.created_at,
            sum(((base.result = 'ng'::public.ai_result))::integer) OVER (PARTITION BY base.company_id, base.ai_name ORDER BY base.created_at ROWS BETWEEN 4 PRECEDING AND CURRENT ROW) AS ng_streak_5
           FROM base
        )
 SELECT h.company_id,
    h.ai_name,
    h.bucket,
    h.total_runs,
    h.ng_count,
    round(((h.ng_count)::numeric / (NULLIF(h.total_runs, 0))::numeric), 4) AS ng_rate,
    h.quarantined,
    max(s.ng_streak_5) AS ng_streak_5
   FROM (hourly h
     LEFT JOIN streak s ON (((s.company_id = h.company_id) AND (s.ai_name = h.ai_name) AND (s.created_at >= h.bucket) AND (s.created_at < (h.bucket + '01:00:00'::interval)))))
  GROUP BY h.company_id, h.ai_name, h.bucket, h.total_runs, h.ng_count, h.quarantined;


--
-- Name: v_sla_summary; Type: VIEW; Schema: ai; Owner: -
--

CREATE VIEW ai.v_sla_summary AS
 SELECT company_id,
    ai_name,
    date_trunc('hour'::text, created_at) AS bucket,
    count(*) AS total_runs,
    count(*) FILTER (WHERE (result = 'ng'::public.ai_result)) AS ng_count,
    round(((count(*) FILTER (WHERE (result = 'ng'::public.ai_result)))::numeric / (NULLIF(count(*), 0))::numeric), 4) AS ng_rate
   FROM ai.ai_decision_log
  GROUP BY company_id, ai_name, (date_trunc('hour'::text, created_at));


--
--

    job_id uuid NOT NULL,
    company_id uuid,
    action_type text NOT NULL,
    before_state jsonb NOT NULL,
    after_state jsonb NOT NULL,
    applied_by text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_event_ai_event_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
--

CREATE SEQUENCE analytics.ai_event_ai_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_event_ai_event_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
--

ALTER SEQUENCE analytics.ai_event_ai_event_id_seq OWNED BY analytics.ai_event.ai_event_id;


--
-- Name: ai_insight_job; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_insight_job (
    job_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid,
    insight_type text NOT NULL,
    target_key text NOT NULL,
    context jsonb NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    result_ja text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    processed_at timestamp with time zone,
    proposed_action jsonb,
    is_applied boolean DEFAULT false NOT NULL,
    applied_at timestamp with time zone,
    applied_by text,
    rollback_of uuid,
    summary_type text,
    confidence numeric
);


--
-- Name: ai_job_ai_job_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
--

CREATE SEQUENCE analytics.ai_job_ai_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_job_ai_job_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
--

ALTER SEQUENCE analytics.ai_job_ai_job_id_seq OWNED BY analytics.ai_job.ai_job_id;


--
-- Name: ai_job_type_master; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_job_type_master (
    job_type text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    risk_level text DEFAULT 'low'::text NOT NULL,
    default_requires_approval boolean DEFAULT false NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_kill_switch; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_kill_switch (
    scope text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_module_manifest; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_module_manifest (
    module_name text NOT NULL,
    summary text DEFAULT ''::text NOT NULL,
    scope text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_rate_limit; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.ai_rate_limit (
    job_type text NOT NULL,
    max_per_min integer DEFAULT 30 NOT NULL,
    cooldown_sec integer DEFAULT 60 NOT NULL,
    last_failed_at timestamp with time zone
);


--
--

    feedback_id bigint NOT NULL,
    alert_event_id bigint NOT NULL,
    judgement_id bigint,
    feedback_type text NOT NULL,
    comment text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    job_id bigint NOT NULL,
    alert_event_id bigint NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    started_at timestamp with time zone,
    finished_at timestamp with time zone,
    retry_count integer DEFAULT 0 NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    llm_result_id bigint NOT NULL,
    alert_event_id bigint NOT NULL,
    judgement_json jsonb NOT NULL,
    model_name text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    judgement_id bigint NOT NULL,
    alert_event_id bigint NOT NULL,
    is_anomaly boolean NOT NULL,
    confidence numeric(4,3) NOT NULL,
    judgement_reason text NOT NULL,
    decided_by text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    alert_event_id bigint NOT NULL,
    rule_id bigint NOT NULL,
    company_id uuid NOT NULL,
    window_start timestamp with time zone NOT NULL,
    window_end timestamp with time zone NOT NULL,
    matched_count integer NOT NULL,
    severity integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    notification_id bigint NOT NULL,
    alert_event_id bigint NOT NULL,
    channel_type text NOT NULL,
    destination text NOT NULL,
    status text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    rule_id bigint NOT NULL,
    company_id uuid NOT NULL,
    rule_name text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    window_seconds integer NOT NULL,
    threshold_count integer NOT NULL,
    table_name_like text,
    actions text[],
    severity_base integer NOT NULL,
    severity_cap integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: fact_metric; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.fact_metric (
    fact_id bigint NOT NULL,
    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text,
    metric_code text NOT NULL,
    metric_date date NOT NULL,
    metric_value numeric(18,4) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY analytics.fact_metric FORCE ROW LEVEL SECURITY;


--
-- Name: fact_metric_fact_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
--

CREATE SEQUENCE analytics.fact_metric_fact_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: fact_metric_fact_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
--

ALTER SEQUENCE analytics.fact_metric_fact_id_seq OWNED BY analytics.fact_metric.fact_id;


--
-- Name: notification_queue_notification_id_seq; Type: SEQUENCE; Schema: analytics; Owner: -
--

CREATE SEQUENCE analytics.notification_queue_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notification_queue_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: analytics; Owner: -
--

ALTER SEQUENCE analytics.notification_queue_notification_id_seq OWNED BY analytics.notification_queue.notification_id;


--
-- Name: sla_breach_event; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.sla_breach_event (
    breach_id uuid DEFAULT gen_random_uuid() NOT NULL,
    domain text NOT NULL,
    p90_seconds integer NOT NULL,
    threshold_seconds integer NOT NULL,
    severity text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: sla_definition; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.sla_definition (
    domain text NOT NULL,
    threshold_seconds integer NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL
);


--
-- Name: sla_escalation_target; Type: TABLE; Schema: analytics; Owner: -
--

CREATE TABLE analytics.sla_escalation_target (
    domain text NOT NULL,
    channel_type text NOT NULL,
    destination text NOT NULL,
    severity text DEFAULT 'critical'::text NOT NULL
);


--
-- Name: reflected_event; Type: TABLE; Schema: inventory; Owner: -
--

CREATE TABLE inventory.reflected_event (
    reflected_event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    shipment_line_id uuid NOT NULL,
    item_id uuid NOT NULL,
    quantity numeric NOT NULL,
    reflected_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT reflected_event_id,
    company_id,
    shipment_line_id,
    item_id,
    quantity,
    reflected_at,
    created_at
   FROM inventory.reflected_event re;


--
--

 SELECT reflected_event_id AS event_id,
    company_id,
    shipment_line_id,
    item_id,
    quantity,
    reflected_at AS event_at,
    created_at


--
--

 SELECT (date_trunc('day'::text, event_at))::date AS day,
    company_id,
    count(*) AS event_cnt,
    COALESCE(sum(quantity), (0)::numeric) AS total_quantity
  GROUP BY ((date_trunc('day'::text, event_at))::date), company_id;


--
--

 SELECT request_id AS source_request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    severity,
    detected_at,
    status AS approval_status,
        CASE
            WHEN (domain = 'shipping'::text) THEN '売上原価候補'::text
            WHEN (domain = 'inventory'::text) THEN '在庫調整候補'::text
            ELSE 'その他'::text
        END AS draft_journal_type,
    '未確定（人間裁定前）'::text AS draft_status
  WHERE (status = 'approved'::text);


--
--

 SELECT (date_trunc('day'::text, detected_at))::date AS day,
    company_id,
    count(*) AS draft_cnt
  GROUP BY ((date_trunc('day'::text, detected_at))::date), company_id;


--
--

 SELECT NULL::uuid AS candidate_id,
    NULL::uuid AS company_id,
    NULL::uuid AS shipment_line_id,
    NULL::uuid AS item_id,
    NULL::numeric AS quantity,
    NULL::timestamp with time zone AS event_at,
    NULL::text AS note
  WHERE false;


--
-- Name: policy_change_queue; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_change_queue (
    policy_change_id bigint NOT NULL,
    source_alert_event_id bigint,
    policy_key text NOT NULL,
    proposed_action text NOT NULL,
    proposed_value jsonb NOT NULL,
    confidence numeric(4,3) NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    approved_at timestamp with time zone,
    requested_at timestamp with time zone NOT NULL,
    requested_by text NOT NULL,
    title text,
    sql_text text,
    applied_at timestamp with time zone,
    last_error text
);


--
-- Name: v_admin_alert_review; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_admin_alert_review AS
 SELECT e.alert_event_id,
    e.company_id,
    e.window_start,
    e.window_end,
    e.severity,
    e.matched_count,
    j.is_anomaly,
    j.confidence,
    j.judgement_reason,
    j.decided_by,
    p.policy_change_id,
    p.policy_key,
    p.proposed_action,
    p.proposed_value,
    p.status AS policy_status,
    p.created_at AS policy_created_at,
    COALESCE(job.status, 'none'::text) AS ai_job_status
     LEFT JOIN governance.policy_change_queue p ON ((p.source_alert_event_id = e.alert_event_id)))


--
-- Name: schema_change_request; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.schema_change_request (
    request_id uuid DEFAULT gen_random_uuid() NOT NULL,
    schema_name text NOT NULL,
    requested_by text NOT NULL,
    diff_summary text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    approved_by text,
    approved_at timestamp with time zone,
    review_status text DEFAULT 'pending'::text NOT NULL,
    review_summary text,
    reviewed_at timestamp with time zone,
    domain text,
    review_summary_ja text,
    company_id uuid
);


--
-- Name: v_ai_approval_opt_candidate; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_approval_opt_candidate AS
 SELECT COALESCE(company_id, '00000000-0000-0000-0000-000000000000'::uuid) AS company_id,
    domain,
    schema_name,
    count(*) AS approved_count
   FROM ci.schema_change_request
  WHERE ((status = 'approved'::text) AND (approved_at >= (now() - '30 days'::interval)))
  GROUP BY COALESCE(company_id, '00000000-0000-0000-0000-000000000000'::uuid), domain, schema_name
 HAVING (count(*) >= 30);


--
-- Name: v_ai_feedback_stats; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_feedback_stats AS
 SELECT e.rule_id,
    count(*) AS feedback_count,
    count(*) FILTER (WHERE (f.feedback_type = 'false_positive'::text)) AS false_positive_count,
    round(((count(*) FILTER (WHERE (f.feedback_type = 'false_positive'::text)))::numeric / (NULLIF(count(*), 0))::numeric), 3) AS false_positive_rate
  GROUP BY e.rule_id;


--
-- Name: v_ai_feedback_stats_ext; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_feedback_stats_ext AS
 SELECT e.rule_id,
    e.severity,
    count(*) AS feedback_count,
    count(*) FILTER (WHERE (f.feedback_type = 'false_positive'::text)) AS false_positive_count,
    round(((count(*) FILTER (WHERE (f.feedback_type = 'false_positive'::text)))::numeric / (NULLIF(count(*), 0))::numeric), 3) AS false_positive_rate,
    count(*) FILTER (WHERE (f.feedback_type = 'true_positive'::text)) AS true_positive_count
  GROUP BY e.rule_id, e.severity;


--
-- Name: v_ai_insight_actionable; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_insight_actionable AS
 SELECT job_id,
    company_id,
    insight_type,
    target_key,
    result_ja,
    proposed_action,
    created_at
   FROM analytics.ai_insight_job
  WHERE ((status = 'done'::text) AND (is_applied = false))
  ORDER BY created_at DESC;


--
-- Name: v_ai_insight_applied; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_insight_applied AS
 SELECT j.job_id,
    j.company_id,
    j.insight_type,
    j.target_key,
    j.applied_at,
    j.applied_by,
    a.action_type,
    a.before_state,
    a.after_state
   FROM (analytics.ai_insight_job j
  WHERE (j.is_applied = true)
  ORDER BY j.applied_at DESC;


--
--

    company_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_code text NOT NULL,
    company_name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_ai_insight_outbox; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_insight_outbox AS
 SELECT j.job_id,
    j.company_id,
    c.company_code,
    j.insight_type,
    j.target_key,
    j.result_ja,
    j.status,
    j.created_at,
    j.processed_at
   FROM (analytics.ai_insight_job j
  WHERE (j.status = 'done'::text)
  ORDER BY j.processed_at DESC;


--
-- Name: v_ai_job_stats; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_job_stats AS
 SELECT job_type,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending,
    count(*) FILTER (WHERE (status = 'done'::text)) AS done,
    count(*) FILTER (WHERE (status = 'failed'::text)) AS failed
   FROM analytics.ai_job
  GROUP BY job_type;


--
-- Name: v_ai_job_type_master; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_job_type_master AS
 SELECT job_type,
    description,
    risk_level,
    default_requires_approval,
    is_enabled,
    updated_at
   FROM analytics.ai_job_type_master
  ORDER BY job_type;


--
-- Name: v_ai_module_manifest; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_module_manifest AS
 SELECT module_name,
    summary,
    scope,
    updated_at
   FROM analytics.ai_module_manifest
  ORDER BY module_name;


--
-- Name: v_ai_object_inventory; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_object_inventory AS
 WITH tbl AS (
         SELECT 'table'::text AS object_type,
            n.nspname AS schema_name,
            c.relname AS object_name
           FROM (pg_class c
             JOIN pg_namespace n ON ((n.oid = c.relnamespace)))
          WHERE ((n.nspname = 'analytics'::name) AND (c.relkind = 'r'::"char"))
        ), vw AS (
         SELECT 'view'::text AS object_type,
            n.nspname AS schema_name,
            c.relname AS object_name
           FROM (pg_class c
             JOIN pg_namespace n ON ((n.oid = c.relnamespace)))
          WHERE ((n.nspname = 'analytics'::name) AND (c.relkind = 'v'::"char"))
        ), fn AS (
         SELECT 'function'::text AS object_type,
            n.nspname AS schema_name,
            p.proname AS object_name
           FROM (pg_proc p
             JOIN pg_namespace n ON ((n.oid = p.pronamespace)))
          WHERE (n.nspname = ANY (ARRAY['public'::name, 'analytics'::name]))
        )
 SELECT tbl.object_type,
    tbl.schema_name,
    tbl.object_name
   FROM tbl
UNION ALL
 SELECT vw.object_type,
    vw.schema_name,
    vw.object_name
   FROM vw
UNION ALL
 SELECT fn.object_type,
    fn.schema_name,
    fn.object_name
   FROM fn
  ORDER BY 1, 2, 3;


--
-- Name: v_ai_rule_suggest; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_rule_suggest AS
 SELECT domain,
    ((count(*) FILTER (WHERE (status = 'rejected'::text)))::numeric / (NULLIF(count(*), 0))::numeric) AS reject_rate
   FROM ci.schema_change_request
  GROUP BY domain
 HAVING (((count(*) FILTER (WHERE (status = 'rejected'::text)))::numeric / (NULLIF(count(*), 0))::numeric) > 0.4);


--
-- Name: v_domain_sla; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_domain_sla AS
 SELECT domain,
    count(*) AS request_count,
    percentile_cont((0.5)::double precision) WITHIN GROUP (ORDER BY ((EXTRACT(epoch FROM (approved_at - requested_at)))::double precision)) FILTER (WHERE (approved_at IS NOT NULL)) AS p50_seconds,
    percentile_cont((0.9)::double precision) WITHIN GROUP (ORDER BY ((EXTRACT(epoch FROM (approved_at - requested_at)))::double precision)) FILTER (WHERE (approved_at IS NOT NULL)) AS p90_seconds
   FROM ci.schema_change_request r
  GROUP BY domain;


--
-- Name: v_ai_sla_risk; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ai_sla_risk AS
 SELECT domain,
    p90_seconds
   FROM analytics.v_domain_sla
  WHERE (p90_seconds > (3600)::double precision);


--
-- Name: v_approval_decision_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_decision_read AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    status,
    severity,
    detected_at,
    decided_at,
    decided_by,
    decision_note
  WHERE (status = ANY (ARRAY['approved'::text, 'rejected'::text]));


--
-- Name: v_approval_approved_request; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_approved_request AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    status,
    severity,
    detected_at,
    decided_at,
    decided_by,
    decision_note
   FROM analytics.v_approval_decision_read r
  WHERE (status = 'approved'::text);


--
-- Name: v_approval_backlog; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_backlog AS
 SELECT company_id,
    domain,
    severity,
    count(*) AS pending_count,
    min(detected_at) AS oldest_detected_at,
    max((EXTRACT(epoch FROM (now() - detected_at)) / 3600.0)) AS max_pending_hours
  WHERE (status = 'pending'::text)
  GROUP BY company_id, domain, severity;


--
-- Name: approval_request; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.approval_request (
    approval_id bigint NOT NULL,
    company_id uuid NOT NULL,
    notification_id bigint NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    requested_by text,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    decided_by text,
    decided_at timestamp with time zone,
    reason text
);


--
-- Name: v_approval_dashboard; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_dashboard AS
 SELECT company_id,
    status,
    count(*) AS cnt
   FROM governance.approval_request ar
  GROUP BY company_id, status;


--
--

    approval_log_id uuid DEFAULT gen_random_uuid() NOT NULL,
    approval_request_id uuid NOT NULL,
    action text NOT NULL,
    actor uuid NOT NULL,
    note text,
    acted_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT approval_log_action_check CHECK ((action = ANY (ARRAY['approve'::text, 'reject'::text])))
);


--
-- Name: v_approval_log_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_log_read AS
 SELECT approval_log_id,
    approval_request_id AS request_id,
    action,
    actor,
    note,
    acted_at


--
-- Name: v_approval_sla; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_sla AS
 SELECT request_id,
    company_id,
    domain,
    severity,
    detected_at,
    decided_at,
    (EXTRACT(epoch FROM (COALESCE(decided_at, now()) - detected_at)) / 3600.0) AS elapsed_hours,
    status


--
-- Name: v_approval_recommendation_candidate; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_recommendation_candidate AS
 SELECT gen_random_uuid() AS recommendation_id,
    b.company_id,
    s.request_id,
    b.domain,
    b.severity,
    'Backlog/SLA/Trend を踏まえた確認提案'::text AS rationale,
    jsonb_build_array(jsonb_build_object('source', 'backlog', 'ref', (b.company_id)::text), jsonb_build_object('source', 'sla', 'ref', (s.request_id)::text)) AS evidence_refs,
    'medium'::text AS confidence_band,
    'suggested'::text AS suggested_action,
    now() AS generated_at
   FROM (analytics.v_approval_backlog b
     JOIN analytics.v_approval_sla s ON (((s.company_id = b.company_id) AND (s.domain = b.domain))));


--
-- Name: v_approval_sla_breach; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_sla_breach AS
 SELECT request_id,
    company_id,
    domain,
    severity,
    detected_at,
    decided_at,
    elapsed_hours,
    status
   FROM analytics.v_approval_sla
  WHERE (elapsed_hours >= (
        CASE severity
            WHEN 'high'::text THEN 2
            WHEN 'medium'::text THEN 8
            ELSE 24
        END)::numeric);


--
-- Name: v_approval_trend_daily; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_approval_trend_daily AS
 SELECT (date_trunc('day'::text, detected_at))::date AS day,
    company_id,
    domain,
    count(*) AS total_requests,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count
  GROUP BY ((date_trunc('day'::text, detected_at))::date), company_id, domain;


--
-- Name: event; Type: TABLE; Schema: inventory; Owner: -
--

CREATE TABLE inventory.event (
    event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    event_type text NOT NULL,
    event_date timestamp with time zone NOT NULL,
    quantity numeric NOT NULL,
    source_ref text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT event_event_type_check CHECK ((event_type = ANY (ARRAY['OUT'::text, 'IN'::text]))),
    CONSTRAINT event_quantity_check CHECK ((quantity > (0)::numeric))
);


--
-- Name: TABLE event; Type: COMMENT; Schema: inventory; Owner: -
--

COMMENT ON TABLE inventory.event IS '在庫の唯一の事実イベント（残高・集計・判断なし）';


--
-- Name: v_stock_balance; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_stock_balance AS
 SELECT company_id,
    item_id,
    sum(
        CASE
            WHEN (event_type = 'IN'::text) THEN quantity
            WHEN (event_type = 'OUT'::text) THEN (- quantity)
            ELSE (0)::numeric
        END) AS stock_qty
   FROM inventory.event
  GROUP BY company_id, item_id;


--
-- Name: VIEW v_stock_balance; Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON VIEW analytics.v_stock_balance IS 'Phase3 在庫残高（event由来・唯一正本）';


--
-- Name: reservation_candidate; Type: TABLE; Schema: planning; Owner: -
--

CREATE TABLE planning.reservation_candidate (
    reservation_candidate_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    reserve_qty numeric NOT NULL,
    source_ref text,
    status text DEFAULT 'PENDING'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT reservation_candidate_reserve_qty_check CHECK ((reserve_qty > (0)::numeric))
);


--
-- Name: TABLE reservation_candidate; Type: COMMENT; Schema: planning; Owner: -
--

COMMENT ON TABLE planning.reservation_candidate IS 'Phase4 引当候補（自動反映なし）';


--
-- Name: v_atp_candidate; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_atp_candidate AS
 SELECT b.company_id,
    b.item_id,
    (b.stock_qty - COALESCE(sum(r.reserve_qty), (0)::numeric)) AS atp_qty
   FROM (analytics.v_stock_balance b
     LEFT JOIN planning.reservation_candidate r ON (((r.company_id = b.company_id) AND (r.item_id = b.item_id) AND (r.status = 'PENDING'::text))))
  GROUP BY b.company_id, b.item_id, b.stock_qty;


--
-- Name: VIEW v_atp_candidate; Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON VIEW analytics.v_atp_candidate IS 'Phase4 ATP候補（判断用・確定なし）';


--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
)
PARTITION BY RANGE (performed_at);



--
--

 SELECT company_id,
    split_part(entity_type, '.'::text, 1) AS domain,
    action,
    count(*) AS change_count
  GROUP BY company_id, (split_part(entity_type, '.'::text, 1)), action, ((performed_at)::date);


--
--

 SELECT company_id,
    (date_trunc('day'::text, performed_at))::date AS day,
    action_category,
    count(*) AS cnt
  GROUP BY company_id, ((date_trunc('day'::text, performed_at))::date), action_category;


--
--

 SELECT date_trunc('hour'::text, performed_at) AS time_bucket,
    company_id,
    entity_type,
    action,
    count(*) AS change_count,
  GROUP BY (date_trunc('hour'::text, performed_at)), company_id, entity_type, action;


--
--



--
--

 SELECT company_id,
    date_trunc('day'::text, performed_at) AS day,
    entity_type,
    action,
    count(*) AS change_count,
  GROUP BY company_id, (date_trunc('day'::text, performed_at)), entity_type, action;


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at


--
--

 SELECT company_id,
    (detail ->> 'reason_code'::text) AS reason_code,
    action,
    count(*) AS change_count
  WHERE (detail ? 'reason_code'::text)
  GROUP BY company_id, (detail ->> 'reason_code'::text), action;


--
--

 SELECT company_id,
    date_trunc('day'::text, performed_at) AS day,
    count(*) AS total_changes,
    sum(
        CASE
            WHEN (action = 'DELETE'::text) THEN 1
            ELSE 0
        END) AS deletes,
    sum(
        CASE
            ELSE 0
        END) AS high_impact_changes,
    count(DISTINCT performed_by) AS distinct_actors
  GROUP BY company_id, (date_trunc('day'::text, performed_at));


--
--

 SELECT company_id,
    entity_type,
    count(*) AS change_count
  GROUP BY company_id, entity_type;


--
--

    company_id,
    performed_at,
    entity_type,
    entity_id,
    action,
    performed_by,
    detail


--
--

 SELECT company_id,
    performed_by,
    count(*) AS change_count,
    max(performed_at) AS last_activity
  GROUP BY company_id, performed_by;


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    performed_by,
    performed_at,
    detail,


--
-- Name: billing_detail; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.billing_detail (
    billing_detail_id bigint NOT NULL,
    billing_id bigint NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    amount numeric
);


--
--

 SELECT billing_detail_id,
    billing_id,
    item_id,
    qty,
    amount
   FROM sales.billing_detail b;


--
--

 SELECT billing_detail_id,
    billing_id,
    item_id,
    qty,
    amount


--
-- Name: v_billing_event_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_billing_event_read AS
 SELECT billing_detail_id AS event_id,
    NULL::uuid AS company_id,
    billing_id AS source_id,
    item_id,
    qty AS quantity,
    NULL::timestamp with time zone AS event_date,
    NULL::timestamp with time zone AS created_at,
    'billing_detail'::text AS event_type


--
-- Name: v_billing_recommendation_candidate; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_billing_recommendation_candidate AS
 SELECT gen_random_uuid() AS recommendation_id,
    company_id,
    event_id AS request_id,
    'billing'::text AS domain,
    'medium'::text AS severity,
    '請求イベントの確認提案（READ）'::text AS rationale,
    jsonb_build_array(jsonb_build_object('source', 'billing_event', 'ref', (event_id)::text)) AS evidence_refs,
    'medium'::text AS confidence_band,
    'suggested'::text AS suggested_action,
    created_at AS generated_at
   FROM analytics.v_billing_event_read e;


--
-- Name: v_final_apply_check_summary; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_final_apply_check_summary AS
 SELECT company_id,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count,
    max((EXTRACT(epoch FROM (now() - detected_at)) / 3600.0)) AS max_elapsed_hours
  GROUP BY company_id;


--
-- Name: v_final_apply_check_warning; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_final_apply_check_warning AS
 SELECT company_id,
    (pending_count > 0) AS has_pending,
    (max_elapsed_hours >= (24)::numeric) AS has_sla_risk,
    (approved_count = 0) AS no_approved,
    ((pending_count > 0) OR (max_elapsed_hours >= (24)::numeric) OR (approved_count = 0)) AS stop_recommended
   FROM analytics.v_final_apply_check_summary s;


--
-- Name: v_human_gate_summary; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_human_gate_summary AS
 SELECT s.company_id,
    COALESCE(b.pending_count, (0)::bigint) AS pending_count,
    COALESCE(br.breach_count, (0)::bigint) AS sla_breach_count,
    COALESCE(t.total_requests, (0)::bigint) AS today_requests,
    COALESCE(t.approved_count, (0)::bigint) AS today_approved,
    (COALESCE(b.pending_count, (0)::bigint) > 0) AS has_pending,
    (COALESCE(br.breach_count, (0)::bigint) > 0) AS has_sla_breach
   FROM (((( SELECT DISTINCT approval_request.company_id
     LEFT JOIN analytics.v_approval_backlog b ON ((b.company_id = s.company_id)))
     LEFT JOIN ( SELECT v_approval_sla_breach.company_id,
            count(*) AS breach_count
           FROM analytics.v_approval_sla_breach
          GROUP BY v_approval_sla_breach.company_id) br ON ((br.company_id = s.company_id)))
     LEFT JOIN ( SELECT v_approval_trend_daily.company_id,
            v_approval_trend_daily.total_requests,
            v_approval_trend_daily.approved_count
           FROM analytics.v_approval_trend_daily
          WHERE (v_approval_trend_daily.day = CURRENT_DATE)) t ON ((t.company_id = s.company_id)));


--
--

 SELECT company_id,
    item_id,
    sum(quantity) AS current_quantity,
    max(event_date) AS last_event_at
   FROM inventory.event e
  GROUP BY company_id, item_id;


--
--

 SELECT event_id,
    company_id,
    item_id,
    event_type,
    event_date,
    quantity,
    source_ref,
    created_at
   FROM inventory.event
  ORDER BY created_at DESC;


--
--

 SELECT event_id,
    company_id,
    item_id,
    event_type,
    event_date,
    quantity,
    source_ref,
    created_at


--
-- Name: v_out_event; Type: VIEW; Schema: inventory; Owner: -
--

CREATE VIEW inventory.v_out_event AS
 SELECT event_id,
    company_id,
    item_id,
    event_date,
    quantity,
    source_ref,
    created_at
   FROM inventory.event
  WHERE (event_type = 'OUT'::text)
  ORDER BY event_date DESC;


--
-- Name: VIEW v_out_event; Type: COMMENT; Schema: inventory; Owner: -
--

COMMENT ON VIEW inventory.v_out_event IS '出庫イベント一覧（READ ONLY / 集計なし）';


--
--

 SELECT event_id,
    company_id,
    item_id,
    event_date,
    quantity,
    source_ref,
    created_at
   FROM inventory.v_out_event
  ORDER BY created_at DESC;


--
--

 SELECT company_id,
    date_trunc('month'::text, event_date) AS period_month,
    sum(quantity) AS outflow_quantity
  GROUP BY company_id, (date_trunc('month'::text, event_date))
  ORDER BY (date_trunc('month'::text, event_date)) DESC;


--
--



--
--

 SELECT gen_random_uuid() AS recommendation_id,
    company_id,
    event_id AS request_id,
    'inventory'::text AS domain,
    'medium'::text AS severity,
    '在庫イベントの確認提案（READ）'::text AS rationale,
    'medium'::text AS confidence_band,
    'suggested'::text AS suggested_action,
    created_at AS generated_at


--
--

 SELECT (date_trunc('day'::text, reflected_at))::date AS day,
    company_id,
    count(*) AS reflected_cnt,
    sum(quantity) AS reflected_quantity
   FROM inventory.reflected_event re
  GROUP BY ((date_trunc('day'::text, reflected_at))::date), company_id;


--
-- Name: shipment_line; Type: TABLE; Schema: shipping; Owner: -
--

CREATE TABLE shipping.shipment_line (
    shipment_line_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    approval_request_id uuid NOT NULL,
    order_id bigint,
    item_id uuid NOT NULL,
    quantity numeric NOT NULL,
    shipped_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ck_shipment_quantity_positive CHECK ((quantity > (0)::numeric))
);


--
-- Name: TABLE shipment_line; Type: COMMENT; Schema: shipping; Owner: -
--

COMMENT ON TABLE shipping.shipment_line IS '出荷明細の正本。在庫・会計・分析の唯一の起点。';


--
--

 SELECT sl.shipment_line_id,
    sl.company_id,
    sl.item_id,
    sl.quantity,
    sl.shipped_at,
    sl.created_at
   FROM (shipping.shipment_line sl
     LEFT JOIN inventory.reflected_event re ON ((re.shipment_line_id = sl.shipment_line_id)))
  WHERE (re.shipment_line_id IS NULL);


--
-- Name: v_iso_process_change_report; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_iso_process_change_report AS
 SELECT company_id,
    performed_at,
    performed_by,
    entity_type,
    entity_id,
    action,
    detail
  WHERE ((entity_type ~~ 'manufacturing.%'::text) OR (entity_type ~~ 'compliance.%'::text) OR (entity_type ~~ 'quality.%'::text))
  ORDER BY performed_at DESC;


--
-- Name: v_notify_failure_summary; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_notify_failure_summary AS
 SELECT last_http_status,
    status,
    count(*) AS cnt,
    max(created_at) AS newest_created_at
   FROM ai.ai_notification_event
  WHERE (status = ANY (ARRAY['failed'::text, 'quarantined'::text]))
  GROUP BY last_http_status, status
  ORDER BY (count(*)) DESC NULLS LAST;


--
-- Name: v_notify_health; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_notify_health AS
 SELECT status,
    count(*) AS cnt,
    max(retry_count) AS max_retry,
    min(created_at) AS oldest_created_at,
    max(created_at) AS newest_created_at
   FROM ai.ai_notification_event
  GROUP BY status;


--
-- Name: v_notify_queue; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_notify_queue AS
 SELECT notification_id,
    company_id,
    event_type,
    channel_type,
    status,
    retry_count,
    next_retry_at,
    locked_at,
    locked_by,
    quarantined_at,
    quarantine_reason,
    last_http_status,
    created_at,
    sent_at
   FROM ai.ai_notification_event;


--
-- Name: v_notify_sla; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_notify_sla AS
 SELECT status,
    count(*) AS cnt,
    min(created_at) AS oldest_created_at,
    max(created_at) AS newest_created_at
   FROM ai.ai_notification_event
  GROUP BY status;


--
-- Name: v_ops_overview; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_ops_overview AS
 SELECT domain,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count,
    max(detected_at) AS last_detected_at,
    max(decided_at) AS last_decided_at
  GROUP BY domain;


--
--

 SELECT journal_draft_id,
    company_id,
    source_domain,
    source_event_id,
    source_view,
    draft_type,
    amount,
    currency,
    occurred_at,
    generated_at,
    status,
    note
   FROM accounting.journal_draft
  ORDER BY generated_at DESC;


--
--



--
-- Name: v_profit_summary_draft; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_profit_summary_draft AS
 SELECT company_id,
    date_trunc('month'::text, generated_at) AS period_month,
    sum(amount) AS cost_candidate,
  WHERE (draft_type = 'cost'::text)
  GROUP BY company_id, (date_trunc('month'::text, generated_at))
  ORDER BY (date_trunc('month'::text, generated_at)) DESC;


--
-- Name: VIEW v_profit_summary_draft; Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON VIEW analytics.v_profit_summary_draft IS 'Phase12: 暫定利益サマリ（裁定前・非確定）。会社軸は会計ドラフト基準。';


--
-- Name: v_shipping_approval_backlog_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_approval_backlog_read AS
 SELECT company_id,
    severity,
    count(*) AS pending_count,
    min(detected_at) AS oldest_detected_at,
    max((EXTRACT(epoch FROM (now() - detected_at)) / 3600.0)) AS max_pending_hours
  WHERE ((domain = 'shipping'::text) AND (status = 'pending'::text))
  GROUP BY company_id, severity;


--
-- Name: shipping_detail; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.shipping_detail (
    shipping_detail_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    shipping_id bigint NOT NULL,
    item_id uuid NOT NULL,
    shipped_qty numeric NOT NULL,
    shipped_date date NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT shipping_detail_id,
    company_id,
    shipping_id,
    item_id,
    shipped_qty,
    shipped_date,
    created_at
   FROM sales.shipping_detail
  ORDER BY shipped_date DESC, created_at DESC;


--
--

 SELECT shipping_detail_id,
    company_id,
    shipping_id,
    item_id,
    shipped_qty,
    shipped_date,
    created_at
  ORDER BY created_at DESC;


--
-- Name: v_shipping_event_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_event_read AS
 SELECT shipping_detail_id AS event_id,
    company_id,
    shipping_id AS source_id,
    item_id,
    shipped_qty AS quantity,
    shipped_date AS event_date,
    created_at,
    'shipping_detail'::text AS event_type


--
-- Name: v_shipping_approval_daily_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_approval_daily_read AS
 SELECT (date_trunc('day'::text, r.detected_at))::date AS day,
    r.company_id,
    r.domain,
    count(r.request_id) AS approval_requests,
    count(*) FILTER (WHERE (r.status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (r.status = 'pending'::text)) AS pending_count,
    count(e.event_id) AS shipping_events
     LEFT JOIN analytics.v_shipping_event_read e ON (((e.company_id = r.company_id) AND (e.event_date = (date_trunc('day'::text, r.detected_at))::date))))
  WHERE (r.domain = 'shipping'::text)
  GROUP BY ((date_trunc('day'::text, r.detected_at))::date), r.company_id, r.domain;


--
-- Name: v_shipping_approval_kpi_daily_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_approval_kpi_daily_read AS
 SELECT date_trunc('day'::text, detected_at) AS day,
    company_id,
    severity,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count
  WHERE ((domain = 'shipping'::text) AND (entity_type = 'shipping'::text))
  GROUP BY (date_trunc('day'::text, detected_at)), company_id, severity
  ORDER BY (date_trunc('day'::text, detected_at)), company_id, severity;


--
-- Name: VIEW v_shipping_approval_kpi_daily_read; Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON VIEW analytics.v_shipping_approval_kpi_daily_read IS 'Phase13.4 出荷承認の件数推移（分析用／READ ONLY）';


--
-- Name: v_shipping_approval_plan_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_approval_plan_read AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    severity,
    status,
    detected_at,
    decided_at,
    decided_by,
    decision_note,
    policy_id
  WHERE ((domain = 'shipping'::text) AND (entity_type = 'shipping'::text) AND (status = ANY (ARRAY['pending'::text, 'approved'::text])));


--
-- Name: VIEW v_shipping_approval_plan_read; Type: COMMENT; Schema: analytics; Owner: -
--

COMMENT ON VIEW analytics.v_shipping_approval_plan_read IS 'Phase13.3 出荷承認の予定可視化（反映は行わない／READ ONLY）';


--
-- Name: v_shipping_recommendation_candidate; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_recommendation_candidate AS
 SELECT gen_random_uuid() AS recommendation_id,
    company_id,
    event_id AS request_id,
    'shipping'::text AS domain,
    'medium'::text AS severity,
    '出荷イベントの確認提案（READ）'::text AS rationale,
    jsonb_build_array(jsonb_build_object('source', 'shipping_event', 'ref', (event_id)::text)) AS evidence_refs,
    'medium'::text AS confidence_band,
    'suggested'::text AS suggested_action,
    created_at AS generated_at
   FROM analytics.v_shipping_event_read e;


--
-- Name: v_shipping_shipment_line_read; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_shipping_shipment_line_read AS
 SELECT shipment_line_id,
    company_id,
    approval_request_id,
    order_id,
    item_id,
    quantity,
    shipped_at,
    created_at
   FROM shipping.shipment_line sl;


--
-- Name: v_sox_access_change_report; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_sox_access_change_report AS
 SELECT company_id,
    performed_at,
    performed_by,
    entity_type,
    entity_id,
    action,
    detail
  ORDER BY performed_at DESC;


--
-- Name: v_sox_financial_change_report; Type: VIEW; Schema: analytics; Owner: -
--

CREATE VIEW analytics.v_sox_financial_change_report AS
 SELECT company_id,
    performed_at,
    performed_by,
    entity_type,
    entity_id,
    action,
    detail
  WHERE ((entity_type ~~ 'finance.%'::text) OR ((entity_type ~~ 'sales.%'::text) AND ((detail)::text ~~* '%amount%'::text)) OR ((entity_type ~~ 'purchase.%'::text) AND ((detail)::text ~~* '%amount%'::text)))
  ORDER BY performed_at DESC;


--
--

    performed_at,
    company_id,
    entity_type,
    entity_id,
    action,
    performed_by,
    (detail ->> 'reason_code'::text) AS reason_code,
    (detail -> 'before'::text) AS before_snapshot,
    (detail -> 'after'::text) AS after_snapshot


--
--



--
-- Name: ai_improvement_proposal; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.ai_improvement_proposal (
    proposal_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id text NOT NULL,
    policy_id text NOT NULL,
    severity text NOT NULL,
    sla_minutes numeric NOT NULL,
    ai_summary text NOT NULL,
    ai_suggestion text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: approver; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.approver (
    company_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: billing_customer; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.billing_customer (
    customer_code text NOT NULL,
    billing_email text NOT NULL,
    stripe_customer_id text
);


--
-- Name: billing_invoice; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.billing_invoice (
    invoice_id uuid DEFAULT gen_random_uuid() NOT NULL,
    customer_code text NOT NULL,
    ym text NOT NULL,
    amount_yen numeric NOT NULL,
    status text DEFAULT 'draft'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT billing_invoice_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'issued'::text, 'paid'::text, 'failed'::text])))
);


--
-- Name: billing_payment; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.billing_payment (
    payment_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_id uuid NOT NULL,
    provider text NOT NULL,
    provider_ref text,
    amount_yen numeric NOT NULL,
    status text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT billing_payment_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'succeeded'::text, 'failed'::text])))
);


--
-- Name: company_cost; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.company_cost (
    company_id uuid NOT NULL,
    cost_per_hour numeric NOT NULL
);


--
-- Name: company_plan; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.company_plan (
    company_id uuid NOT NULL,
    plan_code text NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: feature_flag; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.feature_flag (
    company_id uuid NOT NULL,
    feature_key text NOT NULL,
    is_enabled boolean DEFAULT false NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: invoice_delivery_log; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.invoice_delivery_log (
    delivery_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_id uuid NOT NULL,
    to_email text NOT NULL,
    channel text DEFAULT 'email'::text NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    sent_at timestamp with time zone,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT invoice_delivery_log_channel_check CHECK ((channel = 'email'::text)),
    CONSTRAINT invoice_delivery_log_status_check CHECK ((status = ANY (ARRAY['queued'::text, 'sent'::text, 'failed'::text])))
);


--
-- Name: jsox_control; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.jsox_control (
    control_id uuid DEFAULT gen_random_uuid() NOT NULL,
    control_code text NOT NULL,
    control_name text NOT NULL,
    objective text NOT NULL,
    frequency text NOT NULL,
    evidence text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: jsox_evidence_log; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.jsox_evidence_log (
    evidence_id uuid DEFAULT gen_random_uuid() NOT NULL,
    control_code text NOT NULL,
    company_id uuid,
    evidence_ref text NOT NULL,
    period_from date,
    period_to date,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: lp_copy_i18n; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.lp_copy_i18n (
    lang text NOT NULL,
    copy_key text NOT NULL,
    text text NOT NULL,
    CONSTRAINT lp_copy_i18n_lang_check CHECK ((lang = ANY (ARRAY['ja'::text, 'en'::text])))
);


--
-- Name: payment_provider; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.payment_provider (
    provider_code text NOT NULL,
    provider_name text NOT NULL,
    webhook_hint text
);


--
-- Name: plan_master; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.plan_master (
    plan_code text NOT NULL,
    max_companies integer NOT NULL,
    max_requests_per_month integer NOT NULL,
    max_policies integer NOT NULL
);


--
-- Name: policy_activation_log; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.policy_activation_log (
    log_id uuid DEFAULT gen_random_uuid() NOT NULL,
    auto_policy_id uuid NOT NULL,
    activated_at timestamp with time zone DEFAULT now() NOT NULL,
    activated_by text DEFAULT 'ai-auto'::text NOT NULL
);


--
-- Name: policy_auto_generated; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.policy_auto_generated (
    auto_policy_id uuid DEFAULT gen_random_uuid() NOT NULL,
    source_policy_id text NOT NULL,
    generated_rule jsonb NOT NULL,
    confidence_score numeric NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    activated boolean DEFAULT false NOT NULL
);


--
-- Name: policy_eval_event; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.policy_eval_event (
    eval_id uuid DEFAULT gen_random_uuid() NOT NULL,
    auto_policy_id uuid NOT NULL,
    company_id uuid,
    order_id bigint,
    entity_id text,
    outcome text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT policy_eval_event_outcome_check CHECK ((outcome = ANY (ARRAY['ok'::text, 'bad'::text])))
);


--
-- Name: policy_rollout; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.policy_rollout (
    auto_policy_id uuid NOT NULL,
    company_id uuid,
    rollout_percent integer DEFAULT 0 NOT NULL,
    status text DEFAULT 'staged'::text NOT NULL,
    min_confidence numeric DEFAULT 0.85 NOT NULL,
    max_error_rate numeric DEFAULT 0.05 NOT NULL,
    min_samples integer DEFAULT 30 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT policy_rollout_rollout_percent_check CHECK ((rollout_percent = ANY (ARRAY[0, 10, 50, 100]))),
    CONSTRAINT policy_rollout_status_check CHECK ((status = ANY (ARRAY['staged'::text, 'active'::text, 'paused'::text, 'rolled_back'::text])))
);


--
-- Name: policy_rollout_log; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.policy_rollout_log (
    log_id uuid DEFAULT gen_random_uuid() NOT NULL,
    auto_policy_id uuid NOT NULL,
    action text NOT NULL,
    from_percent integer,
    to_percent integer,
    reason text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: public_pricing; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.public_pricing (
    plan_code text NOT NULL,
    plan_name text NOT NULL,
    monthly_yen numeric NOT NULL,
    description text NOT NULL,
    features text NOT NULL
);


--
-- Name: rework_task; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.rework_task (
    task_id uuid DEFAULT gen_random_uuid() NOT NULL,
    auto_policy_id uuid NOT NULL,
    company_id uuid,
    order_id bigint,
    entity_id text,
    reason text NOT NULL,
    status text DEFAULT 'open'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone,
    CONSTRAINT rework_task_status_check CHECK ((status = ANY (ARRAY['open'::text, 'closed'::text])))
);


--
-- Name: saas_company_map; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_company_map (
    subscription_id uuid NOT NULL,
    company_id uuid NOT NULL
);


--
-- Name: saas_plan; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_plan (
    plan_code text NOT NULL,
    plan_name text NOT NULL,
    monthly_yen numeric NOT NULL,
    features jsonb DEFAULT '{}'::jsonb NOT NULL
);


--
-- Name: saas_plan_limit; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_plan_limit (
    plan_code text NOT NULL,
    max_companies integer,
    max_approvals_mo integer,
    max_users integer,
    price_yen_mo numeric NOT NULL
);


--
-- Name: saas_subscription; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_subscription (
    subscription_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    plan_code text NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    CONSTRAINT saas_subscription_status_check CHECK ((status = ANY (ARRAY['active'::text, 'paused'::text, 'canceled'::text])))
);


--
-- Name: saas_usage_daily; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_usage_daily (
    company_id uuid NOT NULL,
    day date NOT NULL,
    approvals integer DEFAULT 0 NOT NULL,
    auto_approves integer DEFAULT 0 NOT NULL,
    rollbacks integer DEFAULT 0 NOT NULL
);


--
-- Name: saas_usage_monthly; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.saas_usage_monthly (
    subscription_id uuid NOT NULL,
    ym text NOT NULL,
    approvals_count integer DEFAULT 0 NOT NULL
);


--
-- Name: stripe_webhook_event; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.stripe_webhook_event (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    event_id text NOT NULL,
    event_type text NOT NULL,
    payload jsonb NOT NULL,
    received_at timestamp with time zone DEFAULT now() NOT NULL,
    processed_at timestamp with time zone,
    process_status text DEFAULT 'received'::text NOT NULL,
    last_error text,
    CONSTRAINT stripe_webhook_event_process_status_check CHECK ((process_status = ANY (ARRAY['received'::text, 'processed'::text, 'failed'::text])))
);


--
-- Name: system_control; Type: TABLE; Schema: approval; Owner: -
--

CREATE TABLE approval.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at


--
--

 SELECT entity_id,
    performed_at,
    performed_by,
        CASE
            WHEN (detail ? 'price'::text) THEN 'price_change'::text
            WHEN (detail ? 'qty'::text) THEN 'qty_change'::text
            WHEN (detail ? 'amount'::text) THEN 'amount_change'::text
            ELSE 'other_update'::text
        END AS action_type
  WHERE (action = 'update'::text);


--
--

 SELECT ar.request_id,
    ar.company_id,
    ar.order_id,
    ar.policy_id,
    pe.auto_policy_id,
    ac.action_type AS override_reason,
    ac.performed_by AS overridden_by,
    ac.performed_at AS overridden_at,
    ar.decided_at AS ai_decided_at
     JOIN approval.policy_eval_event pe ON ((pe.order_id = ar.order_id)))
  WHERE ((pe.outcome = 'ok'::text) AND (ac.performed_at > ar.decided_at));


--
-- Name: v_ai_rule_applicable_order; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_ai_rule_applicable_order AS
 SELECT ar.request_id,
    ar.company_id,
    ar.order_id,
    ar.entity_id,
    pr.auto_policy_id,
    pr.rollout_percent
     JOIN approval.policy_rollout pr ON ((pr.auto_policy_id = ( SELECT ap.auto_policy_id
           FROM approval.policy_auto_generated ap
          WHERE ((ap.source_policy_id = ar.policy_id) AND (ap.activated = true))
         LIMIT 1))))
  WHERE ((pr.status = 'active'::text) AND (approval.is_in_rollout(pr.rollout_percent, ar.entity_id) = true));


--
-- Name: company_license; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.company_license (
    company_license_id bigint NOT NULL,
    company_id uuid NOT NULL,
    license_code text NOT NULL,
    purchased_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone,
    is_active boolean DEFAULT true NOT NULL
);

ALTER TABLE ONLY core.company_license FORCE ROW LEVEL SECURITY;


--
-- Name: company_license; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.company_license AS
 SELECT company_license_id,
    company_id,
    license_code,
    purchased_at,
    expires_at,
    is_active
   FROM core.company_license;


--
-- Name: v_ai_saas_enabled; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_ai_saas_enabled AS
 SELECT ff.company_id
   FROM (approval.feature_flag ff
     JOIN public.company_license cl ON ((cl.company_id = ff.company_id)))
  WHERE ((ff.feature_key = 'approval_ai'::text) AND (ff.is_enabled = true) AND (cl.license_code = ANY (ARRAY['PRO'::text, 'ENTERPRISE'::text])));


--
--

 SELECT ar.request_id,
    ar.company_id,
    ar.domain,
    ar.entity_type,
    ar.entity_id,
    ar.policy_id,
    ar.severity,
    ar.status,
    ar.detected_at,
    ar.decided_at,
    al.actor,
    al.action,
    al.note


--
-- Name: v_approval_result_event; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_approval_result_event AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    policy_id,
    severity,
    status,
    decided_at
  WHERE (status = ANY (ARRAY['approved'::text, 'rejected'::text]));


--
-- Name: v_approval_sla_kpi; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_approval_sla_kpi AS
 SELECT request_id,
    company_id,
    policy_id,
    severity,
    status,
    (EXTRACT(epoch FROM (decided_at - detected_at)) / 60.0) AS sla_minutes
  WHERE ((status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (decided_at IS NOT NULL));


--
--

 SELECT request_id,
    company_id,
    order_id,
    policy_id,
    auto_policy_id,
    override_reason,
    overridden_by,
    overridden_at,
    ai_decided_at


--
-- Name: v_auto_policy_activate; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_auto_policy_activate AS
 SELECT auto_policy_id,
    source_policy_id,
    generated_rule,
    confidence_score
   FROM approval.policy_auto_generated
  WHERE ((activated = false) AND (confidence_score >= 0.85));


--
-- Name: v_autopilot_company_enabled; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_autopilot_company_enabled AS
 SELECT pr.auto_policy_id,
    pr.company_id
   FROM (approval.policy_rollout pr
     JOIN approval.feature_flag ff ON ((ff.company_id = pr.company_id)))
  WHERE ((ff.feature_key = 'approval_ai'::text) AND (ff.is_enabled = true));


--
-- Name: v_policy_eval_7d; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_policy_eval_7d AS
 SELECT auto_policy_id,
    count(*) AS samples,
    avg(
        CASE
            WHEN (outcome = 'bad'::text) THEN 1.0
            ELSE 0.0
        END) AS error_rate
   FROM approval.policy_eval_event
  WHERE (created_at >= (now() - '7 days'::interval))
  GROUP BY auto_policy_id;


--
-- Name: v_policy_roi; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_policy_roi AS
 WITH base AS (
         SELECT ap.auto_policy_id,
            ap.source_policy_id AS policy_id,
            ap.created_at AS policy_created_at
           FROM approval.policy_auto_generated ap
        ), before_after AS (
         SELECT b.auto_policy_id,
            b.policy_id,
            avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) FILTER (WHERE (ar.detected_at < b.policy_created_at)) AS avg_sla_before,
            avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) FILTER (WHERE (ar.detected_at >= b.policy_created_at)) AS avg_sla_after,
            count(*) FILTER (WHERE (ar.detected_at >= b.policy_created_at)) AS after_count
           FROM (base b
          GROUP BY b.auto_policy_id, b.policy_id
        ), quality AS (
         SELECT pe.auto_policy_id,
            count(*) AS samples_7d,
            avg(
                CASE
                    WHEN (pe.outcome = 'bad'::text) THEN 1.0
                    ELSE 0.0
                END) AS error_rate_7d
           FROM approval.policy_eval_event pe
          WHERE (pe.created_at >= (now() - '7 days'::interval))
          GROUP BY pe.auto_policy_id
        )
 SELECT ba.auto_policy_id,
    ba.policy_id,
    ba.avg_sla_before,
    ba.avg_sla_after,
    ba.after_count,
    ((COALESCE(ba.avg_sla_before, (0)::numeric) - COALESCE(ba.avg_sla_after, (0)::numeric)) * (COALESCE(ba.after_count, (0)::bigint))::numeric) AS savings_minutes_total,
    q.samples_7d,
    q.error_rate_7d
   FROM (before_after ba
     LEFT JOIN quality q ON ((q.auto_policy_id = ba.auto_policy_id)));


--
-- Name: v_autopilot_recommendation; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_autopilot_recommendation AS
 SELECT pr.auto_policy_id,
    pr.company_id,
    pr.rollout_percent,
    pr.status,
    pr.min_samples,
    pr.max_error_rate,
    COALESCE(ev.samples, (0)::bigint) AS samples_7d,
    COALESCE(ev.error_rate, (0)::numeric) AS error_rate_7d,
    roi.savings_minutes_total,
        CASE
            WHEN (pr.status = 'rolled_back'::text) THEN 'hold'::text
            WHEN ((COALESCE(ev.samples, (0)::bigint) >= pr.min_samples) AND (COALESCE(ev.error_rate, (0)::numeric) > pr.max_error_rate)) THEN 'rollback'::text
            WHEN ((COALESCE(ev.samples, (0)::bigint) >= pr.min_samples) AND (COALESCE(ev.error_rate, (0)::numeric) <= pr.max_error_rate) AND (pr.rollout_percent = ANY (ARRAY[0, 10, 50]))) THEN 'promote'::text
            ELSE 'hold'::text
        END AS recommended_action
   FROM ((approval.policy_rollout pr
     LEFT JOIN approval.v_policy_eval_7d ev ON ((ev.auto_policy_id = pr.auto_policy_id)))
     LEFT JOIN approval.v_policy_roi roi ON ((roi.auto_policy_id = pr.auto_policy_id)));


--
-- Name: v_bad_candidate; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_bad_candidate AS
 SELECT pe.auto_policy_id,
    oh.company_id,
    pe.order_id,
    pe.entity_id,
    oh.status_code,
    now() AS detected_at
   FROM (approval.policy_eval_event pe
     JOIN sales.order_header oh ON ((oh.order_id = pe.order_id)))
  WHERE ((pe.outcome = 'ok'::text) AND (oh.status_code = ANY (ARRAY['rejected'::text, 'cancelled'::text])));


--
--

 SELECT pe.auto_policy_id,
    ar.company_id,
    ar.order_id,
    ar.entity_id,
    'manual_edit_after_approval'::text AS bad_reason
   FROM ((approval.policy_eval_event pe
  WHERE ((pe.outcome = 'ok'::text) AND (at.action = 'update'::text) AND (at.performed_at > ar.decided_at));


--
-- Name: v_bad_candidate_extended; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_bad_candidate_extended AS
 SELECT pe.auto_policy_id,
    oh.company_id,
    pe.order_id,
    pe.entity_id,
    'status_reverted'::text AS bad_reason
   FROM ((approval.policy_eval_event pe
     JOIN sales.order_header oh ON ((oh.order_id = pe.order_id)))
  WHERE ((pe.outcome = 'ok'::text) AND (oh.status_code = ANY (ARRAY['rejected'::text, 'cancelled'::text])));


--
-- Name: v_bad_candidate_all; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_bad_candidate_all AS
 SELECT v_bad_candidate_extended.auto_policy_id,
    v_bad_candidate_extended.company_id,
    v_bad_candidate_extended.order_id,
    v_bad_candidate_extended.entity_id,
    v_bad_candidate_extended.bad_reason
   FROM approval.v_bad_candidate_extended
UNION ALL


--
--

 SELECT pe.auto_policy_id,
    ar.company_id,
    ar.order_id,
    ar.entity_id,
    ac.action_type AS bad_reason,
        CASE
            WHEN (ac.action_type = ANY (ARRAY['price_change'::text, 'amount_change'::text])) THEN 'high'::text
            WHEN (ac.action_type = 'qty_change'::text) THEN 'medium'::text
            ELSE 'low'::text
        END AS severity_escalated
   FROM ((approval.policy_eval_event pe
  WHERE ((pe.outcome = 'ok'::text) AND (ac.performed_at > ar.decided_at));


--
-- Name: v_bottleneck_policy; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_bottleneck_policy AS
 SELECT policy_id,
    severity,
    count(*) AS request_count,
    avg((EXTRACT(epoch FROM (decided_at - detected_at)) / 60.0)) AS avg_sla_minutes,
    max((EXTRACT(epoch FROM (decided_at - detected_at)) / 60.0)) AS max_sla_minutes
  WHERE ((status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (decided_at IS NOT NULL))
  GROUP BY policy_id, severity;


--
-- Name: v_daily_quality_report; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_daily_quality_report AS
 SELECT date_trunc('day'::text, ar.decided_at) AS day,
    ar.policy_id,
    ar.severity,
    count(*) AS total,
    avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) AS avg_sla_minutes,
    sum(
        CASE
            WHEN (pe.outcome = 'bad'::text) THEN 1
            ELSE 0
        END) AS bad_count
     LEFT JOIN approval.policy_eval_event pe ON ((pe.order_id = ar.order_id)))
  WHERE ((ar.status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (ar.decided_at IS NOT NULL))
  GROUP BY (date_trunc('day'::text, ar.decided_at)), ar.policy_id, ar.severity;


--
-- Name: v_exec_dashboard; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_exec_dashboard AS
 SELECT (date_trunc('month'::text, ar.decided_at))::date AS month,
    pr.company_id,
    count(*) FILTER (WHERE (ar.status = 'approved'::text)) AS approved_count,
    avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) AS avg_sla_minutes,
    sum(roi.savings_minutes_total) AS saved_minutes,
    sum(((roi.savings_minutes_total / 60.0) * cc.cost_per_hour)) AS saved_yen
     JOIN approval.policy_rollout pr ON (((pr.auto_policy_id)::text = ar.policy_id)))
     LEFT JOIN approval.v_policy_roi roi ON ((roi.policy_id = ar.policy_id)))
     LEFT JOIN approval.company_cost cc ON ((cc.company_id = pr.company_id)))
  WHERE (ar.decided_at IS NOT NULL)
  GROUP BY (date_trunc('month'::text, ar.decided_at)), pr.company_id;


--
-- Name: v_exec_dashboard_yoy; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_exec_dashboard_yoy AS
 WITH base AS (
         SELECT (date_trunc('month'::text, ar.decided_at))::date AS month,
            pr.company_id,
            count(*) FILTER (WHERE (ar.status = 'approved'::text)) AS approved_count,
            avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) AS avg_sla_minutes
             JOIN approval.policy_rollout pr ON (((pr.auto_policy_id)::text = ar.policy_id)))
          WHERE (ar.decided_at IS NOT NULL)
          GROUP BY ((date_trunc('month'::text, ar.decided_at))::date), pr.company_id
        ), prev AS (
         SELECT ((base.month + '1 year'::interval))::date AS month,
            base.company_id,
            base.approved_count AS approved_count_prev_year,
            base.avg_sla_minutes AS avg_sla_minutes_prev_year
           FROM base
        )
 SELECT b.month,
    b.company_id,
    b.approved_count,
    p.approved_count_prev_year,
    (b.approved_count - p.approved_count_prev_year) AS approved_count_yoy_diff,
    b.avg_sla_minutes,
    p.avg_sla_minutes_prev_year,
    (b.avg_sla_minutes - p.avg_sla_minutes_prev_year) AS avg_sla_minutes_yoy_diff
   FROM (base b
     LEFT JOIN prev p ON (((p.month = b.month) AND (p.company_id = b.company_id))));


--
-- Name: v_feature_enabled_company; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_feature_enabled_company AS
 SELECT company_id
   FROM approval.feature_flag
  WHERE ((feature_key = 'approval_ai'::text) AND (is_enabled = true));


--
-- Name: v_invoice_for_payment; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_invoice_for_payment AS
 SELECT invoice_id,
    customer_code,
    ym,
    amount_yen,
    status
   FROM approval.billing_invoice bi
  WHERE (status = ANY (ARRAY['draft'::text, 'issued'::text]));


--
-- Name: v_jsox_control_matrix; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_jsox_control_matrix AS
 SELECT c.control_code,
    c.control_name,
    c.objective,
    c.frequency,
    c.evidence,
    max(e.created_at) AS last_evidence_at
   FROM (approval.jsox_control c
     LEFT JOIN approval.jsox_evidence_log e ON ((e.control_code = c.control_code)))


--
-- Name: v_layer2_active_policies; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_layer2_active_policies AS
 SELECT auto_policy_id,
    source_policy_id,
    generated_rule
   FROM approval.policy_auto_generated ap
  WHERE (activated = true);


--
-- Name: v_monthly_request_count; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_monthly_request_count AS
 SELECT company_id,
    date_trunc('month'::text, detected_at) AS month,
    count(*) AS request_count
  GROUP BY company_id, (date_trunc('month'::text, detected_at));


--
-- Name: v_monthly_roi_report; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_monthly_roi_report AS
 SELECT date_trunc('month'::text, ar.decided_at) AS month,
    pr.company_id,
    roi.policy_id,
    sum(roi.savings_minutes_total) AS savings_minutes,
    cc.cost_per_hour,
    ((sum(roi.savings_minutes_total) / 60.0) * cc.cost_per_hour) AS savings_yen
   FROM (((approval.v_policy_roi roi
     JOIN approval.policy_rollout pr ON ((pr.auto_policy_id = roi.auto_policy_id)))
     JOIN approval.company_cost cc ON ((cc.company_id = pr.company_id)))
  WHERE (ar.decided_at IS NOT NULL)
  GROUP BY (date_trunc('month'::text, ar.decided_at)), pr.company_id, roi.policy_id, cc.cost_per_hour;


--
-- Name: v_payment_status; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_payment_status AS
 SELECT bi.invoice_id,
    bi.customer_code,
    bi.ym,
    bi.amount_yen,
    max(bp.status) AS payment_status
   FROM (approval.billing_invoice bi
     LEFT JOIN approval.billing_payment bp ON ((bp.invoice_id = bi.invoice_id)))
  GROUP BY bi.invoice_id, bi.customer_code, bi.ym, bi.amount_yen;


--
-- Name: v_pending_approval_ui; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_pending_approval_ui AS
 SELECT request_id,
    company_id,
    entity_id AS order_no,
    order_id,
    reason,
    detected_at
  WHERE (status = 'pending'::text);


--
-- Name: v_pmloop_restart_target; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_pmloop_restart_target AS
 SELECT request_id,
    company_id,
    order_id,
    decided_at
  WHERE (status = 'approved'::text);


--
-- Name: v_policy_ab_test; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_policy_ab_test AS
 SELECT ar.policy_id,
    avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) FILTER (WHERE (ar.detected_at < ap.created_at)) AS avg_sla_before,
    avg((EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0)) FILTER (WHERE (ar.detected_at >= ap.created_at)) AS avg_sla_after
     JOIN approval.policy_auto_generated ap ON ((ap.source_policy_id = ar.policy_id)))
  WHERE ((ar.status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (ar.decided_at IS NOT NULL))
  GROUP BY ar.policy_id;


--
-- Name: v_policy_eval_auto_ok; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_policy_eval_auto_ok AS
 SELECT request_id,
    company_id,
    order_id,
    entity_id,
    auto_policy_id,
    'ok'::text AS outcome
   FROM approval.v_ai_rule_applicable_order;


--
-- Name: v_policy_roi_yen; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_policy_roi_yen AS
 SELECT roi.auto_policy_id,
    roi.policy_id,
    roi.savings_minutes_total,
    cc.cost_per_hour,
    ((roi.savings_minutes_total / 60.0) * cc.cost_per_hour) AS savings_yen
   FROM ((approval.v_policy_roi roi
     JOIN approval.policy_rollout pr ON ((pr.auto_policy_id = roi.auto_policy_id)))
     JOIN approval.company_cost cc ON ((cc.company_id = pr.company_id)));


--
-- Name: v_public_pricing_export; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_public_pricing_export AS
 SELECT plan_code,
    plan_name,
    monthly_yen,
    description,
    features
   FROM approval.public_pricing;


--
-- Name: v_roi_report_export; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_roi_report_export AS
 SELECT month,
    company_id,
    policy_id,
    savings_minutes,
    cost_per_hour,
    savings_yen
   FROM approval.v_monthly_roi_report;


--
-- Name: v_saas_kpi_company; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_saas_kpi_company AS
 SELECT company_id,
    (date_trunc('month'::text, (day)::timestamp with time zone))::date AS month,
    sum(approvals) AS approvals,
    sum(auto_approves) AS auto_approves,
    sum(rollbacks) AS rollbacks
   FROM approval.saas_usage_daily u
  GROUP BY company_id, ((date_trunc('month'::text, (day)::timestamp with time zone))::date);


--
-- Name: v_saas_limit_status; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_saas_limit_status AS
 SELECT s.subscription_id,
    s.plan_code,
    l.max_companies,
    l.max_approvals_mo,
    count(DISTINCT scm.company_id) AS used_companies,
    COALESCE(u.approvals_count, 0) AS used_approvals
   FROM (((approval.saas_subscription s
     JOIN approval.saas_plan_limit l ON ((l.plan_code = s.plan_code)))
     LEFT JOIN approval.saas_company_map scm ON ((scm.subscription_id = s.subscription_id)))
     LEFT JOIN approval.saas_usage_monthly u ON (((u.subscription_id = s.subscription_id) AND (u.ym = to_char(now(), 'YYYYMM'::text)))))
  WHERE (s.status = 'active'::text)
  GROUP BY s.subscription_id, s.plan_code, l.max_companies, l.max_approvals_mo, u.approvals_count;


--
-- Name: v_severity_escalation_target; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_severity_escalation_target AS
 SELECT auto_policy_id,
    company_id,
    order_id,
    bad_reason,
    severity_escalated
  WHERE (severity_escalated = 'high'::text);


--
-- Name: v_sla_distribution_monthly; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_sla_distribution_monthly AS
 WITH s AS (
         SELECT (date_trunc('month'::text, ar.decided_at))::date AS month,
            pr.company_id,
            (EXTRACT(epoch FROM (ar.decided_at - ar.detected_at)) / 60.0) AS sla_minutes
             JOIN approval.policy_rollout pr ON (((pr.auto_policy_id)::text = ar.policy_id)))
          WHERE (ar.decided_at IS NOT NULL)
        ), b AS (
         SELECT s.month,
            s.company_id,
                CASE
                    WHEN (s.sla_minutes < (5)::numeric) THEN '0-5'::text
                    WHEN (s.sla_minutes < (15)::numeric) THEN '5-15'::text
                    WHEN (s.sla_minutes < (30)::numeric) THEN '15-30'::text
                    WHEN (s.sla_minutes < (60)::numeric) THEN '30-60'::text
                    ELSE '60+'::text
                END AS sla_bin
           FROM s
        )
 SELECT month,
    company_id,
    sla_bin,
    count(*) AS cnt
   FROM b
  GROUP BY month, company_id, sla_bin;


--
-- Name: v_sla_escalation; Type: VIEW; Schema: approval; Owner: -
--

CREATE VIEW approval.v_sla_escalation AS
 SELECT request_id,
    company_id,
    policy_id,
    severity,
    (EXTRACT(epoch FROM (decided_at - detected_at)) / 60.0) AS sla_minutes
  WHERE ((status = ANY (ARRAY['approved'::text, 'rejected'::text])) AND (decided_at IS NOT NULL) AND ((EXTRACT(epoch FROM (decided_at - detected_at)) / 60.0) > (90)::numeric));


--
--

    notify_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id uuid NOT NULL,
    payload jsonb NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone
);


--
--

    template_id uuid DEFAULT gen_random_uuid() NOT NULL,
    domain text NOT NULL,
    template_ja text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    company_id uuid NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    recorded_at timestamp with time zone DEFAULT now() NOT NULL,
    business_domain text NOT NULL,
    event_key text NOT NULL,
    task_name text,
    severity text NOT NULL,
    reason_code text NOT NULL,
    approval_required boolean DEFAULT false NOT NULL,
    approved_by uuid,
    approved_at timestamp with time zone,
    context jsonb DEFAULT '{}'::jsonb NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    reason_code text NOT NULL,
    default_severity text NOT NULL,
    approval_required boolean NOT NULL,
    auto_fix_allowed boolean NOT NULL,
    quarantine_on_fail boolean NOT NULL,
    description text NOT NULL,
);


--
--

    table_schema text NOT NULL,
    table_name text NOT NULL,
    reason text,
    decided_by text,
    decided_at timestamp with time zone DEFAULT now() NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
);


--
--

    company_id uuid,
    table_schema text NOT NULL,
    table_name text NOT NULL,
    action text NOT NULL,
    pk jsonb,
    row_before jsonb,
    row_after jsonb,
    changed_columns jsonb,
    actor text,
    request_id uuid,
    txid bigint DEFAULT txid_current() NOT NULL,
    occurred_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    status_history_id bigint NOT NULL,
    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id bigint NOT NULL,
    status_code text NOT NULL,
    status_name text,
    reason text,
    changed_by uuid,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT entity_status_history_entity_type_check CHECK ((entity_type = ANY (ARRAY['quotation'::text, 'order'::text, 'shipping'::text, 'billing'::text, 'return'::text])))
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    company_id uuid,
    event_type text NOT NULL,
    severity text DEFAULT 'info'::text NOT NULL,
    actor text DEFAULT 'system'::text NOT NULL,
    ref_id text,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    request_id bigint,
    event_type text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    channel_id uuid DEFAULT gen_random_uuid() NOT NULL,
    channel_type text NOT NULL,
    destination text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    delivery_log_id bigint NOT NULL,
    notification_id bigint NOT NULL,
    channel_type text NOT NULL,
    request_body jsonb,
    response_http_status integer,
    response_body jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    job_id bigint,
    event_type text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    logged_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    interaction_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id uuid NOT NULL,
    action text NOT NULL,
    actor text NOT NULL,
    payload jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 WITH cols AS (
         SELECT c.table_schema,
            c.table_name,
            bool_or(((c.column_name)::name = 'company_id'::name)) AS has_company_id,
            bool_or(((c.column_name)::name ~* '(amount|price|cost|fee|tax|total|balance)'::text)) AS has_money,
            bool_or(((c.column_name)::name ~* '(qty|quantity|stock|inventory)'::text)) AS has_qty,
            bool_or(((c.column_name)::name ~* '(status|state|approved|approval|closed|posted|confirmed|shipped|paid)'::text)) AS has_status,
            count(*) FILTER (WHERE ((c.column_name)::name ~* '(created_at|updated_at|deleted_at)'::text)) AS ts_cols
           FROM information_schema.columns c
          WHERE ((c.table_schema)::name <> ALL (ARRAY['pg_catalog'::name, 'information_schema'::name]))
          GROUP BY c.table_schema, c.table_name
        ), fks AS (
         SELECT tc.table_schema,
            tc.table_name,
            count(*) AS fk_count
           FROM information_schema.table_constraints tc
          WHERE (((tc.constraint_type)::text = 'FOREIGN KEY'::text) AND ((tc.table_schema)::name <> ALL (ARRAY['pg_catalog'::name, 'information_schema'::name])))
          GROUP BY tc.table_schema, tc.table_name
        ), base AS (
         SELECT cols.table_schema,
            cols.table_name,
            cols.has_company_id,
            cols.has_money,
            cols.has_qty,
            cols.has_status,
            cols.ts_cols,
            COALESCE(fks.fk_count, (0)::bigint) AS fk_count
           FROM (cols
             LEFT JOIN fks ON ((((fks.table_schema)::name = (cols.table_schema)::name) AND ((fks.table_name)::name = (cols.table_name)::name))))
        )
 SELECT table_schema,
    table_name,
    has_company_id,
    has_money,
    has_qty,
    has_status,
    fk_count,
    ((((
        CASE
            WHEN has_company_id THEN 2
            ELSE 0
        END +
        CASE
            WHEN has_money THEN 3
            ELSE 0
        END) +
        CASE
            WHEN has_qty THEN 2
            ELSE 0
        END) +
        CASE
            WHEN has_status THEN 3
            ELSE 0
        END) + LEAST(fk_count, (5)::bigint)) AS score,
        CASE
            WHEN (((
            CASE
                WHEN has_company_id THEN 2
                ELSE 0
            END +
            CASE
                WHEN has_money THEN 3
                ELSE 0
            END) +
            CASE
                WHEN has_status THEN 3
                ELSE 0
            END) >= 6) THEN 'FULL'::text
            WHEN (((
            CASE
                WHEN has_company_id THEN 2
                ELSE 0
            END +
            CASE
                WHEN has_qty THEN 2
                ELSE 0
            END) +
            CASE
                WHEN has_status THEN 3
                ELSE 0
            END) >= 5) THEN 'FULL'::text
            WHEN (
            CASE
                WHEN has_company_id THEN 2
                ELSE 0
            END >= 2) THEN 'PARTIAL'::text
            ELSE 'NONE'::text
        END AS suggested_level
   FROM base
  ORDER BY ((((
        CASE
            WHEN has_company_id THEN 2
            ELSE 0
        END +
        CASE
            WHEN has_money THEN 3
            ELSE 0
        END) +
        CASE
            WHEN has_qty THEN 2
            ELSE 0
        END) +
        CASE
            WHEN has_status THEN 3
            ELSE 0
        END) + LEAST(fk_count, (5)::bigint)) DESC, table_schema, table_name;


--
--

 SELECT occurred_at,
    business_domain,
    event_key,
    severity,
    reason_code,
    approval_required,
    (approved_at IS NOT NULL) AS approved,
    (context ->> 'auto_fixed'::text) AS auto_fixed,
    (context ->> 'quarantined'::text) AS quarantined


--
--



--
--

 SELECT business_domain,
    severity,
    count(*) AS event_count,
    count(*) FILTER (WHERE (approved_at IS NOT NULL)) AS approved_count,
    count(*) FILTER (WHERE (((context ->> 'quarantined'::text))::boolean = true)) AS quarantined_count,
    max(occurred_at) AS last_occurred_at
  GROUP BY business_domain, severity;


--
--



--
--

 SELECT business_domain,
    date_trunc('month'::text, occurred_at) AS month,
    severity,
    count(*) AS event_count,
    count(*) FILTER (WHERE (approved_at IS NOT NULL)) AS approved_count,
    count(*) FILTER (WHERE (((context ->> 'quarantined'::text))::boolean = true)) AS quarantined_count
  GROUP BY business_domain, (date_trunc('month'::text, occurred_at)), severity;


--
--



--
--

 SELECT business_domain,
    severity,
    count(*) AS event_count,
    count(*) FILTER (WHERE (approved_at IS NOT NULL)) AS approved_count,
    max(occurred_at) AS last_occurred_at
  GROUP BY business_domain, severity;


--
--

 SELECT business_domain,
    date_trunc('week'::text, occurred_at) AS week,
    severity,
    count(*) AS event_count,
    count(*) FILTER (WHERE (approved_at IS NOT NULL)) AS approved_count,
    count(*) FILTER (WHERE (((context ->> 'quarantined'::text))::boolean = true)) AS quarantined_count
  GROUP BY business_domain, (date_trunc('week'::text, occurred_at)), severity;


--
--



--
--

    company_id,
    event_type,
    severity,
    actor,
    ref_id,
    detail,
    created_at
  ORDER BY created_at DESC
 LIMIT 50;


--
-- Name: checkout_session; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.checkout_session (
    checkout_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_id uuid NOT NULL,
    company_id uuid NOT NULL,
    customer_code text,
    provider text DEFAULT 'stripe'::text NOT NULL,
    status text DEFAULT 'created'::text NOT NULL,
    stripe_session_id text,
    stripe_url text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_error text,
    CONSTRAINT checkout_session_provider_check CHECK ((provider = 'stripe'::text)),
    CONSTRAINT checkout_session_status_check CHECK ((status = ANY (ARRAY['created'::text, 'redirected'::text, 'completed'::text, 'failed'::text])))
);


--
-- Name: customer_profile; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.customer_profile (
    customer_code text NOT NULL,
    customer_name text NOT NULL,
    customer_postal_code text,
    customer_address1 text,
    customer_address2 text,
    customer_tel text,
    customer_email text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: invoice; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.invoice (
    invoice_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    billing_month date NOT NULL,
    total_amount numeric NOT NULL,
    currency text DEFAULT 'JPY'::text NOT NULL,
    pdf_url text,
    status text DEFAULT 'issued'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    customer_code text,
    due_date date,
    tax_rate numeric,
    tax_amount numeric,
    subtotal_amount numeric
);


--
-- Name: invoice_line; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.invoice_line (
    invoice_line_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_id uuid NOT NULL,
    description text NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric NOT NULL,
    amount numeric NOT NULL,
    tax_category text DEFAULT 'standard'::text
);


--
--

    invoice_id uuid NOT NULL,
    company_id uuid NOT NULL,
    channel text NOT NULL,
    status text NOT NULL,
    attempt_no integer DEFAULT 1 NOT NULL,
    error_message text,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    processed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: invoice_send_retry; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.invoice_send_retry (
    retry_id uuid DEFAULT gen_random_uuid() NOT NULL,
    invoice_id uuid NOT NULL,
    company_id uuid NOT NULL,
    next_retry_at timestamp with time zone NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    status text DEFAULT 'pending'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: invoice_template; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.invoice_template (
    template_code text NOT NULL,
    locale text DEFAULT 'ja-JP'::text NOT NULL,
    html_template text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: issuer_profile; Type: TABLE; Schema: billing; Owner: -
--

CREATE TABLE billing.issuer_profile (
    company_id uuid NOT NULL,
    issuer_name text NOT NULL,
    issuer_postal_code text,
    issuer_address1 text,
    issuer_address2 text,
    issuer_tel text,
    issuer_email text,
    issuer_reg_no text,
    bank_name text,
    bank_branch text,
    bank_account_type text,
    bank_account_no text,
    bank_account_name text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_invoice_render_data; Type: VIEW; Schema: billing; Owner: -
--

CREATE VIEW billing.v_invoice_render_data AS
 SELECT invoice_id,
    company_id,
    billing_month,
    total_amount,
    currency,
    status,
    ( SELECT string_agg(format('%s | qty=%s | unit=%s | amount=%s'::text, il.description, il.quantity, il.unit_price, il.amount), '
'::text) AS string_agg
           FROM billing.invoice_line il
          WHERE (il.invoice_id = i.invoice_id)) AS lines_text
   FROM billing.invoice i;


--
-- Name: v_invoice_render_data_ext; Type: VIEW; Schema: billing; Owner: -
--

CREATE VIEW billing.v_invoice_render_data_ext AS
 SELECT v.invoice_id,
    v.company_id,
    v.billing_month,
    v.total_amount,
    v.currency,
    v.status,
    v.lines_text,
    ip.issuer_name,
    ip.issuer_postal_code,
    ip.issuer_address1,
    ip.issuer_address2,
    ip.issuer_tel,
    ip.issuer_email,
    ip.issuer_reg_no,
    ip.bank_name,
    ip.bank_branch,
    ip.bank_account_type,
    ip.bank_account_no,
    ip.bank_account_name,
    concat_ws(' '::text, ip.issuer_postal_code, ip.issuer_address1, ip.issuer_address2) AS issuer_full_address,
    now() AS render_generated_at
   FROM (billing.v_invoice_render_data v
     LEFT JOIN billing.issuer_profile ip ON ((ip.company_id = v.company_id)));


--
-- Name: escalation_outbox; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.escalation_outbox (
    outbox_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id uuid NOT NULL,
    payload jsonb NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone
);


--
-- Name: json_schema_check_log; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.json_schema_check_log (
    check_id uuid DEFAULT gen_random_uuid() NOT NULL,
    check_scope text NOT NULL,
    schema_name text NOT NULL,
    status text NOT NULL,
    diff_summary text,
    checked_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: kill_switch; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.kill_switch (
    switch_name text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    reason text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ops_notification_queue; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.ops_notification_queue (
    notification_id uuid DEFAULT gen_random_uuid() NOT NULL,
    channel text NOT NULL,
    destination text NOT NULL,
    payload jsonb NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone
);


--
-- Name: schema_ai_review_job; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.schema_ai_review_job (
    job_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id uuid NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    prompt text NOT NULL,
    response text,
    error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: schema_review_prompt_template; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.schema_review_prompt_template (
    template_id uuid DEFAULT gen_random_uuid() NOT NULL,
    domain text NOT NULL,
    schema_name text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    prompt_prefix text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: schema_review_summary; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.schema_review_summary (
    request_id uuid NOT NULL,
    summary_ja text NOT NULL,
    generated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: sla_escalation_policy; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.sla_escalation_policy (
    policy_id uuid DEFAULT gen_random_uuid() NOT NULL,
    domain text NOT NULL,
    threshold_min integer NOT NULL,
    severity text DEFAULT 'high'::text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    request_id uuid NOT NULL,
    action text NOT NULL,
    actor text NOT NULL,
    source text DEFAULT 'slack'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: slack_interaction_log; Type: TABLE; Schema: ci; Owner: -
--

CREATE TABLE ci.slack_interaction_log (
    interaction_id uuid DEFAULT gen_random_uuid() NOT NULL,
    request_id uuid,
    action text,
    actor text,
    payload jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_admin_all_requests; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_admin_all_requests AS
 SELECT request_id,
    domain,
    schema_name,
    status,
    review_status,
    review_summary_ja,
    requested_by,
    requested_at,
    approved_by,
    approved_at
   FROM ci.schema_change_request
  ORDER BY requested_at DESC;


--
-- Name: v_android_pending; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_android_pending AS
 SELECT request_id,
    domain,
    schema_name,
    review_status,
    review_summary_ja,
    requested_by,
    requested_at
   FROM ci.schema_change_request
  WHERE (status = 'pending'::text)
  ORDER BY requested_at;


--
-- Name: v_edge_deploy_allowed; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_edge_deploy_allowed AS
 SELECT (NOT (EXISTS ( SELECT 1
           FROM ci.schema_change_request
          WHERE (schema_change_request.status = 'pending'::text)))) AS deploy_allowed;


--
-- Name: v_kill_switch; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_kill_switch AS
 SELECT switch_name,
    is_enabled,
    reason,
    updated_at
   FROM ci.kill_switch;


--
-- Name: v_schema_change_sla; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_schema_change_sla AS
 SELECT schema_name,
    status,
    review_status,
    count(*) AS change_count,
    percentile_cont((0.5)::double precision) WITHIN GROUP (ORDER BY ((EXTRACT(epoch FROM (approved_at - requested_at)))::double precision)) FILTER (WHERE ((status = 'approved'::text) AND (approved_at IS NOT NULL))) AS p50_seconds_to_approve,
    percentile_cont((0.9)::double precision) WITHIN GROUP (ORDER BY ((EXTRACT(epoch FROM (approved_at - requested_at)))::double precision)) FILTER (WHERE ((status = 'approved'::text) AND (approved_at IS NOT NULL))) AS p90_seconds_to_approve,
    percentile_cont((0.5)::double precision) WITHIN GROUP (ORDER BY ((EXTRACT(epoch FROM (reviewed_at - requested_at)))::double precision)) FILTER (WHERE (reviewed_at IS NOT NULL)) AS p50_seconds_to_review,
    max(requested_at) AS last_requested_at
   FROM ci.schema_change_request
  GROUP BY schema_name, status, review_status;


--
-- Name: v_ops_dashboard; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_ops_dashboard AS
 SELECT r.request_id,
    r.schema_name,
    r.status,
    r.review_status,
    r.review_summary,
    r.requested_by,
    r.requested_at,
    r.approved_by,
    r.approved_at,
    ks.is_enabled AS edge_deploy_enabled,
    ks.reason AS kill_switch_reason,
    sla.p50_seconds_to_review,
    sla.p50_seconds_to_approve
   FROM ((ci.schema_change_request r
     LEFT JOIN ci.kill_switch ks ON ((ks.switch_name = 'edge_deploy'::text)))
     LEFT JOIN ci.v_schema_change_sla sla ON (((sla.schema_name = r.schema_name) AND (sla.status = r.status) AND (sla.review_status = r.review_status))));


--
-- Name: v_pending_with_ui_link; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_pending_with_ui_link AS
 SELECT request_id,
    domain,
    schema_name,
    requested_by,
    requested_at,
    review_summary_ja,
    concat('/?request_id=', request_id) AS ui_path
   FROM ci.schema_change_request r
  WHERE (status = 'pending'::text);


--
-- Name: v_schema_change_approvable; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_schema_change_approvable AS
 SELECT r.request_id,
    r.schema_name,
    r.requested_by,
    r.diff_summary,
    r.status,
    r.requested_at,
    r.approved_by,
    r.approved_at,
    r.review_status,
    r.review_summary,
    r.reviewed_at,
    ks.is_enabled AS edge_deploy_enabled
   FROM (ci.schema_change_request r
     LEFT JOIN ci.kill_switch ks ON ((ks.switch_name = 'edge_deploy'::text)))
  WHERE ((r.status = 'pending'::text) AND (r.review_status = 'ok'::text) AND (COALESCE(ks.is_enabled, true) = true));


--
-- Name: v_schema_change_sla_30d; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_schema_change_sla_30d AS
 SELECT schema_name,
    status,
    review_status,
    change_count,
    p50_seconds_to_approve,
    p90_seconds_to_approve,
    p50_seconds_to_review,
    last_requested_at
   FROM ci.v_schema_change_sla
  WHERE (last_requested_at >= (now() - '30 days'::interval));


--
-- Name: v_sla_overdue_requests; Type: VIEW; Schema: ci; Owner: -
--

CREATE VIEW ci.v_sla_overdue_requests AS
 SELECT r.request_id,
    r.domain,
    r.schema_name,
    r.requested_by,
    r.requested_at,
    r.diff_summary,
    p.threshold_min,
    p.severity,
    (now() - r.requested_at) AS overdue_by
   FROM (ci.schema_change_request r
     JOIN ci.sla_escalation_policy p ON ((p.domain = COALESCE(r.domain, p.domain))))
  WHERE ((r.status = 'pending'::text) AND (p.is_enabled = true) AND ((now() - r.requested_at) > make_interval(mins => p.threshold_min)));


--
--

    action_plan text NOT NULL,
    owner_id uuid,
    due_date date,
    status_code text DEFAULT 'OPEN'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    company_id uuid NOT NULL,
    iso_standard_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    iso_clause_id bigint,
    severity text DEFAULT 'MINOR'::text NOT NULL,
    description text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: iso_clause; Type: TABLE; Schema: compliance; Owner: -
--

CREATE TABLE compliance.iso_clause (
    iso_clause_id bigint NOT NULL,
    iso_standard_id bigint NOT NULL,
    clause_code text NOT NULL,
    clause_name text NOT NULL
);


--
-- Name: iso_clause_iso_clause_id_seq; Type: SEQUENCE; Schema: compliance; Owner: -
--

CREATE SEQUENCE compliance.iso_clause_iso_clause_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: iso_clause_iso_clause_id_seq; Type: SEQUENCE OWNED BY; Schema: compliance; Owner: -
--

ALTER SEQUENCE compliance.iso_clause_iso_clause_id_seq OWNED BY compliance.iso_clause.iso_clause_id;


--
-- Name: iso_standard; Type: TABLE; Schema: compliance; Owner: -
--

CREATE TABLE compliance.iso_standard (
    iso_standard_id bigint NOT NULL,
    iso_code text NOT NULL,
    iso_name text NOT NULL
);


--
-- Name: iso_standard_iso_standard_id_seq; Type: SEQUENCE; Schema: compliance; Owner: -
--

CREATE SEQUENCE compliance.iso_standard_iso_standard_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: iso_standard_iso_standard_id_seq; Type: SEQUENCE OWNED BY; Schema: compliance; Owner: -
--

ALTER SEQUENCE compliance.iso_standard_iso_standard_id_seq OWNED BY compliance.iso_standard.iso_standard_id;


--
--

    period_id bigint NOT NULL,
    company_id uuid NOT NULL,
    period_year integer NOT NULL,
    period_month integer NOT NULL,
    is_closed boolean DEFAULT false NOT NULL,
    closed_at timestamp with time zone,
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: accounts; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.accounts (
    account_id bigint NOT NULL,
    company_id uuid NOT NULL,
    account_code text NOT NULL,
    account_name text NOT NULL,
    account_type text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.accounts FORCE ROW LEVEL SECURITY;


--
-- Name: accounts_account_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.accounts_account_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: accounts_account_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.accounts_account_id_seq OWNED BY core.accounts.account_id;


--
-- Name: admin_user; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.admin_user (
    admin_user_id bigint NOT NULL,
    company_id uuid NOT NULL,
    user_id uuid,
    email text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: admin_user_admin_user_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.admin_user_admin_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: admin_user_admin_user_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.admin_user_admin_user_id_seq OWNED BY core.admin_user.admin_user_id;


--
-- Name: app_user; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.app_user (
    user_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    email text NOT NULL,
    display_name text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.app_user FORCE ROW LEVEL SECURITY;


--
--

    column_weight_id bigint NOT NULL,
    company_id uuid,
    entity_type_like text NOT NULL,
    column_name text NOT NULL,
    weight numeric(10,4) DEFAULT 1.0 NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    schema_name text NOT NULL,
    table_name text NOT NULL,
    pk_column text NOT NULL
);


--
--

    rule_id bigint NOT NULL,
    company_id uuid,
    entity_type_like text NOT NULL,
    action text NOT NULL,
    base_weight numeric(10,4) DEFAULT 1.0 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    priority integer DEFAULT 100 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    action_category text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    performed_by uuid,
    performed_at timestamp with time zone DEFAULT now() NOT NULL,
);


--
-- Name: company; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.company (
    company_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_code text NOT NULL,
    company_name text NOT NULL,
    currency_code text DEFAULT 'JPY'::text NOT NULL,
    timezone text DEFAULT 'Asia/Tokyo'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.company FORCE ROW LEVEL SECURITY;


--
-- Name: company_license_company_license_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.company_license_company_license_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: company_license_company_license_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.company_license_company_license_id_seq OWNED BY core.company_license.company_license_id;


--
--

    company_id uuid NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: company_users; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.company_users (
    company_user_id bigint NOT NULL,
    company_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.company_users FORCE ROW LEVEL SECURITY;


--
-- Name: company_users_company_user_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.company_users_company_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: company_users_company_user_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.company_users_company_user_id_seq OWNED BY core.company_users.company_user_id;


--
-- Name: document_sequence; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.document_sequence (
    sequence_id bigint NOT NULL,
    company_id uuid NOT NULL,
    doc_type text NOT NULL,
    prefix text DEFAULT ''::text NOT NULL,
    current_no bigint DEFAULT 0 NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.document_sequence FORCE ROW LEVEL SECURITY;


--
-- Name: document_sequence_sequence_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.document_sequence_sequence_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_sequence_sequence_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.document_sequence_sequence_id_seq OWNED BY core.document_sequence.sequence_id;


--
-- Name: entity_attribute_def; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.entity_attribute_def (
    attribute_def_id bigint NOT NULL,
    entity_type text NOT NULL,
    attribute_code text NOT NULL,
    attribute_name text NOT NULL,
    data_type text NOT NULL,
    is_required boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: entity_attribute_def_attribute_def_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.entity_attribute_def_attribute_def_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: entity_attribute_def_attribute_def_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.entity_attribute_def_attribute_def_id_seq OWNED BY core.entity_attribute_def.attribute_def_id;


--
-- Name: entity_attribute_value; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.entity_attribute_value (
    attribute_value_id bigint NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    attribute_def_id bigint NOT NULL,
    value_text text,
    value_number numeric(18,4),
    value_date date,
    value_boolean boolean,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: entity_attribute_value_attribute_value_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.entity_attribute_value_attribute_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: entity_attribute_value_attribute_value_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.entity_attribute_value_attribute_value_id_seq OWNED BY core.entity_attribute_value.attribute_value_id;


--
-- Name: feature_toggle; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.feature_toggle (
    company_id uuid NOT NULL,
    feature_key text NOT NULL,
    is_enabled boolean DEFAULT false NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_by uuid NOT NULL
);


--
-- Name: journal_entries; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.journal_entries (
    journal_id bigint NOT NULL,
    company_id uuid NOT NULL,
    period_id bigint,
    journal_date date NOT NULL,
    description text,
    source_type text,
    source_id text,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.journal_entries FORCE ROW LEVEL SECURITY;


--
-- Name: journal_entries_journal_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.journal_entries_journal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: journal_entries_journal_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.journal_entries_journal_id_seq OWNED BY core.journal_entries.journal_id;


--
-- Name: journal_lines; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.journal_lines (
    journal_line_id bigint NOT NULL,
    journal_id bigint NOT NULL,
    line_no integer NOT NULL,
    account_id bigint NOT NULL,
    debit_amount numeric(18,2) DEFAULT 0 NOT NULL,
    credit_amount numeric(18,2) DEFAULT 0 NOT NULL,
    memo text,
    CONSTRAINT journal_lines_check CHECK ((((debit_amount = (0)::numeric) AND (credit_amount > (0)::numeric)) OR ((credit_amount = (0)::numeric) AND (debit_amount > (0)::numeric))))
);


--
-- Name: journal_lines_journal_line_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.journal_lines_journal_line_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: journal_lines_journal_line_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.journal_lines_journal_line_id_seq OWNED BY core.journal_lines.journal_line_id;


--
-- Name: journal_source_link; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.journal_source_link (
    journal_source_link_id bigint NOT NULL,
    journal_id bigint NOT NULL,
    source_type text NOT NULL,
    source_id text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: journal_source_link_journal_source_link_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.journal_source_link_journal_source_link_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: journal_source_link_journal_source_link_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.journal_source_link_journal_source_link_id_seq OWNED BY core.journal_source_link.journal_source_link_id;


--
-- Name: license_master; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.license_master (
    code text NOT NULL,
    name text NOT NULL,
    description text,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: login_history; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.login_history (
    login_id bigint NOT NULL,
    user_id uuid NOT NULL,
    logged_in_at timestamp with time zone DEFAULT now() NOT NULL,
    ip_addr inet,
    user_agent text
);


--
-- Name: login_history_login_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.login_history_login_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: login_history_login_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.login_history_login_id_seq OWNED BY core.login_history.login_id;


--
-- Name: payment_method; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.payment_method (
    payment_method_code text NOT NULL,
    payment_method_name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: payment_term; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.payment_term (
    payment_term_id bigint NOT NULL,
    term_code text NOT NULL,
    term_name text NOT NULL,
    closing_day integer,
    payment_offset_month integer DEFAULT 0 NOT NULL,
    payment_day integer,
    description text,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: payment_term_payment_term_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.payment_term_payment_term_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payment_term_payment_term_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.payment_term_payment_term_id_seq OWNED BY core.payment_term.payment_term_id;


--
--

    group_id bigint NOT NULL,
);


--
--

    group_id bigint NOT NULL,
    company_id uuid NOT NULL,
    group_code text NOT NULL,
    group_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    company_id uuid,
    code text NOT NULL,
    name text NOT NULL,
    description text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: posting_profile; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.posting_profile (
    posting_profile_id bigint NOT NULL,
    company_id uuid NOT NULL,
    profile_code text NOT NULL,
    source_type text NOT NULL,
    debit_account_id bigint NOT NULL,
    credit_account_id bigint NOT NULL,
    description text,
    is_active boolean DEFAULT true NOT NULL
);

ALTER TABLE ONLY core.posting_profile FORCE ROW LEVEL SECURITY;


--
-- Name: posting_profile_posting_profile_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.posting_profile_posting_profile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: posting_profile_posting_profile_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.posting_profile_posting_profile_id_seq OWNED BY core.posting_profile.posting_profile_id;


--
-- Name: reason_code_master; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.reason_code_master (
    reason_code text NOT NULL,
    reason_name text NOT NULL,
    target_ops text[] NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    valid_from date DEFAULT CURRENT_DATE NOT NULL,
    valid_to date,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: status_history; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.status_history (
    status_history_id bigint NOT NULL,
    company_id uuid NOT NULL,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    from_status_code text,
    to_status_code text NOT NULL,
    changed_by uuid,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    reason text
);

ALTER TABLE ONLY core.status_history FORCE ROW LEVEL SECURITY;


--
-- Name: status_history_status_history_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.status_history_status_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: status_history_status_history_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.status_history_status_history_id_seq OWNED BY core.status_history.status_history_id;


--
-- Name: status_master; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.status_master (
    status_id bigint NOT NULL,
    entity_type text NOT NULL,
    status_code text NOT NULL,
    status_name text NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    is_terminal boolean DEFAULT false NOT NULL
);


--
-- Name: status_master_status_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.status_master_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: status_master_status_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.status_master_status_id_seq OWNED BY core.status_master.status_id;


--
-- Name: sync_queue; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.sync_queue (
    sync_id bigint NOT NULL,
    company_id uuid,
    entity_type text NOT NULL,
    entity_id text NOT NULL,
    action text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY core.sync_queue FORCE ROW LEVEL SECURITY;


--
-- Name: sync_queue_sync_id_seq; Type: SEQUENCE; Schema: core; Owner: -
--

CREATE SEQUENCE core.sync_queue_sync_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sync_queue_sync_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
--

ALTER SEQUENCE core.sync_queue_sync_id_seq OWNED BY core.sync_queue.sync_id;


--
-- Name: system_setting; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.system_setting (
    company_id uuid NOT NULL,
    setting_key text NOT NULL,
    setting_value jsonb DEFAULT '{}'::jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_by uuid NOT NULL
);


--
-- Name: uom; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.uom (
    uom_code text NOT NULL,
    uom_name text NOT NULL,
    uom_type text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: uom_conversion; Type: TABLE; Schema: core; Owner: -
--

CREATE TABLE core.uom_conversion (
    from_uom_code text NOT NULL,
    to_uom_code text NOT NULL,
    conversion_rate numeric(18,6) NOT NULL
);


--
--

    user_id uuid NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    performed_at,
    performed_by,
    jsonb_strip_nulls(jsonb_object_agg(k, jsonb_build_object('before', before_val, 'after', after_val))) AS diff
            at.company_id,
            at.entity_type,
            at.entity_id,
            at.action,
            at.performed_at,
            at.performed_by,
            k.k,
            ((at.detail -> 'before'::text) -> k.k) AS before_val,
            ((at.detail -> 'after'::text) -> k.k) AS after_val
            LATERAL jsonb_object_keys(COALESCE((at.detail -> 'after'::text), '{}'::jsonb)) k(k)
          WHERE ((at.action = 'UPDATE'::text) AND (((at.detail -> 'before'::text) -> k.k) IS DISTINCT FROM ((at.detail -> 'after'::text) -> k.k)))) s


--
-- Name: v_change_history_all; Type: VIEW; Schema: core; Owner: -
--

CREATE VIEW core.v_change_history_all AS
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at


--
-- Name: codegen_artifact; Type: TABLE; Schema: devops; Owner: -
--

CREATE TABLE devops.codegen_artifact (
    artifact_id uuid DEFAULT gen_random_uuid() NOT NULL,
    run_id uuid NOT NULL,
    kind text NOT NULL,
    path text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: codegen_run; Type: TABLE; Schema: devops; Owner: -
--

CREATE TABLE devops.codegen_run (
    run_id uuid DEFAULT gen_random_uuid() NOT NULL,
    phase text NOT NULL,
    input_hash text NOT NULL,
    status text NOT NULL,
    generated_at timestamp with time zone DEFAULT now() NOT NULL,
    note text,
    CONSTRAINT codegen_run_status_check CHECK ((status = ANY (ARRAY['success'::text, 'failure'::text])))
);


--
-- Name: bank_account; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.bank_account (
    bank_account_id bigint NOT NULL,
    company_id uuid NOT NULL,
    bank_name text NOT NULL,
    branch_name text,
    account_type text NOT NULL,
    account_number text NOT NULL,
    account_name text NOT NULL,
    currency_code text DEFAULT 'JPY'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);

ALTER TABLE ONLY finance.bank_account FORCE ROW LEVEL SECURITY;


--
-- Name: bank_account_bank_account_id_seq; Type: SEQUENCE; Schema: finance; Owner: -
--

CREATE SEQUENCE finance.bank_account_bank_account_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bank_account_bank_account_id_seq; Type: SEQUENCE OWNED BY; Schema: finance; Owner: -
--

ALTER SEQUENCE finance.bank_account_bank_account_id_seq OWNED BY finance.bank_account.bank_account_id;


--
-- Name: bank_statement_header; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.bank_statement_header (
    bank_statement_id bigint NOT NULL,
    bank_account_id bigint NOT NULL,
    statement_date date NOT NULL,
    imported_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bank_statement_header_bank_statement_id_seq; Type: SEQUENCE; Schema: finance; Owner: -
--

CREATE SEQUENCE finance.bank_statement_header_bank_statement_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bank_statement_header_bank_statement_id_seq; Type: SEQUENCE OWNED BY; Schema: finance; Owner: -
--

ALTER SEQUENCE finance.bank_statement_header_bank_statement_id_seq OWNED BY finance.bank_statement_header.bank_statement_id;


--
-- Name: bank_statement_line; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.bank_statement_line (
    bank_statement_line_id bigint NOT NULL,
    bank_statement_id bigint NOT NULL,
    line_no integer NOT NULL,
    transaction_date date NOT NULL,
    description text,
    debit_amount numeric(18,2) DEFAULT 0 NOT NULL,
    credit_amount numeric(18,2) DEFAULT 0 NOT NULL,
    balance_amount numeric(18,2)
);


--
-- Name: bank_statement_line_bank_statement_line_id_seq; Type: SEQUENCE; Schema: finance; Owner: -
--

CREATE SEQUENCE finance.bank_statement_line_bank_statement_line_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bank_statement_line_bank_statement_line_id_seq; Type: SEQUENCE OWNED BY; Schema: finance; Owner: -
--

ALTER SEQUENCE finance.bank_statement_line_bank_statement_line_id_seq OWNED BY finance.bank_statement_line.bank_statement_line_id;


--
-- Name: payment; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.payment (
    payment_id bigint NOT NULL,
    company_id uuid NOT NULL,
    payment_type text NOT NULL,
    partner_type text NOT NULL,
    partner_id bigint NOT NULL,
    payment_date date NOT NULL,
    amount numeric(18,2) NOT NULL,
    bank_account_id bigint,
    status_code text DEFAULT 'POSTED'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY finance.payment FORCE ROW LEVEL SECURITY;


--
-- Name: payment_allocation; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.payment_allocation (
    payment_allocation_id bigint NOT NULL,
    payment_id bigint NOT NULL,
    source_type text NOT NULL,
    source_id bigint NOT NULL,
    allocated_amount numeric(18,2) NOT NULL,
    allocated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: payment_allocation_payment_allocation_id_seq; Type: SEQUENCE; Schema: finance; Owner: -
--

CREATE SEQUENCE finance.payment_allocation_payment_allocation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payment_allocation_payment_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: finance; Owner: -
--

ALTER SEQUENCE finance.payment_allocation_payment_allocation_id_seq OWNED BY finance.payment_allocation.payment_allocation_id;


--
-- Name: payment_payment_id_seq; Type: SEQUENCE; Schema: finance; Owner: -
--

CREATE SEQUENCE finance.payment_payment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payment_payment_id_seq; Type: SEQUENCE OWNED BY; Schema: finance; Owner: -
--

ALTER SEQUENCE finance.payment_payment_id_seq OWNED BY finance.payment.payment_id;


--
-- Name: system_control; Type: TABLE; Schema: finance; Owner: -
--

CREATE TABLE finance.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: approval_action_log; Type: TABLE; Schema: govern; Owner: -
--

CREATE TABLE govern.approval_action_log (
    approval_action_log_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    approval_request_id uuid NOT NULL,
    action text NOT NULL,
    actor_id uuid,
    acted_at timestamp with time zone DEFAULT now() NOT NULL,
    note text,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT approval_action_ck CHECK ((action = ANY (ARRAY['requested'::text, 'approved'::text, 'rejected'::text, 'canceled'::text, 'commented'::text])))
);


--
-- Name: approval_request; Type: TABLE; Schema: govern; Owner: -
--

CREATE TABLE govern.approval_request (
    approval_request_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    request_type text NOT NULL,
    entity_table text,
    entity_id text,
    status text DEFAULT 'pending'::text NOT NULL,
    requested_by uuid,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    decided_by uuid,
    decided_at timestamp with time zone,
    decision_reason text,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT approval_request_status_ck CHECK ((status = ANY (ARRAY['pending'::text, 'approved'::text, 'rejected'::text, 'canceled'::text])))
);


--
-- Name: decision_policy; Type: TABLE; Schema: govern; Owner: -
--

CREATE TABLE govern.decision_policy (
    company_id uuid NOT NULL,
    policy_key text NOT NULL,
    policy_body text NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_by uuid NOT NULL
);


--
-- Name: COLUMN decision_policy.policy_body; Type: COMMENT; Schema: govern; Owner: -
--

COMMENT ON COLUMN govern.decision_policy.policy_body IS '判断ルールの正本。形式はJSONまたはYAMLに統一。コード埋め込み禁止';


--
-- Name: ai_actor_registry; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.ai_actor_registry (
    actor_id uuid DEFAULT gen_random_uuid() NOT NULL,
    actor_name text NOT NULL,
    actor_type text DEFAULT 'ai'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_seen_at timestamp with time zone
);


--
-- Name: anomaly_rule; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.anomaly_rule (
    rule_id uuid DEFAULT gen_random_uuid() NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    rule_key text NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL,
    threshold numeric(20,3),
    window_sec integer DEFAULT 300 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: approval_request_approval_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.approval_request_approval_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: approval_request_approval_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.approval_request_approval_id_seq OWNED BY governance.approval_request.approval_id;


--
-- Name: autonomy_config; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.autonomy_config (
    config_id bigint NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_by text DEFAULT CURRENT_USER NOT NULL,
    autonomy_mode text DEFAULT 'manual'::text NOT NULL,
    min_confidence numeric(4,3) DEFAULT 0.900 NOT NULL,
    max_risk_score numeric(6,3) DEFAULT 0.300 NOT NULL,
    require_dryrun_ok boolean DEFAULT true NOT NULL,
    auto_enqueue_apply boolean DEFAULT true NOT NULL
);


--
-- Name: autonomy_config_config_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

ALTER TABLE governance.autonomy_config ALTER COLUMN config_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME governance.autonomy_config_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: autonomy_tuning_log; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.autonomy_tuning_log (
    tuning_id uuid DEFAULT gen_random_uuid() NOT NULL,
    tuned_at timestamp with time zone DEFAULT now() NOT NULL,
    before_min_conf numeric(6,3),
    before_max_risk numeric(10,3),
    after_min_conf numeric(6,3),
    after_max_risk numeric(10,3),
    window_applied integer,
    window_failed integer,
    note text
);


--
-- Name: business_rule; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.business_rule (
    business_rule_id bigint NOT NULL,
    company_id uuid NOT NULL,
    rule_code text NOT NULL,
    target_entity text NOT NULL,
    rule_type text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY governance.business_rule FORCE ROW LEVEL SECURITY;


--
-- Name: business_rule_action; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.business_rule_action (
    rule_action_id bigint NOT NULL,
    business_rule_id bigint NOT NULL,
    action_type text NOT NULL,
    action_value text
);


--
-- Name: business_rule_action_rule_action_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.business_rule_action_rule_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: business_rule_action_rule_action_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.business_rule_action_rule_action_id_seq OWNED BY governance.business_rule_action.rule_action_id;


--
-- Name: business_rule_business_rule_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.business_rule_business_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: business_rule_business_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.business_rule_business_rule_id_seq OWNED BY governance.business_rule.business_rule_id;


--
-- Name: business_rule_condition; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.business_rule_condition (
    rule_condition_id bigint NOT NULL,
    business_rule_id bigint NOT NULL,
    condition_expr text NOT NULL,
    priority integer DEFAULT 1 NOT NULL
);


--
-- Name: business_rule_condition_rule_condition_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.business_rule_condition_rule_condition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: business_rule_condition_rule_condition_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.business_rule_condition_rule_condition_id_seq OWNED BY governance.business_rule_condition.rule_condition_id;


--
-- Name: contract_header; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.contract_header (
    contract_id bigint NOT NULL,
    company_id uuid NOT NULL,
    contract_type text NOT NULL,
    partner_type text NOT NULL,
    partner_id bigint NOT NULL,
    start_date date NOT NULL,
    end_date date,
    status_code text DEFAULT 'ACTIVE'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY governance.contract_header FORCE ROW LEVEL SECURITY;


--
-- Name: contract_header_contract_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.contract_header_contract_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contract_header_contract_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.contract_header_contract_id_seq OWNED BY governance.contract_header.contract_id;


--
-- Name: contract_item_price; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.contract_item_price (
    contract_item_price_id bigint NOT NULL,
    item_id uuid NOT NULL,
    price numeric NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: contract_item_price_contract_item_price_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.contract_item_price_contract_item_price_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contract_item_price_contract_item_price_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.contract_item_price_contract_item_price_id_seq OWNED BY governance.contract_item_price.contract_item_price_id;


--
-- Name: decision_log; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.decision_log (
    decision_log_id uuid DEFAULT gen_random_uuid() NOT NULL,
    subject text NOT NULL,
    decided_by text NOT NULL,
    decision text NOT NULL,
    reason text NOT NULL,
    decided_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE decision_log; Type: COMMENT; Schema: governance; Owner: -
--

COMMENT ON TABLE governance.decision_log IS 'Phase5 判断証跡（必須）';


--
-- Name: document_archive; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.document_archive (
    document_archive_id bigint NOT NULL,
    company_id uuid NOT NULL,
    document_category_id bigint NOT NULL,
    related_entity_type text,
    related_entity_id text,
    file_path text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY governance.document_archive FORCE ROW LEVEL SECURITY;


--
-- Name: document_archive_document_archive_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.document_archive_document_archive_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_archive_document_archive_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.document_archive_document_archive_id_seq OWNED BY governance.document_archive.document_archive_id;


--
-- Name: document_category; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.document_category (
    document_category_id bigint NOT NULL,
    category_code text NOT NULL,
    category_name text NOT NULL,
    retention_years integer DEFAULT 7 NOT NULL
);


--
-- Name: document_category_document_category_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.document_category_document_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_category_document_category_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.document_category_document_category_id_seq OWNED BY governance.document_category.document_category_id;


--
-- Name: execution_lock; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.execution_lock (
    lock_key text NOT NULL,
    holder text NOT NULL,
    acquired_at timestamp with time zone DEFAULT now() NOT NULL,
    ttl_sec integer DEFAULT 60 NOT NULL
);


--
-- Name: freeze_state; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.freeze_state (
    freeze_id bigint NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    reason text,
    updated_by text DEFAULT CURRENT_USER NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: freeze_state_freeze_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

ALTER TABLE governance.freeze_state ALTER COLUMN freeze_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME governance.freeze_state_freeze_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: governance_action_log; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.governance_action_log (
    action_id bigint NOT NULL,
    at timestamp with time zone DEFAULT now() NOT NULL,
    actor text DEFAULT CURRENT_USER NOT NULL,
    action_type text NOT NULL,
    ref_type text NOT NULL,
    ref_id bigint,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL
);


--
-- Name: governance_action_log_action_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

ALTER TABLE governance.governance_action_log ALTER COLUMN action_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME governance.governance_action_log_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ops_event; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.ops_event (
    event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    severity text DEFAULT 'info'::text NOT NULL,
    event_type text NOT NULL,
    message text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL
);


--
-- Name: policy_apply_queue_apply_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.policy_apply_queue_apply_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: policy_apply_queue; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_apply_queue (
    apply_id bigint DEFAULT nextval('governance.policy_apply_queue_apply_id_seq'::regclass) NOT NULL,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    requested_by text DEFAULT CURRENT_USER NOT NULL,
    source_policy_change_id bigint,
    title text NOT NULL,
    sql_text text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    applied_at timestamp with time zone,
    last_error text,
    dryrun_status text,
    risk_score numeric(8,3),
    confidence numeric(8,3),
    executor_hint text
);


--
-- Name: policy_approval_queue; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_approval_queue (
    approval_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT CURRENT_USER NOT NULL,
    policy_change_id bigint,
    title text NOT NULL,
    sql_text text NOT NULL,
    confidence numeric(6,3),
    risk_score numeric(6,3),
    dryrun_status text DEFAULT 'pending'::text NOT NULL,
    dryrun_plan_json jsonb,
    dryrun_error text,
    status text DEFAULT 'pending'::text NOT NULL,
    decided_at timestamp with time zone,
    decided_by text,
    decision_note text,
    notified_at timestamp with time zone,
    applied_apply_id bigint,
    last_error text
);


--
-- Name: policy_approval_queue_approval_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

ALTER TABLE governance.policy_approval_queue ALTER COLUMN approval_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME governance.policy_approval_queue_approval_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: policy_change_queue_policy_change_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

CREATE SEQUENCE governance.policy_change_queue_policy_change_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: policy_change_queue_policy_change_id_seq; Type: SEQUENCE OWNED BY; Schema: governance; Owner: -
--

ALTER SEQUENCE governance.policy_change_queue_policy_change_id_seq OWNED BY governance.policy_change_queue.policy_change_id;


--
-- Name: policy_dryrun_result; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_dryrun_result (
    dryrun_id uuid DEFAULT gen_random_uuid() NOT NULL,
    apply_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    status text DEFAULT 'skipped'::text NOT NULL,
    notes text,
    last_error text
);


--
-- Name: policy_execution_log; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_execution_log (
    exec_id uuid DEFAULT gen_random_uuid() NOT NULL,
    apply_id bigint,
    source_change_id bigint,
    title text,
    sql_text text NOT NULL,
    executor text DEFAULT CURRENT_USER NOT NULL,
    executor_type text DEFAULT 'service'::text NOT NULL,
    autonomy_mode text,
    dryrun_status text,
    status text DEFAULT 'started'::text NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    finished_at timestamp with time zone,
    last_error text
);


--
-- Name: policy_feedback; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_feedback (
    feedback_id uuid DEFAULT gen_random_uuid() NOT NULL,
    apply_id bigint,
    source_change_id bigint,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    actor text DEFAULT CURRENT_USER NOT NULL,
    outcome text NOT NULL,
    confidence_delta numeric(8,3),
    risk_delta numeric(8,3),
    note text
);


--
-- Name: policy_learning_event; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_learning_event (
    learn_id bigint NOT NULL,
    at timestamp with time zone DEFAULT now() NOT NULL,
    policy_change_id bigint,
    approval_id bigint,
    apply_id bigint,
    confidence numeric(6,3),
    risk_score numeric(6,3),
    outcome text NOT NULL,
    note text,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL
);


--
-- Name: policy_learning_event_learn_id_seq; Type: SEQUENCE; Schema: governance; Owner: -
--

ALTER TABLE governance.policy_learning_event ALTER COLUMN learn_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME governance.policy_learning_event_learn_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: policy_next; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.policy_next (
    company_id uuid NOT NULL,
    policy_key text NOT NULL,
    policy_value jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    description text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

);


--
-- Name: rollback_execution_log; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.rollback_execution_log (
    exec_id uuid DEFAULT gen_random_uuid() NOT NULL,
    rollback_id uuid NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    finished_at timestamp with time zone,
    status text DEFAULT 'started'::text NOT NULL,
    last_error text
);


--
-- Name: rollback_plan; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.rollback_plan (
    rollback_id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by text DEFAULT CURRENT_USER NOT NULL,
    apply_id bigint,
    title text NOT NULL,
    rollback_sql text NOT NULL,
    status text DEFAULT 'ready'::text NOT NULL
);


--
-- Name: sla_alert_event; Type: TABLE; Schema: governance; Owner: -
--

CREATE TABLE governance.sla_alert_event (
    alert_id uuid DEFAULT gen_random_uuid() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    alert_type text NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL,
    message text NOT NULL,
    snapshot jsonb
);


--
-- Name: v_foundation_status; Type: VIEW; Schema: governance; Owner: -
--

CREATE VIEW governance.v_foundation_status AS
 SELECT now() AS ts,
    governance.is_frozen() AS is_frozen,
    ( SELECT count(*) AS count
           FROM governance.policy_apply_queue
          WHERE (policy_apply_queue.status = 'pending'::text)) AS apply_pending,
    ( SELECT count(*) AS count
           FROM governance.policy_change_queue
          WHERE (policy_change_queue.status = 'pending'::text)) AS proposal_pending;


--
-- Name: v_kpi_daily; Type: VIEW; Schema: governance; Owner: -
--

CREATE VIEW governance.v_kpi_daily AS
 WITH d AS (
         SELECT date_trunc('day'::text, policy_learning_event.at) AS day,
            policy_learning_event.outcome,
            count(*) AS cnt
           FROM governance.policy_learning_event
          GROUP BY (date_trunc('day'::text, policy_learning_event.at)), policy_learning_event.outcome
        )
 SELECT day,
    sum(cnt) FILTER (WHERE (outcome = 'approved'::text)) AS approved,
    sum(cnt) FILTER (WHERE (outcome = 'rejected'::text)) AS rejected,
    sum(cnt) FILTER (WHERE (outcome = 'applied'::text)) AS applied,
    sum(cnt) FILTER (WHERE (outcome = 'failed'::text)) AS failed,
    sum(cnt) AS total
   FROM d
  GROUP BY day
  ORDER BY day DESC;


--
-- Name: v_ops_dashboard; Type: VIEW; Schema: governance; Owner: -
--

CREATE VIEW governance.v_ops_dashboard AS
 WITH q AS (
         SELECT ( SELECT count(*) AS count
                   FROM governance.policy_approval_queue
                  WHERE (policy_approval_queue.status = 'pending'::text)) AS pending_approvals,
            ( SELECT count(*) AS count
                   FROM governance.policy_apply_queue
                  WHERE (policy_apply_queue.status = 'pending'::text)) AS pending_applies,
            ( SELECT count(*) AS count
                   FROM governance.policy_apply_queue
                  WHERE (policy_apply_queue.status = 'rejected'::text)) AS total_apply_rejected,
            ( SELECT count(*) AS count
                   FROM governance.policy_apply_queue
                  WHERE (policy_apply_queue.status = 'applied'::text)) AS total_apply_applied
        ), last24 AS (
         SELECT count(*) FILTER (WHERE (policy_apply_queue.status = 'applied'::text)) AS applied_24h,
            count(*) FILTER (WHERE (policy_apply_queue.status = 'rejected'::text)) AS rejected_24h
           FROM governance.policy_apply_queue
          WHERE (policy_apply_queue.requested_at >= (now() - '24:00:00'::interval))
        )
 SELECT now() AS asof,
    q.pending_approvals,
    q.pending_applies,
    q.total_apply_rejected,
    q.total_apply_applied,
    last24.applied_24h,
    last24.rejected_24h,
    ( SELECT autonomy_config.autonomy_mode
           FROM governance.autonomy_config
          ORDER BY autonomy_config.updated_at DESC
         LIMIT 1) AS autonomy_mode,
    ( SELECT autonomy_config.min_confidence
           FROM governance.autonomy_config
          ORDER BY autonomy_config.updated_at DESC
         LIMIT 1) AS min_confidence,
    ( SELECT autonomy_config.max_risk_score
           FROM governance.autonomy_config
          ORDER BY autonomy_config.updated_at DESC
         LIMIT 1) AS max_risk_score
   FROM q,
    last24;


--
-- Name: v_policy_yaml_source; Type: VIEW; Schema: governance; Owner: -
--

CREATE VIEW governance.v_policy_yaml_source AS
 SELECT policy_key,
    proposed_value
   FROM governance.policy_change_queue
  WHERE (status = 'approved'::text)
  ORDER BY policy_key;


--
-- Name: attendance_log; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.attendance_log (
    attendance_log_id bigint NOT NULL,
    company_id uuid NOT NULL,
    employee_id bigint NOT NULL,
    work_date date NOT NULL,
    clock_in timestamp with time zone,
    clock_out timestamp with time zone,
    work_minutes integer
);

ALTER TABLE ONLY hr.attendance_log FORCE ROW LEVEL SECURITY;


--
-- Name: attendance_log_attendance_log_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.attendance_log_attendance_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: attendance_log_attendance_log_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.attendance_log_attendance_log_id_seq OWNED BY hr.attendance_log.attendance_log_id;


--
-- Name: employee; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.employee (
    employee_id bigint NOT NULL,
    company_id uuid NOT NULL,
    employee_code text NOT NULL,
    employee_name text NOT NULL,
    department_id bigint,
    position_id bigint,
    hired_date date,
    is_active boolean DEFAULT true NOT NULL
);

ALTER TABLE ONLY hr.employee FORCE ROW LEVEL SECURITY;


--
-- Name: employee_employee_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.employee_employee_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employee_employee_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.employee_employee_id_seq OWNED BY hr.employee.employee_id;


--
-- Name: employment_contract; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.employment_contract (
    employment_contract_id bigint NOT NULL,
    company_id uuid NOT NULL,
    employee_id bigint NOT NULL,
    employment_type text NOT NULL,
    start_date date NOT NULL,
    end_date date,
    base_salary numeric(18,2),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY hr.employment_contract FORCE ROW LEVEL SECURITY;


--
-- Name: employment_contract_employment_contract_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.employment_contract_employment_contract_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: employment_contract_employment_contract_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.employment_contract_employment_contract_id_seq OWNED BY hr.employment_contract.employment_contract_id;


--
-- Name: hr_department; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.hr_department (
    department_id bigint NOT NULL,
    company_id uuid NOT NULL,
    department_code text NOT NULL,
    department_name text NOT NULL
);

ALTER TABLE ONLY hr.hr_department FORCE ROW LEVEL SECURITY;


--
-- Name: hr_department_department_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.hr_department_department_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hr_department_department_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.hr_department_department_id_seq OWNED BY hr.hr_department.department_id;


--
-- Name: hr_position; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.hr_position (
    position_id bigint NOT NULL,
    company_id uuid NOT NULL,
    position_code text NOT NULL,
    position_name text NOT NULL
);

ALTER TABLE ONLY hr.hr_position FORCE ROW LEVEL SECURITY;


--
-- Name: hr_position_position_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.hr_position_position_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: hr_position_position_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.hr_position_position_id_seq OWNED BY hr.hr_position.position_id;


--
-- Name: leave_request; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.leave_request (
    leave_request_id bigint NOT NULL,
    company_id uuid NOT NULL,
    employee_id bigint NOT NULL,
    leave_type_code text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    status_code text DEFAULT 'REQUESTED'::text NOT NULL,
    approved_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY hr.leave_request FORCE ROW LEVEL SECURITY;


--
-- Name: leave_request_leave_request_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.leave_request_leave_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: leave_request_leave_request_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.leave_request_leave_request_id_seq OWNED BY hr.leave_request.leave_request_id;


--
-- Name: leave_type; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.leave_type (
    leave_type_code text NOT NULL,
    leave_type_name text NOT NULL
);


--
-- Name: payroll_run; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.payroll_run (
    payroll_run_id bigint NOT NULL,
    company_id uuid NOT NULL,
    pay_month date NOT NULL,
    status_code text DEFAULT 'CALCULATED'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY hr.payroll_run FORCE ROW LEVEL SECURITY;


--
-- Name: payroll_run_payroll_run_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.payroll_run_payroll_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payroll_run_payroll_run_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.payroll_run_payroll_run_id_seq OWNED BY hr.payroll_run.payroll_run_id;


--
-- Name: payroll_slip; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.payroll_slip (
    payroll_slip_id bigint NOT NULL,
    payroll_run_id bigint NOT NULL,
    employee_id bigint NOT NULL,
    gross_pay numeric(18,2) DEFAULT 0 NOT NULL,
    net_pay numeric(18,2) DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: payroll_slip_payroll_slip_id_seq; Type: SEQUENCE; Schema: hr; Owner: -
--

CREATE SEQUENCE hr.payroll_slip_payroll_slip_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: payroll_slip_payroll_slip_id_seq; Type: SEQUENCE OWNED BY; Schema: hr; Owner: -
--

ALTER SEQUENCE hr.payroll_slip_payroll_slip_id_seq OWNED BY hr.payroll_slip.payroll_slip_id;


--
-- Name: system_control; Type: TABLE; Schema: hr; Owner: -
--

CREATE TABLE hr.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_change_history; Type: VIEW; Schema: hr; Owner: -
--

CREATE VIEW hr.v_change_history AS
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
  WHERE (entity_type ~~ 'hr.%'::text);


--
-- Name: api_credential; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.api_credential (
    api_credential_id bigint NOT NULL,
    external_system_id bigint NOT NULL,
    auth_type text NOT NULL,
    credential_ref text NOT NULL,
    expires_at timestamp with time zone
);


--
-- Name: api_credential_api_credential_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.api_credential_api_credential_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: api_credential_api_credential_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.api_credential_api_credential_id_seq OWNED BY integration.api_credential.api_credential_id;


--
--

    export_id bigint NOT NULL,
    company_id uuid NOT NULL,
    from_time timestamp with time zone NOT NULL,
    to_time timestamp with time zone NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
);



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: external_event; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.external_event (
    event_id uuid NOT NULL,
    source text NOT NULL,
    event_type text NOT NULL,
    payload jsonb NOT NULL,
    signature text,
    signature_verified boolean DEFAULT false,
    ingest_status text DEFAULT 'RECEIVED'::text,
    created_at timestamp with time zone DEFAULT now()
);


--
-- Name: external_system; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.external_system (
    external_system_id bigint NOT NULL,
    company_id uuid NOT NULL,
    system_code text NOT NULL,
    system_name text NOT NULL,
    system_type text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);

ALTER TABLE ONLY integration.external_system FORCE ROW LEVEL SECURITY;


--
-- Name: external_system_external_system_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.external_system_external_system_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: external_system_external_system_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.external_system_external_system_id_seq OWNED BY integration.external_system.external_system_id;


--
-- Name: integration_job; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.integration_job (
    integration_job_id bigint NOT NULL,
    external_system_id bigint NOT NULL,
    job_type text NOT NULL,
    schedule_type text DEFAULT 'MANUAL'::text NOT NULL,
    last_run_at timestamp with time zone,
    last_status text
);


--
-- Name: integration_job_integration_job_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.integration_job_integration_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: integration_job_integration_job_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.integration_job_integration_job_id_seq OWNED BY integration.integration_job.integration_job_id;


--
-- Name: integration_log; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.integration_log (
    integration_log_id bigint NOT NULL,
    integration_job_id bigint NOT NULL,
    status text NOT NULL,
    error_message text,
    executed_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: integration_log_integration_log_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.integration_log_integration_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: integration_log_integration_log_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.integration_log_integration_log_id_seq OWNED BY integration.integration_log.integration_log_id;


--
-- Name: integration_outbox; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.integration_outbox (
    event_id uuid NOT NULL,
    source text DEFAULT 'ERP'::text NOT NULL,
    company_id uuid NOT NULL,
    event_type text NOT NULL,
    occurred_at timestamp with time zone NOT NULL,
    payload jsonb NOT NULL,
    signature text,
    signature_version integer DEFAULT 1 NOT NULL,
    dispatch_status text DEFAULT 'PENDING'::text NOT NULL,
    dispatch_attempts integer DEFAULT 0 NOT NULL,
    next_retry_at timestamp with time zone,
    last_dispatch_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT chk_dispatch_status CHECK ((dispatch_status = ANY (ARRAY['PENDING'::text, 'SENT'::text, 'FAILED'::text, 'DEAD'::text])))
);


--
-- Name: siem_delivery_queue; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.siem_delivery_queue (
    delivery_id bigint NOT NULL,
    endpoint_id bigint NOT NULL,
    company_id uuid NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    enqueued_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
    CONSTRAINT siem_delivery_queue_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'SENT'::text, 'FAILED'::text])))
);

ALTER TABLE ONLY integration.siem_delivery_queue FORCE ROW LEVEL SECURITY;


--
-- Name: siem_delivery_queue_delivery_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.siem_delivery_queue_delivery_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: siem_delivery_queue_delivery_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.siem_delivery_queue_delivery_id_seq OWNED BY integration.siem_delivery_queue.delivery_id;


--
-- Name: siem_endpoint; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.siem_endpoint (
    endpoint_id bigint NOT NULL,
    company_id uuid,
    endpoint_name text NOT NULL,
    endpoint_type text DEFAULT 'HTTP'::text NOT NULL,
    url text NOT NULL,
    auth_ref text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY integration.siem_endpoint FORCE ROW LEVEL SECURITY;


--
-- Name: siem_endpoint_endpoint_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.siem_endpoint_endpoint_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: siem_endpoint_endpoint_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.siem_endpoint_endpoint_id_seq OWNED BY integration.siem_endpoint.endpoint_id;


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at


--
-- Name: v_siem_payload; Type: VIEW; Schema: integration; Owner: -
--

CREATE VIEW integration.v_siem_payload AS
 SELECT q.delivery_id,
    q.endpoint_id,
    e.endpoint_type,
    e.url,
    e.auth_ref,
    at.company_id,
    at.entity_type,
    at.entity_id,
    at.action,
    at.performed_by,
    at.performed_at,
    at.detail
   FROM ((integration.siem_delivery_queue q
     JOIN integration.siem_endpoint e ON (((e.endpoint_id = q.endpoint_id) AND e.is_active)))
  WHERE (q.status = 'PENDING'::text);


--
-- Name: webhook_endpoint; Type: TABLE; Schema: integration; Owner: -
--

CREATE TABLE integration.webhook_endpoint (
    webhook_id bigint NOT NULL,
    company_id uuid NOT NULL,
    channel_type text NOT NULL,
    destination text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    to_user_id text,
    api_url text
);


--
-- Name: COLUMN webhook_endpoint.api_url; Type: COMMENT; Schema: integration; Owner: -
--

COMMENT ON COLUMN integration.webhook_endpoint.api_url IS '通知先APIのURL（LINE Push / Slack Webhook 等）';


--
-- Name: webhook_endpoint_webhook_id_seq; Type: SEQUENCE; Schema: integration; Owner: -
--

CREATE SEQUENCE integration.webhook_endpoint_webhook_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: webhook_endpoint_webhook_id_seq; Type: SEQUENCE OWNED BY; Schema: integration; Owner: -
--

ALTER SEQUENCE integration.webhook_endpoint_webhook_id_seq OWNED BY integration.webhook_endpoint.webhook_id;


--
-- Name: system_control; Type: TABLE; Schema: inventory; Owner: -
--

CREATE TABLE inventory.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_change_history; Type: VIEW; Schema: inventory; Owner: -
--

CREATE VIEW inventory.v_change_history AS
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
  WHERE (entity_type ~~ 'inventory.%'::text);


--
-- Name: company_feature; Type: TABLE; Schema: licensing; Owner: -
--

CREATE TABLE licensing.company_feature (
    company_feature_id bigint NOT NULL,
    company_id uuid NOT NULL,
    feature_key text NOT NULL,
    enabled boolean DEFAULT false NOT NULL,
    starts_at timestamp with time zone,
    ends_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: company_feature_company_feature_id_seq; Type: SEQUENCE; Schema: licensing; Owner: -
--

CREATE SEQUENCE licensing.company_feature_company_feature_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: company_feature_company_feature_id_seq; Type: SEQUENCE OWNED BY; Schema: licensing; Owner: -
--

ALTER SEQUENCE licensing.company_feature_company_feature_id_seq OWNED BY licensing.company_feature.company_feature_id;


--
-- Name: feature_master; Type: TABLE; Schema: licensing; Owner: -
--

CREATE TABLE licensing.feature_master (
    feature_key text NOT NULL,
    feature_name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bom_detail; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.bom_detail (
    bom_detail_id bigint NOT NULL,
    bom_id bigint NOT NULL,
    component_item_id bigint NOT NULL,
    qty_per numeric(18,6) NOT NULL,
    issue_method text DEFAULT 'BACKFLUSH'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: bom_detail_bom_detail_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.bom_detail_bom_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bom_detail_bom_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.bom_detail_bom_detail_id_seq OWNED BY manufacturing.bom_detail.bom_detail_id;


--
-- Name: bom_header; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.bom_header (
    bom_id bigint NOT NULL,
    company_id uuid NOT NULL,
    parent_item_id bigint NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY manufacturing.bom_header FORCE ROW LEVEL SECURITY;


--
-- Name: bom_header_bom_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.bom_header_bom_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: bom_header_bom_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.bom_header_bom_id_seq OWNED BY manufacturing.bom_header.bom_id;


--
-- Name: manufacturing_cost_snapshot; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.manufacturing_cost_snapshot (
    manufacturing_cost_snapshot_id bigint NOT NULL,
    company_id uuid NOT NULL,
    work_order_id bigint NOT NULL,
    total_cost numeric(18,2) DEFAULT 0 NOT NULL,
    snapshot_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY manufacturing.manufacturing_cost_snapshot FORCE ROW LEVEL SECURITY;


--
-- Name: manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq OWNED BY manufacturing.manufacturing_cost_snapshot.manufacturing_cost_snapshot_id;


--
-- Name: manufacturing_execution; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.manufacturing_execution (
    execution_id bigint NOT NULL,
    company_id uuid NOT NULL,
    work_order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    executed_at timestamp with time zone DEFAULT now() NOT NULL,
    status_code text DEFAULT 'DONE'::text NOT NULL
);

ALTER TABLE ONLY manufacturing.manufacturing_execution FORCE ROW LEVEL SECURITY;


--
-- Name: manufacturing_execution_detail; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.manufacturing_execution_detail (
    manufacturing_execution_detail_id bigint NOT NULL,
    execution_id bigint NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: manufacturing_execution_detai_manufacturing_execution_detai_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.manufacturing_execution_detai_manufacturing_execution_detai_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: manufacturing_execution_detai_manufacturing_execution_detai_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.manufacturing_execution_detai_manufacturing_execution_detai_seq OWNED BY manufacturing.manufacturing_execution_detail.manufacturing_execution_detail_id;


--
-- Name: manufacturing_execution_execution_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.manufacturing_execution_execution_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: manufacturing_execution_execution_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.manufacturing_execution_execution_id_seq OWNED BY manufacturing.manufacturing_execution.execution_id;


--
-- Name: mps_plan; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.mps_plan (
    mps_plan_id bigint NOT NULL,
    item_id uuid NOT NULL,
    plan_date date NOT NULL,
    qty numeric NOT NULL
);


--
-- Name: mps_plan_mps_plan_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.mps_plan_mps_plan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mps_plan_mps_plan_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.mps_plan_mps_plan_id_seq OWNED BY manufacturing.mps_plan.mps_plan_id;


--
-- Name: mps_run; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.mps_run (
    mps_run_id bigint NOT NULL,
    company_id uuid NOT NULL,
    run_type text DEFAULT 'MONTHLY'::text NOT NULL,
    run_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY manufacturing.mps_run FORCE ROW LEVEL SECURITY;


--
-- Name: mps_run_mps_run_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.mps_run_mps_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mps_run_mps_run_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.mps_run_mps_run_id_seq OWNED BY manufacturing.mps_run.mps_run_id;


--
-- Name: mrp_allocation; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.mrp_allocation (
    mrp_allocation_id bigint NOT NULL,
    mrp_requirement_id bigint NOT NULL,
    source_type text NOT NULL,
    source_id text NOT NULL,
    qty_allocated numeric(18,3) NOT NULL
);


--
-- Name: mrp_allocation_mrp_allocation_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.mrp_allocation_mrp_allocation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mrp_allocation_mrp_allocation_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.mrp_allocation_mrp_allocation_id_seq OWNED BY manufacturing.mrp_allocation.mrp_allocation_id;


--
-- Name: mrp_requirement; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.mrp_requirement (
    mrp_requirement_id bigint NOT NULL,
    item_id uuid NOT NULL,
    required_date date NOT NULL,
    qty numeric NOT NULL
);


--
-- Name: mrp_requirement_mrp_requirement_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.mrp_requirement_mrp_requirement_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mrp_requirement_mrp_requirement_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.mrp_requirement_mrp_requirement_id_seq OWNED BY manufacturing.mrp_requirement.mrp_requirement_id;


--
-- Name: mrp_run; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.mrp_run (
    mrp_run_id bigint NOT NULL,
    company_id uuid NOT NULL,
    run_type text DEFAULT 'DAILY'::text NOT NULL,
    run_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY manufacturing.mrp_run FORCE ROW LEVEL SECURITY;


--
-- Name: mrp_run_mrp_run_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.mrp_run_mrp_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: mrp_run_mrp_run_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.mrp_run_mrp_run_id_seq OWNED BY manufacturing.mrp_run.mrp_run_id;


--
-- Name: process_master; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.process_master (
    process_id bigint NOT NULL,
    company_id uuid NOT NULL,
    process_code text NOT NULL,
    process_name text NOT NULL
);

ALTER TABLE ONLY manufacturing.process_master FORCE ROW LEVEL SECURITY;


--
-- Name: process_master_process_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.process_master_process_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: process_master_process_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.process_master_process_id_seq OWNED BY manufacturing.process_master.process_id;


--
-- Name: routing_header; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.routing_header (
    routing_header_id bigint NOT NULL,
    item_id uuid NOT NULL,
    version text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: routing_header_routing_header_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.routing_header_routing_header_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: routing_header_routing_header_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.routing_header_routing_header_id_seq OWNED BY manufacturing.routing_header.routing_header_id;


--
-- Name: routing_operation; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.routing_operation (
    routing_operation_id bigint NOT NULL,
    routing_id bigint NOT NULL,
    operation_no integer NOT NULL,
    process_id bigint NOT NULL,
    std_time_minutes numeric(18,3) DEFAULT 0 NOT NULL
);


--
-- Name: routing_operation_routing_operation_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.routing_operation_routing_operation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: routing_operation_routing_operation_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.routing_operation_routing_operation_id_seq OWNED BY manufacturing.routing_operation.routing_operation_id;


--
-- Name: v_mps_plan; Type: VIEW; Schema: manufacturing; Owner: -
--

CREATE VIEW manufacturing.v_mps_plan AS
 SELECT mps_plan_id,
    item_id,
    plan_date,
    qty
   FROM manufacturing.mps_plan p;


--
-- Name: v_mrp_requirement; Type: VIEW; Schema: manufacturing; Owner: -
--

CREATE VIEW manufacturing.v_mrp_requirement AS
 SELECT mrp_requirement_id,
    item_id,
    required_date,
    qty
   FROM manufacturing.mrp_requirement r;


--
-- Name: work_order; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.work_order (
    work_order_id bigint NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    status_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_work_order; Type: VIEW; Schema: manufacturing; Owner: -
--

CREATE VIEW manufacturing.v_work_order AS
 SELECT work_order_id,
    item_id,
    qty,
    status_code,
    created_at
   FROM manufacturing.work_order w;


--
-- Name: work_order_work_order_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.work_order_work_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: work_order_work_order_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.work_order_work_order_id_seq OWNED BY manufacturing.work_order.work_order_id;


--
-- Name: yield_metric; Type: TABLE; Schema: manufacturing; Owner: -
--

CREATE TABLE manufacturing.yield_metric (
    yield_metric_id bigint NOT NULL,
    company_id uuid NOT NULL,
    process_id bigint NOT NULL,
    metric_date date NOT NULL,
    yield_rate numeric(9,4) NOT NULL
);

ALTER TABLE ONLY manufacturing.yield_metric FORCE ROW LEVEL SECURITY;


--
-- Name: yield_metric_yield_metric_id_seq; Type: SEQUENCE; Schema: manufacturing; Owner: -
--

CREATE SEQUENCE manufacturing.yield_metric_yield_metric_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: yield_metric_yield_metric_id_seq; Type: SEQUENCE OWNED BY; Schema: manufacturing; Owner: -
--

ALTER SEQUENCE manufacturing.yield_metric_yield_metric_id_seq OWNED BY manufacturing.yield_metric.yield_metric_id;


--
-- Name: item; Type: TABLE; Schema: master; Owner: -
--

CREATE TABLE master.item (
    item_id uuid NOT NULL,
    company_id uuid NOT NULL,
    item_name text NOT NULL,
    item_type text NOT NULL,
    item_class text NOT NULL,
    category_l text,
    category_m text,
    category_s text,
    uom_id text NOT NULL,
    content_name text,
    item_status text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone,
    CONSTRAINT item_item_status_check CHECK ((item_status = ANY (ARRAY['active'::text, 'inactive'::text])))
);


--
-- Name: shelf; Type: TABLE; Schema: master; Owner: -
--

CREATE TABLE master.shelf (
    shelf_id uuid DEFAULT gen_random_uuid() NOT NULL,
    storage_location_id uuid NOT NULL,
    code text NOT NULL,
    display_label text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE shelf; Type: COMMENT; Schema: master; Owner: -
--

COMMENT ON TABLE master.shelf IS '純マスタ：棚番（人が見る表記）。Inventory判定には使わない。';


--
-- Name: storage_location; Type: TABLE; Schema: master; Owner: -
--

CREATE TABLE master.storage_location (
    storage_location_id uuid DEFAULT gen_random_uuid() NOT NULL,
    warehouse_id uuid NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE storage_location; Type: COMMENT; Schema: master; Owner: -
--

COMMENT ON TABLE master.storage_location IS '純マスタ：保管エリア（ゾーン等）。数量・在庫・引当なし。';


--
-- Name: warehouse; Type: TABLE; Schema: master; Owner: -
--

CREATE TABLE master.warehouse (
    warehouse_id uuid DEFAULT gen_random_uuid() NOT NULL,
    code text NOT NULL,
    name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE warehouse; Type: COMMENT; Schema: master; Owner: -
--

COMMENT ON TABLE master.warehouse IS '純マスタ：倉庫。数量・在庫・状態は一切持たない。';


--
-- Name: asset; Type: TABLE; Schema: media; Owner: -
--

CREATE TABLE media.asset (
    asset_id bigint NOT NULL,
    asset_type text DEFAULT 'IMAGE'::text NOT NULL,
    storage_provider text DEFAULT 'supabase_storage'::text NOT NULL,
    bucket text,
    object_path text,
    public_url text,
    content_type text,
    byte_size bigint,
    sha256 text,
    width_px integer,
    height_px integer,
    note text,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT asset_asset_type_check CHECK ((asset_type = ANY (ARRAY['IMAGE'::text, 'FILE'::text])))
);


--
-- Name: asset_asset_id_seq; Type: SEQUENCE; Schema: media; Owner: -
--

CREATE SEQUENCE media.asset_asset_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: asset_asset_id_seq; Type: SEQUENCE OWNED BY; Schema: media; Owner: -
--

ALTER SEQUENCE media.asset_asset_id_seq OWNED BY media.asset.asset_id;


--
-- Name: asset_link; Type: TABLE; Schema: media; Owner: -
--

CREATE TABLE media.asset_link (
    asset_id bigint NOT NULL,
    entity_table text NOT NULL,
    entity_id bigint NOT NULL,
    sort_order integer DEFAULT 1 NOT NULL,
    is_primary boolean DEFAULT false NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_event; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.ai_event (
    ai_event_id bigint NOT NULL,
    company_id uuid NOT NULL,
    ai_rule_id bigint,
    title text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL,
    status text DEFAULT 'open'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_event_ai_event_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.ai_event_ai_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_event_ai_event_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.ai_event_ai_event_id_seq OWNED BY notify.ai_event.ai_event_id;


--
-- Name: ai_rule; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.ai_rule (
    ai_rule_id bigint NOT NULL,
    company_id uuid NOT NULL,
    rule_key text NOT NULL,
    rule jsonb NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_rule_ai_rule_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.ai_rule_ai_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_rule_ai_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.ai_rule_ai_rule_id_seq OWNED BY notify.ai_rule.ai_rule_id;


--
-- Name: approval_action_log; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.approval_action_log (
    action_log_id bigint NOT NULL,
    company_id uuid NOT NULL,
    approval_request_id bigint NOT NULL,
    line_user_id text NOT NULL,
    action text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: approval_action_log_action_log_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.approval_action_log_action_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: approval_action_log_action_log_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.approval_action_log_action_log_id_seq OWNED BY notify.approval_action_log.action_log_id;


--
-- Name: approval_request; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.approval_request (
    approval_request_id bigint NOT NULL,
    company_id uuid NOT NULL,
    request_type text NOT NULL,
    entity_id text NOT NULL,
    title text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    decided_by_line_user_id text,
    decided_at timestamp with time zone
);


--
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.approval_request_approval_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.approval_request_approval_request_id_seq OWNED BY notify.approval_request.approval_request_id;


--
--

    company_id uuid NOT NULL,
    actor_line_user_id text,
    actor text NOT NULL,
    action text NOT NULL,
    entity_type text,
    entity_id text,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: notification_log; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.notification_log (
    notification_id bigint NOT NULL,
    company_id uuid NOT NULL,
    route_key text NOT NULL,
    line_user_id text NOT NULL,
    template_key text,
    payload jsonb NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    sent_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sla_violation_id uuid
);


--
-- Name: notification_log_notification_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.notification_log_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notification_log_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.notification_log_notification_id_seq OWNED BY notify.notification_log.notification_id;


--
-- Name: notification_route; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.notification_route (
    route_id bigint NOT NULL,
    company_id uuid NOT NULL,
    route_key text NOT NULL,
    line_user_id text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: notification_route_route_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.notification_route_route_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notification_route_route_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.notification_route_route_id_seq OWNED BY notify.notification_route.route_id;


--
-- Name: notification_rule; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.notification_rule (
    company_id uuid NOT NULL,
    rule_key text NOT NULL,
    template_key text NOT NULL,
    channel text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE notification_rule; Type: COMMENT; Schema: notify; Owner: -
--

COMMENT ON TABLE notify.notification_rule IS 'SLA/イベントルールと通知テンプレート/チャネルの紐付け（正本）';


--
-- Name: notification_template; Type: TABLE; Schema: notify; Owner: -
--

CREATE TABLE notify.notification_template (
    template_id bigint NOT NULL,
    company_id uuid NOT NULL,
    template_key text NOT NULL,
    title text NOT NULL,
    body text NOT NULL,
    kind text DEFAULT 'text'::text NOT NULL,
    severity text DEFAULT 'info'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: notification_template_template_id_seq; Type: SEQUENCE; Schema: notify; Owner: -
--

CREATE SEQUENCE notify.notification_template_template_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notification_template_template_id_seq; Type: SEQUENCE OWNED BY; Schema: notify; Owner: -
--

ALTER SEQUENCE notify.notification_template_template_id_seq OWNED BY notify.notification_template.template_id;


--
--

    company_id,
    actor_line_user_id,
    actor,
    action,
    entity_type,
    entity_id,
    detail,
    created_at
  ORDER BY created_at DESC
 LIMIT 200;


--
-- Name: alert; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.alert (
    alert_id bigint NOT NULL,
    company_id uuid,
    alert_type text NOT NULL,
    severity text DEFAULT 'warn'::text NOT NULL,
    status text DEFAULT 'open'::text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    closed_at timestamp with time zone
);


--
-- Name: alert_ack; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.alert_ack (
    alert_id bigint NOT NULL,
    company_id uuid,
    ack_by text DEFAULT 'admin'::text NOT NULL,
    ack_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: alert_alert_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.alert_alert_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: alert_alert_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.alert_alert_id_seq OWNED BY ops.alert.alert_id;


--
-- Name: approval_rule; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.approval_rule (
    rule_id uuid DEFAULT gen_random_uuid() NOT NULL,
    domain text NOT NULL,
    event_type text NOT NULL,
    threshold_amount numeric,
    is_enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: backup_log; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.backup_log (
    backup_id uuid DEFAULT gen_random_uuid() NOT NULL,
    backup_type text NOT NULL,
    status text NOT NULL,
    location text,
    executed_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: business_event; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.business_event (
    event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid,
    domain text NOT NULL,
    entity_type text NOT NULL,
    entity_id uuid NOT NULL,
    event_type text NOT NULL,
    amount numeric,
    currency text,
    created_by text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: document_file; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.document_file (
    document_file_id bigint NOT NULL,
    document_type_code text NOT NULL,
    document_id bigint NOT NULL,
    file_path text NOT NULL,
    file_hash text NOT NULL,
    generated_at timestamp with time zone DEFAULT now() NOT NULL,
    generated_by uuid,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: document_file_document_file_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.document_file_document_file_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_file_document_file_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.document_file_document_file_id_seq OWNED BY ops.document_file.document_file_id;


--
-- Name: document_send_history_send_history_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.document_send_history_send_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_send_history_send_history_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.document_send_history_send_history_id_seq OWNED BY ops.document_send_history.send_history_id;


--
-- Name: document_send_queue; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.document_send_queue (
    send_queue_id bigint NOT NULL,
    document_type_code text NOT NULL,
    business_id bigint NOT NULL,
    channel_code text DEFAULT 'EMAIL'::text NOT NULL,
    queued_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone
);


--
-- Name: document_send_queue_send_queue_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.document_send_queue_send_queue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_send_queue_send_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.document_send_queue_send_queue_id_seq OWNED BY ops.document_send_queue.send_queue_id;


--
-- Name: document_type_master; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.document_type_master (
    document_type_code text NOT NULL,
    document_type_name text NOT NULL,
    is_external boolean NOT NULL,
    is_chargeable_paper boolean NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: healthcheck_log; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.healthcheck_log (
    healthcheck_id bigint NOT NULL,
    run_id text NOT NULL,
    inet_server_addr inet,
    inet_server_port integer,
    ssl_on boolean,
    db_version text,
    status text NOT NULL,
    error_text text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: healthcheck_log_healthcheck_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.healthcheck_log_healthcheck_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: healthcheck_log_healthcheck_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.healthcheck_log_healthcheck_id_seq OWNED BY ops.healthcheck_log.healthcheck_id;


--
-- Name: job_execution_log; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.job_execution_log (
    job_execution_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    job_name text NOT NULL,
    status text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    can_retry boolean DEFAULT true NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT job_execution_status_ck CHECK ((status = ANY (ARRAY['started'::text, 'succeeded'::text, 'failed'::text, 'canceled'::text])))
);


--
-- Name: kill_switch; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.kill_switch (
    company_id uuid NOT NULL,
    is_on boolean DEFAULT false NOT NULL,
    reason text DEFAULT ''::text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: notification_outbox; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.notification_outbox (
    notification_id bigint NOT NULL,
    channel_code text NOT NULL,
    destination text,
    message text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    max_retry integer DEFAULT 3 NOT NULL,
    last_error text,
    run_after timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
    channel_type text,
    title text,
    body text,
    CONSTRAINT notification_outbox_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'SENT'::text, 'FAILED'::text])))
);


--
-- Name: notification_outbox_notification_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.notification_outbox_notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notification_outbox_notification_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.notification_outbox_notification_id_seq OWNED BY ops.notification_outbox.notification_id;


--
-- Name: notify_queue; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.notify_queue (
    notify_id bigint NOT NULL,
    company_id uuid,
    channel text DEFAULT 'line'::text NOT NULL,
    title text DEFAULT ''::text NOT NULL,
    body text DEFAULT ''::text NOT NULL,
    severity text DEFAULT 'info'::text NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    retry_count integer DEFAULT 0 NOT NULL,
    last_error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    sent_at timestamp with time zone,
    next_retry_at timestamp with time zone,
    dedupe_hash text,
    sending_started_at timestamp with time zone,
    locked_at timestamp with time zone,
    locked_by text
);


--
-- Name: notify_queue_notify_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.notify_queue_notify_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: notify_queue_notify_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.notify_queue_notify_id_seq OWNED BY ops.notify_queue.notify_id;


--
-- Name: ops_idempotency; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.ops_idempotency (
    idempotency_key text NOT NULL,
    job_type text NOT NULL,
    business_table text NOT NULL,
    business_id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ops_job_queue_job_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.ops_job_queue_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ops_job_queue_job_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.ops_job_queue_job_id_seq OWNED BY ops.ops_job_queue.job_id;


--
-- Name: ops_job_result; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.ops_job_result (
    job_id bigint NOT NULL,
    result_status text NOT NULL,
    result_message text,
    finished_at timestamp with time zone DEFAULT now() NOT NULL,
    status text DEFAULT 'SUCCESS'::text,
    result_payload jsonb DEFAULT '{}'::jsonb,
    created_at timestamp with time zone DEFAULT now(),
    result_detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    completed_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ops_job_result_result_status_check CHECK ((result_status = ANY (ARRAY['SUCCESS'::text, 'FAILED'::text])))
);


--
-- Name: pdf_generate_queue; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.pdf_generate_queue (
    queue_id bigint NOT NULL,
    function_code text NOT NULL,
    document_type_code text NOT NULL,
    business_id bigint NOT NULL,
    queued_at timestamp with time zone DEFAULT now() NOT NULL,
    processed_at timestamp with time zone
);


--
-- Name: pdf_generate_queue_queue_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.pdf_generate_queue_queue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: pdf_generate_queue_queue_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.pdf_generate_queue_queue_id_seq OWNED BY ops.pdf_generate_queue.queue_id;


--
-- Name: resend_type_master; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.resend_type_master (
    resend_type_code text NOT NULL,
    resend_type_name text NOT NULL,
    is_chargeable_paper boolean NOT NULL,
    description text,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: run_log; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.run_log (
    run_log_id bigint NOT NULL,
    run_id text NOT NULL,
    runner text DEFAULT 'termux'::text NOT NULL,
    phase text NOT NULL,
    status text NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: run_log_run_log_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.run_log_run_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: run_log_run_log_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.run_log_run_log_id_seq OWNED BY ops.run_log.run_log_id;


--
-- Name: runtime_flag; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.runtime_flag (
    flag_key text NOT NULL,
    flag_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: runtime_health; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.runtime_health (
    health_id uuid DEFAULT gen_random_uuid() NOT NULL,
    component text NOT NULL,
    status text NOT NULL,
    message text,
    checked_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: send_fee_master; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.send_fee_master (
    fee_id bigint NOT NULL,
    document_type_code text NOT NULL,
    resend_type_code text NOT NULL,
    fee_amount numeric NOT NULL,
    currency_code text DEFAULT 'JPY'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: send_fee_master_fee_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.send_fee_master_fee_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: send_fee_master_fee_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.send_fee_master_fee_id_seq OWNED BY ops.send_fee_master.fee_id;


--
-- Name: sla_event; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.sla_event (
    sla_event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    subject_type text NOT NULL,
    subject_id text NOT NULL,
    event_type text NOT NULL,
    occurred_at timestamp with time zone DEFAULT now() NOT NULL,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL
);


--
-- Name: sla_metric; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.sla_metric (
    metric_id bigint NOT NULL,
    company_id uuid,
    metric_key text NOT NULL,
    metric_value numeric,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: sla_metric_metric_id_seq; Type: SEQUENCE; Schema: ops; Owner: -
--

CREATE SEQUENCE ops.sla_metric_metric_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: sla_metric_metric_id_seq; Type: SEQUENCE OWNED BY; Schema: ops; Owner: -
--

ALTER SEQUENCE ops.sla_metric_metric_id_seq OWNED BY ops.sla_metric.metric_id;


--
-- Name: sla_rule; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.sla_rule (
    company_id uuid NOT NULL,
    rule_key text NOT NULL,
    subject_type text NOT NULL,
    severity text NOT NULL,
    threshold integer,
    window_sec integer,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT sla_rule_severity_ck CHECK ((severity = ANY (ARRAY['low'::text, 'medium'::text, 'high'::text, 'critical'::text])))
);


--
-- Name: TABLE sla_rule; Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON TABLE ops.sla_rule IS 'SLA/アラート判定ルールの正本（閾値・重大度）';


--
-- Name: sla_violation; Type: TABLE; Schema: ops; Owner: -
--

CREATE TABLE ops.sla_violation (
    sla_violation_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    rule_key text NOT NULL,
    severity text NOT NULL,
    status text NOT NULL,
    window_start timestamp with time zone,
    window_end timestamp with time zone,
    detected_at timestamp with time zone DEFAULT now() NOT NULL,
    resolved_at timestamp with time zone,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    last_error text,
    CONSTRAINT sla_violation_status_ck CHECK ((status = ANY (ARRAY['open'::text, 'resolved'::text])))
);


--
-- Name: COLUMN sla_violation.resolved_at; Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON COLUMN ops.sla_violation.resolved_at IS '復旧時刻（close 時に記録）';


--
-- Name: v_dashboard_send_summary; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_dashboard_send_summary AS
 SELECT to_char(date_trunc('month'::text, h.created_at), 'YYYY-MM'::text) AS month,
    d.document_type_name,
    c.channel_name,
    count(*) AS send_count,
    sum(h.send_fee_amount) AS total_fee,
    sum(
        CASE
            WHEN (h.send_status = 'FAILED'::text) THEN 1
            ELSE 0
        END) AS failed_count,
    round(((100.0 * (sum(
        CASE
            WHEN (h.send_status = 'FAILED'::text) THEN 1
            ELSE 0
        END))::numeric) / (GREATEST(count(*), (1)::bigint))::numeric), 2) AS failed_rate
   FROM ((ops.document_send_history h
     JOIN ops.document_type_master d ON ((d.document_type_code = h.document_type_code)))
     JOIN ops.send_channel_master c ON ((c.channel_code = h.channel_code)))
  GROUP BY (to_char(date_trunc('month'::text, h.created_at), 'YYYY-MM'::text)), d.document_type_name, c.channel_name
  ORDER BY (to_char(date_trunc('month'::text, h.created_at), 'YYYY-MM'::text)) DESC, d.document_type_name, c.channel_name;


--
--

    approval_request_id bigint NOT NULL,
    company_id uuid NOT NULL,
    request_type text NOT NULL,
    title text NOT NULL,
    body text,
    status text DEFAULT 'pending'::text NOT NULL,
    requested_by text DEFAULT 'system'::text NOT NULL,
    approved_by text,
    decided_at timestamp with time zone,
    decision_note text,
    ref_schema text,
    ref_entity text,
    ref_id text,
    detail jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_dashboard_summary; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_dashboard_summary AS
 SELECT now() AS asof,
    ( SELECT count(*) AS count
          WHERE (approval_request.status = 'pending'::text)) AS approvals_pending,
    ( SELECT count(*) AS count
           FROM ops.alert
          WHERE (alert.status = 'open'::text)) AS alerts_open,
    ( SELECT count(*) AS count
           FROM ops.notify_queue
          WHERE (notify_queue.status = ANY (ARRAY['queued'::text, 'sending'::text]))) AS notify_backlog,
    ( SELECT count(*) AS count
          WHERE ((event.severity = 'critical'::text) AND (event.created_at >= (now() - '24:00:00'::interval)))) AS critical_24h,
    ( SELECT count(*) AS count
           FROM ai.eval_result
          WHERE ((eval_result.verdict = 'ng'::text) AND (eval_result.created_at >= (now() - '24:00:00'::interval)))) AS ai_ng_24h;


--
-- Name: v_dashboard_summary_ext; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_dashboard_summary_ext AS
 SELECT now() AS asof,
    ( SELECT count(*) AS count
           FROM ops.run_log
          WHERE (run_log.created_at >= (now() - '01:00:00'::interval))) AS runs_1h,
    ( SELECT count(*) AS count
          WHERE ((event.severity = 'critical'::text) AND (event.created_at >= (now() - '24:00:00'::interval)))) AS critical_24h,
    ( SELECT count(*) AS count
          WHERE (approval_request.status = 'pending'::text)) AS approvals_pending,
    ( SELECT count(*) AS count
           FROM ai.eval_result
          WHERE ((eval_result.verdict = 'ng'::text) AND (eval_result.created_at >= (now() - '24:00:00'::interval)))) AS ai_ng_24h;


--
-- Name: v_document_send_fee_calc; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_document_send_fee_calc AS
 SELECT h.send_history_id,
    h.company_id,
    h.document_type_code,
    h.channel_code,
    h.resend_type_code,
        CASE
            WHEN (c.is_paper = false) THEN (0)::numeric
            WHEN (d.is_chargeable_paper = false) THEN (0)::numeric
            WHEN (r.is_chargeable_paper = false) THEN (0)::numeric
            ELSE COALESCE(f.fee_amount, (0)::numeric)
        END AS calculated_fee,
    h.currency_code
   FROM ((((ops.document_send_history h
     JOIN ops.send_channel_master c ON ((c.channel_code = h.channel_code)))
     JOIN ops.document_type_master d ON ((d.document_type_code = h.document_type_code)))
     JOIN ops.resend_type_master r ON ((r.resend_type_code = h.resend_type_code)))
     LEFT JOIN ops.send_fee_master f ON (((f.document_type_code = h.document_type_code) AND (f.resend_type_code = h.resend_type_code) AND (f.is_active = true))));


--
-- Name: v_open_sla_violations; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_open_sla_violations AS
 SELECT sla_violation_id,
    company_id,
    rule_key,
    severity,
    status,
    detected_at,
    window_start,
    window_end,
    detail,
    last_error
   FROM ops.sla_violation v
  WHERE (status = 'open'::text);


--
-- Name: VIEW v_open_sla_violations; Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON VIEW ops.v_open_sla_violations IS '未解決のSLA違反一覧（通知・運用用／冪等化対応）';


--
-- Name: v_ops_job_metrics; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_metrics AS
 SELECT job_type,
    status,
    count(*) AS cnt,
    min(created_at) AS oldest_created_at,
    max(created_at) AS newest_created_at
   FROM ops.ops_job_queue q
  GROUP BY job_type, status
  ORDER BY job_type, status;


--
-- Name: v_ops_job_queue_failed; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_queue_failed AS
 SELECT job_id,
    job_type,
    function_code,
    document_type_code,
    business_table,
    business_id,
    job_status,
    retry_count,
    max_retry,
    locked_at,
    locked_by,
    created_at,
    executed_at,
    payload,
    status,
    priority,
    run_after,
    attempts,
    max_attempts,
    last_error,
    created_by,
    updated_at
   FROM ops.ops_job_queue
  WHERE (status = 'FAILED'::text)
  ORDER BY updated_at DESC, job_id DESC;


--
-- Name: v_ops_job_queue_open; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_queue_open AS
 SELECT job_id,
    job_type,
    function_code,
    document_type_code,
    business_table,
    business_id,
    status,
    priority,
    retry_count,
    max_retry,
    locked_at,
    picked_at,
    created_at,
    payload
   FROM ops.ops_job_queue q
  WHERE (status = ANY (ARRAY['PENDING'::text, 'PROCESSING'::text]))
  ORDER BY priority DESC, created_at;


--
-- Name: v_ops_job_queue_stuck; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_queue_stuck AS
 SELECT job_id,
    job_type,
    function_code,
    document_type_code,
    business_table,
    business_id,
    job_status,
    retry_count,
    max_retry,
    locked_at,
    locked_by,
    created_at,
    executed_at,
    payload,
    status,
    priority,
    run_after,
    attempts,
    max_attempts,
    last_error,
    created_by,
    updated_at,
    picked_at,
    finished_at,
    (now() - locked_at) AS locked_age
   FROM ops.ops_job_queue q
  WHERE ((status = 'PROCESSING'::text) AND (locked_at IS NOT NULL) AND (locked_at < (now() - '00:15:00'::interval)))
  ORDER BY locked_at;


--
-- Name: v_ops_job_queue_summary; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_queue_summary AS
 SELECT status,
    count(*) AS job_count,
    min(created_at) AS oldest_created_at,
    min(run_after) AS oldest_run_after
   FROM ops.ops_job_queue
  GROUP BY status
  ORDER BY status;


--
-- Name: v_ops_job_recent; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_recent AS
 SELECT q.job_id,
    q.job_type,
    q.function_code,
    q.document_type_code,
    q.business_table,
    q.business_id,
    q.status,
    r.result_status,
    r.completed_at,
    q.created_at,
    q.updated_at
   FROM (ops.ops_job_queue q
     LEFT JOIN ops.ops_job_result r ON ((r.job_id = q.job_id)))
  ORDER BY q.job_id DESC;


--
-- Name: v_ops_job_result_latest; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_ops_job_result_latest AS
 SELECT DISTINCT ON (job_id) job_id,
    status,
    created_at,
    result_payload
   FROM ops.ops_job_result r
  ORDER BY job_id, created_at DESC;


--
-- Name: v_outbox_job_latest; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_outbox_job_latest AS
 SELECT DISTINCT ON (company_id, job_name, (detail ->> 'outbox_id'::text)) job_execution_id,
    company_id,
    job_name,
    status,
    retry_count,
    can_retry,
    started_at,
    ended_at,
    last_error,
    detail
   FROM ops.job_execution_log
  ORDER BY company_id, job_name, (detail ->> 'outbox_id'::text), created_at DESC;


--
-- Name: VIEW v_outbox_job_latest; Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON VIEW ops.v_outbox_job_latest IS 'outbox 単位の最新ジョブ実行状況（運用確認用）';


--
-- Name: v_outbox_queue; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_outbox_queue AS
 SELECT notification_id,
    channel_code,
    destination,
    message,
    payload,
    status,
    retry_count,
    max_retry,
    last_error,
    run_after,
    created_by,
    created_at,
    sent_at,
    channel_type,
    title,
    body
   FROM ops.notification_outbox
  WHERE (status = ANY (ARRAY['queued'::text, 'failed'::text]))
  ORDER BY created_at;


--
-- Name: v_paper_send_cost_monthly; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_paper_send_cost_monthly AS
 SELECT company_id,
    date_trunc('month'::text, created_at) AS month,
    document_type_code,
    sum(send_fee_amount) AS total_fee,
    count(*) AS send_count
   FROM ops.document_send_history
  WHERE (send_fee_amount > (0)::numeric)
  GROUP BY company_id, (date_trunc('month'::text, created_at)), document_type_code;


--
-- Name: v_recent_healthcheck; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_recent_healthcheck AS
 SELECT healthcheck_id,
    run_id,
    inet_server_addr,
    inet_server_port,
    ssl_on,
    db_version,
    status,
    error_text,
    created_at
   FROM ops.healthcheck_log
  ORDER BY created_at DESC
 LIMIT 50;


--
-- Name: v_send_failed_alert; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_send_failed_alert AS
 SELECT send_history_id,
    company_id,
    document_type_code,
    document_id,
    channel_code,
    resend_type_code,
    retry_count,
    created_at
   FROM ops.document_send_history
  WHERE ((send_status = 'FAILED'::text) AND (retry_count >= 3));


--
-- Name: v_shipping_package_photos; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_shipping_package_photos AS
 SELECT l.entity_id AS shipping_id,
    l.sort_order,
    l.is_primary,
    a.asset_id,
    a.public_url,
    a.bucket,
    a.object_path,
    a.content_type,
    a.byte_size,
    a.width_px,
    a.height_px,
    a.created_at
   FROM (media.asset_link l
     JOIN media.asset a ON ((a.asset_id = l.asset_id)))


--
-- Name: v_sla_events; Type: VIEW; Schema: ops; Owner: -
--

CREATE VIEW ops.v_sla_events AS
 SELECT company_id,
    subject_type,
    subject_id,
    event_type,
    occurred_at,
    detail
   FROM ops.sla_event e;


--
-- Name: VIEW v_sla_events; Type: COMMENT; Schema: ops; Owner: -
--

COMMENT ON VIEW ops.v_sla_events IS 'SLA判定対象となる事実イベント（横断ビュー）';


--
--

 SELECT period_id,
    company_id,
    period_year,
    period_month,
    is_closed,
    closed_at


--
-- Name: accounts; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.accounts AS
 SELECT account_id,
    company_id,
    account_code,
    account_name,
    account_type,
    is_active,
    created_at
   FROM core.accounts;


--
-- Name: app_user; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.app_user AS
 SELECT user_id,
    company_id,
    email,
    display_name,
    is_active,
    created_at
   FROM core.app_user;


--
-- Name: approval_completed_event; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.approval_completed_event AS
 SELECT request_id,
    order_id,
    status,
    decided_at
  WHERE (status = ANY (ARRAY['approved'::text, 'rejected'::text]));


--
-- Name: approval_request_with_url; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.approval_request_with_url AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    policy_id,
    status,
    detected_at,
    decided_at,
    decided_by,
    decision_note,
    format('https://YOUR-APP-DOMAIN/approve?request_id=%s'::text, request_id) AS approval_url


--
-- Name: attendance_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.attendance_log AS
 SELECT attendance_log_id,
    company_id,
    employee_id,
    work_date,
    clock_in,
    clock_out,
    work_minutes
   FROM hr.attendance_log;


--
-- Name: billing_header; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.billing_header (
    billing_id bigint NOT NULL,
    company_id uuid NOT NULL,
    billing_no text NOT NULL,
    customer_id bigint NOT NULL,
    billing_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'ISSUED'::text NOT NULL,
    total_amount numeric(18,2) DEFAULT 0 NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    original_billing_id bigint
);

ALTER TABLE ONLY sales.billing_header FORCE ROW LEVEL SECURITY;


--
-- Name: billing_header; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.billing_header AS
 SELECT billing_id,
    company_id,
    billing_no,
    customer_id,
    billing_date,
    status_code,
    total_amount,
    created_by,
    created_at
   FROM sales.billing_header;


--
-- Name: company; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.company AS
 SELECT company_id,
    company_code,
    company_name,
    currency_code,
    timezone,
    is_active,
    created_at,
    updated_at
   FROM core.company;


--
-- Name: company_users; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.company_users AS
 SELECT company_user_id,
    company_id,
    user_id,
    created_at
   FROM core.company_users;


--
-- Name: customer; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.customer (
    customer_id bigint NOT NULL,
    company_id uuid NOT NULL,
    customer_code text NOT NULL,
    customer_name text NOT NULL,
    billing_address text,
    shipping_address text,
    payment_term text,
    credit_limit numeric(18,2),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY sales.customer FORCE ROW LEVEL SECURITY;


--
-- Name: customer; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.customer AS
 SELECT customer_id,
    company_id,
    customer_code,
    customer_name,
    billing_address,
    shipping_address,
    payment_term,
    credit_limit,
    is_active,
    created_at
   FROM sales.customer;


--
-- Name: document_sequence; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.document_sequence AS
 SELECT sequence_id,
    company_id,
    doc_type,
    prefix,
    current_no,
    updated_at
   FROM core.document_sequence;


--
-- Name: employee; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.employee AS
 SELECT employee_id,
    company_id,
    employee_code,
    employee_name,
    department_id,
    position_id,
    hired_date,
    is_active
   FROM hr.employee;


--
-- Name: employment_contract; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.employment_contract AS
 SELECT employment_contract_id,
    company_id,
    employee_id,
    employment_type,
    start_date,
    end_date,
    base_salary,
    created_at
   FROM hr.employment_contract;


--
-- Name: hr_department; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.hr_department AS
 SELECT department_id,
    company_id,
    department_code,
    department_name
   FROM hr.hr_department;


--
-- Name: hr_position; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.hr_position AS
 SELECT position_id,
    company_id,
    position_code,
    position_name
   FROM hr.hr_position;


--
-- Name: invoice_pdf; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.invoice_pdf (
    invoice_pdf_id bigint NOT NULL,
    company_id uuid NOT NULL,
    billing_id bigint NOT NULL,
    file_path text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY sales.invoice_pdf FORCE ROW LEVEL SECURITY;


--
-- Name: invoice_pdf; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.invoice_pdf AS
 SELECT invoice_pdf_id,
    company_id,
    billing_id,
    file_path,
    created_at
   FROM sales.invoice_pdf;


--
-- Name: item_category; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.item_category (
    item_category_id bigint NOT NULL,
    company_id uuid,
    category_code text NOT NULL,
    category_name text NOT NULL,
    parent_category_id bigint,
    category_level integer DEFAULT 1 NOT NULL
);

ALTER TABLE ONLY sales.item_category FORCE ROW LEVEL SECURITY;


--
-- Name: item_category; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.item_category AS
 SELECT item_category_id,
    company_id,
    category_code,
    category_name,
    parent_category_id,
    category_level
   FROM sales.item_category;


--
-- Name: journal_entries; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.journal_entries AS
 SELECT journal_id,
    company_id,
    period_id,
    journal_date,
    description,
    source_type,
    source_id,
    created_by,
    created_at
   FROM core.journal_entries;


--
-- Name: journal_lines; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.journal_lines AS
 SELECT journal_line_id,
    journal_id,
    line_no,
    account_id,
    debit_amount,
    credit_amount,
    memo
   FROM core.journal_lines;


--
-- Name: leave_request; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.leave_request AS
 SELECT leave_request_id,
    company_id,
    employee_id,
    leave_type_code,
    start_date,
    end_date,
    status_code,
    approved_by,
    created_at
   FROM hr.leave_request;


--
-- Name: leave_type; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.leave_type AS
 SELECT leave_type_code,
    leave_type_name
   FROM hr.leave_type;


--
-- Name: license_master; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.license_master AS
 SELECT code,
    name,
    description,
    is_active
   FROM core.license_master;


--
-- Name: login_history; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.login_history AS
 SELECT login_id,
    user_id,
    logged_in_at,
    ip_addr,
    user_agent
   FROM core.login_history;


--
-- Name: manufacturing_cost_snapshot; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.manufacturing_cost_snapshot AS
 SELECT manufacturing_cost_snapshot_id,
    company_id,
    work_order_id,
    total_cost,
    snapshot_at
   FROM manufacturing.manufacturing_cost_snapshot;


--
-- Name: manufacturing_execution; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.manufacturing_execution AS
 SELECT execution_id,
    company_id,
    work_order_id,
    warehouse_id,
    executed_at,
    status_code
   FROM manufacturing.manufacturing_execution;


--
-- Name: mps_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.mps_run AS
 SELECT mps_run_id,
    company_id,
    run_type,
    run_at
   FROM manufacturing.mps_run;


--
-- Name: mrp_allocation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.mrp_allocation AS
 SELECT mrp_allocation_id,
    mrp_requirement_id,
    source_type,
    source_id,
    qty_allocated
   FROM manufacturing.mrp_allocation;


--
-- Name: mrp_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.mrp_run AS
 SELECT mrp_run_id,
    company_id,
    run_type,
    run_at
   FROM manufacturing.mrp_run;


--
-- Name: order_header; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.order_header AS
 SELECT order_id,
    company_id,
    order_no,
    customer_id,
    order_date,
    status_code,
    remarks,
    created_by,
    created_at
   FROM sales.order_header;


--
-- Name: payment; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.payment AS
 SELECT payment_id,
    company_id,
    payment_type,
    partner_type,
    partner_id,
    payment_date,
    amount,
    bank_account_id,
    status_code,
    created_at
   FROM finance.payment;


--
-- Name: payroll_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.payroll_run AS
 SELECT payroll_run_id,
    company_id,
    pay_month,
    status_code,
    created_at
   FROM hr.payroll_run;


--
-- Name: payroll_slip; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.payroll_slip AS
 SELECT payroll_slip_id,
    payroll_run_id,
    employee_id,
    gross_pay,
    net_pay,
    created_at
   FROM hr.payroll_slip;


--
--

 SELECT group_id,
    company_id,
    group_code,
    group_name,
    created_at


--
--

    company_id,
    code,
    name,
    description,
    is_active,
    created_at


--
-- Name: process_master; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.process_master AS
 SELECT process_id,
    company_id,
    process_code,
    process_name
   FROM manufacturing.process_master;


--
-- Name: purchase_invoice; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_invoice (
    purchase_invoice_id bigint NOT NULL,
    company_id uuid NOT NULL,
    supplier_id bigint NOT NULL,
    invoice_no text NOT NULL,
    invoice_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'POSTED'::text NOT NULL,
    total_amount numeric(18,2) DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.purchase_invoice FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_invoice; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_invoice AS
 SELECT purchase_invoice_id,
    company_id,
    supplier_id,
    invoice_no,
    invoice_date,
    status_code,
    total_amount,
    created_at
   FROM purchase.purchase_invoice;


--
-- Name: purchase_order_header; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_order_header (
    purchase_order_id bigint NOT NULL,
    company_id uuid NOT NULL,
    purchase_order_no text NOT NULL,
    supplier_id bigint NOT NULL,
    order_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'OPEN'::text NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.purchase_order_header FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_order_header; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_order_header AS
 SELECT purchase_order_id,
    company_id,
    purchase_order_no,
    supplier_id,
    order_date,
    status_code,
    created_by,
    created_at
   FROM purchase.purchase_order_header;


--
-- Name: purchase_quotation; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_quotation (
    purchase_quotation_id bigint NOT NULL,
    company_id uuid NOT NULL,
    supplier_id bigint NOT NULL,
    quotation_no text NOT NULL,
    quotation_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'RECEIVED'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.purchase_quotation FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_quotation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_quotation AS
 SELECT purchase_quotation_id,
    company_id,
    supplier_id,
    quotation_no,
    quotation_date,
    status_code,
    created_at
   FROM purchase.purchase_quotation;


--
-- Name: purchase_receipt; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_receipt (
    receipt_id bigint NOT NULL,
    company_id uuid NOT NULL,
    purchase_order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    receipt_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'RECEIVED'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.purchase_receipt FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_receipt; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_receipt AS
 SELECT receipt_id,
    company_id,
    purchase_order_id,
    warehouse_id,
    receipt_date,
    status_code,
    created_at
   FROM purchase.purchase_receipt;


--
-- Name: purchase_requisition; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_requisition (
    purchase_requisition_id bigint NOT NULL,
    company_id uuid NOT NULL,
    requisition_no text NOT NULL,
    requester_id uuid NOT NULL,
    requisition_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'DRAFT'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.purchase_requisition FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_requisition; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_requisition AS
 SELECT purchase_requisition_id,
    company_id,
    requisition_no,
    requester_id,
    requisition_date,
    status_code,
    created_at
   FROM purchase.purchase_requisition;


--
-- Name: purchase_three_way_match; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_three_way_match (
    purchase_three_way_match_id bigint NOT NULL,
    company_id uuid NOT NULL,
    purchase_order_detail_id bigint NOT NULL,
    receipt_detail_id bigint NOT NULL,
    purchase_invoice_detail_id bigint NOT NULL,
    matched_at timestamp with time zone DEFAULT now() NOT NULL,
    status_code text DEFAULT 'MATCHED'::text NOT NULL
);

ALTER TABLE ONLY purchase.purchase_three_way_match FORCE ROW LEVEL SECURITY;


--
-- Name: purchase_three_way_match; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.purchase_three_way_match AS
 SELECT purchase_three_way_match_id,
    company_id,
    purchase_order_detail_id,
    receipt_detail_id,
    purchase_invoice_detail_id,
    matched_at,
    status_code
   FROM purchase.purchase_three_way_match;


--
-- Name: return_header; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.return_header (
    return_id bigint NOT NULL,
    company_id uuid NOT NULL,
    return_no text NOT NULL,
    billing_id bigint,
    return_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'REQUESTED'::text NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    shipping_id bigint
);

ALTER TABLE ONLY sales.return_header FORCE ROW LEVEL SECURITY;


--
-- Name: COLUMN return_header.shipping_id; Type: COMMENT; Schema: sales; Owner: -
--

COMMENT ON COLUMN sales.return_header.shipping_id IS '返品の起点となる出荷（sales.shipping_header）';


--
-- Name: return_header; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.return_header AS
 SELECT return_id,
    company_id,
    return_no,
    billing_id,
    return_date,
    status_code,
    created_by,
    created_at
   FROM sales.return_header;


--
-- Name: routing_operation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.routing_operation AS
 SELECT routing_operation_id,
    routing_id,
    operation_no,
    process_id,
    std_time_minutes
   FROM manufacturing.routing_operation;


--
--

    company_id uuid NOT NULL,
    quotation_no text NOT NULL,
    customer_id bigint NOT NULL,
    quotation_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'DRAFT'::text NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);



--
--

    company_id,
    quotation_no,
    customer_id,
    quotation_date,
    status_code,
    created_by,
    created_at


--
-- Name: shipping_header; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.shipping_header (
    shipping_id bigint NOT NULL,
    company_id uuid NOT NULL,
    shipping_no text NOT NULL,
    order_id bigint NOT NULL,
    shipping_date date DEFAULT CURRENT_DATE NOT NULL,
    status_code text DEFAULT 'PICKING'::text NOT NULL,
    shipping_fee numeric(18,2) DEFAULT 0 NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY sales.shipping_header FORCE ROW LEVEL SECURITY;


--
-- Name: shipping_header; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.shipping_header AS
 SELECT shipping_id,
    company_id,
    shipping_no,
    order_id,
    shipping_date,
    status_code,
    shipping_fee,
    created_by,
    created_at
   FROM sales.shipping_header;


--
-- Name: status_history; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.status_history AS
 SELECT status_history_id,
    company_id,
    entity_type,
    entity_id,
    from_status_code,
    to_status_code,
    changed_by,
    changed_at,
    reason
   FROM core.status_history;


--
-- Name: status_master; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.status_master AS
 SELECT status_id,
    entity_type,
    status_code,
    status_name,
    sort_order,
    is_terminal
   FROM core.status_master;


--
-- Name: supplier_master; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.supplier_master (
    supplier_id bigint NOT NULL,
    company_id uuid NOT NULL,
    supplier_code text NOT NULL,
    supplier_name text NOT NULL,
    tax_handling text DEFAULT 'EXCLUSIVE'::text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);

ALTER TABLE ONLY purchase.supplier_master FORCE ROW LEVEL SECURITY;


--
-- Name: supplier_master; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.supplier_master AS
 SELECT supplier_id,
    company_id,
    supplier_code,
    supplier_name,
    tax_handling,
    is_active,
    created_at
   FROM purchase.supplier_master;


--
-- Name: sync_queue; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.sync_queue AS
 SELECT sync_id,
    company_id,
    entity_type,
    entity_id,
    action,
    payload,
    status,
    retry_count,
    last_error,
    created_at,
    updated_at
   FROM core.sync_queue;


--
--

 SELECT user_id,
    granted_at


--
-- Name: v_alert_unbilled_shipping; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_alert_unbilled_shipping AS
 SELECT sh.company_id,
    sh.shipping_id,
    sh.shipping_no,
    sh.shipping_date
   FROM ((sales.shipping_header sh
     LEFT JOIN sales.return_header rh ON ((rh.shipping_id = sh.shipping_id)))
     LEFT JOIN sales.billing_header bh ON ((bh.billing_id = rh.billing_id)))
  WHERE ((sh.shipping_id IS NOT NULL) AND ((rh.return_id IS NULL) OR (bh.billing_id IS NULL)));


--
-- Name: purchase_receipt_detail; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_receipt_detail (
    purchase_receipt_detail_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    receipt_date timestamp with time zone NOT NULL,
    receipt_qty numeric NOT NULL,
    source_order_detail_id uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT purchase_receipt_detail_receipt_qty_check CHECK ((receipt_qty > (0)::numeric))
);


--
-- Name: TABLE purchase_receipt_detail; Type: COMMENT; Schema: purchase; Owner: -
--

COMMENT ON TABLE purchase.purchase_receipt_detail IS '購買の実入荷（事実のみ・在庫確定なし）';


--
-- Name: v_purchase_receipt_detail; Type: VIEW; Schema: purchase; Owner: -
--

CREATE VIEW purchase.v_purchase_receipt_detail AS
 SELECT purchase_receipt_detail_id,
    company_id,
    item_id,
    receipt_date,
    receipt_qty,
    source_order_detail_id,
    created_at
   FROM purchase.purchase_receipt_detail
  ORDER BY receipt_date DESC;


--
-- Name: VIEW v_purchase_receipt_detail; Type: COMMENT; Schema: purchase; Owner: -
--

COMMENT ON VIEW purchase.v_purchase_receipt_detail IS '実入荷一覧（READ ONLY）';


--
-- Name: v_ap_accrual_preview; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ap_accrual_preview AS
 SELECT company_id,
    purchase_receipt_detail_id AS source_event_id,
    item_id,
    receipt_date AS event_date,
    receipt_qty,
    source_order_detail_id,
    created_at
   FROM purchase.v_purchase_receipt_detail prd;


--
-- Name: v_approval_approved_list; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_approved_list AS
 SELECT DISTINCT ON (request_id) request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    decided_at AS approved_at,
    decided_by AS approved_by,
    decision_note AS approval_note
  WHERE (status = 'approved'::text)
  ORDER BY request_id, decided_at DESC;


--
-- Name: v_approval_domain_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_domain_summary AS
 SELECT company_id,
    domain,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count
  GROUP BY company_id, domain;


--
-- Name: v_approval_home_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_home_summary AS
 SELECT company_id,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count
  GROUP BY company_id;


--
-- Name: v_approval_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_log AS
 SELECT approval_log_id,
    approval_request_id,
    action,
    actor,
    note,
    acted_at


--
-- Name: v_approval_pending_list; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_pending_list AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    reason,
    detected_at,
    (now() - detected_at) AS pending_duration,
    NULL::timestamp with time zone AS decided_at,
    NULL::uuid AS decided_by,
    NULL::text AS decision_note
  WHERE (status = 'pending'::text);


--
-- Name: v_approval_rejected_list; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_rejected_list AS
 SELECT DISTINCT ON (request_id) request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    decided_at AS rejected_at,
    decided_by AS rejected_by,
    decision_note AS rejection_note
  WHERE (status = 'rejected'::text)
  ORDER BY request_id, decided_at DESC;


--
-- Name: v_approval_request; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_request AS
 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    reason,
    detected_at,
    status,
    decided_at,
    decided_by,
    decision_note,
    policy_id,
    severity


--
-- Name: v_approval_status_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_status_summary AS
 SELECT company_id,
    status,
    count(*) AS request_count
  GROUP BY company_id, status;


--
-- Name: v_approval_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_approval_summary AS
 SELECT company_id,
    count(*) FILTER (WHERE (status = 'pending'::text)) AS pending_count,
    count(*) FILTER (WHERE (status = 'approved'::text)) AS approved_count,
    count(*) FILTER (WHERE (status = 'rejected'::text)) AS rejected_count
  GROUP BY company_id;


--
-- Name: v_ar_accrual_preview; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ar_accrual_preview AS
 SELECT company_id,
    shipping_detail_id AS source_event_id,
    shipping_id,
    item_id,
    shipped_qty,
    shipped_date,
    created_at


--
--

 SELECT approval_log_id,
    approval_request_id,
    action,
    actor,
    note,
    acted_at
  ORDER BY acted_at DESC;


--
--

 SELECT request_id,
    company_id,
    domain,
    entity_type,
    entity_id,
    order_id,
    reason,
    detected_at,
    status,
    decided_at,
    decided_by,
    decision_note,
    policy_id,
    severity
  ORDER BY detected_at DESC;


--
--

    company_id,
    occurred_at,
    recorded_at,
    business_domain,
    event_key,
    task_name,
    severity,
    reason_code,
    approval_required,
    approved_by,
    approved_at,
    context
  ORDER BY occurred_at DESC;


--
--

 SELECT company_id,
    business_domain,
    severity,
    count(*) AS event_count,
    count(*) FILTER (WHERE (auto_fixed = true)) AS auto_fixed_count,
    count(*) FILTER (WHERE (quarantined = true)) AS quarantined_count,
    max(occurred_at) AS last_occurred_at


--
--

 SELECT company_id,
    business_domain,
    date_trunc('week'::text, occurred_at) AS week,
    severity,
    count(*) AS event_count
  GROUP BY company_id, business_domain, (date_trunc('week'::text, occurred_at)), severity;


--
--

 SELECT ng_event_id,
    company_id,
    occurred_at,
    event_key,
    task_name,
    severity,
    reason_code,
    phase,
    retry_count,
    auto_fixed,
    quarantined,
    approval_required,
    approved_by,
    approved_at,
    business_domain,
    context
  ORDER BY occurred_at DESC;


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at


--
-- Name: v_core_company; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_company AS
 SELECT company_id,
    company_code,
    company_name,
    currency_code,
    timezone,
    is_active,
    created_at,
    updated_at
   FROM core.company;


--
-- Name: v_core_company_license; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_company_license AS
 SELECT company_license_id,
    company_id,
    license_code,
    purchased_at,
    expires_at,
    is_active
   FROM core.company_license;


--
--

    company_id,
    enabled,
    created_at


--
-- Name: v_core_journal_source_link; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_journal_source_link AS
 SELECT journal_source_link_id,
    journal_id,
    source_type,
    source_id,
    created_at
   FROM core.journal_source_link;


--
-- Name: v_core_payment_term; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_payment_term AS
 SELECT payment_term_id,
    term_code,
    term_name,
    closing_day,
    payment_offset_month,
    payment_day,
    description,
    is_active
   FROM core.payment_term;


--
-- Name: v_core_posting_profile; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_posting_profile AS
 SELECT posting_profile_id,
    company_id,
    profile_code,
    source_type,
    debit_account_id,
    credit_account_id,
    description,
    is_active
   FROM core.posting_profile;


--
-- Name: v_core_status_history; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_core_status_history AS
 SELECT status_history_id,
    company_id,
    entity_type,
    entity_id,
    from_status_code,
    to_status_code,
    changed_by,
    changed_at,
    reason
   FROM core.status_history;


--
-- Name: v_finance_bank_account; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_finance_bank_account AS
 SELECT bank_account_id,
    company_id,
    bank_name,
    branch_name,
    account_type,
    account_number,
    account_name,
    currency_code,
    is_active
   FROM finance.bank_account;


--
-- Name: v_finance_bank_statement_line; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_finance_bank_statement_line AS
 SELECT bank_statement_line_id,
    bank_statement_id,
    line_no,
    transaction_date,
    description,
    debit_amount,
    credit_amount,
    balance_amount
   FROM finance.bank_statement_line;


--
-- Name: v_finance_payment; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_finance_payment AS
 SELECT payment_id,
    company_id,
    payment_type,
    partner_type,
    partner_id,
    payment_date,
    amount,
    bank_account_id,
    status_code,
    created_at
   FROM finance.payment;


--
-- Name: v_finance_payment_allocation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_finance_payment_allocation AS
 SELECT payment_allocation_id,
    payment_id,
    source_type,
    source_id,
    allocated_amount,
    allocated_at
   FROM finance.payment_allocation;


--
-- Name: v_hr_attendance_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_attendance_log AS
 SELECT attendance_log_id,
    company_id,
    employee_id,
    work_date,
    clock_in,
    clock_out,
    work_minutes
   FROM hr.attendance_log;


--
-- Name: v_hr_employee; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_employee AS
 SELECT employee_id,
    company_id,
    employee_code,
    employee_name,
    department_id,
    position_id,
    hired_date,
    is_active
   FROM hr.employee;


--
-- Name: v_hr_employment_contract; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_employment_contract AS
 SELECT employment_contract_id,
    company_id,
    employee_id,
    employment_type,
    start_date,
    end_date,
    base_salary,
    created_at
   FROM hr.employment_contract;


--
-- Name: v_hr_leave_request; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_leave_request AS
 SELECT leave_request_id,
    company_id,
    employee_id,
    leave_type_code,
    start_date,
    end_date,
    status_code,
    approved_by,
    created_at
   FROM hr.leave_request;


--
-- Name: v_hr_payroll_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_payroll_run AS
 SELECT payroll_run_id,
    company_id,
    pay_month,
    status_code,
    created_at
   FROM hr.payroll_run;


--
-- Name: v_hr_payroll_slip; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_hr_payroll_slip AS
 SELECT payroll_slip_id,
    payroll_run_id,
    employee_id,
    gross_pay,
    net_pay,
    created_at
   FROM hr.payroll_slip;


--
--

    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
   FROM inventory.v_change_history
  ORDER BY performed_at DESC;


--
-- Name: v_manufacturing_manufacturing_cost_snapshot; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_manufacturing_cost_snapshot AS
 SELECT manufacturing_cost_snapshot_id,
    company_id,
    work_order_id,
    total_cost,
    snapshot_at
   FROM manufacturing.manufacturing_cost_snapshot;


--
-- Name: v_manufacturing_mps_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_mps_run AS
 SELECT mps_run_id,
    company_id,
    run_type,
    run_at
   FROM manufacturing.mps_run;


--
-- Name: v_manufacturing_mrp_allocation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_mrp_allocation AS
 SELECT mrp_allocation_id,
    mrp_requirement_id,
    source_type,
    source_id,
    qty_allocated
   FROM manufacturing.mrp_allocation;


--
-- Name: v_manufacturing_mrp_run; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_mrp_run AS
 SELECT mrp_run_id,
    company_id,
    run_type,
    run_at
   FROM manufacturing.mrp_run;


--
-- Name: v_manufacturing_routing_operation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_routing_operation AS
 SELECT routing_operation_id,
    routing_id,
    operation_no,
    process_id,
    std_time_minutes
   FROM manufacturing.routing_operation;


--
-- Name: v_manufacturing_yield_metric; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_manufacturing_yield_metric AS
 SELECT yield_metric_id,
    company_id,
    process_id,
    metric_date,
    yield_rate
   FROM manufacturing.yield_metric;


--
-- Name: v_ng_daily_trend; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ng_daily_trend AS
 SELECT company_id,
    date_trunc('day'::text, occurred_at) AS day,
    severity,
    count(*) AS event_count
  GROUP BY company_id, (date_trunc('day'::text, occurred_at)), severity;


--
-- Name: v_ng_event; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ng_event AS
 SELECT ng_event_id,
    company_id,
    occurred_at,
    event_key,
    task_name,
    severity,
    reason_code,
    phase,
    retry_count,
    auto_fixed,
    quarantined,
    approval_required,
    approved_by,
    approved_at,
    business_domain,
    context


--
-- Name: v_ng_event_list; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ng_event_list AS
 SELECT ng_event_id,
    company_id,
    occurred_at,
    business_domain,
    event_key,
    task_name,
    severity,
    reason_code,
    phase,
    retry_count,
    auto_fixed,
    quarantined,
    approval_required,
    approved_at


--
-- Name: v_ng_reason_stats; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ng_reason_stats AS
 SELECT company_id,
    reason_code,
    severity,
    count(*) AS event_count
  GROUP BY company_id, reason_code, severity;


--
-- Name: v_ops_backup_log_read; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ops_backup_log_read AS
 SELECT backup_id,
    backup_type,
    status,
    location,
    executed_at
   FROM ops.backup_log
  ORDER BY executed_at DESC;


--
-- Name: v_ops_healthcheck_log_read; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ops_healthcheck_log_read AS
 SELECT healthcheck_id,
    run_id,
    inet_server_addr,
    inet_server_port,
    ssl_on,
    db_version,
    status,
    error_text,
    created_at
   FROM ops.healthcheck_log
  ORDER BY created_at DESC;


--
-- Name: v_ops_job_execution_log_read; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ops_job_execution_log_read AS
 SELECT job_execution_id,
    company_id,
    job_name,
    status,
    retry_count,
    can_retry,
    started_at,
    ended_at,
    detail,
    last_error,
    created_at
   FROM ops.job_execution_log
  ORDER BY created_at DESC;


--
-- Name: v_ops_run_log_read; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ops_run_log_read AS
 SELECT run_log_id,
    run_id,
    runner,
    phase,
    status,
    detail,
    created_at
   FROM ops.run_log
  ORDER BY created_at DESC;


--
-- Name: v_order_status_list; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_order_status_list AS
 WITH ordered AS (
         SELECT NULL::text AS order_no,
            NULL::text AS item_code,
            (0)::numeric AS ordered_qty
          WHERE false
        ), shipped AS (
         SELECT NULL::text AS order_no,
            NULL::text AS item_code,
            (0)::numeric AS shipped_qty
          WHERE false
        ), invoiced AS (
         SELECT NULL::text AS order_no,
            NULL::text AS item_code,
            (0)::numeric AS invoiced_qty
          WHERE false
        )
 SELECT oh.order_no,
    oh.company_id,
    oh.customer_id AS customer_ref,
    NULL::text AS customer_code,
    NULL::text AS customer_name,
    oh.created_at,
    COALESCE(sum(o.ordered_qty), (0)::numeric) AS ordered_qty_total,
    COALESCE(sum(s.shipped_qty), (0)::numeric) AS shipped_qty_total,
    COALESCE(sum(i.invoiced_qty), (0)::numeric) AS invoiced_qty_total,
        CASE
            WHEN (COALESCE(sum(o.ordered_qty), (0)::numeric) = (0)::numeric) THEN 'EMPTY'::text
            WHEN (COALESCE(sum(s.shipped_qty), (0)::numeric) = (0)::numeric) THEN 'ORDERED'::text
            WHEN (COALESCE(sum(s.shipped_qty), (0)::numeric) < COALESCE(sum(o.ordered_qty), (0)::numeric)) THEN 'PARTIALLY_SHIPPED'::text
            WHEN ((COALESCE(sum(s.shipped_qty), (0)::numeric) >= COALESCE(sum(o.ordered_qty), (0)::numeric)) AND (COALESCE(sum(i.invoiced_qty), (0)::numeric) = (0)::numeric)) THEN 'SHIPPED_NOT_INVOICED'::text
            WHEN (COALESCE(sum(i.invoiced_qty), (0)::numeric) < COALESCE(sum(s.shipped_qty), (0)::numeric)) THEN 'PARTIALLY_INVOICED'::text
            ELSE 'INVOICED'::text
        END AS status
   FROM (((public.order_header oh
     LEFT JOIN ordered o ON ((o.order_no = oh.order_no)))
     LEFT JOIN shipped s ON ((s.order_no = oh.order_no)))
     LEFT JOIN invoiced i ON ((i.order_no = oh.order_no)))
  GROUP BY oh.order_no, oh.company_id, oh.customer_id, NULL::text, NULL::text, oh.created_at;


--
-- Name: v_policy_update_candidate; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_policy_update_candidate AS
 SELECT business_domain,
    event_key,
    reason_code,
    count(*) AS ng_count,
    max(occurred_at) AS last_occurred_at
  WHERE (severity = ANY (ARRAY['ng'::text, 'critical'::text]))
  GROUP BY business_domain, event_key, reason_code;


--
-- Name: v_purchase_purchase_invoice; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_purchase_invoice AS
 SELECT purchase_invoice_id,
    company_id,
    supplier_id,
    invoice_no,
    invoice_date,
    status_code,
    total_amount,
    created_at
   FROM purchase.purchase_invoice;


--
-- Name: v_purchase_purchase_quotation; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_purchase_quotation AS
 SELECT purchase_quotation_id,
    company_id,
    supplier_id,
    quotation_no,
    quotation_date,
    status_code,
    created_at
   FROM purchase.purchase_quotation;


--
-- Name: v_purchase_purchase_requisition; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_purchase_requisition AS
 SELECT purchase_requisition_id,
    company_id,
    requisition_no,
    requester_id,
    requisition_date,
    status_code,
    created_at
   FROM purchase.purchase_requisition;


--
-- Name: v_purchase_purchase_three_way_match; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_purchase_three_way_match AS
 SELECT purchase_three_way_match_id,
    company_id,
    purchase_order_detail_id,
    receipt_detail_id,
    purchase_invoice_detail_id,
    matched_at,
    status_code
   FROM purchase.purchase_three_way_match;


--
-- Name: supplier_address; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.supplier_address (
    supplier_address_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    address_type text NOT NULL,
    postal_code text,
    country_code text DEFAULT 'JP'::text NOT NULL,
    prefecture text,
    city text,
    address_line1 text NOT NULL,
    address_line2 text,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_purchase_supplier_address; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_supplier_address AS
 SELECT supplier_address_id,
    supplier_id,
    address_type,
    postal_code,
    country_code,
    prefecture,
    city,
    address_line1,
    address_line2,
    is_default,
    created_at
   FROM purchase.supplier_address;


--
-- Name: supplier_contact; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.supplier_contact (
    supplier_contact_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    contact_name text NOT NULL,
    department_name text,
    email text,
    phone text,
    mobile text,
    is_primary boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_purchase_supplier_contact; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_supplier_contact AS
 SELECT supplier_contact_id,
    supplier_id,
    contact_name,
    department_name,
    email,
    phone,
    mobile,
    is_primary,
    is_active,
    created_at
   FROM purchase.supplier_contact;


--
-- Name: supplier_payment_term; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.supplier_payment_term (
    supplier_payment_term_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    payment_term_id bigint NOT NULL,
    payment_method_code text,
    valid_from date DEFAULT CURRENT_DATE NOT NULL,
    valid_to date,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: v_purchase_supplier_payment_term; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_purchase_supplier_payment_term AS
 SELECT supplier_payment_term_id,
    supplier_id,
    payment_term_id,
    payment_method_code,
    valid_from,
    valid_to,
    is_active
   FROM purchase.supplier_payment_term;


--
-- Name: v_rls_table_status; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_rls_table_status AS
 SELECT n.nspname AS schema_name,
    c.relname AS table_name,
    c.relrowsecurity AS rls_enabled,
    c.relforcerowsecurity AS rls_forced,
    (EXISTS ( SELECT 1
           FROM information_schema.columns col
          WHERE (((col.table_schema)::name = n.nspname) AND ((col.table_name)::name = c.relname) AND ((col.column_name)::name = 'company_id'::name)))) AS has_company_id,
    (EXISTS ( SELECT 1
           FROM pg_policies p
          WHERE ((p.schemaname = n.nspname) AND (p.tablename = c.relname) AND (p.policyname ~~ '%company_rls%'::text)))) AS has_company_policy,
    (EXISTS ( SELECT 1
           FROM pg_policies p
          WHERE ((p.schemaname = n.nspname) AND (p.tablename = c.relname) AND (p.policyname ~~ '%admin_bypass%'::text)))) AS has_admin_bypass,
        CASE
            WHEN (n.nspname = ANY (ARRAY['core'::name, 'sales'::name, 'purchase'::name, 'inventory'::name, 'manufacturing'::name, 'hr'::name, 'finance'::name])) THEN 'BUSINESS'::text
            WHEN (n.nspname = ANY (ARRAY['auth'::name, 'vault'::name, 'storage'::name, 'realtime'::name, 'pg_catalog'::name, 'information_schema'::name])) THEN 'INTERNAL'::text
            ELSE 'NON_BUSINESS'::text
        END AS category
   FROM (pg_class c
     JOIN pg_namespace n ON ((n.oid = c.relnamespace)))
  WHERE (c.relkind = 'r'::"char")
  ORDER BY
        CASE
            WHEN (n.nspname = ANY (ARRAY['core'::name, 'sales'::name, 'purchase'::name, 'inventory'::name, 'manufacturing'::name, 'hr'::name, 'finance'::name])) THEN 'BUSINESS'::text
            WHEN (n.nspname = ANY (ARRAY['auth'::name, 'vault'::name, 'storage'::name, 'realtime'::name, 'pg_catalog'::name, 'information_schema'::name])) THEN 'INTERNAL'::text
            ELSE 'NON_BUSINESS'::text
        END, n.nspname, c.relname;


--
--

 SELECT customer_id,
    company_id,
    customer_code,
    customer_name,
    billing_address,
    shipping_address,
    payment_term,
    credit_limit,
    is_active,
    created_at
   FROM sales.customer;


--
-- Name: customer_address; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.customer_address (
    customer_address_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    address_type text NOT NULL,
    postal_code text,
    country_code text DEFAULT 'JP'::text NOT NULL,
    prefecture text,
    city text,
    address_line1 text NOT NULL,
    address_line2 text,
    is_default boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT customer_address_id,
    customer_id,
    address_type,
    postal_code,
    country_code,
    prefecture,
    city,
    address_line1,
    address_line2,
    is_default,
    created_at
   FROM sales.customer_address;


--
-- Name: customer_contact; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.customer_contact (
    customer_contact_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    contact_name text NOT NULL,
    department_name text,
    email text,
    phone text,
    mobile text,
    is_primary boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT customer_contact_id,
    customer_id,
    contact_name,
    department_name,
    email,
    phone,
    mobile,
    is_primary,
    is_active,
    created_at
   FROM sales.customer_contact;


--
-- Name: customer_payment_term; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.customer_payment_term (
    customer_payment_term_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    payment_term_id bigint NOT NULL,
    payment_method_code text,
    valid_from date DEFAULT CURRENT_DATE NOT NULL,
    valid_to date,
    is_active boolean DEFAULT true NOT NULL
);


--
--

 SELECT customer_payment_term_id,
    customer_id,
    payment_term_id,
    payment_method_code,
    valid_from,
    valid_to,
    is_active
   FROM sales.customer_payment_term;


--
--

 SELECT invoice_pdf_id,
    company_id,
    billing_id,
    file_path,
    created_at
   FROM sales.invoice_pdf;


--
-- Name: item; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.item (
    item_id uuid NOT NULL,
    item_code text NOT NULL,
    item_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT item_id,
    item_code,
    item_name
   FROM sales.item i;


--
--

 SELECT item_category_id,
    company_id,
    category_code,
    category_name,
    parent_category_id,
    category_level
   FROM sales.item_category;


--
-- Name: item_uom; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.item_uom (
    item_uom_id bigint NOT NULL,
    item_id uuid NOT NULL,
    uom text NOT NULL
);


--
--

 SELECT item_id,
    uom
   FROM sales.item_uom u;


--
-- Name: order_detail; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.order_detail (
    order_detail_id bigint NOT NULL,
    order_id bigint NOT NULL,
    item_id uuid NOT NULL,
    ordered_qty numeric NOT NULL,
    shipped_qty numeric DEFAULT 0,
    shipping_status text
);


--
--

 SELECT order_detail_id,
    order_id,
    item_id,
    ordered_qty,
    shipped_qty,
    shipping_status
   FROM sales.order_detail d;


--
--

 SELECT order_detail_id,
    order_id,
    item_id,
    ordered_qty,
    shipped_qty,
    shipping_status


--
-- Name: v_order_header_read; Type: VIEW; Schema: sales; Owner: -
--

CREATE VIEW sales.v_order_header_read WITH (security_barrier='true') AS
 SELECT order_id,
    company_id,
    order_no,
    customer_id,
    order_date,
    status_code,
    remarks,
    created_by,
    created_at
   FROM sales.order_header oh
  WHERE (company_id = public.my_company_id());


--
--

 SELECT order_id,
    company_id,
    order_no,
    customer_id,
    order_date,
    status_code,
    remarks,
    created_by,
    created_at
   FROM sales.v_order_header_read
  ORDER BY created_at DESC;


--
--

    company_id,
    quotation_no,
    customer_id,
    quotation_date,
    status_code,
    created_by,
    created_at


--
-- Name: v_stock_out_of_stock_alert; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_stock_out_of_stock_alert AS
 SELECT company_id,
    item_id,
    stock_qty,
        CASE
            WHEN (stock_qty <= (0)::numeric) THEN 'out_of_stock'::text
            ELSE 'normal'::text
        END AS shortage_status
   FROM analytics.v_stock_balance sb;


--
-- Name: yield_metric; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.yield_metric AS
 SELECT yield_metric_id,
    company_id,
    process_id,
    metric_date,
    yield_rate
   FROM manufacturing.yield_metric;


--
-- Name: purchase_invoice_detail; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_invoice_detail (
    purchase_invoice_detail_id bigint NOT NULL,
    invoice_id bigint NOT NULL,
    line_no integer NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    amount numeric
);


--
-- Name: purchase_invoice_detail_purchase_invoice_detail_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_invoice_detail_purchase_invoice_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_invoice_detail_purchase_invoice_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_invoice_detail_purchase_invoice_detail_id_seq OWNED BY purchase.purchase_invoice_detail.purchase_invoice_detail_id;


--
-- Name: purchase_invoice_purchase_invoice_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_invoice_purchase_invoice_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_invoice_purchase_invoice_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_invoice_purchase_invoice_id_seq OWNED BY purchase.purchase_invoice.purchase_invoice_id;


--
-- Name: purchase_order_detail; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_order_detail (
    purchase_order_detail_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    expected_date date NOT NULL,
    expected_qty numeric NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT purchase_order_detail_expected_qty_check CHECK ((expected_qty > (0)::numeric))
);


--
-- Name: TABLE purchase_order_detail; Type: COMMENT; Schema: purchase; Owner: -
--

COMMENT ON TABLE purchase.purchase_order_detail IS '購買の入荷予定（事実のみ・残高判断なし）';


--
-- Name: purchase_order_header_purchase_order_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_order_header_purchase_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_order_header_purchase_order_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_order_header_purchase_order_id_seq OWNED BY purchase.purchase_order_header.purchase_order_id;


--
-- Name: purchase_quotation_detail; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_quotation_detail (
    purchase_quotation_detail_id bigint NOT NULL,
    quotation_id bigint NOT NULL,
    line_no integer NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    unit_price numeric
);


--
-- Name: purchase_quotation_detail_purchase_quotation_detail_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_quotation_detail_purchase_quotation_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_quotation_detail_purchase_quotation_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_quotation_detail_purchase_quotation_detail_id_seq OWNED BY purchase.purchase_quotation_detail.purchase_quotation_detail_id;


--
-- Name: purchase_quotation_purchase_quotation_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_quotation_purchase_quotation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_quotation_purchase_quotation_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_quotation_purchase_quotation_id_seq OWNED BY purchase.purchase_quotation.purchase_quotation_id;


--
-- Name: purchase_receipt_receipt_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_receipt_receipt_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_receipt_receipt_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_receipt_receipt_id_seq OWNED BY purchase.purchase_receipt.receipt_id;


--
-- Name: purchase_requisition_detail; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.purchase_requisition_detail (
    purchase_requisition_detail_id bigint NOT NULL,
    requisition_id bigint NOT NULL,
    line_no integer NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    required_date date
);


--
-- Name: purchase_requisition_detail_purchase_requisition_detail_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_requisition_detail_purchase_requisition_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_requisition_detail_purchase_requisition_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_requisition_detail_purchase_requisition_detail_id_seq OWNED BY purchase.purchase_requisition_detail.purchase_requisition_detail_id;


--
-- Name: purchase_requisition_purchase_requisition_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_requisition_purchase_requisition_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_requisition_purchase_requisition_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_requisition_purchase_requisition_id_seq OWNED BY purchase.purchase_requisition.purchase_requisition_id;


--
-- Name: purchase_three_way_match_purchase_three_way_match_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.purchase_three_way_match_purchase_three_way_match_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: purchase_three_way_match_purchase_three_way_match_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.purchase_three_way_match_purchase_three_way_match_id_seq OWNED BY purchase.purchase_three_way_match.purchase_three_way_match_id;


--
-- Name: supplier_address_supplier_address_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.supplier_address_supplier_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_address_supplier_address_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.supplier_address_supplier_address_id_seq OWNED BY purchase.supplier_address.supplier_address_id;


--
-- Name: supplier_contact_supplier_contact_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.supplier_contact_supplier_contact_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_contact_supplier_contact_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.supplier_contact_supplier_contact_id_seq OWNED BY purchase.supplier_contact.supplier_contact_id;


--
-- Name: supplier_item_price; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.supplier_item_price (
    supplier_item_price_id bigint NOT NULL,
    supplier_id bigint NOT NULL,
    item_id uuid NOT NULL,
    price numeric NOT NULL
);


--
-- Name: supplier_item_price_supplier_item_price_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.supplier_item_price_supplier_item_price_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_item_price_supplier_item_price_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.supplier_item_price_supplier_item_price_id_seq OWNED BY purchase.supplier_item_price.supplier_item_price_id;


--
-- Name: supplier_master_supplier_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.supplier_master_supplier_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_master_supplier_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.supplier_master_supplier_id_seq OWNED BY purchase.supplier_master.supplier_id;


--
-- Name: supplier_payment_term_supplier_payment_term_id_seq; Type: SEQUENCE; Schema: purchase; Owner: -
--

CREATE SEQUENCE purchase.supplier_payment_term_supplier_payment_term_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: supplier_payment_term_supplier_payment_term_id_seq; Type: SEQUENCE OWNED BY; Schema: purchase; Owner: -
--

ALTER SEQUENCE purchase.supplier_payment_term_supplier_payment_term_id_seq OWNED BY purchase.supplier_payment_term.supplier_payment_term_id;


--
-- Name: system_control; Type: TABLE; Schema: purchase; Owner: -
--

CREATE TABLE purchase.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_change_history; Type: VIEW; Schema: purchase; Owner: -
--

CREATE VIEW purchase.v_change_history AS
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
  WHERE (entity_type ~~ 'purchase.%'::text);


--
-- Name: v_purchase_invoice_detail; Type: VIEW; Schema: purchase; Owner: -
--

CREATE VIEW purchase.v_purchase_invoice_detail AS
 SELECT purchase_invoice_detail_id,
    invoice_id,
    line_no,
    item_id,
    qty,
    amount
   FROM purchase.purchase_invoice_detail id;


--
-- Name: v_purchase_order_detail; Type: VIEW; Schema: purchase; Owner: -
--

CREATE VIEW purchase.v_purchase_order_detail AS
 SELECT purchase_order_detail_id,
    company_id,
    item_id,
    expected_date,
    expected_qty,
    created_at
   FROM purchase.purchase_order_detail
  ORDER BY expected_date;


--
-- Name: VIEW v_purchase_order_detail; Type: COMMENT; Schema: purchase; Owner: -
--

COMMENT ON VIEW purchase.v_purchase_order_detail IS '入荷予定一覧（READ ONLY）';


--
-- Name: v_supplier_item_price; Type: VIEW; Schema: purchase; Owner: -
--

CREATE VIEW purchase.v_supplier_item_price AS
 SELECT supplier_item_price_id,
    supplier_id,
    item_id,
    price
   FROM purchase.supplier_item_price sp;


--
-- Name: billing_detail_billing_detail_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.billing_detail_billing_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: billing_detail_billing_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.billing_detail_billing_detail_id_seq OWNED BY sales.billing_detail.billing_detail_id;


--
-- Name: billing_header_billing_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.billing_header_billing_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: billing_header_billing_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.billing_header_billing_id_seq OWNED BY sales.billing_header.billing_id;


--
-- Name: customer_address_customer_address_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.customer_address_customer_address_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_address_customer_address_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.customer_address_customer_address_id_seq OWNED BY sales.customer_address.customer_address_id;


--
-- Name: customer_contact_customer_contact_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.customer_contact_customer_contact_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_contact_customer_contact_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.customer_contact_customer_contact_id_seq OWNED BY sales.customer_contact.customer_contact_id;


--
-- Name: customer_customer_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.customer_customer_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_customer_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.customer_customer_id_seq OWNED BY sales.customer.customer_id;


--
-- Name: customer_payment_term_customer_payment_term_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.customer_payment_term_customer_payment_term_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customer_payment_term_customer_payment_term_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.customer_payment_term_customer_payment_term_id_seq OWNED BY sales.customer_payment_term.customer_payment_term_id;


--
-- Name: invoice_pdf_invoice_pdf_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.invoice_pdf_invoice_pdf_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: invoice_pdf_invoice_pdf_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.invoice_pdf_invoice_pdf_id_seq OWNED BY sales.invoice_pdf.invoice_pdf_id;


--
-- Name: item_category_item_category_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.item_category_item_category_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: item_category_item_category_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.item_category_item_category_id_seq OWNED BY sales.item_category.item_category_id;


--
-- Name: item_price_master; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.item_price_master (
    item_price_master_id bigint NOT NULL,
    item_id uuid NOT NULL,
    price numeric NOT NULL,
    effective_from date
);


--
-- Name: item_price_master_item_price_master_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.item_price_master_item_price_master_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: item_price_master_item_price_master_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.item_price_master_item_price_master_id_seq OWNED BY sales.item_price_master.item_price_master_id;


--
-- Name: item_uom_item_uom_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.item_uom_item_uom_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: item_uom_item_uom_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.item_uom_item_uom_id_seq OWNED BY sales.item_uom.item_uom_id;


--
-- Name: order_detail_order_detail_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.order_detail_order_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_detail_order_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.order_detail_order_detail_id_seq OWNED BY sales.order_detail.order_detail_id;


--
-- Name: order_header_order_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.order_header_order_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: order_header_order_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.order_header_order_id_seq OWNED BY sales.order_header.order_id;


--
-- Name: price_history; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.price_history (
    price_history_id uuid NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    price numeric(12,2) NOT NULL,
    effective_date date NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: quotation_order_link; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.quotation_order_link (
    quotation_order_link_id bigint NOT NULL,
    company_id uuid NOT NULL,
    quotation_id bigint NOT NULL,
    order_id bigint NOT NULL,
    converted_by uuid,
    converted_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: quotation_order_link_quotation_order_link_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.quotation_order_link_quotation_order_link_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quotation_order_link_quotation_order_link_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.quotation_order_link_quotation_order_link_id_seq OWNED BY sales.quotation_order_link.quotation_order_link_id;


--
-- Name: return_detail; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.return_detail (
    return_detail_id bigint NOT NULL,
    return_id bigint NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL
);


--
-- Name: return_detail_return_detail_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.return_detail_return_detail_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: return_detail_return_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.return_detail_return_detail_id_seq OWNED BY sales.return_detail.return_detail_id;


--
-- Name: return_header_return_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.return_header_return_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: return_header_return_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.return_header_return_id_seq OWNED BY sales.return_header.return_id;


--
-- Name: sale_event; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.sale_event (
    sale_event_id uuid NOT NULL,
    company_id uuid NOT NULL,
    item_id uuid NOT NULL,
    sale_event_type text NOT NULL,
    event_date timestamp with time zone NOT NULL,
    reason text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    quotation_id bigint NOT NULL,
    line_no integer NOT NULL,
    item_id uuid NOT NULL,
    qty numeric NOT NULL,
    unit_price numeric
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
-- Name: shipping_header_shipping_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.shipping_header_shipping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipping_header_shipping_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.shipping_header_shipping_id_seq OWNED BY sales.shipping_header.shipping_id;


--
-- Name: shipping_revision; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.shipping_revision (
    shipping_revision_id bigint NOT NULL,
    company_id uuid NOT NULL,
    shipping_id bigint NOT NULL,
    revision_no integer NOT NULL,
    before_qty numeric NOT NULL,
    after_qty numeric NOT NULL,
    before_unit_price numeric NOT NULL,
    after_unit_price numeric NOT NULL,
    reason text NOT NULL,
    revised_by uuid,
    revised_at timestamp with time zone DEFAULT now() NOT NULL,
    approved_by uuid,
    approved_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: shipping_revision_shipping_revision_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
--

CREATE SEQUENCE sales.shipping_revision_shipping_revision_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: shipping_revision_shipping_revision_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
--

ALTER SEQUENCE sales.shipping_revision_shipping_revision_id_seq OWNED BY sales.shipping_revision.shipping_revision_id;


--
-- Name: system_control; Type: TABLE; Schema: sales; Owner: -
--

CREATE TABLE sales.system_control (
    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: v_change_history; Type: VIEW; Schema: sales; Owner: -
--

CREATE VIEW sales.v_change_history AS
    company_id,
    entity_type,
    entity_id,
    action,
    action_category,
    detail,
    performed_by,
    performed_at
  WHERE (entity_type ~~ 'sales.%'::text);


--
-- Name: v_order_detail_shipping_status; Type: VIEW; Schema: sales; Owner: -
--

CREATE VIEW sales.v_order_detail_shipping_status AS
 SELECT order_detail_id,
    order_id,
    item_id,
    ordered_qty,
    shipped_qty,
    shipping_status
   FROM sales.order_detail d;


--
--

 SELECT return_detail_id,
    return_id,
    item_id,
    qty
   FROM sales.return_detail r;


--
-- Name: confirmed_event; Type: TABLE; Schema: shipping; Owner: -
--

CREATE TABLE shipping.confirmed_event (
    confirmed_event_id uuid DEFAULT gen_random_uuid() NOT NULL,
    company_id uuid NOT NULL,
    approval_request_id uuid NOT NULL,
    order_id bigint,
    item_id uuid,
    quantity numeric,
    confirmed_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: item_register_buffer; Type: TABLE; Schema: staging; Owner: -
--

CREATE TABLE staging.item_register_buffer (
    item_id uuid NOT NULL,
    company_id uuid NOT NULL,
    item_name text NOT NULL,
    item_type text NOT NULL,
    item_class text NOT NULL,
    category_l text,
    category_m text,
    category_s text,
    uom_id text NOT NULL,
    content_name text,
    loaded_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: item_status_buffer; Type: TABLE; Schema: staging; Owner: -
--

CREATE TABLE staging.item_status_buffer (
    item_id uuid NOT NULL,
    company_id uuid NOT NULL,
    target_status text NOT NULL,
    loaded_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT item_status_buffer_target_status_check CHECK ((target_status = ANY (ARRAY['active'::text, 'inactive'::text])))
);


--
-- Name: price_revision_buffer; Type: TABLE; Schema: staging; Owner: -
--

CREATE TABLE staging.price_revision_buffer (
    item_id uuid NOT NULL,
    company_id uuid NOT NULL,
    new_price numeric(12,2) NOT NULL,
    effective_date date NOT NULL,
    loaded_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: action_approval_map; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.action_approval_map (
    action_code text NOT NULL,
    function_code text NOT NULL,
    approval_flow_code text NOT NULL
);


--
-- Name: ai_agent; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.ai_agent (
    agent_code text NOT NULL,
    agent_name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: ai_signal; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.ai_signal (
    signal_id bigint NOT NULL,
    signal_type text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ai_signal_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'DONE'::text, 'FAILED'::text])))
);


--
-- Name: ai_signal_signal_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.ai_signal_signal_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_signal_signal_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.ai_signal_signal_id_seq OWNED BY system.ai_signal.signal_id;


--
-- Name: ai_task; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.ai_task (
    task_id bigint NOT NULL,
    agent_code text NOT NULL,
    task_type text NOT NULL,
    input_json jsonb DEFAULT '{}'::jsonb NOT NULL,
    priority integer DEFAULT 100 NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    requested_by uuid,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    started_at timestamp with time zone,
    completed_at timestamp with time zone,
    result_json jsonb,
    error_text text,
    CONSTRAINT ai_task_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'RUNNING'::text, 'DONE'::text, 'FAILED'::text, 'CANCELLED'::text])))
);


--
-- Name: ai_task_run; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.ai_task_run (
    run_id bigint NOT NULL,
    task_id bigint NOT NULL,
    run_status text NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT ai_task_run_run_status_check CHECK ((run_status = ANY (ARRAY['START'::text, 'DONE'::text, 'FAIL'::text])))
);


--
-- Name: ai_task_run_run_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.ai_task_run_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_task_run_run_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.ai_task_run_run_id_seq OWNED BY system.ai_task_run.run_id;


--
-- Name: ai_task_task_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.ai_task_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: ai_task_task_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.ai_task_task_id_seq OWNED BY system.ai_task.task_id;


--
-- Name: approval_action_log; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_action_log (
    approval_action_id bigint NOT NULL,
    approval_request_id bigint,
    step_no integer NOT NULL,
    action text NOT NULL,
    action_by uuid,
    action_at timestamp with time zone DEFAULT now() NOT NULL,
    comment text,
    CONSTRAINT approval_action_log_action_check CHECK ((action = ANY (ARRAY['APPROVE'::text, 'REJECT'::text, 'RETURN'::text])))
);


--
-- Name: approval_action_log_approval_action_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.approval_action_log_approval_action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: approval_action_log_approval_action_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.approval_action_log_approval_action_id_seq OWNED BY system.approval_action_log.approval_action_id;


--
-- Name: approval_exec_map; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_exec_map (
    approval_flow_code text NOT NULL,
    command_code text NOT NULL,
    worker_tag text
);


--
-- Name: approval_finalize_rule; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_finalize_rule (
    function_code text NOT NULL,
    finalize_status text NOT NULL
);


--
-- Name: approval_flow_def; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_flow_def (
    approval_flow_code text NOT NULL,
    module_code text NOT NULL,
    function_code text NOT NULL,
    flow_name text NOT NULL,
    allow_direct boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: approval_request; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_request (
    approval_request_id bigint NOT NULL,
    approval_flow_code text NOT NULL,
    function_code text NOT NULL,
    business_table text NOT NULL,
    business_id bigint NOT NULL,
    current_step integer DEFAULT 1 NOT NULL,
    approval_status text NOT NULL,
    requested_by uuid,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    approved_at timestamp with time zone,
    CONSTRAINT approval_request_approval_status_check CHECK ((approval_status = ANY (ARRAY['REQUESTED'::text, 'APPROVED'::text, 'REJECTED'::text])))
);


--
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.approval_request_approval_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.approval_request_approval_request_id_seq OWNED BY system.approval_request.approval_request_id;


--
-- Name: approval_step_def; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.approval_step_def (
    approval_flow_code text NOT NULL,
    step_no integer NOT NULL,
    step_name text NOT NULL
);


--
-- Name: business_finalize_event; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.business_finalize_event (
    function_code text NOT NULL,
    requires_approval boolean NOT NULL,
    generates_document boolean NOT NULL,
    sends_document boolean NOT NULL
);


--
-- Name: business_ops_map; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.business_ops_map (
    function_code text NOT NULL,
    document_type_code text NOT NULL,
    generate_pdf boolean DEFAULT true NOT NULL,
    auto_send boolean DEFAULT true NOT NULL
);


--
-- Name: db_session; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.db_session (
    session_id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    client_info text,
    started_by uuid,
    ended_by uuid
);


--
-- Name: exec_command; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.exec_command (
    command_code text NOT NULL,
    description text DEFAULT ''::text NOT NULL,
    command_text text NOT NULL,
    run_as text DEFAULT 'termux'::text NOT NULL,
    requires_approval boolean DEFAULT true NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_by uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    command_kind text DEFAULT 'SHELL'::text NOT NULL,
    template_vars jsonb DEFAULT '{}'::jsonb NOT NULL,
    CONSTRAINT exec_command_command_kind_check CHECK ((command_kind = ANY (ARRAY['SHELL'::text, 'SQL'::text, 'PYTHON'::text, 'HTTP'::text, 'INTERNAL'::text])))
);


--
-- Name: exec_run_request; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.exec_run_request (
    request_id bigint NOT NULL,
    command_code text NOT NULL,
    args_json jsonb DEFAULT '{}'::jsonb NOT NULL,
    priority integer DEFAULT 100 NOT NULL,
    status text DEFAULT 'PENDING'::text NOT NULL,
    requested_by uuid,
    requested_at timestamp with time zone DEFAULT now() NOT NULL,
    picked_by uuid,
    picked_at timestamp with time zone,
    completed_at timestamp with time zone,
    exit_code integer,
    stdout_text text,
    stderr_text text,
    rendered_command text,
    worker_tag text,
    CONSTRAINT exec_run_request_status_check CHECK ((status = ANY (ARRAY['PENDING'::text, 'RUNNING'::text, 'DONE'::text, 'FAILED'::text, 'CANCELLED'::text])))
);


--
-- Name: exec_run_request_request_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.exec_run_request_request_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: exec_run_request_request_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.exec_run_request_request_id_seq OWNED BY system.exec_run_request.request_id;


--
-- Name: function_def; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.function_def (
    function_code text NOT NULL,
    module_code text NOT NULL,
    function_name text NOT NULL,
    requires_approval boolean DEFAULT true NOT NULL,
    allow_direct boolean DEFAULT false NOT NULL
);


--
-- Name: loop_autotune_rule; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.loop_autotune_rule (
    rule_id bigint NOT NULL,
    loop_code text NOT NULL,
    fail_ratio_threshold numeric DEFAULT 0.20 NOT NULL,
    interval_min_sec integer DEFAULT 10 NOT NULL,
    interval_max_sec integer DEFAULT 600 NOT NULL,
    step_up_sec integer DEFAULT 10 NOT NULL,
    step_down_sec integer DEFAULT 5 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: loop_autotune_rule_rule_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.loop_autotune_rule_rule_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loop_autotune_rule_rule_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.loop_autotune_rule_rule_id_seq OWNED BY system.loop_autotune_rule.rule_id;


--
-- Name: loop_config; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.loop_config (
    loop_code text NOT NULL,
    command_code text NOT NULL,
    interval_sec integer DEFAULT 60 NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    jitter_sec integer DEFAULT 0 NOT NULL,
    last_run_at timestamp with time zone,
    next_run_at timestamp with time zone,
    note text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: loop_sla_stat; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.loop_sla_stat (
    stat_id bigint NOT NULL,
    loop_code text NOT NULL,
    window_start timestamp with time zone NOT NULL,
    window_end timestamp with time zone NOT NULL,
    tick_count integer NOT NULL,
    fail_count integer NOT NULL,
    computed_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: loop_sla_stat_stat_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.loop_sla_stat_stat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loop_sla_stat_stat_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.loop_sla_stat_stat_id_seq OWNED BY system.loop_sla_stat.stat_id;


--
-- Name: loop_tick_log; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.loop_tick_log (
    tick_id bigint NOT NULL,
    loop_code text NOT NULL,
    tick_status text NOT NULL,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT loop_tick_log_tick_status_check CHECK ((tick_status = ANY (ARRAY['START'::text, 'DONE'::text, 'SKIP'::text, 'FAIL'::text])))
);


--
-- Name: loop_tick_log_tick_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.loop_tick_log_tick_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: loop_tick_log_tick_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.loop_tick_log_tick_id_seq OWNED BY system.loop_tick_log.tick_id;


--
-- Name: module_def; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.module_def (
    module_code text NOT NULL,
    module_name text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: notification_endpoint; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.notification_endpoint (
    endpoint_code text NOT NULL,
    channel_type text NOT NULL,
    destination text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT notification_endpoint_channel_type_check CHECK ((channel_type = ANY (ARRAY['WEBHOOK'::text, 'SLACK'::text, 'LINE'::text])))
);


--
-- Name: notification_subscription; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.notification_subscription (
    event_type text NOT NULL,
    endpoint_code text NOT NULL,
    is_active boolean DEFAULT true NOT NULL
);


--
-- Name: operation_log; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.operation_log (
    operation_log_id bigint NOT NULL,
    session_id uuid,
    module_code text NOT NULL,
    function_code text NOT NULL,
    screen_code text,
    operation_type text NOT NULL,
    target_table text,
    target_id text,
    operation_status text NOT NULL,
    operated_by uuid,
    operated_at timestamp with time zone DEFAULT now() NOT NULL,
    error_message text,
    CONSTRAINT operation_log_operation_status_check CHECK ((operation_status = ANY (ARRAY['SUCCESS'::text, 'FAILED'::text])))
);


--
-- Name: operation_log_operation_log_id_seq; Type: SEQUENCE; Schema: system; Owner: -
--

CREATE SEQUENCE system.operation_log_operation_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: operation_log_operation_log_id_seq; Type: SEQUENCE OWNED BY; Schema: system; Owner: -
--

ALTER SEQUENCE system.operation_log_operation_log_id_seq OWNED BY system.operation_log.operation_log_id;


--
-- Name: operation_type_def; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.operation_type_def (
    operation_type text NOT NULL,
    operation_name text NOT NULL
);


--
--

    is_active boolean DEFAULT true NOT NULL
);


--
--

    screen_code text NOT NULL,
    can_view boolean DEFAULT false NOT NULL,
    can_edit boolean DEFAULT false NOT NULL,
    can_approve boolean DEFAULT false NOT NULL,
    can_final boolean DEFAULT false NOT NULL
);


--
-- Name: runtime_killswitch; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.runtime_killswitch (
    key text NOT NULL,
    is_enabled boolean DEFAULT false NOT NULL,
    reason text,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: screen_action_map; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.screen_action_map (
    screen_code text NOT NULL,
    action_code text NOT NULL,
    target_table text NOT NULL,
    requires_confirmation boolean DEFAULT true NOT NULL,
    requires_approval boolean DEFAULT true NOT NULL
);


--
-- Name: screen_master; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.screen_master (
    screen_code text NOT NULL,
    module_code text NOT NULL,
    function_code text NOT NULL,
    screen_name text NOT NULL,
    screen_type text NOT NULL,
    sort_order integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: screen_rule; Type: TABLE; Schema: system; Owner: -
--

CREATE TABLE system.screen_rule (
    screen_type text NOT NULL,
    sort_order integer NOT NULL
);


--
-- Name: v_business_ops_pipeline; Type: VIEW; Schema: system; Owner: -
--

CREATE VIEW system.v_business_ops_pipeline AS
 SELECT b.function_code,
    b.generates_document,
    b.sends_document,
    o.document_type_code,
    o.generate_pdf,
    o.auto_send
   FROM (system.business_finalize_event b
     LEFT JOIN system.business_ops_map o ON ((b.function_code = o.function_code)));


--
-- Name: v_business_ops_ready; Type: VIEW; Schema: system; Owner: -
--

CREATE VIEW system.v_business_ops_ready AS
 SELECT b.function_code,
    b.document_type_code,
    d.document_type_name,
    b.generate_pdf,
    b.auto_send
   FROM (system.business_ops_map b
     JOIN ops.document_type_master d ON ((d.document_type_code = b.document_type_code)));


--
-- Name: v_exec_commands; Type: VIEW; Schema: system; Owner: -
--

CREATE VIEW system.v_exec_commands AS
 SELECT command_code,
    description,
    run_as,
    requires_approval,
    is_active,
    updated_at
   FROM system.exec_command c;


--
-- Name: v_exec_run_recent; Type: VIEW; Schema: system; Owner: -
--

CREATE VIEW system.v_exec_run_recent AS
 SELECT request_id,
    command_code,
    status,
    priority,
    requested_at,
    picked_at,
    completed_at,
    exit_code,
    "left"(COALESCE(stdout_text, ''::text), 200) AS stdout_head,
    "left"(COALESCE(stderr_text, ''::text), 200) AS stderr_head
   FROM system.exec_run_request r
  ORDER BY requested_at DESC;


--
-- Name: v_loop_configs; Type: VIEW; Schema: system; Owner: -
--

CREATE VIEW system.v_loop_configs AS
 SELECT loop_code,
    command_code,
    interval_sec,
    jitter_sec,
    is_enabled,
    last_run_at,
    next_run_at,
    updated_at
   FROM system.loop_config lc;


--
--

 SELECT o.operated_at,
    o.module_code,
    o.function_code,
    s.screen_name,
    o.operation_type,
    o.target_table,
    o.target_id,
    o.operation_status,
    o.error_message,
    o.operated_by
   FROM ((system.operation_log o
     LEFT JOIN system.screen_master s ON ((s.screen_code = o.screen_code)))
  ORDER BY o.operated_at DESC;


--
--

    company_id uuid NOT NULL,
    license_code text NOT NULL,
    is_enabled boolean DEFAULT true NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

    license_code text NOT NULL,
    description text NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    company_id uuid
);


--
--

    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
--



--
--

    control_key text NOT NULL,
    control_value text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
--

 SELECT approval_request_id,
    company_id,
    request_type,
    title,
    body,
    status,
    requested_by,
    approved_by,
    decided_at,
    decision_note,
    ref_schema,
    ref_entity,
    ref_id,
    detail,
    created_at
  WHERE (status = 'pending'::text)
  ORDER BY created_at;


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: paper_send_fee_journal journal_id; Type: DEFAULT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.paper_send_fee_journal ALTER COLUMN journal_id SET DEFAULT nextval('accounting.paper_send_fee_journal_journal_id_seq'::regclass);


--
-- Name: ai_eval_event eval_event_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_eval_event ALTER COLUMN eval_event_id SET DEFAULT nextval('ai.ai_eval_event_eval_event_id_seq'::regclass);


--
-- Name: ai_notification_event notification_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_notification_event ALTER COLUMN notification_id SET DEFAULT nextval('ai.ai_notification_event_notification_id_seq'::regclass);


--
-- Name: ai_policy_set policy_set_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_policy_set ALTER COLUMN policy_set_id SET DEFAULT nextval('ai.ai_policy_set_policy_set_id_seq'::regclass);


--
-- Name: eval_result eval_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.eval_result ALTER COLUMN eval_id SET DEFAULT nextval('ai.eval_result_eval_id_seq'::regclass);


--
-- Name: feedback feedback_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.feedback ALTER COLUMN feedback_id SET DEFAULT nextval('ai.feedback_feedback_id_seq'::regclass);


--
-- Name: policy policy_id; Type: DEFAULT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.policy ALTER COLUMN policy_id SET DEFAULT nextval('ai.policy_policy_id_seq'::regclass);


--
-- Name: ai_event ai_event_id; Type: DEFAULT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_event ALTER COLUMN ai_event_id SET DEFAULT nextval('analytics.ai_event_ai_event_id_seq'::regclass);


--
-- Name: ai_job ai_job_id; Type: DEFAULT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_job ALTER COLUMN ai_job_id SET DEFAULT nextval('analytics.ai_job_ai_job_id_seq'::regclass);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: fact_metric fact_id; Type: DEFAULT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.fact_metric ALTER COLUMN fact_id SET DEFAULT nextval('analytics.fact_metric_fact_id_seq'::regclass);


--
-- Name: notification_queue notification_id; Type: DEFAULT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.notification_queue ALTER COLUMN notification_id SET DEFAULT nextval('analytics.notification_queue_notification_id_seq'::regclass);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: iso_clause iso_clause_id; Type: DEFAULT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_clause ALTER COLUMN iso_clause_id SET DEFAULT nextval('compliance.iso_clause_iso_clause_id_seq'::regclass);


--
-- Name: iso_standard iso_standard_id; Type: DEFAULT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_standard ALTER COLUMN iso_standard_id SET DEFAULT nextval('compliance.iso_standard_iso_standard_id_seq'::regclass);


--
--



--
-- Name: accounts account_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.accounts ALTER COLUMN account_id SET DEFAULT nextval('core.accounts_account_id_seq'::regclass);


--
-- Name: admin_user admin_user_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.admin_user ALTER COLUMN admin_user_id SET DEFAULT nextval('core.admin_user_admin_user_id_seq'::regclass);


--
--



--
--



--
--



--
-- Name: company_license company_license_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_license ALTER COLUMN company_license_id SET DEFAULT nextval('core.company_license_company_license_id_seq'::regclass);


--
--



--
-- Name: company_users company_user_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_users ALTER COLUMN company_user_id SET DEFAULT nextval('core.company_users_company_user_id_seq'::regclass);


--
-- Name: document_sequence sequence_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.document_sequence ALTER COLUMN sequence_id SET DEFAULT nextval('core.document_sequence_sequence_id_seq'::regclass);


--
-- Name: entity_attribute_def attribute_def_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_def ALTER COLUMN attribute_def_id SET DEFAULT nextval('core.entity_attribute_def_attribute_def_id_seq'::regclass);


--
-- Name: entity_attribute_value attribute_value_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_value ALTER COLUMN attribute_value_id SET DEFAULT nextval('core.entity_attribute_value_attribute_value_id_seq'::regclass);


--
-- Name: journal_entries journal_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_entries ALTER COLUMN journal_id SET DEFAULT nextval('core.journal_entries_journal_id_seq'::regclass);


--
-- Name: journal_lines journal_line_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_lines ALTER COLUMN journal_line_id SET DEFAULT nextval('core.journal_lines_journal_line_id_seq'::regclass);


--
-- Name: journal_source_link journal_source_link_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_source_link ALTER COLUMN journal_source_link_id SET DEFAULT nextval('core.journal_source_link_journal_source_link_id_seq'::regclass);


--
-- Name: login_history login_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.login_history ALTER COLUMN login_id SET DEFAULT nextval('core.login_history_login_id_seq'::regclass);


--
-- Name: payment_term payment_term_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.payment_term ALTER COLUMN payment_term_id SET DEFAULT nextval('core.payment_term_payment_term_id_seq'::regclass);


--
--



--
--



--
-- Name: posting_profile posting_profile_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile ALTER COLUMN posting_profile_id SET DEFAULT nextval('core.posting_profile_posting_profile_id_seq'::regclass);


--
-- Name: status_history status_history_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_history ALTER COLUMN status_history_id SET DEFAULT nextval('core.status_history_status_history_id_seq'::regclass);


--
-- Name: status_master status_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_master ALTER COLUMN status_id SET DEFAULT nextval('core.status_master_status_id_seq'::regclass);


--
-- Name: sync_queue sync_id; Type: DEFAULT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sync_queue ALTER COLUMN sync_id SET DEFAULT nextval('core.sync_queue_sync_id_seq'::regclass);


--
-- Name: bank_account bank_account_id; Type: DEFAULT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_account ALTER COLUMN bank_account_id SET DEFAULT nextval('finance.bank_account_bank_account_id_seq'::regclass);


--
-- Name: bank_statement_header bank_statement_id; Type: DEFAULT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_header ALTER COLUMN bank_statement_id SET DEFAULT nextval('finance.bank_statement_header_bank_statement_id_seq'::regclass);


--
-- Name: bank_statement_line bank_statement_line_id; Type: DEFAULT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_line ALTER COLUMN bank_statement_line_id SET DEFAULT nextval('finance.bank_statement_line_bank_statement_line_id_seq'::regclass);


--
-- Name: payment payment_id; Type: DEFAULT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment ALTER COLUMN payment_id SET DEFAULT nextval('finance.payment_payment_id_seq'::regclass);


--
-- Name: payment_allocation payment_allocation_id; Type: DEFAULT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment_allocation ALTER COLUMN payment_allocation_id SET DEFAULT nextval('finance.payment_allocation_payment_allocation_id_seq'::regclass);


--
-- Name: approval_request approval_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.approval_request ALTER COLUMN approval_id SET DEFAULT nextval('governance.approval_request_approval_id_seq'::regclass);


--
-- Name: business_rule business_rule_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule ALTER COLUMN business_rule_id SET DEFAULT nextval('governance.business_rule_business_rule_id_seq'::regclass);


--
-- Name: business_rule_action rule_action_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_action ALTER COLUMN rule_action_id SET DEFAULT nextval('governance.business_rule_action_rule_action_id_seq'::regclass);


--
-- Name: business_rule_condition rule_condition_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_condition ALTER COLUMN rule_condition_id SET DEFAULT nextval('governance.business_rule_condition_rule_condition_id_seq'::regclass);


--
-- Name: contract_header contract_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.contract_header ALTER COLUMN contract_id SET DEFAULT nextval('governance.contract_header_contract_id_seq'::regclass);


--
-- Name: contract_item_price contract_item_price_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.contract_item_price ALTER COLUMN contract_item_price_id SET DEFAULT nextval('governance.contract_item_price_contract_item_price_id_seq'::regclass);


--
-- Name: document_archive document_archive_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_archive ALTER COLUMN document_archive_id SET DEFAULT nextval('governance.document_archive_document_archive_id_seq'::regclass);


--
-- Name: document_category document_category_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_category ALTER COLUMN document_category_id SET DEFAULT nextval('governance.document_category_document_category_id_seq'::regclass);


--
-- Name: policy_change_queue policy_change_id; Type: DEFAULT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_change_queue ALTER COLUMN policy_change_id SET DEFAULT nextval('governance.policy_change_queue_policy_change_id_seq'::regclass);


--
-- Name: attendance_log attendance_log_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.attendance_log ALTER COLUMN attendance_log_id SET DEFAULT nextval('hr.attendance_log_attendance_log_id_seq'::regclass);


--
-- Name: employee employee_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee ALTER COLUMN employee_id SET DEFAULT nextval('hr.employee_employee_id_seq'::regclass);


--
-- Name: employment_contract employment_contract_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employment_contract ALTER COLUMN employment_contract_id SET DEFAULT nextval('hr.employment_contract_employment_contract_id_seq'::regclass);


--
-- Name: hr_department department_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_department ALTER COLUMN department_id SET DEFAULT nextval('hr.hr_department_department_id_seq'::regclass);


--
-- Name: hr_position position_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_position ALTER COLUMN position_id SET DEFAULT nextval('hr.hr_position_position_id_seq'::regclass);


--
-- Name: leave_request leave_request_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request ALTER COLUMN leave_request_id SET DEFAULT nextval('hr.leave_request_leave_request_id_seq'::regclass);


--
-- Name: payroll_run payroll_run_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_run ALTER COLUMN payroll_run_id SET DEFAULT nextval('hr.payroll_run_payroll_run_id_seq'::regclass);


--
-- Name: payroll_slip payroll_slip_id; Type: DEFAULT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_slip ALTER COLUMN payroll_slip_id SET DEFAULT nextval('hr.payroll_slip_payroll_slip_id_seq'::regclass);


--
-- Name: api_credential api_credential_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.api_credential ALTER COLUMN api_credential_id SET DEFAULT nextval('integration.api_credential_api_credential_id_seq'::regclass);


--
--



--
-- Name: external_system external_system_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.external_system ALTER COLUMN external_system_id SET DEFAULT nextval('integration.external_system_external_system_id_seq'::regclass);


--
-- Name: integration_job integration_job_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_job ALTER COLUMN integration_job_id SET DEFAULT nextval('integration.integration_job_integration_job_id_seq'::regclass);


--
-- Name: integration_log integration_log_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_log ALTER COLUMN integration_log_id SET DEFAULT nextval('integration.integration_log_integration_log_id_seq'::regclass);


--
-- Name: siem_delivery_queue delivery_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.siem_delivery_queue ALTER COLUMN delivery_id SET DEFAULT nextval('integration.siem_delivery_queue_delivery_id_seq'::regclass);


--
-- Name: siem_endpoint endpoint_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.siem_endpoint ALTER COLUMN endpoint_id SET DEFAULT nextval('integration.siem_endpoint_endpoint_id_seq'::regclass);


--
-- Name: webhook_endpoint webhook_id; Type: DEFAULT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.webhook_endpoint ALTER COLUMN webhook_id SET DEFAULT nextval('integration.webhook_endpoint_webhook_id_seq'::regclass);


--
-- Name: company_feature company_feature_id; Type: DEFAULT; Schema: licensing; Owner: -
--

ALTER TABLE ONLY licensing.company_feature ALTER COLUMN company_feature_id SET DEFAULT nextval('licensing.company_feature_company_feature_id_seq'::regclass);


--
-- Name: bom_detail bom_detail_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_detail ALTER COLUMN bom_detail_id SET DEFAULT nextval('manufacturing.bom_detail_bom_detail_id_seq'::regclass);


--
-- Name: bom_header bom_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_header ALTER COLUMN bom_id SET DEFAULT nextval('manufacturing.bom_header_bom_id_seq'::regclass);


--
-- Name: manufacturing_cost_snapshot manufacturing_cost_snapshot_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_cost_snapshot ALTER COLUMN manufacturing_cost_snapshot_id SET DEFAULT nextval('manufacturing.manufacturing_cost_snapshot_manufacturing_cost_snapshot_id_seq'::regclass);


--
-- Name: manufacturing_execution execution_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_execution ALTER COLUMN execution_id SET DEFAULT nextval('manufacturing.manufacturing_execution_execution_id_seq'::regclass);


--
-- Name: manufacturing_execution_detail manufacturing_execution_detail_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_execution_detail ALTER COLUMN manufacturing_execution_detail_id SET DEFAULT nextval('manufacturing.manufacturing_execution_detai_manufacturing_execution_detai_seq'::regclass);


--
-- Name: mps_plan mps_plan_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mps_plan ALTER COLUMN mps_plan_id SET DEFAULT nextval('manufacturing.mps_plan_mps_plan_id_seq'::regclass);


--
-- Name: mps_run mps_run_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mps_run ALTER COLUMN mps_run_id SET DEFAULT nextval('manufacturing.mps_run_mps_run_id_seq'::regclass);


--
-- Name: mrp_allocation mrp_allocation_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_allocation ALTER COLUMN mrp_allocation_id SET DEFAULT nextval('manufacturing.mrp_allocation_mrp_allocation_id_seq'::regclass);


--
-- Name: mrp_requirement mrp_requirement_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_requirement ALTER COLUMN mrp_requirement_id SET DEFAULT nextval('manufacturing.mrp_requirement_mrp_requirement_id_seq'::regclass);


--
-- Name: mrp_run mrp_run_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_run ALTER COLUMN mrp_run_id SET DEFAULT nextval('manufacturing.mrp_run_mrp_run_id_seq'::regclass);


--
-- Name: process_master process_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.process_master ALTER COLUMN process_id SET DEFAULT nextval('manufacturing.process_master_process_id_seq'::regclass);


--
-- Name: routing_header routing_header_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_header ALTER COLUMN routing_header_id SET DEFAULT nextval('manufacturing.routing_header_routing_header_id_seq'::regclass);


--
-- Name: routing_operation routing_operation_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_operation ALTER COLUMN routing_operation_id SET DEFAULT nextval('manufacturing.routing_operation_routing_operation_id_seq'::regclass);


--
-- Name: work_order work_order_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.work_order ALTER COLUMN work_order_id SET DEFAULT nextval('manufacturing.work_order_work_order_id_seq'::regclass);


--
-- Name: yield_metric yield_metric_id; Type: DEFAULT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.yield_metric ALTER COLUMN yield_metric_id SET DEFAULT nextval('manufacturing.yield_metric_yield_metric_id_seq'::regclass);


--
-- Name: asset asset_id; Type: DEFAULT; Schema: media; Owner: -
--

ALTER TABLE ONLY media.asset ALTER COLUMN asset_id SET DEFAULT nextval('media.asset_asset_id_seq'::regclass);


--
-- Name: ai_event ai_event_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_event ALTER COLUMN ai_event_id SET DEFAULT nextval('notify.ai_event_ai_event_id_seq'::regclass);


--
-- Name: ai_rule ai_rule_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_rule ALTER COLUMN ai_rule_id SET DEFAULT nextval('notify.ai_rule_ai_rule_id_seq'::regclass);


--
-- Name: approval_action_log action_log_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.approval_action_log ALTER COLUMN action_log_id SET DEFAULT nextval('notify.approval_action_log_action_log_id_seq'::regclass);


--
-- Name: approval_request approval_request_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.approval_request ALTER COLUMN approval_request_id SET DEFAULT nextval('notify.approval_request_approval_request_id_seq'::regclass);


--
--



--
-- Name: notification_log notification_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_log ALTER COLUMN notification_id SET DEFAULT nextval('notify.notification_log_notification_id_seq'::regclass);


--
-- Name: notification_route route_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_route ALTER COLUMN route_id SET DEFAULT nextval('notify.notification_route_route_id_seq'::regclass);


--
-- Name: notification_template template_id; Type: DEFAULT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_template ALTER COLUMN template_id SET DEFAULT nextval('notify.notification_template_template_id_seq'::regclass);


--
-- Name: alert alert_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.alert ALTER COLUMN alert_id SET DEFAULT nextval('ops.alert_alert_id_seq'::regclass);


--
-- Name: document_file document_file_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_file ALTER COLUMN document_file_id SET DEFAULT nextval('ops.document_file_document_file_id_seq'::regclass);


--
-- Name: document_send_history send_history_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_history ALTER COLUMN send_history_id SET DEFAULT nextval('ops.document_send_history_send_history_id_seq'::regclass);


--
-- Name: document_send_queue send_queue_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_queue ALTER COLUMN send_queue_id SET DEFAULT nextval('ops.document_send_queue_send_queue_id_seq'::regclass);


--
-- Name: healthcheck_log healthcheck_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.healthcheck_log ALTER COLUMN healthcheck_id SET DEFAULT nextval('ops.healthcheck_log_healthcheck_id_seq'::regclass);


--
-- Name: notification_outbox notification_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.notification_outbox ALTER COLUMN notification_id SET DEFAULT nextval('ops.notification_outbox_notification_id_seq'::regclass);


--
-- Name: notify_queue notify_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.notify_queue ALTER COLUMN notify_id SET DEFAULT nextval('ops.notify_queue_notify_id_seq'::regclass);


--
-- Name: ops_job_queue job_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_job_queue ALTER COLUMN job_id SET DEFAULT nextval('ops.ops_job_queue_job_id_seq'::regclass);


--
-- Name: pdf_generate_queue queue_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.pdf_generate_queue ALTER COLUMN queue_id SET DEFAULT nextval('ops.pdf_generate_queue_queue_id_seq'::regclass);


--
-- Name: run_log run_log_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.run_log ALTER COLUMN run_log_id SET DEFAULT nextval('ops.run_log_run_log_id_seq'::regclass);


--
-- Name: send_fee_master fee_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_fee_master ALTER COLUMN fee_id SET DEFAULT nextval('ops.send_fee_master_fee_id_seq'::regclass);


--
-- Name: sla_metric metric_id; Type: DEFAULT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.sla_metric ALTER COLUMN metric_id SET DEFAULT nextval('ops.sla_metric_metric_id_seq'::regclass);


--
-- Name: purchase_invoice purchase_invoice_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice ALTER COLUMN purchase_invoice_id SET DEFAULT nextval('purchase.purchase_invoice_purchase_invoice_id_seq'::regclass);


--
-- Name: purchase_invoice_detail purchase_invoice_detail_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice_detail ALTER COLUMN purchase_invoice_detail_id SET DEFAULT nextval('purchase.purchase_invoice_detail_purchase_invoice_detail_id_seq'::regclass);


--
-- Name: purchase_order_header purchase_order_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header ALTER COLUMN purchase_order_id SET DEFAULT nextval('purchase.purchase_order_header_purchase_order_id_seq'::regclass);


--
-- Name: purchase_quotation purchase_quotation_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation ALTER COLUMN purchase_quotation_id SET DEFAULT nextval('purchase.purchase_quotation_purchase_quotation_id_seq'::regclass);


--
-- Name: purchase_quotation_detail purchase_quotation_detail_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation_detail ALTER COLUMN purchase_quotation_detail_id SET DEFAULT nextval('purchase.purchase_quotation_detail_purchase_quotation_detail_id_seq'::regclass);


--
-- Name: purchase_receipt receipt_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_receipt ALTER COLUMN receipt_id SET DEFAULT nextval('purchase.purchase_receipt_receipt_id_seq'::regclass);


--
-- Name: purchase_requisition purchase_requisition_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition ALTER COLUMN purchase_requisition_id SET DEFAULT nextval('purchase.purchase_requisition_purchase_requisition_id_seq'::regclass);


--
-- Name: purchase_requisition_detail purchase_requisition_detail_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition_detail ALTER COLUMN purchase_requisition_detail_id SET DEFAULT nextval('purchase.purchase_requisition_detail_purchase_requisition_detail_id_seq'::regclass);


--
-- Name: purchase_three_way_match purchase_three_way_match_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_three_way_match ALTER COLUMN purchase_three_way_match_id SET DEFAULT nextval('purchase.purchase_three_way_match_purchase_three_way_match_id_seq'::regclass);


--
-- Name: supplier_address supplier_address_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_address ALTER COLUMN supplier_address_id SET DEFAULT nextval('purchase.supplier_address_supplier_address_id_seq'::regclass);


--
-- Name: supplier_contact supplier_contact_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_contact ALTER COLUMN supplier_contact_id SET DEFAULT nextval('purchase.supplier_contact_supplier_contact_id_seq'::regclass);


--
-- Name: supplier_item_price supplier_item_price_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_item_price ALTER COLUMN supplier_item_price_id SET DEFAULT nextval('purchase.supplier_item_price_supplier_item_price_id_seq'::regclass);


--
-- Name: supplier_master supplier_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_master ALTER COLUMN supplier_id SET DEFAULT nextval('purchase.supplier_master_supplier_id_seq'::regclass);


--
-- Name: supplier_payment_term supplier_payment_term_id; Type: DEFAULT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term ALTER COLUMN supplier_payment_term_id SET DEFAULT nextval('purchase.supplier_payment_term_supplier_payment_term_id_seq'::regclass);


--
-- Name: billing_detail billing_detail_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_detail ALTER COLUMN billing_detail_id SET DEFAULT nextval('sales.billing_detail_billing_detail_id_seq'::regclass);


--
-- Name: billing_header billing_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header ALTER COLUMN billing_id SET DEFAULT nextval('sales.billing_header_billing_id_seq'::regclass);


--
-- Name: customer customer_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer ALTER COLUMN customer_id SET DEFAULT nextval('sales.customer_customer_id_seq'::regclass);


--
-- Name: customer_address customer_address_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_address ALTER COLUMN customer_address_id SET DEFAULT nextval('sales.customer_address_customer_address_id_seq'::regclass);


--
-- Name: customer_contact customer_contact_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_contact ALTER COLUMN customer_contact_id SET DEFAULT nextval('sales.customer_contact_customer_contact_id_seq'::regclass);


--
-- Name: customer_payment_term customer_payment_term_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term ALTER COLUMN customer_payment_term_id SET DEFAULT nextval('sales.customer_payment_term_customer_payment_term_id_seq'::regclass);


--
-- Name: invoice_pdf invoice_pdf_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.invoice_pdf ALTER COLUMN invoice_pdf_id SET DEFAULT nextval('sales.invoice_pdf_invoice_pdf_id_seq'::regclass);


--
-- Name: item_category item_category_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_category ALTER COLUMN item_category_id SET DEFAULT nextval('sales.item_category_item_category_id_seq'::regclass);


--
-- Name: item_price_master item_price_master_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_price_master ALTER COLUMN item_price_master_id SET DEFAULT nextval('sales.item_price_master_item_price_master_id_seq'::regclass);


--
-- Name: item_uom item_uom_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_uom ALTER COLUMN item_uom_id SET DEFAULT nextval('sales.item_uom_item_uom_id_seq'::regclass);


--
-- Name: order_detail order_detail_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_detail ALTER COLUMN order_detail_id SET DEFAULT nextval('sales.order_detail_order_detail_id_seq'::regclass);


--
-- Name: order_header order_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header ALTER COLUMN order_id SET DEFAULT nextval('sales.order_header_order_id_seq'::regclass);


--
-- Name: quotation_order_link quotation_order_link_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.quotation_order_link ALTER COLUMN quotation_order_link_id SET DEFAULT nextval('sales.quotation_order_link_quotation_order_link_id_seq'::regclass);


--
-- Name: return_detail return_detail_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_detail ALTER COLUMN return_detail_id SET DEFAULT nextval('sales.return_detail_return_detail_id_seq'::regclass);


--
-- Name: return_header return_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header ALTER COLUMN return_id SET DEFAULT nextval('sales.return_header_return_id_seq'::regclass);


--
--



--
--



--
-- Name: shipping_header shipping_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header ALTER COLUMN shipping_id SET DEFAULT nextval('sales.shipping_header_shipping_id_seq'::regclass);


--
-- Name: shipping_revision shipping_revision_id; Type: DEFAULT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_revision ALTER COLUMN shipping_revision_id SET DEFAULT nextval('sales.shipping_revision_shipping_revision_id_seq'::regclass);


--
-- Name: ai_signal signal_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_signal ALTER COLUMN signal_id SET DEFAULT nextval('system.ai_signal_signal_id_seq'::regclass);


--
-- Name: ai_task task_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task ALTER COLUMN task_id SET DEFAULT nextval('system.ai_task_task_id_seq'::regclass);


--
-- Name: ai_task_run run_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task_run ALTER COLUMN run_id SET DEFAULT nextval('system.ai_task_run_run_id_seq'::regclass);


--
-- Name: approval_action_log approval_action_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_action_log ALTER COLUMN approval_action_id SET DEFAULT nextval('system.approval_action_log_approval_action_id_seq'::regclass);


--
-- Name: approval_request approval_request_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_request ALTER COLUMN approval_request_id SET DEFAULT nextval('system.approval_request_approval_request_id_seq'::regclass);


--
-- Name: exec_run_request request_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.exec_run_request ALTER COLUMN request_id SET DEFAULT nextval('system.exec_run_request_request_id_seq'::regclass);


--
-- Name: loop_autotune_rule rule_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_autotune_rule ALTER COLUMN rule_id SET DEFAULT nextval('system.loop_autotune_rule_rule_id_seq'::regclass);


--
-- Name: loop_sla_stat stat_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_sla_stat ALTER COLUMN stat_id SET DEFAULT nextval('system.loop_sla_stat_stat_id_seq'::regclass);


--
-- Name: loop_tick_log tick_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_tick_log ALTER COLUMN tick_id SET DEFAULT nextval('system.loop_tick_log_tick_id_seq'::regclass);


--
-- Name: operation_log operation_log_id; Type: DEFAULT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_log ALTER COLUMN operation_log_id SET DEFAULT nextval('system.operation_log_operation_log_id_seq'::regclass);


--
--



--
-- Name: account_dictionary account_dictionary_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.account_dictionary
    ADD CONSTRAINT account_dictionary_pkey PRIMARY KEY (account_dictionary_id);


--
--



--
-- Name: invoice_period invoice_period_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.invoice_period
    ADD CONSTRAINT invoice_period_pkey PRIMARY KEY (invoice_period_id);


--
-- Name: journal_candidate journal_candidate_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.journal_candidate
    ADD CONSTRAINT journal_candidate_pkey PRIMARY KEY (journal_candidate_id);


--
-- Name: journal_draft journal_draft_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.journal_draft
    ADD CONSTRAINT journal_draft_pkey PRIMARY KEY (journal_draft_id);


--
-- Name: paper_send_fee_journal paper_send_fee_journal_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.paper_send_fee_journal
    ADD CONSTRAINT paper_send_fee_journal_pkey PRIMARY KEY (journal_id);


--
-- Name: revenue_recognition_candidate revenue_recognition_candidate_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.revenue_recognition_candidate
    ADD CONSTRAINT revenue_recognition_candidate_pkey PRIMARY KEY (revenue_recognition_candidate_id);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: ai_agent ai_agent_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_agent
    ADD CONSTRAINT ai_agent_pkey PRIMARY KEY (company_id, ai_name);


--
-- Name: ai_agent_policy_binding ai_agent_policy_binding_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_agent_policy_binding
    ADD CONSTRAINT ai_agent_policy_binding_pkey PRIMARY KEY (company_id, ai_name, policy_set_id);


--
-- Name: ai_confidence_state ai_confidence_state_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_confidence_state
    ADD CONSTRAINT ai_confidence_state_pkey PRIMARY KEY (company_id, ai_name);


--
-- Name: ai_decision_log ai_decision_log_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_decision_log
    ADD CONSTRAINT ai_decision_log_pkey PRIMARY KEY (decision_id);


--
-- Name: ai_eval_event ai_eval_event_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_eval_event
    ADD CONSTRAINT ai_eval_event_pkey PRIMARY KEY (eval_event_id);


--
-- Name: ai_notification_event ai_notification_event_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_notification_event
    ADD CONSTRAINT ai_notification_event_pkey PRIMARY KEY (notification_id);


--
-- Name: ai_policy_set ai_policy_set_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_policy_set
    ADD CONSTRAINT ai_policy_set_pkey PRIMARY KEY (policy_set_id);


--
-- Name: ai_risk_state ai_risk_state_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_risk_state
    ADD CONSTRAINT ai_risk_state_pkey PRIMARY KEY (company_id, ai_name);


--
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.approval_request
    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_id);


--
-- Name: eval_result eval_result_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.eval_result
    ADD CONSTRAINT eval_result_pkey PRIMARY KEY (eval_id);


--
-- Name: feedback feedback_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.feedback
    ADD CONSTRAINT feedback_pkey PRIMARY KEY (feedback_id);


--
-- Name: notify_config notify_config_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.notify_config
    ADD CONSTRAINT notify_config_pkey PRIMARY KEY (key);


--
-- Name: policy policy_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.policy
    ADD CONSTRAINT policy_pkey PRIMARY KEY (policy_id);


--
-- Name: policy policy_policy_key_key; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.policy
    ADD CONSTRAINT policy_policy_key_key UNIQUE (policy_key);


--
-- Name: policy_state policy_state_pkey; Type: CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.policy_state
    ADD CONSTRAINT policy_state_pkey PRIMARY KEY (company_id, ai_name, reason);


--
--



--
-- Name: ai_event ai_event_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_event
    ADD CONSTRAINT ai_event_pkey PRIMARY KEY (ai_event_id);


--
-- Name: ai_insight_job ai_insight_job_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_insight_job
    ADD CONSTRAINT ai_insight_job_pkey PRIMARY KEY (job_id);


--
-- Name: ai_job ai_job_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_job
    ADD CONSTRAINT ai_job_pkey PRIMARY KEY (ai_job_id);


--
-- Name: ai_job_type_master ai_job_type_master_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_job_type_master
    ADD CONSTRAINT ai_job_type_master_pkey PRIMARY KEY (job_type);


--
-- Name: ai_kill_switch ai_kill_switch_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_kill_switch
    ADD CONSTRAINT ai_kill_switch_pkey PRIMARY KEY (scope);


--
-- Name: ai_module_manifest ai_module_manifest_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_module_manifest
    ADD CONSTRAINT ai_module_manifest_pkey PRIMARY KEY (module_name);


--
-- Name: ai_rate_limit ai_rate_limit_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.ai_rate_limit
    ADD CONSTRAINT ai_rate_limit_pkey PRIMARY KEY (job_type);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: fact_metric fact_metric_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.fact_metric
    ADD CONSTRAINT fact_metric_pkey PRIMARY KEY (fact_id);


--
-- Name: notification_queue notification_queue_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.notification_queue
    ADD CONSTRAINT notification_queue_pkey PRIMARY KEY (notification_id);


--
-- Name: sla_breach_event sla_breach_event_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.sla_breach_event
    ADD CONSTRAINT sla_breach_event_pkey PRIMARY KEY (breach_id);


--
-- Name: sla_definition sla_definition_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.sla_definition
    ADD CONSTRAINT sla_definition_pkey PRIMARY KEY (domain);


--
-- Name: sla_escalation_target sla_escalation_target_pkey; Type: CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.sla_escalation_target
    ADD CONSTRAINT sla_escalation_target_pkey PRIMARY KEY (domain);


--
-- Name: ai_improvement_proposal ai_improvement_proposal_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.ai_improvement_proposal
    ADD CONSTRAINT ai_improvement_proposal_pkey PRIMARY KEY (proposal_id);


--
-- Name: approver approver_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.approver
    ADD CONSTRAINT approver_pkey PRIMARY KEY (company_id, user_id);


--
-- Name: billing_customer billing_customer_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.billing_customer
    ADD CONSTRAINT billing_customer_pkey PRIMARY KEY (customer_code);


--
-- Name: billing_invoice billing_invoice_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.billing_invoice
    ADD CONSTRAINT billing_invoice_pkey PRIMARY KEY (invoice_id);


--
-- Name: billing_payment billing_payment_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.billing_payment
    ADD CONSTRAINT billing_payment_pkey PRIMARY KEY (payment_id);


--
-- Name: company_cost company_cost_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.company_cost
    ADD CONSTRAINT company_cost_pkey PRIMARY KEY (company_id);


--
-- Name: company_plan company_plan_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.company_plan
    ADD CONSTRAINT company_plan_pkey PRIMARY KEY (company_id);


--
-- Name: feature_flag feature_flag_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.feature_flag
    ADD CONSTRAINT feature_flag_pkey PRIMARY KEY (company_id, feature_key);


--
-- Name: invoice_delivery_log invoice_delivery_log_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.invoice_delivery_log
    ADD CONSTRAINT invoice_delivery_log_pkey PRIMARY KEY (delivery_id);


--
-- Name: jsox_control jsox_control_control_code_key; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.jsox_control
    ADD CONSTRAINT jsox_control_control_code_key UNIQUE (control_code);


--
-- Name: jsox_control jsox_control_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.jsox_control
    ADD CONSTRAINT jsox_control_pkey PRIMARY KEY (control_id);


--
-- Name: jsox_evidence_log jsox_evidence_log_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.jsox_evidence_log
    ADD CONSTRAINT jsox_evidence_log_pkey PRIMARY KEY (evidence_id);


--
-- Name: lp_copy_i18n lp_copy_i18n_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.lp_copy_i18n
    ADD CONSTRAINT lp_copy_i18n_pkey PRIMARY KEY (lang, copy_key);


--
-- Name: payment_provider payment_provider_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.payment_provider
    ADD CONSTRAINT payment_provider_pkey PRIMARY KEY (provider_code);


--
-- Name: plan_master plan_master_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.plan_master
    ADD CONSTRAINT plan_master_pkey PRIMARY KEY (plan_code);


--
-- Name: policy_activation_log policy_activation_log_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.policy_activation_log
    ADD CONSTRAINT policy_activation_log_pkey PRIMARY KEY (log_id);


--
-- Name: policy_auto_generated policy_auto_generated_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.policy_auto_generated
    ADD CONSTRAINT policy_auto_generated_pkey PRIMARY KEY (auto_policy_id);


--
-- Name: policy_eval_event policy_eval_event_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.policy_eval_event
    ADD CONSTRAINT policy_eval_event_pkey PRIMARY KEY (eval_id);


--
-- Name: policy_rollout_log policy_rollout_log_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.policy_rollout_log
    ADD CONSTRAINT policy_rollout_log_pkey PRIMARY KEY (log_id);


--
-- Name: policy_rollout policy_rollout_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.policy_rollout
    ADD CONSTRAINT policy_rollout_pkey PRIMARY KEY (auto_policy_id);


--
-- Name: public_pricing public_pricing_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.public_pricing
    ADD CONSTRAINT public_pricing_pkey PRIMARY KEY (plan_code);


--
-- Name: rework_task rework_task_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.rework_task
    ADD CONSTRAINT rework_task_pkey PRIMARY KEY (task_id);


--
-- Name: saas_company_map saas_company_map_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_company_map
    ADD CONSTRAINT saas_company_map_pkey PRIMARY KEY (subscription_id, company_id);


--
-- Name: saas_plan_limit saas_plan_limit_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_plan_limit
    ADD CONSTRAINT saas_plan_limit_pkey PRIMARY KEY (plan_code);


--
-- Name: saas_plan saas_plan_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_plan
    ADD CONSTRAINT saas_plan_pkey PRIMARY KEY (plan_code);


--
-- Name: saas_subscription saas_subscription_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_subscription
    ADD CONSTRAINT saas_subscription_pkey PRIMARY KEY (subscription_id);


--
-- Name: saas_usage_daily saas_usage_daily_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_usage_daily
    ADD CONSTRAINT saas_usage_daily_pkey PRIMARY KEY (company_id, day);


--
-- Name: saas_usage_monthly saas_usage_monthly_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_usage_monthly
    ADD CONSTRAINT saas_usage_monthly_pkey PRIMARY KEY (subscription_id, ym);


--
-- Name: stripe_webhook_event stripe_webhook_event_event_id_key; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.stripe_webhook_event
    ADD CONSTRAINT stripe_webhook_event_event_id_key UNIQUE (event_id);


--
-- Name: stripe_webhook_event stripe_webhook_event_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.stripe_webhook_event
    ADD CONSTRAINT stripe_webhook_event_pkey PRIMARY KEY (id);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
--

    ADD CONSTRAINT approval_log_pkey PRIMARY KEY (approval_log_id);


--
--

    ADD CONSTRAINT approval_notify_queue_pkey PRIMARY KEY (notify_id);


--
--

    ADD CONSTRAINT approval_reason_template_pkey PRIMARY KEY (template_id);


--
--

    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (request_id);


--
--



--
--



--
--



--
--



--
--

    ADD CONSTRAINT entity_status_history_pkey PRIMARY KEY (status_history_id);


--
--



--
--



--
--

    ADD CONSTRAINT ng_event_pkey PRIMARY KEY (ng_event_id);


--
--

    ADD CONSTRAINT notification_channel_pkey PRIMARY KEY (channel_id);


--
--

    ADD CONSTRAINT notification_delivery_log_pkey PRIMARY KEY (delivery_log_id);


--
--



--
--

    ADD CONSTRAINT slack_interaction_log_pkey PRIMARY KEY (interaction_id);


--
-- Name: checkout_session checkout_session_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.checkout_session
    ADD CONSTRAINT checkout_session_pkey PRIMARY KEY (checkout_id);


--
-- Name: customer_profile customer_profile_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.customer_profile
    ADD CONSTRAINT customer_profile_pkey PRIMARY KEY (customer_code);


--
-- Name: invoice_line invoice_line_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.invoice_line
    ADD CONSTRAINT invoice_line_pkey PRIMARY KEY (invoice_line_id);


--
-- Name: invoice invoice_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.invoice
    ADD CONSTRAINT invoice_pkey PRIMARY KEY (invoice_id);


--
--



--
-- Name: invoice_send_retry invoice_send_retry_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.invoice_send_retry
    ADD CONSTRAINT invoice_send_retry_pkey PRIMARY KEY (retry_id);


--
-- Name: invoice_template invoice_template_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.invoice_template
    ADD CONSTRAINT invoice_template_pkey PRIMARY KEY (template_code);


--
-- Name: issuer_profile issuer_profile_pkey; Type: CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.issuer_profile
    ADD CONSTRAINT issuer_profile_pkey PRIMARY KEY (company_id);


--
-- Name: escalation_outbox escalation_outbox_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.escalation_outbox
    ADD CONSTRAINT escalation_outbox_pkey PRIMARY KEY (outbox_id);


--
-- Name: json_schema_check_log json_schema_check_log_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.json_schema_check_log
    ADD CONSTRAINT json_schema_check_log_pkey PRIMARY KEY (check_id);


--
-- Name: kill_switch kill_switch_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.kill_switch
    ADD CONSTRAINT kill_switch_pkey PRIMARY KEY (switch_name);


--
-- Name: ops_notification_queue ops_notification_queue_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.ops_notification_queue
    ADD CONSTRAINT ops_notification_queue_pkey PRIMARY KEY (notification_id);


--
-- Name: schema_ai_review_job schema_ai_review_job_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_ai_review_job
    ADD CONSTRAINT schema_ai_review_job_pkey PRIMARY KEY (job_id);


--
-- Name: schema_ai_review_job schema_ai_review_job_request_id_key; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_ai_review_job
    ADD CONSTRAINT schema_ai_review_job_request_id_key UNIQUE (request_id);


--
-- Name: schema_change_request schema_change_request_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_change_request
    ADD CONSTRAINT schema_change_request_pkey PRIMARY KEY (request_id);


--
-- Name: schema_review_prompt_template schema_review_prompt_template_domain_schema_name_key; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_review_prompt_template
    ADD CONSTRAINT schema_review_prompt_template_domain_schema_name_key UNIQUE (domain, schema_name);


--
-- Name: schema_review_prompt_template schema_review_prompt_template_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_review_prompt_template
    ADD CONSTRAINT schema_review_prompt_template_pkey PRIMARY KEY (template_id);


--
-- Name: schema_review_summary schema_review_summary_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.schema_review_summary
    ADD CONSTRAINT schema_review_summary_pkey PRIMARY KEY (request_id);


--
-- Name: sla_escalation_policy sla_escalation_policy_domain_key; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.sla_escalation_policy
    ADD CONSTRAINT sla_escalation_policy_domain_key UNIQUE (domain);


--
-- Name: sla_escalation_policy sla_escalation_policy_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.sla_escalation_policy
    ADD CONSTRAINT sla_escalation_policy_pkey PRIMARY KEY (policy_id);


--
--



--
-- Name: slack_interaction_log slack_interaction_log_pkey; Type: CONSTRAINT; Schema: ci; Owner: -
--

ALTER TABLE ONLY ci.slack_interaction_log
    ADD CONSTRAINT slack_interaction_log_pkey PRIMARY KEY (interaction_id);


--
--



--
--



--
--



--
-- Name: iso_clause iso_clause_iso_standard_id_clause_code_key; Type: CONSTRAINT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_clause
    ADD CONSTRAINT iso_clause_iso_standard_id_clause_code_key UNIQUE (iso_standard_id, clause_code);


--
-- Name: iso_clause iso_clause_pkey; Type: CONSTRAINT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_clause
    ADD CONSTRAINT iso_clause_pkey PRIMARY KEY (iso_clause_id);


--
-- Name: iso_standard iso_standard_iso_code_key; Type: CONSTRAINT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_standard
    ADD CONSTRAINT iso_standard_iso_code_key UNIQUE (iso_code);


--
-- Name: iso_standard iso_standard_pkey; Type: CONSTRAINT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_standard
    ADD CONSTRAINT iso_standard_pkey PRIMARY KEY (iso_standard_id);


--
--



--
--



--
-- Name: accounts accounts_company_id_account_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.accounts
    ADD CONSTRAINT accounts_company_id_account_code_key UNIQUE (company_id, account_code);


--
-- Name: accounts accounts_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.accounts
    ADD CONSTRAINT accounts_pkey PRIMARY KEY (account_id);


--
-- Name: admin_user admin_user_company_id_user_id_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.admin_user
    ADD CONSTRAINT admin_user_company_id_user_id_key UNIQUE (company_id, user_id);


--
-- Name: admin_user admin_user_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.admin_user
    ADD CONSTRAINT admin_user_pkey PRIMARY KEY (admin_user_id);


--
-- Name: app_user app_user_email_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.app_user
    ADD CONSTRAINT app_user_email_key UNIQUE (email);


--
-- Name: app_user app_user_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.app_user
    ADD CONSTRAINT app_user_pkey PRIMARY KEY (user_id);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: company company_company_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company
    ADD CONSTRAINT company_company_code_key UNIQUE (company_code);


--
-- Name: company_license company_license_company_id_license_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_license
    ADD CONSTRAINT company_license_company_id_license_code_key UNIQUE (company_id, license_code);


--
-- Name: company_license company_license_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_license
    ADD CONSTRAINT company_license_pkey PRIMARY KEY (company_license_id);


--
--



--
--



--
-- Name: company company_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company
    ADD CONSTRAINT company_pkey PRIMARY KEY (company_id);


--
-- Name: company_users company_users_company_id_user_id_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_users
    ADD CONSTRAINT company_users_company_id_user_id_key UNIQUE (company_id, user_id);


--
-- Name: company_users company_users_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_users
    ADD CONSTRAINT company_users_pkey PRIMARY KEY (company_user_id);


--
-- Name: document_sequence document_sequence_company_id_doc_type_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.document_sequence
    ADD CONSTRAINT document_sequence_company_id_doc_type_key UNIQUE (company_id, doc_type);


--
-- Name: document_sequence document_sequence_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.document_sequence
    ADD CONSTRAINT document_sequence_pkey PRIMARY KEY (sequence_id);


--
-- Name: entity_attribute_def entity_attribute_def_entity_type_attribute_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_def
    ADD CONSTRAINT entity_attribute_def_entity_type_attribute_code_key UNIQUE (entity_type, attribute_code);


--
-- Name: entity_attribute_def entity_attribute_def_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_def
    ADD CONSTRAINT entity_attribute_def_pkey PRIMARY KEY (attribute_def_id);


--
-- Name: entity_attribute_value entity_attribute_value_entity_type_entity_id_attribute_def__key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_value
    ADD CONSTRAINT entity_attribute_value_entity_type_entity_id_attribute_def__key UNIQUE (entity_type, entity_id, attribute_def_id);


--
-- Name: entity_attribute_value entity_attribute_value_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_value
    ADD CONSTRAINT entity_attribute_value_pkey PRIMARY KEY (attribute_value_id);


--
-- Name: feature_toggle feature_toggle_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.feature_toggle
    ADD CONSTRAINT feature_toggle_pkey PRIMARY KEY (company_id, feature_key);


--
-- Name: journal_entries journal_entries_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_entries
    ADD CONSTRAINT journal_entries_pkey PRIMARY KEY (journal_id);


--
-- Name: journal_lines journal_lines_journal_id_line_no_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_lines
    ADD CONSTRAINT journal_lines_journal_id_line_no_key UNIQUE (journal_id, line_no);


--
-- Name: journal_lines journal_lines_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_lines
    ADD CONSTRAINT journal_lines_pkey PRIMARY KEY (journal_line_id);


--
-- Name: journal_source_link journal_source_link_journal_id_source_type_source_id_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_source_link
    ADD CONSTRAINT journal_source_link_journal_id_source_type_source_id_key UNIQUE (journal_id, source_type, source_id);


--
-- Name: journal_source_link journal_source_link_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_source_link
    ADD CONSTRAINT journal_source_link_pkey PRIMARY KEY (journal_source_link_id);


--
-- Name: license_master license_master_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.license_master
    ADD CONSTRAINT license_master_pkey PRIMARY KEY (code);


--
-- Name: login_history login_history_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.login_history
    ADD CONSTRAINT login_history_pkey PRIMARY KEY (login_id);


--
-- Name: payment_method payment_method_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.payment_method
    ADD CONSTRAINT payment_method_pkey PRIMARY KEY (payment_method_code);


--
-- Name: payment_term payment_term_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.payment_term
    ADD CONSTRAINT payment_term_pkey PRIMARY KEY (payment_term_id);


--
-- Name: payment_term payment_term_term_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.payment_term
    ADD CONSTRAINT payment_term_term_code_key UNIQUE (term_code);


--
--



--
--



--
--



--
--



--
--



--
-- Name: posting_profile posting_profile_company_id_profile_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile
    ADD CONSTRAINT posting_profile_company_id_profile_code_key UNIQUE (company_id, profile_code);


--
-- Name: posting_profile posting_profile_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile
    ADD CONSTRAINT posting_profile_pkey PRIMARY KEY (posting_profile_id);


--
-- Name: reason_code_master reason_code_master_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.reason_code_master
    ADD CONSTRAINT reason_code_master_pkey PRIMARY KEY (reason_code);


--
-- Name: status_history status_history_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_history
    ADD CONSTRAINT status_history_pkey PRIMARY KEY (status_history_id);


--
-- Name: status_master status_master_entity_type_status_code_key; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_master
    ADD CONSTRAINT status_master_entity_type_status_code_key UNIQUE (entity_type, status_code);


--
-- Name: status_master status_master_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_master
    ADD CONSTRAINT status_master_pkey PRIMARY KEY (status_id);


--
-- Name: sync_queue sync_queue_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.sync_queue
    ADD CONSTRAINT sync_queue_pkey PRIMARY KEY (sync_id);


--
-- Name: system_setting system_setting_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.system_setting
    ADD CONSTRAINT system_setting_pkey PRIMARY KEY (company_id, setting_key);


--
-- Name: uom_conversion uom_conversion_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.uom_conversion
    ADD CONSTRAINT uom_conversion_pkey PRIMARY KEY (from_uom_code, to_uom_code);


--
-- Name: uom uom_pkey; Type: CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.uom
    ADD CONSTRAINT uom_pkey PRIMARY KEY (uom_code);


--
--



--
-- Name: codegen_artifact codegen_artifact_pkey; Type: CONSTRAINT; Schema: devops; Owner: -
--

ALTER TABLE ONLY devops.codegen_artifact
    ADD CONSTRAINT codegen_artifact_pkey PRIMARY KEY (artifact_id);


--
-- Name: codegen_run codegen_run_pkey; Type: CONSTRAINT; Schema: devops; Owner: -
--

ALTER TABLE ONLY devops.codegen_run
    ADD CONSTRAINT codegen_run_pkey PRIMARY KEY (run_id);


--
-- Name: bank_account bank_account_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_account
    ADD CONSTRAINT bank_account_pkey PRIMARY KEY (bank_account_id);


--
-- Name: bank_statement_header bank_statement_header_bank_account_id_statement_date_key; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_header
    ADD CONSTRAINT bank_statement_header_bank_account_id_statement_date_key UNIQUE (bank_account_id, statement_date);


--
-- Name: bank_statement_header bank_statement_header_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_header
    ADD CONSTRAINT bank_statement_header_pkey PRIMARY KEY (bank_statement_id);


--
-- Name: bank_statement_line bank_statement_line_bank_statement_id_line_no_key; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_line
    ADD CONSTRAINT bank_statement_line_bank_statement_id_line_no_key UNIQUE (bank_statement_id, line_no);


--
-- Name: bank_statement_line bank_statement_line_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_line
    ADD CONSTRAINT bank_statement_line_pkey PRIMARY KEY (bank_statement_line_id);


--
-- Name: payment_allocation payment_allocation_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment_allocation
    ADD CONSTRAINT payment_allocation_pkey PRIMARY KEY (payment_allocation_id);


--
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: approval_action_log approval_action_log_pkey; Type: CONSTRAINT; Schema: govern; Owner: -
--

ALTER TABLE ONLY govern.approval_action_log
    ADD CONSTRAINT approval_action_log_pkey PRIMARY KEY (approval_action_log_id);


--
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: govern; Owner: -
--

ALTER TABLE ONLY govern.approval_request
    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_request_id);


--
-- Name: decision_policy decision_policy_pkey; Type: CONSTRAINT; Schema: govern; Owner: -
--

ALTER TABLE ONLY govern.decision_policy
    ADD CONSTRAINT decision_policy_pkey PRIMARY KEY (company_id, policy_key);


--
-- Name: ai_actor_registry ai_actor_registry_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.ai_actor_registry
    ADD CONSTRAINT ai_actor_registry_pkey PRIMARY KEY (actor_id);


--
-- Name: anomaly_rule anomaly_rule_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.anomaly_rule
    ADD CONSTRAINT anomaly_rule_pkey PRIMARY KEY (rule_id);


--
-- Name: anomaly_rule anomaly_rule_rule_key_key; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.anomaly_rule
    ADD CONSTRAINT anomaly_rule_rule_key_key UNIQUE (rule_key);


--
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.approval_request
    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_id);


--
-- Name: autonomy_config autonomy_config_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.autonomy_config
    ADD CONSTRAINT autonomy_config_pkey PRIMARY KEY (config_id);


--
-- Name: autonomy_tuning_log autonomy_tuning_log_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.autonomy_tuning_log
    ADD CONSTRAINT autonomy_tuning_log_pkey PRIMARY KEY (tuning_id);


--
-- Name: business_rule_action business_rule_action_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_action
    ADD CONSTRAINT business_rule_action_pkey PRIMARY KEY (rule_action_id);


--
-- Name: business_rule business_rule_company_id_rule_code_key; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule
    ADD CONSTRAINT business_rule_company_id_rule_code_key UNIQUE (company_id, rule_code);


--
-- Name: business_rule_condition business_rule_condition_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_condition
    ADD CONSTRAINT business_rule_condition_pkey PRIMARY KEY (rule_condition_id);


--
-- Name: business_rule business_rule_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule
    ADD CONSTRAINT business_rule_pkey PRIMARY KEY (business_rule_id);


--
-- Name: contract_header contract_header_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.contract_header
    ADD CONSTRAINT contract_header_pkey PRIMARY KEY (contract_id);


--
-- Name: contract_item_price contract_item_price_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.contract_item_price
    ADD CONSTRAINT contract_item_price_pkey PRIMARY KEY (contract_item_price_id);


--
-- Name: decision_log decision_log_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.decision_log
    ADD CONSTRAINT decision_log_pkey PRIMARY KEY (decision_log_id);


--
-- Name: document_archive document_archive_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_archive
    ADD CONSTRAINT document_archive_pkey PRIMARY KEY (document_archive_id);


--
-- Name: document_category document_category_category_code_key; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_category
    ADD CONSTRAINT document_category_category_code_key UNIQUE (category_code);


--
-- Name: document_category document_category_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_category
    ADD CONSTRAINT document_category_pkey PRIMARY KEY (document_category_id);


--
-- Name: execution_lock execution_lock_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.execution_lock
    ADD CONSTRAINT execution_lock_pkey PRIMARY KEY (lock_key);


--
-- Name: freeze_state freeze_state_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.freeze_state
    ADD CONSTRAINT freeze_state_pkey PRIMARY KEY (freeze_id);


--
-- Name: governance_action_log governance_action_log_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.governance_action_log
    ADD CONSTRAINT governance_action_log_pkey PRIMARY KEY (action_id);


--
-- Name: ops_event ops_event_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.ops_event
    ADD CONSTRAINT ops_event_pkey PRIMARY KEY (event_id);


--
-- Name: policy_apply_queue policy_apply_queue_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_apply_queue
    ADD CONSTRAINT policy_apply_queue_pkey PRIMARY KEY (apply_id);


--
-- Name: policy_approval_queue policy_approval_queue_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_approval_queue
    ADD CONSTRAINT policy_approval_queue_pkey PRIMARY KEY (approval_id);


--
-- Name: policy_change_queue policy_change_queue_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_change_queue
    ADD CONSTRAINT policy_change_queue_pkey PRIMARY KEY (policy_change_id);


--
-- Name: policy_dryrun_result policy_dryrun_result_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_dryrun_result
    ADD CONSTRAINT policy_dryrun_result_pkey PRIMARY KEY (dryrun_id);


--
-- Name: policy_execution_log policy_execution_log_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_execution_log
    ADD CONSTRAINT policy_execution_log_pkey PRIMARY KEY (exec_id);


--
-- Name: policy_feedback policy_feedback_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_feedback
    ADD CONSTRAINT policy_feedback_pkey PRIMARY KEY (feedback_id);


--
-- Name: policy_learning_event policy_learning_event_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_learning_event
    ADD CONSTRAINT policy_learning_event_pkey PRIMARY KEY (learn_id);


--
-- Name: policy_next policy_next_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_next
    ADD CONSTRAINT policy_next_pkey PRIMARY KEY (company_id, policy_key);


--
--



--
--



--
--



--
-- Name: rollback_execution_log rollback_execution_log_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.rollback_execution_log
    ADD CONSTRAINT rollback_execution_log_pkey PRIMARY KEY (exec_id);


--
-- Name: rollback_plan rollback_plan_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.rollback_plan
    ADD CONSTRAINT rollback_plan_pkey PRIMARY KEY (rollback_id);


--
-- Name: sla_alert_event sla_alert_event_pkey; Type: CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.sla_alert_event
    ADD CONSTRAINT sla_alert_event_pkey PRIMARY KEY (alert_id);


--
-- Name: attendance_log attendance_log_company_id_employee_id_work_date_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.attendance_log
    ADD CONSTRAINT attendance_log_company_id_employee_id_work_date_key UNIQUE (company_id, employee_id, work_date);


--
-- Name: attendance_log attendance_log_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.attendance_log
    ADD CONSTRAINT attendance_log_pkey PRIMARY KEY (attendance_log_id);


--
-- Name: employee employee_company_id_employee_code_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee
    ADD CONSTRAINT employee_company_id_employee_code_key UNIQUE (company_id, employee_code);


--
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY (employee_id);


--
-- Name: employment_contract employment_contract_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employment_contract
    ADD CONSTRAINT employment_contract_pkey PRIMARY KEY (employment_contract_id);


--
-- Name: hr_department hr_department_company_id_department_code_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_department
    ADD CONSTRAINT hr_department_company_id_department_code_key UNIQUE (company_id, department_code);


--
-- Name: hr_department hr_department_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_department
    ADD CONSTRAINT hr_department_pkey PRIMARY KEY (department_id);


--
-- Name: hr_position hr_position_company_id_position_code_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_position
    ADD CONSTRAINT hr_position_company_id_position_code_key UNIQUE (company_id, position_code);


--
-- Name: hr_position hr_position_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_position
    ADD CONSTRAINT hr_position_pkey PRIMARY KEY (position_id);


--
-- Name: leave_request leave_request_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request
    ADD CONSTRAINT leave_request_pkey PRIMARY KEY (leave_request_id);


--
-- Name: leave_type leave_type_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_type
    ADD CONSTRAINT leave_type_pkey PRIMARY KEY (leave_type_code);


--
-- Name: payroll_run payroll_run_company_id_pay_month_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_run
    ADD CONSTRAINT payroll_run_company_id_pay_month_key UNIQUE (company_id, pay_month);


--
-- Name: payroll_run payroll_run_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_run
    ADD CONSTRAINT payroll_run_pkey PRIMARY KEY (payroll_run_id);


--
-- Name: payroll_slip payroll_slip_payroll_run_id_employee_id_key; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_slip
    ADD CONSTRAINT payroll_slip_payroll_run_id_employee_id_key UNIQUE (payroll_run_id, employee_id);


--
-- Name: payroll_slip payroll_slip_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_slip
    ADD CONSTRAINT payroll_slip_pkey PRIMARY KEY (payroll_slip_id);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: api_credential api_credential_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.api_credential
    ADD CONSTRAINT api_credential_pkey PRIMARY KEY (api_credential_id);


--
--



--
-- Name: external_event external_event_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.external_event
    ADD CONSTRAINT external_event_pkey PRIMARY KEY (event_id);


--
-- Name: external_system external_system_company_id_system_code_key; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.external_system
    ADD CONSTRAINT external_system_company_id_system_code_key UNIQUE (company_id, system_code);


--
-- Name: external_system external_system_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.external_system
    ADD CONSTRAINT external_system_pkey PRIMARY KEY (external_system_id);


--
-- Name: integration_job integration_job_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_job
    ADD CONSTRAINT integration_job_pkey PRIMARY KEY (integration_job_id);


--
-- Name: integration_log integration_log_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_log
    ADD CONSTRAINT integration_log_pkey PRIMARY KEY (integration_log_id);


--
-- Name: integration_outbox integration_outbox_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_outbox
    ADD CONSTRAINT integration_outbox_pkey PRIMARY KEY (event_id);


--
--

ALTER TABLE ONLY integration.siem_delivery_queue


--
-- Name: siem_delivery_queue siem_delivery_queue_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.siem_delivery_queue
    ADD CONSTRAINT siem_delivery_queue_pkey PRIMARY KEY (delivery_id);


--
-- Name: siem_endpoint siem_endpoint_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.siem_endpoint
    ADD CONSTRAINT siem_endpoint_pkey PRIMARY KEY (endpoint_id);


--
-- Name: webhook_endpoint webhook_endpoint_pkey; Type: CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.webhook_endpoint
    ADD CONSTRAINT webhook_endpoint_pkey PRIMARY KEY (webhook_id);


--
-- Name: event event_pkey; Type: CONSTRAINT; Schema: inventory; Owner: -
--

ALTER TABLE ONLY inventory.event
    ADD CONSTRAINT event_pkey PRIMARY KEY (event_id);


--
-- Name: reflected_event reflected_event_pkey; Type: CONSTRAINT; Schema: inventory; Owner: -
--

ALTER TABLE ONLY inventory.reflected_event
    ADD CONSTRAINT reflected_event_pkey PRIMARY KEY (reflected_event_id);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: inventory; Owner: -
--

ALTER TABLE ONLY inventory.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
--

ALTER TABLE ONLY inventory.reflected_event


--
-- Name: company_feature company_feature_company_id_feature_key_key; Type: CONSTRAINT; Schema: licensing; Owner: -
--

ALTER TABLE ONLY licensing.company_feature
    ADD CONSTRAINT company_feature_company_id_feature_key_key UNIQUE (company_id, feature_key);


--
-- Name: company_feature company_feature_pkey; Type: CONSTRAINT; Schema: licensing; Owner: -
--

ALTER TABLE ONLY licensing.company_feature
    ADD CONSTRAINT company_feature_pkey PRIMARY KEY (company_feature_id);


--
-- Name: feature_master feature_master_pkey; Type: CONSTRAINT; Schema: licensing; Owner: -
--

ALTER TABLE ONLY licensing.feature_master
    ADD CONSTRAINT feature_master_pkey PRIMARY KEY (feature_key);


--
-- Name: bom_detail bom_detail_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_detail
    ADD CONSTRAINT bom_detail_pkey PRIMARY KEY (bom_detail_id);


--
-- Name: bom_header bom_header_company_id_parent_item_id_version_key; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_header
    ADD CONSTRAINT bom_header_company_id_parent_item_id_version_key UNIQUE (company_id, parent_item_id, version);


--
-- Name: bom_header bom_header_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_header
    ADD CONSTRAINT bom_header_pkey PRIMARY KEY (bom_id);


--
-- Name: manufacturing_cost_snapshot manufacturing_cost_snapshot_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_cost_snapshot
    ADD CONSTRAINT manufacturing_cost_snapshot_pkey PRIMARY KEY (manufacturing_cost_snapshot_id);


--
-- Name: manufacturing_cost_snapshot manufacturing_cost_snapshot_work_order_id_key; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_cost_snapshot
    ADD CONSTRAINT manufacturing_cost_snapshot_work_order_id_key UNIQUE (work_order_id);


--
-- Name: manufacturing_execution_detail manufacturing_execution_detail_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_execution_detail
    ADD CONSTRAINT manufacturing_execution_detail_pkey PRIMARY KEY (manufacturing_execution_detail_id);


--
-- Name: manufacturing_execution manufacturing_execution_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_execution
    ADD CONSTRAINT manufacturing_execution_pkey PRIMARY KEY (execution_id);


--
-- Name: mps_plan mps_plan_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mps_plan
    ADD CONSTRAINT mps_plan_pkey PRIMARY KEY (mps_plan_id);


--
-- Name: mps_run mps_run_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mps_run
    ADD CONSTRAINT mps_run_pkey PRIMARY KEY (mps_run_id);


--
-- Name: mrp_allocation mrp_allocation_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_allocation
    ADD CONSTRAINT mrp_allocation_pkey PRIMARY KEY (mrp_allocation_id);


--
-- Name: mrp_requirement mrp_requirement_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_requirement
    ADD CONSTRAINT mrp_requirement_pkey PRIMARY KEY (mrp_requirement_id);


--
-- Name: mrp_run mrp_run_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_run
    ADD CONSTRAINT mrp_run_pkey PRIMARY KEY (mrp_run_id);


--
-- Name: process_master process_master_company_id_process_code_key; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.process_master
    ADD CONSTRAINT process_master_company_id_process_code_key UNIQUE (company_id, process_code);


--
-- Name: process_master process_master_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.process_master
    ADD CONSTRAINT process_master_pkey PRIMARY KEY (process_id);


--
-- Name: routing_header routing_header_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_header
    ADD CONSTRAINT routing_header_pkey PRIMARY KEY (routing_header_id);


--
-- Name: routing_operation routing_operation_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_operation
    ADD CONSTRAINT routing_operation_pkey PRIMARY KEY (routing_operation_id);


--
-- Name: routing_operation routing_operation_routing_id_operation_no_key; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_operation
    ADD CONSTRAINT routing_operation_routing_id_operation_no_key UNIQUE (routing_id, operation_no);


--
-- Name: work_order work_order_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.work_order
    ADD CONSTRAINT work_order_pkey PRIMARY KEY (work_order_id);


--
-- Name: yield_metric yield_metric_pkey; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.yield_metric
    ADD CONSTRAINT yield_metric_pkey PRIMARY KEY (yield_metric_id);


--
-- Name: yield_metric yield_metric_process_id_metric_date_key; Type: CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.yield_metric
    ADD CONSTRAINT yield_metric_process_id_metric_date_key UNIQUE (process_id, metric_date);


--
-- Name: item item_pkey; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.item
    ADD CONSTRAINT item_pkey PRIMARY KEY (item_id);


--
-- Name: shelf shelf_pkey; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.shelf
    ADD CONSTRAINT shelf_pkey PRIMARY KEY (shelf_id);


--
-- Name: shelf shelf_storage_location_id_code_key; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.shelf
    ADD CONSTRAINT shelf_storage_location_id_code_key UNIQUE (storage_location_id, code);


--
-- Name: storage_location storage_location_pkey; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.storage_location
    ADD CONSTRAINT storage_location_pkey PRIMARY KEY (storage_location_id);


--
-- Name: storage_location storage_location_warehouse_id_code_key; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.storage_location
    ADD CONSTRAINT storage_location_warehouse_id_code_key UNIQUE (warehouse_id, code);


--
-- Name: warehouse warehouse_code_key; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.warehouse
    ADD CONSTRAINT warehouse_code_key UNIQUE (code);


--
-- Name: warehouse warehouse_pkey; Type: CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.warehouse
    ADD CONSTRAINT warehouse_pkey PRIMARY KEY (warehouse_id);


--
-- Name: asset_link asset_link_pkey; Type: CONSTRAINT; Schema: media; Owner: -
--

ALTER TABLE ONLY media.asset_link


--
-- Name: asset asset_pkey; Type: CONSTRAINT; Schema: media; Owner: -
--

ALTER TABLE ONLY media.asset
    ADD CONSTRAINT asset_pkey PRIMARY KEY (asset_id);


--
-- Name: ai_event ai_event_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_event
    ADD CONSTRAINT ai_event_pkey PRIMARY KEY (ai_event_id);


--
-- Name: ai_rule ai_rule_company_id_rule_key_key; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_rule
    ADD CONSTRAINT ai_rule_company_id_rule_key_key UNIQUE (company_id, rule_key);


--
-- Name: ai_rule ai_rule_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_rule
    ADD CONSTRAINT ai_rule_pkey PRIMARY KEY (ai_rule_id);


--
-- Name: approval_action_log approval_action_log_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.approval_action_log
    ADD CONSTRAINT approval_action_log_pkey PRIMARY KEY (action_log_id);


--
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.approval_request
    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_request_id);


--
--



--
-- Name: notification_log notification_log_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_log
    ADD CONSTRAINT notification_log_pkey PRIMARY KEY (notification_id);


--
-- Name: notification_route notification_route_company_id_route_key_line_user_id_key; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_route
    ADD CONSTRAINT notification_route_company_id_route_key_line_user_id_key UNIQUE (company_id, route_key, line_user_id);


--
-- Name: notification_route notification_route_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_route
    ADD CONSTRAINT notification_route_pkey PRIMARY KEY (route_id);


--
-- Name: notification_rule notification_rule_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_rule
    ADD CONSTRAINT notification_rule_pkey PRIMARY KEY (company_id, rule_key, channel);


--
-- Name: notification_template notification_template_company_id_template_key_key; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_template
    ADD CONSTRAINT notification_template_company_id_template_key_key UNIQUE (company_id, template_key);


--
-- Name: notification_template notification_template_pkey; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_template
    ADD CONSTRAINT notification_template_pkey PRIMARY KEY (template_id);


--
-- Name: notification_template notification_template_template_key_uk; Type: CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.notification_template
    ADD CONSTRAINT notification_template_template_key_uk UNIQUE (template_key);


--
-- Name: alert_ack alert_ack_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.alert_ack
    ADD CONSTRAINT alert_ack_pkey PRIMARY KEY (alert_id);


--
-- Name: alert alert_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.alert
    ADD CONSTRAINT alert_pkey PRIMARY KEY (alert_id);


--
-- Name: approval_rule approval_rule_domain_event_type_key; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.approval_rule
    ADD CONSTRAINT approval_rule_domain_event_type_key UNIQUE (domain, event_type);


--
-- Name: approval_rule approval_rule_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.approval_rule
    ADD CONSTRAINT approval_rule_pkey PRIMARY KEY (rule_id);


--
-- Name: backup_log backup_log_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.backup_log
    ADD CONSTRAINT backup_log_pkey PRIMARY KEY (backup_id);


--
-- Name: business_event business_event_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.business_event
    ADD CONSTRAINT business_event_pkey PRIMARY KEY (event_id);


--
-- Name: document_file document_file_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_file
    ADD CONSTRAINT document_file_pkey PRIMARY KEY (document_file_id);


--
-- Name: document_send_history document_send_history_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_history
    ADD CONSTRAINT document_send_history_pkey PRIMARY KEY (send_history_id);


--
-- Name: document_send_queue document_send_queue_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_queue
    ADD CONSTRAINT document_send_queue_pkey PRIMARY KEY (send_queue_id);


--
-- Name: document_type_master document_type_master_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_type_master
    ADD CONSTRAINT document_type_master_pkey PRIMARY KEY (document_type_code);


--
-- Name: healthcheck_log healthcheck_log_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.healthcheck_log
    ADD CONSTRAINT healthcheck_log_pkey PRIMARY KEY (healthcheck_id);


--
-- Name: job_execution_log job_execution_log_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.job_execution_log
    ADD CONSTRAINT job_execution_log_pkey PRIMARY KEY (job_execution_id);


--
-- Name: kill_switch kill_switch_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.kill_switch
    ADD CONSTRAINT kill_switch_pkey PRIMARY KEY (company_id);


--
-- Name: notification_outbox notification_outbox_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.notification_outbox
    ADD CONSTRAINT notification_outbox_pkey PRIMARY KEY (notification_id);


--
-- Name: notify_queue notify_queue_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.notify_queue
    ADD CONSTRAINT notify_queue_pkey PRIMARY KEY (notify_id);


--
-- Name: ops_idempotency ops_idempotency_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_idempotency
    ADD CONSTRAINT ops_idempotency_pkey PRIMARY KEY (idempotency_key);


--
-- Name: ops_job_queue ops_job_queue_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_job_queue
    ADD CONSTRAINT ops_job_queue_pkey PRIMARY KEY (job_id);


--
-- Name: ops_job_result ops_job_result_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_job_result
    ADD CONSTRAINT ops_job_result_pkey PRIMARY KEY (job_id);


--
-- Name: pdf_generate_queue pdf_generate_queue_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.pdf_generate_queue
    ADD CONSTRAINT pdf_generate_queue_pkey PRIMARY KEY (queue_id);


--
-- Name: resend_type_master resend_type_master_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.resend_type_master
    ADD CONSTRAINT resend_type_master_pkey PRIMARY KEY (resend_type_code);


--
-- Name: run_log run_log_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.run_log
    ADD CONSTRAINT run_log_pkey PRIMARY KEY (run_log_id);


--
-- Name: runtime_flag runtime_flag_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.runtime_flag
    ADD CONSTRAINT runtime_flag_pkey PRIMARY KEY (flag_key);


--
-- Name: runtime_health runtime_health_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.runtime_health
    ADD CONSTRAINT runtime_health_pkey PRIMARY KEY (health_id);


--
-- Name: send_channel_master send_channel_master_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_channel_master
    ADD CONSTRAINT send_channel_master_pkey PRIMARY KEY (channel_code);


--
-- Name: send_fee_master send_fee_master_document_type_code_resend_type_code_key; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_fee_master
    ADD CONSTRAINT send_fee_master_document_type_code_resend_type_code_key UNIQUE (document_type_code, resend_type_code);


--
-- Name: send_fee_master send_fee_master_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_fee_master
    ADD CONSTRAINT send_fee_master_pkey PRIMARY KEY (fee_id);


--
-- Name: sla_event sla_event_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.sla_event
    ADD CONSTRAINT sla_event_pkey PRIMARY KEY (sla_event_id);


--
-- Name: sla_metric sla_metric_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.sla_metric
    ADD CONSTRAINT sla_metric_pkey PRIMARY KEY (metric_id);


--
-- Name: sla_rule sla_rule_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.sla_rule
    ADD CONSTRAINT sla_rule_pkey PRIMARY KEY (company_id, rule_key);


--
-- Name: sla_violation sla_violation_pkey; Type: CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.sla_violation
    ADD CONSTRAINT sla_violation_pkey PRIMARY KEY (sla_violation_id);


--
-- Name: reservation_candidate reservation_candidate_pkey; Type: CONSTRAINT; Schema: planning; Owner: -
--

ALTER TABLE ONLY planning.reservation_candidate
    ADD CONSTRAINT reservation_candidate_pkey PRIMARY KEY (reservation_candidate_id);


--
-- Name: purchase_invoice purchase_invoice_company_id_invoice_no_key; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice
    ADD CONSTRAINT purchase_invoice_company_id_invoice_no_key UNIQUE (company_id, invoice_no);


--
-- Name: purchase_invoice_detail purchase_invoice_detail_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice_detail
    ADD CONSTRAINT purchase_invoice_detail_pkey PRIMARY KEY (purchase_invoice_detail_id);


--
-- Name: purchase_invoice purchase_invoice_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice
    ADD CONSTRAINT purchase_invoice_pkey PRIMARY KEY (purchase_invoice_id);


--
-- Name: purchase_order_detail purchase_order_detail_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_detail
    ADD CONSTRAINT purchase_order_detail_pkey PRIMARY KEY (purchase_order_detail_id);


--
-- Name: purchase_order_header purchase_order_header_company_id_purchase_order_no_key; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header
    ADD CONSTRAINT purchase_order_header_company_id_purchase_order_no_key UNIQUE (company_id, purchase_order_no);


--
-- Name: purchase_order_header purchase_order_header_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header
    ADD CONSTRAINT purchase_order_header_pkey PRIMARY KEY (purchase_order_id);


--
-- Name: purchase_quotation_detail purchase_quotation_detail_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation_detail
    ADD CONSTRAINT purchase_quotation_detail_pkey PRIMARY KEY (purchase_quotation_detail_id);


--
-- Name: purchase_quotation purchase_quotation_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation
    ADD CONSTRAINT purchase_quotation_pkey PRIMARY KEY (purchase_quotation_id);


--
-- Name: purchase_receipt_detail purchase_receipt_detail_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_receipt_detail
    ADD CONSTRAINT purchase_receipt_detail_pkey PRIMARY KEY (purchase_receipt_detail_id);


--
-- Name: purchase_receipt purchase_receipt_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_receipt
    ADD CONSTRAINT purchase_receipt_pkey PRIMARY KEY (receipt_id);


--
-- Name: purchase_requisition purchase_requisition_company_id_requisition_no_key; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition
    ADD CONSTRAINT purchase_requisition_company_id_requisition_no_key UNIQUE (company_id, requisition_no);


--
-- Name: purchase_requisition_detail purchase_requisition_detail_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition_detail
    ADD CONSTRAINT purchase_requisition_detail_pkey PRIMARY KEY (purchase_requisition_detail_id);


--
-- Name: purchase_requisition purchase_requisition_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition
    ADD CONSTRAINT purchase_requisition_pkey PRIMARY KEY (purchase_requisition_id);


--
-- Name: purchase_three_way_match purchase_three_way_match_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_three_way_match
    ADD CONSTRAINT purchase_three_way_match_pkey PRIMARY KEY (purchase_three_way_match_id);


--
-- Name: supplier_address supplier_address_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_address
    ADD CONSTRAINT supplier_address_pkey PRIMARY KEY (supplier_address_id);


--
-- Name: supplier_contact supplier_contact_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_contact
    ADD CONSTRAINT supplier_contact_pkey PRIMARY KEY (supplier_contact_id);


--
-- Name: supplier_item_price supplier_item_price_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_item_price
    ADD CONSTRAINT supplier_item_price_pkey PRIMARY KEY (supplier_item_price_id);


--
-- Name: supplier_master supplier_master_company_id_supplier_code_key; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_master
    ADD CONSTRAINT supplier_master_company_id_supplier_code_key UNIQUE (company_id, supplier_code);


--
-- Name: supplier_master supplier_master_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_master
    ADD CONSTRAINT supplier_master_pkey PRIMARY KEY (supplier_id);


--
-- Name: supplier_payment_term supplier_payment_term_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term
    ADD CONSTRAINT supplier_payment_term_pkey PRIMARY KEY (supplier_payment_term_id);


--
-- Name: supplier_payment_term supplier_payment_term_supplier_id_valid_from_key; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term
    ADD CONSTRAINT supplier_payment_term_supplier_id_valid_from_key UNIQUE (supplier_id, valid_from);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: billing_detail billing_detail_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_detail
    ADD CONSTRAINT billing_detail_pkey PRIMARY KEY (billing_detail_id);


--
-- Name: billing_header billing_header_company_id_billing_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header
    ADD CONSTRAINT billing_header_company_id_billing_no_key UNIQUE (company_id, billing_no);


--
-- Name: billing_header billing_header_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header
    ADD CONSTRAINT billing_header_pkey PRIMARY KEY (billing_id);


--
-- Name: customer_address customer_address_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_address
    ADD CONSTRAINT customer_address_pkey PRIMARY KEY (customer_address_id);


--
-- Name: customer customer_company_id_customer_code_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer
    ADD CONSTRAINT customer_company_id_customer_code_key UNIQUE (company_id, customer_code);


--
-- Name: customer_contact customer_contact_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_contact
    ADD CONSTRAINT customer_contact_pkey PRIMARY KEY (customer_contact_id);


--
-- Name: customer_payment_term customer_payment_term_customer_id_valid_from_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term
    ADD CONSTRAINT customer_payment_term_customer_id_valid_from_key UNIQUE (customer_id, valid_from);


--
-- Name: customer_payment_term customer_payment_term_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term
    ADD CONSTRAINT customer_payment_term_pkey PRIMARY KEY (customer_payment_term_id);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customer_id);


--
-- Name: invoice_pdf invoice_pdf_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.invoice_pdf
    ADD CONSTRAINT invoice_pdf_pkey PRIMARY KEY (invoice_pdf_id);


--
-- Name: item_category item_category_company_id_category_code_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_category
    ADD CONSTRAINT item_category_company_id_category_code_key UNIQUE (company_id, category_code);


--
-- Name: item_category item_category_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_category
    ADD CONSTRAINT item_category_pkey PRIMARY KEY (item_category_id);


--
-- Name: item item_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item
    ADD CONSTRAINT item_pkey PRIMARY KEY (item_id);


--
-- Name: item_price_master item_price_master_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_price_master
    ADD CONSTRAINT item_price_master_pkey PRIMARY KEY (item_price_master_id);


--
-- Name: item_uom item_uom_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_uom
    ADD CONSTRAINT item_uom_pkey PRIMARY KEY (item_uom_id);


--
-- Name: order_detail order_detail_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_detail
    ADD CONSTRAINT order_detail_pkey PRIMARY KEY (order_detail_id);


--
-- Name: order_header order_header_company_id_order_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header
    ADD CONSTRAINT order_header_company_id_order_no_key UNIQUE (company_id, order_no);


--
-- Name: order_header order_header_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header
    ADD CONSTRAINT order_header_pkey PRIMARY KEY (order_id);


--
-- Name: price_history price_history_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.price_history
    ADD CONSTRAINT price_history_pkey PRIMARY KEY (price_history_id);


--
-- Name: quotation_order_link quotation_order_link_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.quotation_order_link
    ADD CONSTRAINT quotation_order_link_pkey PRIMARY KEY (quotation_order_link_id);


--
-- Name: quotation_order_link quotation_order_link_quotation_id_order_id_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.quotation_order_link
    ADD CONSTRAINT quotation_order_link_quotation_id_order_id_key UNIQUE (quotation_id, order_id);


--
-- Name: return_detail return_detail_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_detail
    ADD CONSTRAINT return_detail_pkey PRIMARY KEY (return_detail_id);


--
-- Name: return_header return_header_company_id_return_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT return_header_company_id_return_no_key UNIQUE (company_id, return_no);


--
-- Name: return_header return_header_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT return_header_pkey PRIMARY KEY (return_id);


--
-- Name: sale_event sale_event_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.sale_event
    ADD CONSTRAINT sale_event_pkey PRIMARY KEY (sale_event_id);


--
--



--
--



--
--



--
-- Name: shipping_detail shipping_detail_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_detail
    ADD CONSTRAINT shipping_detail_pkey PRIMARY KEY (shipping_detail_id);


--
-- Name: shipping_header shipping_header_company_id_shipping_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header
    ADD CONSTRAINT shipping_header_company_id_shipping_no_key UNIQUE (company_id, shipping_no);


--
-- Name: shipping_header shipping_header_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header
    ADD CONSTRAINT shipping_header_pkey PRIMARY KEY (shipping_id);


--
-- Name: shipping_revision shipping_revision_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_revision
    ADD CONSTRAINT shipping_revision_pkey PRIMARY KEY (shipping_revision_id);


--
-- Name: shipping_revision shipping_revision_shipping_id_revision_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_revision
    ADD CONSTRAINT shipping_revision_shipping_id_revision_no_key UNIQUE (shipping_id, revision_no);


--
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.system_control
    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: confirmed_event confirmed_event_pkey; Type: CONSTRAINT; Schema: shipping; Owner: -
--

ALTER TABLE ONLY shipping.confirmed_event
    ADD CONSTRAINT confirmed_event_pkey PRIMARY KEY (confirmed_event_id);


--
-- Name: shipment_line shipment_line_pkey; Type: CONSTRAINT; Schema: shipping; Owner: -
--

ALTER TABLE ONLY shipping.shipment_line
    ADD CONSTRAINT shipment_line_pkey PRIMARY KEY (shipment_line_id);


--
-- Name: confirmed_event uq_shipping_confirmed_once; Type: CONSTRAINT; Schema: shipping; Owner: -
--

ALTER TABLE ONLY shipping.confirmed_event
    ADD CONSTRAINT uq_shipping_confirmed_once UNIQUE (approval_request_id);


--
-- Name: shipment_line uq_shipping_shipment_once; Type: CONSTRAINT; Schema: shipping; Owner: -
--

ALTER TABLE ONLY shipping.shipment_line
    ADD CONSTRAINT uq_shipping_shipment_once UNIQUE (approval_request_id, item_id);


--
-- Name: action_approval_map action_approval_map_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.action_approval_map
    ADD CONSTRAINT action_approval_map_pkey PRIMARY KEY (action_code, function_code);


--
-- Name: ai_agent ai_agent_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_agent
    ADD CONSTRAINT ai_agent_pkey PRIMARY KEY (agent_code);


--
-- Name: ai_signal ai_signal_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_signal
    ADD CONSTRAINT ai_signal_pkey PRIMARY KEY (signal_id);


--
-- Name: ai_task ai_task_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task
    ADD CONSTRAINT ai_task_pkey PRIMARY KEY (task_id);


--
-- Name: ai_task_run ai_task_run_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task_run
    ADD CONSTRAINT ai_task_run_pkey PRIMARY KEY (run_id);


--
-- Name: approval_action_log approval_action_log_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_action_log
    ADD CONSTRAINT approval_action_log_pkey PRIMARY KEY (approval_action_id);


--
-- Name: approval_exec_map approval_exec_map_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_exec_map
    ADD CONSTRAINT approval_exec_map_pkey PRIMARY KEY (approval_flow_code);


--
-- Name: approval_finalize_rule approval_finalize_rule_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_finalize_rule
    ADD CONSTRAINT approval_finalize_rule_pkey PRIMARY KEY (function_code);


--
-- Name: approval_flow_def approval_flow_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_flow_def
    ADD CONSTRAINT approval_flow_def_pkey PRIMARY KEY (approval_flow_code);


--
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_request
    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_request_id);


--
-- Name: approval_step_def approval_step_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_step_def
    ADD CONSTRAINT approval_step_def_pkey PRIMARY KEY (approval_flow_code, step_no);


--
-- Name: business_finalize_event business_finalize_event_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.business_finalize_event
    ADD CONSTRAINT business_finalize_event_pkey PRIMARY KEY (function_code);


--
-- Name: business_ops_map business_ops_map_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.business_ops_map
    ADD CONSTRAINT business_ops_map_pkey PRIMARY KEY (function_code);


--
-- Name: db_session db_session_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.db_session
    ADD CONSTRAINT db_session_pkey PRIMARY KEY (session_id);


--
-- Name: exec_command exec_command_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.exec_command
    ADD CONSTRAINT exec_command_pkey PRIMARY KEY (command_code);


--
-- Name: exec_run_request exec_run_request_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.exec_run_request
    ADD CONSTRAINT exec_run_request_pkey PRIMARY KEY (request_id);


--
-- Name: function_def function_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.function_def
    ADD CONSTRAINT function_def_pkey PRIMARY KEY (function_code);


--
-- Name: loop_autotune_rule loop_autotune_rule_loop_code_key; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_autotune_rule
    ADD CONSTRAINT loop_autotune_rule_loop_code_key UNIQUE (loop_code);


--
-- Name: loop_autotune_rule loop_autotune_rule_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_autotune_rule
    ADD CONSTRAINT loop_autotune_rule_pkey PRIMARY KEY (rule_id);


--
-- Name: loop_config loop_config_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_config
    ADD CONSTRAINT loop_config_pkey PRIMARY KEY (loop_code);


--
-- Name: loop_sla_stat loop_sla_stat_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_sla_stat
    ADD CONSTRAINT loop_sla_stat_pkey PRIMARY KEY (stat_id);


--
-- Name: loop_tick_log loop_tick_log_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_tick_log
    ADD CONSTRAINT loop_tick_log_pkey PRIMARY KEY (tick_id);


--
-- Name: module_def module_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.module_def
    ADD CONSTRAINT module_def_pkey PRIMARY KEY (module_code);


--
-- Name: notification_endpoint notification_endpoint_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.notification_endpoint
    ADD CONSTRAINT notification_endpoint_pkey PRIMARY KEY (endpoint_code);


--
-- Name: notification_subscription notification_subscription_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.notification_subscription
    ADD CONSTRAINT notification_subscription_pkey PRIMARY KEY (event_type, endpoint_code);


--
-- Name: operation_log operation_log_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_log
    ADD CONSTRAINT operation_log_pkey PRIMARY KEY (operation_log_id);


--
-- Name: operation_type_def operation_type_def_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_type_def
    ADD CONSTRAINT operation_type_def_pkey PRIMARY KEY (operation_type);


--
--



--
--



--
-- Name: runtime_killswitch runtime_killswitch_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.runtime_killswitch
    ADD CONSTRAINT runtime_killswitch_pkey PRIMARY KEY (key);


--
-- Name: screen_action_map screen_action_map_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.screen_action_map
    ADD CONSTRAINT screen_action_map_pkey PRIMARY KEY (screen_code, action_code);


--
-- Name: screen_master screen_master_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.screen_master
    ADD CONSTRAINT screen_master_pkey PRIMARY KEY (screen_code);


--
-- Name: screen_rule screen_rule_pkey; Type: CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.screen_rule
    ADD CONSTRAINT screen_rule_pkey PRIMARY KEY (screen_type);


--
--

    ADD CONSTRAINT company_company_code_key UNIQUE (company_code);


--
--

    ADD CONSTRAINT company_license_pkey PRIMARY KEY (company_id, license_code);


--
--

    ADD CONSTRAINT company_pkey PRIMARY KEY (company_id);


--
--

    ADD CONSTRAINT license_master_pkey PRIMARY KEY (license_code);


--
--

    ADD CONSTRAINT approval_request_pkey PRIMARY KEY (approval_request_id);


--
--

    ADD CONSTRAINT system_control_pkey PRIMARY KEY (control_key);


--
-- Name: idx_invoice_period_line; Type: INDEX; Schema: accounting; Owner: -
--

CREATE INDEX idx_invoice_period_line ON accounting.invoice_period USING btree (invoice_line_id);


--
-- Name: idx_jc_bucket; Type: INDEX; Schema: accounting; Owner: -
--

CREATE INDEX idx_jc_bucket ON accounting.journal_candidate USING btree (revenue_bucket);


--
-- Name: idx_rrc_bucket; Type: INDEX; Schema: accounting; Owner: -
--

CREATE INDEX idx_rrc_bucket ON accounting.revenue_recognition_candidate USING btree (revenue_bucket);


--
-- Name: uq_account_dictionary_code; Type: INDEX; Schema: accounting; Owner: -
--

CREATE UNIQUE INDEX uq_account_dictionary_code ON accounting.account_dictionary USING btree (account_code);


--
-- Name: uq_jc_period_accounts; Type: INDEX; Schema: accounting; Owner: -
--

CREATE UNIQUE INDEX uq_jc_period_accounts ON accounting.journal_candidate USING btree (invoice_period_id, debit_account, credit_account);


--
-- Name: uq_rrc_period_month; Type: INDEX; Schema: accounting; Owner: -
--

CREATE UNIQUE INDEX uq_rrc_period_month ON accounting.revenue_recognition_candidate USING btree (invoice_period_id, target_fiscal_month);


--
-- Name: idx_notify_locked_at; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX idx_notify_locked_at ON ai.ai_notification_event USING btree (locked_at);


--
-- Name: idx_notify_status_nextretry; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX idx_notify_status_nextretry ON ai.ai_notification_event USING btree (status, next_retry_at);


--
-- Name: ix_ai_agent_policy_binding_active; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX ix_ai_agent_policy_binding_active ON ai.ai_agent_policy_binding USING btree (company_id, ai_name, is_active, effective_from DESC);


--
-- Name: ix_ai_eval_event_company_time; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX ix_ai_eval_event_company_time ON ai.ai_eval_event USING btree (company_id, ai_name, occurred_at DESC);


--
-- Name: ix_ai_notification_pending; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX ix_ai_notification_pending ON ai.ai_notification_event USING btree (status, created_at);


--
-- Name: ix_ai_policy_set_company_active; Type: INDEX; Schema: ai; Owner: -
--

CREATE INDEX ix_ai_policy_set_company_active ON ai.ai_policy_set USING btree (company_id, is_active, created_at DESC);


--
-- Name: ux_policy_state_all; Type: INDEX; Schema: ai; Owner: -
--

CREATE UNIQUE INDEX ux_policy_state_all ON ai.policy_state USING btree (company_id, ai_name, metric);


--
-- Name: ux_policy_state_metric; Type: INDEX; Schema: ai; Owner: -
--

CREATE UNIQUE INDEX ux_policy_state_metric ON ai.policy_state USING btree (company_id, ai_name, metric);


--
-- Name: idx_ai_event_pending; Type: INDEX; Schema: analytics; Owner: -
--

CREATE INDEX idx_ai_event_pending ON analytics.ai_event USING btree (company_id, status) WHERE (status = 'pending'::text);


--
-- Name: idx_ai_job_pending; Type: INDEX; Schema: analytics; Owner: -
--

CREATE INDEX idx_ai_job_pending ON analytics.ai_job USING btree (company_id, status) WHERE (status = 'pending'::text);


--
-- Name: idx_fact_metric_lookup; Type: INDEX; Schema: analytics; Owner: -
--

CREATE INDEX idx_fact_metric_lookup ON analytics.fact_metric USING btree (company_id, metric_code, metric_date DESC);


--
-- Name: idx_notification_pending; Type: INDEX; Schema: analytics; Owner: -
--

CREATE INDEX idx_notification_pending ON analytics.notification_queue USING btree (status) WHERE (status = 'pending'::text);


--
-- Name: ix_alert_notification_status; Type: INDEX; Schema: analytics; Owner: -
--



--
--



--
-- Name: ux_alert_event_dedupe; Type: INDEX; Schema: analytics; Owner: -
--



--
-- Name: idx_ai_prop_request; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_ai_prop_request ON approval.ai_improvement_proposal USING btree (request_id);


--
-- Name: idx_invoice_delivery_invoice; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_invoice_delivery_invoice ON approval.invoice_delivery_log USING btree (invoice_id, created_at DESC);


--
-- Name: idx_jsox_evidence_company_time; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_jsox_evidence_company_time ON approval.jsox_evidence_log USING btree (company_id, created_at DESC);


--
-- Name: idx_policy_eval_policy_time; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_policy_eval_policy_time ON approval.policy_eval_event USING btree (auto_policy_id, created_at DESC);


--
-- Name: idx_rework_open; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_rework_open ON approval.rework_task USING btree (status, created_at DESC);


--
-- Name: idx_saas_sub_company; Type: INDEX; Schema: approval; Owner: -
--

CREATE INDEX idx_saas_sub_company ON approval.saas_subscription USING btree (company_id, status);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: idx_checkout_invoice; Type: INDEX; Schema: billing; Owner: -
--

CREATE INDEX idx_checkout_invoice ON billing.checkout_session USING btree (invoice_id, created_at DESC);


--
--



--
-- Name: uq_invoice_retry_once; Type: INDEX; Schema: billing; Owner: -
--

CREATE UNIQUE INDEX uq_invoice_retry_once ON billing.invoice_send_retry USING btree (invoice_id) WHERE (status = 'pending'::text);


--
-- Name: idx_ops_notification_pending; Type: INDEX; Schema: ci; Owner: -
--

CREATE INDEX idx_ops_notification_pending ON ci.ops_notification_queue USING btree (status, created_at);


--
-- Name: idx_schema_ai_review_job_status; Type: INDEX; Schema: ci; Owner: -
--

CREATE INDEX idx_schema_ai_review_job_status ON ci.schema_ai_review_job USING btree (status, created_at);


--
-- Name: uq_escalation_outbox_queued; Type: INDEX; Schema: ci; Owner: -
--

CREATE UNIQUE INDEX uq_escalation_outbox_queued ON ci.escalation_outbox USING btree (request_id) WHERE (status = 'queued'::text);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: idx_status_history_entity; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX idx_status_history_entity ON core.status_history USING btree (company_id, entity_type, entity_id, changed_at DESC);


--
-- Name: idx_sync_queue_status; Type: INDEX; Schema: core; Owner: -
--

CREATE INDEX idx_sync_queue_status ON core.sync_queue USING btree (status, created_at);


--
-- Name: freeze_state_latest_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX freeze_state_latest_idx ON governance.freeze_state USING btree (updated_at DESC);


--
-- Name: governance_action_log_at_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX governance_action_log_at_idx ON governance.governance_action_log USING btree (at DESC);


--
-- Name: idx_approval_company_status; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX idx_approval_company_status ON governance.approval_request USING btree (company_id, status);


--
-- Name: ops_event_created_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX ops_event_created_idx ON governance.ops_event USING btree (created_at DESC);


--
-- Name: policy_apply_queue_status_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_apply_queue_status_idx ON governance.policy_apply_queue USING btree (status, requested_at);


--
-- Name: policy_approval_queue_status_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_approval_queue_status_idx ON governance.policy_approval_queue USING btree (status, created_at);


--
-- Name: policy_change_queue_status_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_change_queue_status_idx ON governance.policy_change_queue USING btree (status, requested_at);


--
-- Name: policy_dryrun_result_apply_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_dryrun_result_apply_idx ON governance.policy_dryrun_result USING btree (apply_id, created_at DESC);


--
-- Name: policy_execution_log_started_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_execution_log_started_idx ON governance.policy_execution_log USING btree (started_at DESC);


--
-- Name: policy_feedback_created_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_feedback_created_idx ON governance.policy_feedback USING btree (created_at DESC);


--
-- Name: policy_learning_event_at_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX policy_learning_event_at_idx ON governance.policy_learning_event USING btree (at DESC);


--
-- Name: rollback_exec_started_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX rollback_exec_started_idx ON governance.rollback_execution_log USING btree (started_at DESC);


--
-- Name: rollback_plan_created_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX rollback_plan_created_idx ON governance.rollback_plan USING btree (created_at DESC);


--
-- Name: sla_alert_event_created_idx; Type: INDEX; Schema: governance; Owner: -
--

CREATE INDEX sla_alert_event_created_idx ON governance.sla_alert_event USING btree (created_at DESC);


--
-- Name: ux_approval_request_company_approved_once; Type: INDEX; Schema: governance; Owner: -
--

CREATE UNIQUE INDEX ux_approval_request_company_approved_once ON governance.approval_request USING btree (company_id) WHERE (status = 'approved'::text);


--
-- Name: ux_governance_approval_request_company_approved_once; Type: INDEX; Schema: governance; Owner: -
--

CREATE UNIQUE INDEX ux_governance_approval_request_company_approved_once ON governance.approval_request USING btree (company_id) WHERE (status = 'approved'::text);


--
--



--
-- Name: idx_integration_outbox_company; Type: INDEX; Schema: integration; Owner: -
--

CREATE INDEX idx_integration_outbox_company ON integration.integration_outbox USING btree (company_id);


--
-- Name: idx_integration_outbox_retry; Type: INDEX; Schema: integration; Owner: -
--

CREATE INDEX idx_integration_outbox_retry ON integration.integration_outbox USING btree (next_retry_at);


--
-- Name: idx_integration_outbox_status; Type: INDEX; Schema: integration; Owner: -
--

CREATE INDEX idx_integration_outbox_status ON integration.integration_outbox USING btree (dispatch_status);


--
-- Name: idx_siem_queue_status; Type: INDEX; Schema: integration; Owner: -
--

CREATE INDEX idx_siem_queue_status ON integration.siem_delivery_queue USING btree (status, enqueued_at);


--
-- Name: ix_webhook_endpoint_company_active; Type: INDEX; Schema: integration; Owner: -
--

CREATE INDEX ix_webhook_endpoint_company_active ON integration.webhook_endpoint USING btree (company_id, is_active, created_at DESC);


--
-- Name: idx_item_company; Type: INDEX; Schema: master; Owner: -
--

CREATE INDEX idx_item_company ON master.item USING btree (company_id);


--
-- Name: idx_item_status; Type: INDEX; Schema: master; Owner: -
--

CREATE INDEX idx_item_status ON master.item USING btree (company_id, item_status);


--
-- Name: ux_item_company_name; Type: INDEX; Schema: master; Owner: -
--

CREATE UNIQUE INDEX ux_item_company_name ON master.item USING btree (company_id, item_name);


--
--



--
-- Name: ix_asset_link_primary; Type: INDEX; Schema: media; Owner: -
--



--
-- Name: idx_ai_event_company_status; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_ai_event_company_status ON notify.ai_event USING btree (company_id, status);


--
-- Name: idx_approval_company_status; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_approval_company_status ON notify.approval_request USING btree (company_id, status);


--
-- Name: idx_approval_request_company_status; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_approval_request_company_status ON notify.approval_request USING btree (company_id, status);


--
--



--
--



--
-- Name: idx_notify_log_company_status; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_notify_log_company_status ON notify.notification_log USING btree (company_id, status);


--
-- Name: idx_notify_log_created_at; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_notify_log_created_at ON notify.notification_log USING btree (created_at);


--
-- Name: idx_notify_log_retry; Type: INDEX; Schema: notify; Owner: -
--

CREATE INDEX idx_notify_log_retry ON notify.notification_log USING btree (status, retry_count);


--
-- Name: notification_log_idem_uk; Type: INDEX; Schema: notify; Owner: -
--

CREATE UNIQUE INDEX notification_log_idem_uk ON notify.notification_log USING btree (company_id, sla_violation_id, route_key, line_user_id) WHERE (sla_violation_id IS NOT NULL);


--
-- Name: idx_ops_job_pending; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX idx_ops_job_pending ON ops.ops_job_queue USING btree (job_status, created_at);


--
-- Name: ix_notification_outbox_pick; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notification_outbox_pick ON ops.notification_outbox USING btree (status, retry_count, created_at);


--
-- Name: ix_notification_pick; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notification_pick ON ops.notification_outbox USING btree (status, run_after, notification_id);


--
-- Name: ix_notify_queue_dedupe; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notify_queue_dedupe ON ops.notify_queue USING btree (dedupe_hash);


--
-- Name: ix_notify_queue_next_retry; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notify_queue_next_retry ON ops.notify_queue USING btree (next_retry_at);


--
-- Name: ix_notify_queue_nextretry; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notify_queue_nextretry ON ops.notify_queue USING btree (next_retry_at, status);


--
-- Name: ix_notify_queue_status; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_notify_queue_status ON ops.notify_queue USING btree (status, created_at DESC);


--
-- Name: ix_ops_alert_open; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_alert_open ON ops.alert USING btree (company_id, status, created_at DESC);


--
-- Name: ix_ops_job_queue_business; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_job_queue_business ON ops.ops_job_queue USING btree (business_table, business_id);


--
-- Name: ix_ops_job_queue_locked; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_job_queue_locked ON ops.ops_job_queue USING btree (locked_at);


--
-- Name: ix_ops_job_queue_pick; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_job_queue_pick ON ops.ops_job_queue USING btree (status, run_after, priority, job_id);


--
-- Name: ix_ops_job_result_job; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_job_result_job ON ops.ops_job_result USING btree (job_id);


--
-- Name: ix_ops_job_result_job_id; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_ops_job_result_job_id ON ops.ops_job_result USING btree (job_id);


--
-- Name: ix_outbox_status; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX ix_outbox_status ON ops.notification_outbox USING btree (status, created_at);


--
-- Name: job_exec_idem_idx; Type: INDEX; Schema: ops; Owner: -
--

CREATE UNIQUE INDEX job_exec_idem_idx ON ops.job_execution_log USING btree (company_id, job_name, ((detail ->> 'outbox_id'::text))) WHERE (detail ? 'outbox_id'::text);


--
-- Name: job_execution_log_company_idx; Type: INDEX; Schema: ops; Owner: -
--

CREATE INDEX job_execution_log_company_idx ON ops.job_execution_log USING btree (company_id, started_at DESC);


--
-- Name: sla_violation_idem_idx; Type: INDEX; Schema: ops; Owner: -
--

CREATE UNIQUE INDEX sla_violation_idem_idx ON ops.sla_violation USING btree (company_id, rule_key, status) WHERE (status = 'open'::text);


--
-- Name: ux_ops_send_idempotent; Type: INDEX; Schema: ops; Owner: -
--

CREATE UNIQUE INDEX ux_ops_send_idempotent ON ops.document_send_history USING btree (document_type_code, document_id, channel_code, resend_type_code, created_at);


--
-- Name: idx_supplier_address_supplier; Type: INDEX; Schema: purchase; Owner: -
--

CREATE INDEX idx_supplier_address_supplier ON purchase.supplier_address USING btree (supplier_id);


--
-- Name: idx_supplier_contact_supplier; Type: INDEX; Schema: purchase; Owner: -
--

CREATE INDEX idx_supplier_contact_supplier ON purchase.supplier_contact USING btree (supplier_id);


--
-- Name: idx_customer_address_customer; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_customer_address_customer ON sales.customer_address USING btree (customer_id);


--
-- Name: idx_customer_contact_customer; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_customer_contact_customer ON sales.customer_contact USING btree (customer_id);


--
-- Name: idx_price_company_item; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_price_company_item ON sales.price_history USING btree (company_id, item_id);


--
-- Name: idx_price_effective; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_price_effective ON sales.price_history USING btree (company_id, effective_date);


--
-- Name: idx_qol_company; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_qol_company ON sales.quotation_order_link USING btree (company_id);


--
-- Name: idx_sale_event_company; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_sale_event_company ON sales.sale_event USING btree (company_id);


--
-- Name: idx_sale_event_event_date; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_sale_event_event_date ON sales.sale_event USING btree (event_date);


--
-- Name: idx_sale_event_item; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_sale_event_item ON sales.sale_event USING btree (item_id);


--
-- Name: idx_shipping_revision_company; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_shipping_revision_company ON sales.shipping_revision USING btree (company_id);


--
-- Name: idx_shipping_revision_shipping; Type: INDEX; Schema: sales; Owner: -
--

CREATE INDEX idx_shipping_revision_shipping ON sales.shipping_revision USING btree (shipping_id);


--
-- Name: ux_price_item_effective; Type: INDEX; Schema: sales; Owner: -
--

CREATE UNIQUE INDEX ux_price_item_effective ON sales.price_history USING btree (company_id, item_id, effective_date);


--
-- Name: ix_ai_signal_pick; Type: INDEX; Schema: system; Owner: -
--

CREATE INDEX ix_ai_signal_pick ON system.ai_signal USING btree (status, created_at);


--
-- Name: ix_ai_task_pick; Type: INDEX; Schema: system; Owner: -
--

CREATE INDEX ix_ai_task_pick ON system.ai_task USING btree (status, priority, requested_at);


--
-- Name: ix_exec_run_request_pick; Type: INDEX; Schema: system; Owner: -
--

CREATE INDEX ix_exec_run_request_pick ON system.exec_run_request USING btree (status, priority, requested_at);


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: ai_decision_log trg_enqueue_notify_from_decision; Type: TRIGGER; Schema: ai; Owner: -
--

CREATE TRIGGER trg_enqueue_notify_from_decision AFTER INSERT ON ai.ai_decision_log FOR EACH ROW EXECUTE FUNCTION ai.fn_enqueue_notifications_from_decision();


--
-- Name: ai_job trg_ai_job_apply_master; Type: TRIGGER; Schema: analytics; Owner: -
--

CREATE TRIGGER trg_ai_job_apply_master BEFORE INSERT OR UPDATE OF job_type, requires_approval ON analytics.ai_job FOR EACH ROW EXECUTE FUNCTION analytics.trg_ai_job_apply_master();


--
--



--
-- Name: policy_rollout trg_policy_rollout_touch; Type: TRIGGER; Schema: approval; Owner: -
--

CREATE TRIGGER trg_policy_rollout_touch BEFORE UPDATE ON approval.policy_rollout FOR EACH ROW EXECUTE FUNCTION approval.touch_updated_at();


--
--



--
--



--
-- Name: schema_change_request trg_enqueue_schema_ai_review; Type: TRIGGER; Schema: ci; Owner: -
--

CREATE TRIGGER trg_enqueue_schema_ai_review AFTER INSERT ON ci.schema_change_request FOR EACH ROW EXECUTE FUNCTION ci.enqueue_schema_ai_review();


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: bank_account trg_require_reason_code; Type: TRIGGER; Schema: finance; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON finance.bank_account FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: bank_statement_header trg_require_reason_code; Type: TRIGGER; Schema: finance; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON finance.bank_statement_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: bank_statement_line trg_require_reason_code; Type: TRIGGER; Schema: finance; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON finance.bank_statement_line FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: payment trg_require_reason_code; Type: TRIGGER; Schema: finance; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON finance.payment FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: payment_allocation trg_require_reason_code; Type: TRIGGER; Schema: finance; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON finance.payment_allocation FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: attendance_log trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.attendance_log FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: employee trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.employee FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: employment_contract trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.employment_contract FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: hr_department trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.hr_department FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: hr_position trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.hr_position FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: leave_request trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.leave_request FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: leave_type trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.leave_type FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: payroll_run trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.payroll_run FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: payroll_slip trg_require_reason_code; Type: TRIGGER; Schema: hr; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON hr.payroll_slip FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: integration_outbox trg_set_updated_at; Type: TRIGGER; Schema: integration; Owner: -
--

CREATE TRIGGER trg_set_updated_at BEFORE UPDATE ON integration.integration_outbox FOR EACH ROW EXECUTE FUNCTION integration.set_updated_at();


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: bom_detail trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.bom_detail FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: bom_header trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.bom_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: manufacturing_cost_snapshot trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.manufacturing_cost_snapshot FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: manufacturing_execution trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.manufacturing_execution FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: mps_run trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.mps_run FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: mrp_allocation trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.mrp_allocation FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: mrp_run trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.mrp_run FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: process_master trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.process_master FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: routing_operation trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.routing_operation FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: yield_metric trg_require_reason_code; Type: TRIGGER; Schema: manufacturing; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON manufacturing.yield_metric FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: ops_job_result t_after_job_result; Type: TRIGGER; Schema: ops; Owner: -
--

CREATE TRIGGER t_after_job_result AFTER INSERT OR UPDATE OF result_status ON ops.ops_job_result FOR EACH ROW EXECUTE FUNCTION ops.trg_after_job_result();


--
-- Name: alert tr_ops_alert_enqueue_notify; Type: TRIGGER; Schema: ops; Owner: -
--

CREATE TRIGGER tr_ops_alert_enqueue_notify AFTER INSERT ON ops.alert FOR EACH ROW EXECUTE FUNCTION ops.tg_alert_enqueue_notify();


--
-- Name: business_event trg_enqueue_business_approval; Type: TRIGGER; Schema: ops; Owner: -
--

CREATE TRIGGER trg_enqueue_business_approval AFTER INSERT ON ops.business_event FOR EACH ROW EXECUTE FUNCTION ops.enqueue_business_approval();


--
-- Name: ops_job_queue trg_ops_job_queue_touch; Type: TRIGGER; Schema: ops; Owner: -
--

CREATE TRIGGER trg_ops_job_queue_touch BEFORE UPDATE ON ops.ops_job_queue FOR EACH ROW EXECUTE FUNCTION ops.tg_touch_updated_at();


--
--



--
-- Name: v_core_company trg_core_company_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_company_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_company FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_company_iud();


--
-- Name: v_core_company_license trg_core_company_license_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_company_license_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_company_license FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_company_license_iud();


--
--



--
-- Name: v_core_journal_source_link trg_core_journal_source_link_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_journal_source_link_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_journal_source_link FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_journal_source_link_iud();


--
-- Name: v_core_payment_term trg_core_payment_term_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_payment_term_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_payment_term FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_payment_term_iud();


--
-- Name: v_core_posting_profile trg_core_posting_profile_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_posting_profile_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_posting_profile FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_posting_profile_iud();


--
-- Name: v_core_status_history trg_core_status_history_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_core_status_history_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_core_status_history FOR EACH ROW EXECUTE FUNCTION public.trg_v_core_status_history_iud();


--
-- Name: v_finance_bank_account trg_finance_bank_account_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_finance_bank_account_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_finance_bank_account FOR EACH ROW EXECUTE FUNCTION public.trg_v_finance_bank_account_iud();


--
-- Name: v_finance_bank_statement_line trg_finance_bank_statement_line_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_finance_bank_statement_line_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_finance_bank_statement_line FOR EACH ROW EXECUTE FUNCTION public.trg_v_finance_bank_statement_line_iud();


--
-- Name: v_finance_payment_allocation trg_finance_payment_allocation_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_finance_payment_allocation_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_finance_payment_allocation FOR EACH ROW EXECUTE FUNCTION public.trg_v_finance_payment_allocation_iud();


--
-- Name: v_finance_payment trg_finance_payment_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_finance_payment_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_finance_payment FOR EACH ROW EXECUTE FUNCTION public.trg_v_finance_payment_iud();


--
-- Name: v_hr_attendance_log trg_hr_attendance_log_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_attendance_log_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_attendance_log FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_attendance_log_iud();


--
-- Name: v_hr_employee trg_hr_employee_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_employee_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_employee FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_employee_iud();


--
-- Name: v_hr_employment_contract trg_hr_employment_contract_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_employment_contract_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_employment_contract FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_employment_contract_iud();


--
-- Name: v_hr_leave_request trg_hr_leave_request_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_leave_request_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_leave_request FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_leave_request_iud();


--
-- Name: v_hr_payroll_run trg_hr_payroll_run_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_payroll_run_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_payroll_run FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_payroll_run_iud();


--
-- Name: v_hr_payroll_slip trg_hr_payroll_slip_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_hr_payroll_slip_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_hr_payroll_slip FOR EACH ROW EXECUTE FUNCTION public.trg_v_hr_payroll_slip_iud();


--
-- Name: v_manufacturing_manufacturing_cost_snapshot trg_manufacturing_manufacturing_cost_snapshot_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_manufacturing_cost_snapshot_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_manufacturing_cost_snapshot FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_manufacturing_cost_snapshot_iud();


--
-- Name: v_manufacturing_mps_run trg_manufacturing_mps_run_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_mps_run_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_mps_run FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_mps_run_iud();


--
-- Name: v_manufacturing_mrp_allocation trg_manufacturing_mrp_allocation_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_mrp_allocation_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_mrp_allocation FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_mrp_allocation_iud();


--
-- Name: v_manufacturing_mrp_run trg_manufacturing_mrp_run_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_mrp_run_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_mrp_run FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_mrp_run_iud();


--
-- Name: v_manufacturing_routing_operation trg_manufacturing_routing_operation_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_routing_operation_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_routing_operation FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_routing_operation_iud();


--
-- Name: v_manufacturing_yield_metric trg_manufacturing_yield_metric_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_manufacturing_yield_metric_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_manufacturing_yield_metric FOR EACH ROW EXECUTE FUNCTION public.trg_v_manufacturing_yield_metric_iud();


--
-- Name: v_purchase_purchase_invoice trg_purchase_purchase_invoice_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_purchase_invoice_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_purchase_invoice FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_purchase_invoice_iud();


--
-- Name: v_purchase_purchase_quotation trg_purchase_purchase_quotation_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_purchase_quotation_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_purchase_quotation FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_purchase_quotation_iud();


--
-- Name: v_purchase_purchase_requisition trg_purchase_purchase_requisition_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_purchase_requisition_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_purchase_requisition FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_purchase_requisition_iud();


--
-- Name: v_purchase_purchase_three_way_match trg_purchase_purchase_three_way_match_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_purchase_three_way_match_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_purchase_three_way_match FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_purchase_three_way_match_iud();


--
-- Name: v_purchase_supplier_address trg_purchase_supplier_address_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_supplier_address_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_supplier_address FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_supplier_address_iud();


--
-- Name: v_purchase_supplier_contact trg_purchase_supplier_contact_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_supplier_contact_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_supplier_contact FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_supplier_contact_iud();


--
-- Name: v_purchase_supplier_payment_term trg_purchase_supplier_payment_term_iud; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER trg_purchase_supplier_payment_term_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_purchase_supplier_payment_term FOR EACH ROW EXECUTE FUNCTION public.trg_v_purchase_supplier_payment_term_iud();


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: purchase_invoice trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_invoice FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: purchase_order_header trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_order_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: purchase_quotation trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_quotation FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: purchase_receipt trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_receipt FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: purchase_requisition trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_requisition FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: purchase_three_way_match trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.purchase_three_way_match FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: supplier_address trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.supplier_address FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: supplier_contact trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.supplier_contact FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: supplier_master trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.supplier_master FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: supplier_payment_term trg_require_reason_code; Type: TRIGGER; Schema: purchase; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON purchase.supplier_payment_term FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: billing_header trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.billing_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: customer trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.customer FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: customer_address trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.customer_address FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: customer_contact trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.customer_contact FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: customer_payment_term trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.customer_payment_term FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: invoice_pdf trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.invoice_pdf FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: item_category trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.item_category FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: order_header trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.order_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
-- Name: return_header trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.return_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
--



--
-- Name: shipping_header trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
--

CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.shipping_header FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();


--
--



--
--



--
--



--
--



--
-- Name: exec_command trg_exec_command_updated_at; Type: TRIGGER; Schema: system; Owner: -
--

CREATE TRIGGER trg_exec_command_updated_at BEFORE UPDATE ON system.exec_command FOR EACH ROW EXECUTE FUNCTION system.tg_set_updated_at();


--
--



--
--



--
-- Name: exec_run_request trg_exec_run_notify; Type: TRIGGER; Schema: system; Owner: -
--

CREATE TRIGGER trg_exec_run_notify AFTER UPDATE ON system.exec_run_request FOR EACH ROW EXECUTE FUNCTION system.tg_exec_run_notify();


--
-- Name: loop_config trg_loop_config_updated_at; Type: TRIGGER; Schema: system; Owner: -
--

CREATE TRIGGER trg_loop_config_updated_at BEFORE UPDATE ON system.loop_config FOR EACH ROW EXECUTE FUNCTION system.tg_set_updated_at();


--
--



--
--



--
-- Name: invoice_period fk_invoice_period_line; Type: FK CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.invoice_period
    ADD CONSTRAINT fk_invoice_period_line FOREIGN KEY (invoice_line_id) REFERENCES billing.invoice_line(invoice_line_id) ON DELETE CASCADE;


--
-- Name: journal_candidate fk_jc_invoice_period; Type: FK CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.journal_candidate
    ADD CONSTRAINT fk_jc_invoice_period FOREIGN KEY (invoice_period_id) REFERENCES accounting.invoice_period(invoice_period_id) ON DELETE CASCADE;


--
-- Name: revenue_recognition_candidate fk_rrc_invoice_period; Type: FK CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.revenue_recognition_candidate
    ADD CONSTRAINT fk_rrc_invoice_period FOREIGN KEY (invoice_period_id) REFERENCES accounting.invoice_period(invoice_period_id) ON DELETE CASCADE;


--
-- Name: paper_send_fee_journal paper_send_fee_journal_send_history_id_fkey; Type: FK CONSTRAINT; Schema: accounting; Owner: -
--

ALTER TABLE ONLY accounting.paper_send_fee_journal
    ADD CONSTRAINT paper_send_fee_journal_send_history_id_fkey FOREIGN KEY (send_history_id) REFERENCES ops.document_send_history(send_history_id);


--
-- Name: ai_agent_policy_binding ai_agent_policy_binding_policy_set_id_fkey; Type: FK CONSTRAINT; Schema: ai; Owner: -
--

ALTER TABLE ONLY ai.ai_agent_policy_binding
    ADD CONSTRAINT ai_agent_policy_binding_policy_set_id_fkey FOREIGN KEY (policy_set_id) REFERENCES ai.ai_policy_set(policy_set_id) ON DELETE CASCADE;


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: fact_metric fact_metric_company_id_fkey; Type: FK CONSTRAINT; Schema: analytics; Owner: -
--

ALTER TABLE ONLY analytics.fact_metric
    ADD CONSTRAINT fact_metric_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: billing_payment billing_payment_invoice_id_fkey; Type: FK CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.billing_payment
    ADD CONSTRAINT billing_payment_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES approval.billing_invoice(invoice_id);


--
-- Name: company_plan company_plan_plan_code_fkey; Type: FK CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.company_plan
    ADD CONSTRAINT company_plan_plan_code_fkey FOREIGN KEY (plan_code) REFERENCES approval.plan_master(plan_code);


--
-- Name: invoice_delivery_log invoice_delivery_log_invoice_id_fkey; Type: FK CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.invoice_delivery_log
    ADD CONSTRAINT invoice_delivery_log_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES approval.billing_invoice(invoice_id);


--
-- Name: saas_company_map saas_company_map_subscription_id_fkey; Type: FK CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_company_map
    ADD CONSTRAINT saas_company_map_subscription_id_fkey FOREIGN KEY (subscription_id) REFERENCES approval.saas_subscription(subscription_id);


--
-- Name: saas_subscription saas_subscription_plan_code_fkey; Type: FK CONSTRAINT; Schema: approval; Owner: -
--

ALTER TABLE ONLY approval.saas_subscription
    ADD CONSTRAINT saas_subscription_plan_code_fkey FOREIGN KEY (plan_code) REFERENCES approval.saas_plan(plan_code);


--
--



--
-- Name: checkout_session checkout_session_invoice_id_fkey; Type: FK CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.checkout_session
    ADD CONSTRAINT checkout_session_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES billing.invoice(invoice_id);


--
-- Name: invoice_line invoice_line_invoice_id_fkey; Type: FK CONSTRAINT; Schema: billing; Owner: -
--

ALTER TABLE ONLY billing.invoice_line
    ADD CONSTRAINT invoice_line_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES billing.invoice(invoice_id);


--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: iso_clause iso_clause_iso_standard_id_fkey; Type: FK CONSTRAINT; Schema: compliance; Owner: -
--

ALTER TABLE ONLY compliance.iso_clause
    ADD CONSTRAINT iso_clause_iso_standard_id_fkey FOREIGN KEY (iso_standard_id) REFERENCES compliance.iso_standard(iso_standard_id) ON DELETE CASCADE;


--
--



--
-- Name: accounts accounts_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.accounts
    ADD CONSTRAINT accounts_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: app_user app_user_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.app_user
    ADD CONSTRAINT app_user_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: company_license company_license_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_license
    ADD CONSTRAINT company_license_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: company_license company_license_license_code_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_license
    ADD CONSTRAINT company_license_license_code_fkey FOREIGN KEY (license_code) REFERENCES core.license_master(code);


--
--



--
-- Name: company_users company_users_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_users
    ADD CONSTRAINT company_users_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: company_users company_users_user_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.company_users
    ADD CONSTRAINT company_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE;


--
-- Name: document_sequence document_sequence_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.document_sequence
    ADD CONSTRAINT document_sequence_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: entity_attribute_value entity_attribute_value_attribute_def_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.entity_attribute_value
    ADD CONSTRAINT entity_attribute_value_attribute_def_id_fkey FOREIGN KEY (attribute_def_id) REFERENCES core.entity_attribute_def(attribute_def_id) ON DELETE CASCADE;


--
-- Name: journal_entries journal_entries_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_entries
    ADD CONSTRAINT journal_entries_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: journal_entries journal_entries_created_by_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_entries
    ADD CONSTRAINT journal_entries_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
-- Name: journal_entries journal_entries_period_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_entries


--
-- Name: journal_lines journal_lines_account_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_lines
    ADD CONSTRAINT journal_lines_account_id_fkey FOREIGN KEY (account_id) REFERENCES core.accounts(account_id);


--
-- Name: journal_lines journal_lines_journal_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_lines
    ADD CONSTRAINT journal_lines_journal_id_fkey FOREIGN KEY (journal_id) REFERENCES core.journal_entries(journal_id) ON DELETE CASCADE;


--
-- Name: journal_source_link journal_source_link_journal_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.journal_source_link
    ADD CONSTRAINT journal_source_link_journal_id_fkey FOREIGN KEY (journal_id) REFERENCES core.journal_entries(journal_id) ON DELETE CASCADE;


--
-- Name: login_history login_history_user_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.login_history
    ADD CONSTRAINT login_history_user_id_fkey FOREIGN KEY (user_id) REFERENCES core.app_user(user_id) ON DELETE CASCADE;


--
--



--
--



--
--



--
-- Name: posting_profile posting_profile_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile
    ADD CONSTRAINT posting_profile_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: posting_profile posting_profile_credit_account_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile
    ADD CONSTRAINT posting_profile_credit_account_id_fkey FOREIGN KEY (credit_account_id) REFERENCES core.accounts(account_id);


--
-- Name: posting_profile posting_profile_debit_account_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.posting_profile
    ADD CONSTRAINT posting_profile_debit_account_id_fkey FOREIGN KEY (debit_account_id) REFERENCES core.accounts(account_id);


--
-- Name: status_history status_history_changed_by_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_history
    ADD CONSTRAINT status_history_changed_by_fkey FOREIGN KEY (changed_by) REFERENCES core.app_user(user_id);


--
-- Name: status_history status_history_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.status_history
    ADD CONSTRAINT status_history_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: uom_conversion uom_conversion_from_uom_code_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.uom_conversion
    ADD CONSTRAINT uom_conversion_from_uom_code_fkey FOREIGN KEY (from_uom_code) REFERENCES core.uom(uom_code);


--
-- Name: uom_conversion uom_conversion_to_uom_code_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
--

ALTER TABLE ONLY core.uom_conversion
    ADD CONSTRAINT uom_conversion_to_uom_code_fkey FOREIGN KEY (to_uom_code) REFERENCES core.uom(uom_code);


--
--



--
--



--
-- Name: codegen_artifact codegen_artifact_run_id_fkey; Type: FK CONSTRAINT; Schema: devops; Owner: -
--

ALTER TABLE ONLY devops.codegen_artifact
    ADD CONSTRAINT codegen_artifact_run_id_fkey FOREIGN KEY (run_id) REFERENCES devops.codegen_run(run_id);


--
-- Name: bank_account bank_account_company_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_account
    ADD CONSTRAINT bank_account_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: bank_statement_header bank_statement_header_bank_account_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_header
    ADD CONSTRAINT bank_statement_header_bank_account_id_fkey FOREIGN KEY (bank_account_id) REFERENCES finance.bank_account(bank_account_id) ON DELETE CASCADE;


--
-- Name: bank_statement_line bank_statement_line_bank_statement_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.bank_statement_line
    ADD CONSTRAINT bank_statement_line_bank_statement_id_fkey FOREIGN KEY (bank_statement_id) REFERENCES finance.bank_statement_header(bank_statement_id) ON DELETE CASCADE;


--
-- Name: payment_allocation payment_allocation_payment_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment_allocation
    ADD CONSTRAINT payment_allocation_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES finance.payment(payment_id) ON DELETE CASCADE;


--
-- Name: payment payment_bank_account_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment
    ADD CONSTRAINT payment_bank_account_id_fkey FOREIGN KEY (bank_account_id) REFERENCES finance.bank_account(bank_account_id);


--
-- Name: payment payment_company_id_fkey; Type: FK CONSTRAINT; Schema: finance; Owner: -
--

ALTER TABLE ONLY finance.payment
    ADD CONSTRAINT payment_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: approval_action_log approval_action_req_fk; Type: FK CONSTRAINT; Schema: govern; Owner: -
--

ALTER TABLE ONLY govern.approval_action_log
    ADD CONSTRAINT approval_action_req_fk FOREIGN KEY (approval_request_id) REFERENCES govern.approval_request(approval_request_id) ON DELETE CASCADE;


--
-- Name: business_rule_action business_rule_action_business_rule_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_action
    ADD CONSTRAINT business_rule_action_business_rule_id_fkey FOREIGN KEY (business_rule_id) REFERENCES governance.business_rule(business_rule_id) ON DELETE CASCADE;


--
-- Name: business_rule business_rule_company_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule
    ADD CONSTRAINT business_rule_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: business_rule_condition business_rule_condition_business_rule_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.business_rule_condition
    ADD CONSTRAINT business_rule_condition_business_rule_id_fkey FOREIGN KEY (business_rule_id) REFERENCES governance.business_rule(business_rule_id) ON DELETE CASCADE;


--
-- Name: contract_header contract_header_company_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.contract_header
    ADD CONSTRAINT contract_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: document_archive document_archive_company_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_archive
    ADD CONSTRAINT document_archive_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: document_archive document_archive_document_category_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.document_archive
    ADD CONSTRAINT document_archive_document_category_id_fkey FOREIGN KEY (document_category_id) REFERENCES governance.document_category(document_category_id);


--
-- Name: policy_change_queue policy_change_queue_source_alert_event_id_fkey; Type: FK CONSTRAINT; Schema: governance; Owner: -
--

ALTER TABLE ONLY governance.policy_change_queue


--
-- Name: attendance_log attendance_log_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.attendance_log
    ADD CONSTRAINT attendance_log_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: attendance_log attendance_log_employee_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.attendance_log
    ADD CONSTRAINT attendance_log_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE;


--
-- Name: employee employee_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee
    ADD CONSTRAINT employee_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: employee employee_department_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee
    ADD CONSTRAINT employee_department_id_fkey FOREIGN KEY (department_id) REFERENCES hr.hr_department(department_id);


--
-- Name: employee employee_position_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employee
    ADD CONSTRAINT employee_position_id_fkey FOREIGN KEY (position_id) REFERENCES hr.hr_position(position_id);


--
-- Name: employment_contract employment_contract_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employment_contract
    ADD CONSTRAINT employment_contract_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: employment_contract employment_contract_employee_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.employment_contract
    ADD CONSTRAINT employment_contract_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE;


--
-- Name: hr_department hr_department_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_department
    ADD CONSTRAINT hr_department_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: hr_position hr_position_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.hr_position
    ADD CONSTRAINT hr_position_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: leave_request leave_request_approved_by_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request
    ADD CONSTRAINT leave_request_approved_by_fkey FOREIGN KEY (approved_by) REFERENCES core.app_user(user_id);


--
-- Name: leave_request leave_request_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request
    ADD CONSTRAINT leave_request_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: leave_request leave_request_employee_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request
    ADD CONSTRAINT leave_request_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id) ON DELETE CASCADE;


--
-- Name: leave_request leave_request_leave_type_code_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.leave_request
    ADD CONSTRAINT leave_request_leave_type_code_fkey FOREIGN KEY (leave_type_code) REFERENCES hr.leave_type(leave_type_code);


--
-- Name: payroll_run payroll_run_company_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_run
    ADD CONSTRAINT payroll_run_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: payroll_slip payroll_slip_employee_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_slip
    ADD CONSTRAINT payroll_slip_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES hr.employee(employee_id);


--
-- Name: payroll_slip payroll_slip_payroll_run_id_fkey; Type: FK CONSTRAINT; Schema: hr; Owner: -
--

ALTER TABLE ONLY hr.payroll_slip
    ADD CONSTRAINT payroll_slip_payroll_run_id_fkey FOREIGN KEY (payroll_run_id) REFERENCES hr.payroll_run(payroll_run_id) ON DELETE CASCADE;


--
-- Name: api_credential api_credential_external_system_id_fkey; Type: FK CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.api_credential
    ADD CONSTRAINT api_credential_external_system_id_fkey FOREIGN KEY (external_system_id) REFERENCES integration.external_system(external_system_id) ON DELETE CASCADE;


--
-- Name: external_system external_system_company_id_fkey; Type: FK CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.external_system
    ADD CONSTRAINT external_system_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: integration_job integration_job_external_system_id_fkey; Type: FK CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_job
    ADD CONSTRAINT integration_job_external_system_id_fkey FOREIGN KEY (external_system_id) REFERENCES integration.external_system(external_system_id) ON DELETE CASCADE;


--
-- Name: integration_log integration_log_integration_job_id_fkey; Type: FK CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.integration_log
    ADD CONSTRAINT integration_log_integration_job_id_fkey FOREIGN KEY (integration_job_id) REFERENCES integration.integration_job(integration_job_id) ON DELETE CASCADE;


--
-- Name: siem_delivery_queue siem_delivery_queue_endpoint_id_fkey; Type: FK CONSTRAINT; Schema: integration; Owner: -
--

ALTER TABLE ONLY integration.siem_delivery_queue
    ADD CONSTRAINT siem_delivery_queue_endpoint_id_fkey FOREIGN KEY (endpoint_id) REFERENCES integration.siem_endpoint(endpoint_id) ON DELETE CASCADE;


--
-- Name: reflected_event fk_reflected_shipment_line; Type: FK CONSTRAINT; Schema: inventory; Owner: -
--

ALTER TABLE ONLY inventory.reflected_event
    ADD CONSTRAINT fk_reflected_shipment_line FOREIGN KEY (shipment_line_id) REFERENCES shipping.shipment_line(shipment_line_id);


--
-- Name: company_feature company_feature_feature_key_fkey; Type: FK CONSTRAINT; Schema: licensing; Owner: -
--

ALTER TABLE ONLY licensing.company_feature
    ADD CONSTRAINT company_feature_feature_key_fkey FOREIGN KEY (feature_key) REFERENCES licensing.feature_master(feature_key);


--
-- Name: bom_detail bom_detail_bom_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_detail
    ADD CONSTRAINT bom_detail_bom_id_fkey FOREIGN KEY (bom_id) REFERENCES manufacturing.bom_header(bom_id) ON DELETE CASCADE;


--
-- Name: bom_header bom_header_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.bom_header
    ADD CONSTRAINT bom_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: manufacturing_cost_snapshot manufacturing_cost_snapshot_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_cost_snapshot
    ADD CONSTRAINT manufacturing_cost_snapshot_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: manufacturing_execution manufacturing_execution_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.manufacturing_execution
    ADD CONSTRAINT manufacturing_execution_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: mps_run mps_run_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mps_run
    ADD CONSTRAINT mps_run_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: mrp_run mrp_run_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.mrp_run
    ADD CONSTRAINT mrp_run_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: process_master process_master_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.process_master
    ADD CONSTRAINT process_master_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: routing_operation routing_operation_process_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.routing_operation
    ADD CONSTRAINT routing_operation_process_id_fkey FOREIGN KEY (process_id) REFERENCES manufacturing.process_master(process_id);


--
-- Name: yield_metric yield_metric_company_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.yield_metric
    ADD CONSTRAINT yield_metric_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: yield_metric yield_metric_process_id_fkey; Type: FK CONSTRAINT; Schema: manufacturing; Owner: -
--

ALTER TABLE ONLY manufacturing.yield_metric
    ADD CONSTRAINT yield_metric_process_id_fkey FOREIGN KEY (process_id) REFERENCES manufacturing.process_master(process_id);


--
-- Name: shelf shelf_storage_location_id_fkey; Type: FK CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.shelf
    ADD CONSTRAINT shelf_storage_location_id_fkey FOREIGN KEY (storage_location_id) REFERENCES master.storage_location(storage_location_id);


--
-- Name: storage_location storage_location_warehouse_id_fkey; Type: FK CONSTRAINT; Schema: master; Owner: -
--

ALTER TABLE ONLY master.storage_location
    ADD CONSTRAINT storage_location_warehouse_id_fkey FOREIGN KEY (warehouse_id) REFERENCES master.warehouse(warehouse_id);


--
-- Name: asset_link asset_link_asset_id_fkey; Type: FK CONSTRAINT; Schema: media; Owner: -
--

ALTER TABLE ONLY media.asset_link
    ADD CONSTRAINT asset_link_asset_id_fkey FOREIGN KEY (asset_id) REFERENCES media.asset(asset_id) ON DELETE CASCADE;


--
-- Name: ai_event ai_event_ai_rule_id_fkey; Type: FK CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.ai_event
    ADD CONSTRAINT ai_event_ai_rule_id_fkey FOREIGN KEY (ai_rule_id) REFERENCES notify.ai_rule(ai_rule_id) ON DELETE SET NULL;


--
-- Name: approval_action_log approval_action_log_approval_request_id_fkey; Type: FK CONSTRAINT; Schema: notify; Owner: -
--

ALTER TABLE ONLY notify.approval_action_log
    ADD CONSTRAINT approval_action_log_approval_request_id_fkey FOREIGN KEY (approval_request_id) REFERENCES notify.approval_request(approval_request_id) ON DELETE CASCADE;


--
-- Name: alert_ack alert_ack_alert_id_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.alert_ack
    ADD CONSTRAINT alert_ack_alert_id_fkey FOREIGN KEY (alert_id) REFERENCES ops.alert(alert_id) ON DELETE CASCADE;


--
-- Name: document_file document_file_document_type_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_file
    ADD CONSTRAINT document_file_document_type_code_fkey FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code);


--
-- Name: document_send_history document_send_history_channel_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_history
    ADD CONSTRAINT document_send_history_channel_code_fkey FOREIGN KEY (channel_code) REFERENCES ops.send_channel_master(channel_code);


--
-- Name: document_send_history document_send_history_document_type_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_history
    ADD CONSTRAINT document_send_history_document_type_code_fkey FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code);


--
-- Name: document_send_history document_send_history_resend_type_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.document_send_history
    ADD CONSTRAINT document_send_history_resend_type_code_fkey FOREIGN KEY (resend_type_code) REFERENCES ops.resend_type_master(resend_type_code);


--
-- Name: ops_job_result fk_ops_job_result_job; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_job_result
    ADD CONSTRAINT fk_ops_job_result_job FOREIGN KEY (job_id) REFERENCES ops.ops_job_queue(job_id) NOT VALID;


--
-- Name: ops_job_result ops_job_result_job_id_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.ops_job_result
    ADD CONSTRAINT ops_job_result_job_id_fkey FOREIGN KEY (job_id) REFERENCES ops.ops_job_queue(job_id) ON DELETE CASCADE;


--
-- Name: send_fee_master send_fee_master_document_type_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_fee_master
    ADD CONSTRAINT send_fee_master_document_type_code_fkey FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code);


--
-- Name: send_fee_master send_fee_master_resend_type_code_fkey; Type: FK CONSTRAINT; Schema: ops; Owner: -
--

ALTER TABLE ONLY ops.send_fee_master
    ADD CONSTRAINT send_fee_master_resend_type_code_fkey FOREIGN KEY (resend_type_code) REFERENCES ops.resend_type_master(resend_type_code);


--
-- Name: purchase_invoice purchase_invoice_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice
    ADD CONSTRAINT purchase_invoice_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: purchase_invoice purchase_invoice_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_invoice
    ADD CONSTRAINT purchase_invoice_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id);


--
-- Name: purchase_order_header purchase_order_header_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header
    ADD CONSTRAINT purchase_order_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: purchase_order_header purchase_order_header_created_by_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header
    ADD CONSTRAINT purchase_order_header_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
-- Name: purchase_order_header purchase_order_header_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_order_header
    ADD CONSTRAINT purchase_order_header_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id);


--
-- Name: purchase_quotation purchase_quotation_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation
    ADD CONSTRAINT purchase_quotation_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: purchase_quotation purchase_quotation_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_quotation
    ADD CONSTRAINT purchase_quotation_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id);


--
-- Name: purchase_receipt purchase_receipt_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_receipt
    ADD CONSTRAINT purchase_receipt_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: purchase_receipt purchase_receipt_purchase_order_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_receipt
    ADD CONSTRAINT purchase_receipt_purchase_order_id_fkey FOREIGN KEY (purchase_order_id) REFERENCES purchase.purchase_order_header(purchase_order_id);


--
-- Name: purchase_requisition purchase_requisition_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition
    ADD CONSTRAINT purchase_requisition_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: purchase_requisition purchase_requisition_requester_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_requisition
    ADD CONSTRAINT purchase_requisition_requester_id_fkey FOREIGN KEY (requester_id) REFERENCES core.app_user(user_id);


--
-- Name: purchase_three_way_match purchase_three_way_match_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.purchase_three_way_match
    ADD CONSTRAINT purchase_three_way_match_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: supplier_address supplier_address_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_address
    ADD CONSTRAINT supplier_address_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE;


--
-- Name: supplier_contact supplier_contact_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_contact
    ADD CONSTRAINT supplier_contact_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE;


--
-- Name: supplier_master supplier_master_company_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_master
    ADD CONSTRAINT supplier_master_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: supplier_payment_term supplier_payment_term_payment_method_code_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term
    ADD CONSTRAINT supplier_payment_term_payment_method_code_fkey FOREIGN KEY (payment_method_code) REFERENCES core.payment_method(payment_method_code);


--
-- Name: supplier_payment_term supplier_payment_term_payment_term_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term
    ADD CONSTRAINT supplier_payment_term_payment_term_id_fkey FOREIGN KEY (payment_term_id) REFERENCES core.payment_term(payment_term_id);


--
-- Name: supplier_payment_term supplier_payment_term_supplier_id_fkey; Type: FK CONSTRAINT; Schema: purchase; Owner: -
--

ALTER TABLE ONLY purchase.supplier_payment_term
    ADD CONSTRAINT supplier_payment_term_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id) ON DELETE CASCADE;


--
-- Name: billing_header billing_header_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header
    ADD CONSTRAINT billing_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: billing_header billing_header_created_by_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header
    ADD CONSTRAINT billing_header_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
-- Name: billing_header billing_header_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.billing_header
    ADD CONSTRAINT billing_header_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id);


--
-- Name: customer_address customer_address_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_address
    ADD CONSTRAINT customer_address_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE;


--
-- Name: customer customer_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer
    ADD CONSTRAINT customer_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: customer_contact customer_contact_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_contact
    ADD CONSTRAINT customer_contact_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE;


--
-- Name: customer_payment_term customer_payment_term_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term
    ADD CONSTRAINT customer_payment_term_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE;


--
-- Name: customer_payment_term customer_payment_term_payment_method_code_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term
    ADD CONSTRAINT customer_payment_term_payment_method_code_fkey FOREIGN KEY (payment_method_code) REFERENCES core.payment_method(payment_method_code);


--
-- Name: customer_payment_term customer_payment_term_payment_term_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.customer_payment_term
    ADD CONSTRAINT customer_payment_term_payment_term_id_fkey FOREIGN KEY (payment_term_id) REFERENCES core.payment_term(payment_term_id);


--
-- Name: return_header fk_return_header_shipping; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT fk_return_header_shipping FOREIGN KEY (shipping_id) REFERENCES sales.shipping_header(shipping_id);


--
-- Name: invoice_pdf invoice_pdf_billing_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.invoice_pdf
    ADD CONSTRAINT invoice_pdf_billing_id_fkey FOREIGN KEY (billing_id) REFERENCES sales.billing_header(billing_id) ON DELETE CASCADE;


--
-- Name: invoice_pdf invoice_pdf_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.invoice_pdf
    ADD CONSTRAINT invoice_pdf_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: item_category item_category_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_category
    ADD CONSTRAINT item_category_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: item_category item_category_parent_category_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.item_category
    ADD CONSTRAINT item_category_parent_category_id_fkey FOREIGN KEY (parent_category_id) REFERENCES sales.item_category(item_category_id);


--
-- Name: order_header order_header_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header
    ADD CONSTRAINT order_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: order_header order_header_created_by_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header
    ADD CONSTRAINT order_header_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
-- Name: order_header order_header_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.order_header
    ADD CONSTRAINT order_header_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id);


--
-- Name: return_header return_header_billing_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT return_header_billing_id_fkey FOREIGN KEY (billing_id) REFERENCES sales.billing_header(billing_id);


--
-- Name: return_header return_header_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT return_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: return_header return_header_created_by_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.return_header
    ADD CONSTRAINT return_header_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
--



--
--



--
--



--
-- Name: shipping_header shipping_header_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header
    ADD CONSTRAINT shipping_header_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;


--
-- Name: shipping_header shipping_header_created_by_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header
    ADD CONSTRAINT shipping_header_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);


--
-- Name: shipping_header shipping_header_order_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
--

ALTER TABLE ONLY sales.shipping_header
    ADD CONSTRAINT shipping_header_order_id_fkey FOREIGN KEY (order_id) REFERENCES sales.order_header(order_id);


--
-- Name: shipment_line fk_shipment_line_approval; Type: FK CONSTRAINT; Schema: shipping; Owner: -
--

ALTER TABLE ONLY shipping.shipment_line


--
-- Name: action_approval_map action_approval_map_approval_flow_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.action_approval_map
    ADD CONSTRAINT action_approval_map_approval_flow_code_fkey FOREIGN KEY (approval_flow_code) REFERENCES system.approval_flow_def(approval_flow_code);


--
-- Name: ai_task ai_task_agent_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task
    ADD CONSTRAINT ai_task_agent_code_fkey FOREIGN KEY (agent_code) REFERENCES system.ai_agent(agent_code);


--
-- Name: ai_task_run ai_task_run_task_id_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.ai_task_run
    ADD CONSTRAINT ai_task_run_task_id_fkey FOREIGN KEY (task_id) REFERENCES system.ai_task(task_id) ON DELETE CASCADE;


--
-- Name: approval_action_log approval_action_log_approval_request_id_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_action_log
    ADD CONSTRAINT approval_action_log_approval_request_id_fkey FOREIGN KEY (approval_request_id) REFERENCES system.approval_request(approval_request_id);


--
-- Name: approval_exec_map approval_exec_map_command_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_exec_map
    ADD CONSTRAINT approval_exec_map_command_code_fkey FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code);


--
-- Name: approval_step_def approval_step_def_approval_flow_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.approval_step_def
    ADD CONSTRAINT approval_step_def_approval_flow_code_fkey FOREIGN KEY (approval_flow_code) REFERENCES system.approval_flow_def(approval_flow_code);


--
-- Name: exec_run_request exec_run_request_command_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.exec_run_request
    ADD CONSTRAINT exec_run_request_command_code_fkey FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code);


--
-- Name: business_ops_map fk_business_ops_document; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.business_ops_map
    ADD CONSTRAINT fk_business_ops_document FOREIGN KEY (document_type_code) REFERENCES ops.document_type_master(document_type_code);


--
-- Name: function_def function_def_module_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.function_def
    ADD CONSTRAINT function_def_module_code_fkey FOREIGN KEY (module_code) REFERENCES system.module_def(module_code);


--
-- Name: loop_config loop_config_command_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.loop_config
    ADD CONSTRAINT loop_config_command_code_fkey FOREIGN KEY (command_code) REFERENCES system.exec_command(command_code);


--
-- Name: notification_subscription notification_subscription_endpoint_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.notification_subscription
    ADD CONSTRAINT notification_subscription_endpoint_code_fkey FOREIGN KEY (endpoint_code) REFERENCES system.notification_endpoint(endpoint_code) ON DELETE CASCADE;


--
-- Name: operation_log operation_log_operation_type_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_log
    ADD CONSTRAINT operation_log_operation_type_fkey FOREIGN KEY (operation_type) REFERENCES system.operation_type_def(operation_type);


--
--

ALTER TABLE ONLY system.operation_log


--
-- Name: operation_log operation_log_screen_code_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_log
    ADD CONSTRAINT operation_log_screen_code_fkey FOREIGN KEY (screen_code) REFERENCES system.screen_master(screen_code);


--
-- Name: operation_log operation_log_session_id_fkey; Type: FK CONSTRAINT; Schema: system; Owner: -
--

ALTER TABLE ONLY system.operation_log
    ADD CONSTRAINT operation_log_session_id_fkey FOREIGN KEY (session_id) REFERENCES system.db_session(session_id);


--
--



--
--



--
--



--
--



--
-- Name: ai_confidence_state; Type: ROW SECURITY; Schema: ai; Owner: -
--

ALTER TABLE ai.ai_confidence_state ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_risk_state; Type: ROW SECURITY; Schema: ai; Owner: -
--

ALTER TABLE ai.ai_risk_state ENABLE ROW LEVEL SECURITY;

--
-- Name: approval_request; Type: ROW SECURITY; Schema: ai; Owner: -
--

ALTER TABLE ai.approval_request ENABLE ROW LEVEL SECURITY;

--
-- Name: approval_request p_approval_company; Type: POLICY; Schema: ai; Owner: -
--

CREATE POLICY p_approval_company ON ai.approval_request USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: ai_confidence_state p_confidence_company_select; Type: POLICY; Schema: ai; Owner: -
--

CREATE POLICY p_confidence_company_select ON ai.ai_confidence_state FOR SELECT USING ((company_id = public.my_company_id()));


--
-- Name: ai_risk_state p_risk_company_update; Type: POLICY; Schema: ai; Owner: -
--

CREATE POLICY p_risk_company_update ON ai.ai_risk_state FOR UPDATE USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--


--
-- Name: ai_event; Type: ROW SECURITY; Schema: analytics; Owner: -
--

ALTER TABLE analytics.ai_event ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_insight_job; Type: ROW SECURITY; Schema: analytics; Owner: -
--

ALTER TABLE analytics.ai_insight_job ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_job; Type: ROW SECURITY; Schema: analytics; Owner: -
--

ALTER TABLE analytics.ai_job ENABLE ROW LEVEL SECURITY;

--
--


--
--


--
--


--
-- Name: fact_metric; Type: ROW SECURITY; Schema: analytics; Owner: -
--

ALTER TABLE analytics.fact_metric ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_queue; Type: ROW SECURITY; Schema: analytics; Owner: -
--

ALTER TABLE analytics.notification_queue ENABLE ROW LEVEL SECURITY;

--
--



--
--



--
-- Name: ai_event p_analytics_ai_event_company; Type: POLICY; Schema: analytics; Owner: -
--

CREATE POLICY p_analytics_ai_event_company ON analytics.ai_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: ai_insight_job p_analytics_ai_insight_job_company; Type: POLICY; Schema: analytics; Owner: -
--

CREATE POLICY p_analytics_ai_insight_job_company ON analytics.ai_insight_job TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: ai_job p_analytics_ai_job_company; Type: POLICY; Schema: analytics; Owner: -
--

CREATE POLICY p_analytics_ai_job_company ON analytics.ai_job TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
--



--
--



--
-- Name: fact_metric p_analytics_fact_metric_admin_bypass; Type: POLICY; Schema: analytics; Owner: -
--



--
-- Name: fact_metric p_analytics_fact_metric_company; Type: POLICY; Schema: analytics; Owner: -
--

CREATE POLICY p_analytics_fact_metric_company ON analytics.fact_metric USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: notification_queue p_analytics_notification_queue_company; Type: POLICY; Schema: analytics; Owner: -
--

CREATE POLICY p_analytics_notification_queue_company ON analytics.notification_queue TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
-- Name: approver; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.approver ENABLE ROW LEVEL SECURITY;

--
-- Name: company_cost; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.company_cost ENABLE ROW LEVEL SECURITY;

--
-- Name: company_plan; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.company_plan ENABLE ROW LEVEL SECURITY;

--
-- Name: feature_flag; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.feature_flag ENABLE ROW LEVEL SECURITY;

--
-- Name: jsox_evidence_log; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.jsox_evidence_log ENABLE ROW LEVEL SECURITY;

--
-- Name: approver p_approval_approver_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_approver_company ON approval.approver TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: company_cost p_approval_company_cost_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_company_cost_company ON approval.company_cost TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: company_plan p_approval_company_plan_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_company_plan_company ON approval.company_plan TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: feature_flag p_approval_feature_flag_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_feature_flag_company ON approval.feature_flag TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: jsox_evidence_log p_approval_jsox_evidence_log_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_jsox_evidence_log_company ON approval.jsox_evidence_log TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: policy_eval_event p_approval_policy_eval_event_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_policy_eval_event_company ON approval.policy_eval_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: policy_rollout p_approval_policy_rollout_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_policy_rollout_company ON approval.policy_rollout TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: rework_task p_approval_rework_task_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_rework_task_company ON approval.rework_task TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: saas_company_map p_approval_saas_company_map_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_saas_company_map_company ON approval.saas_company_map TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: saas_subscription p_approval_saas_subscription_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_saas_subscription_company ON approval.saas_subscription TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: saas_usage_daily p_approval_saas_usage_daily_company; Type: POLICY; Schema: approval; Owner: -
--

CREATE POLICY p_approval_saas_usage_daily_company ON approval.saas_usage_daily TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: policy_eval_event; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.policy_eval_event ENABLE ROW LEVEL SECURITY;

--
-- Name: policy_rollout; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.policy_rollout ENABLE ROW LEVEL SECURITY;

--
-- Name: rework_task; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.rework_task ENABLE ROW LEVEL SECURITY;

--
-- Name: saas_company_map; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.saas_company_map ENABLE ROW LEVEL SECURITY;

--
-- Name: saas_subscription; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.saas_subscription ENABLE ROW LEVEL SECURITY;

--
-- Name: saas_usage_daily; Type: ROW SECURITY; Schema: approval; Owner: -
--

ALTER TABLE approval.saas_usage_daily ENABLE ROW LEVEL SECURITY;

--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
--

     JOIN approval.approver ap ON (((ap.company_id = ar.company_id) AND (ap.user_id = auth.uid()))))
  WHERE ((ar.request_id = approval_log.approval_request_id) AND (ar.company_id = public.my_company_id())))));


--
--

  WHERE ((ar.request_id = approval_log.approval_request_id) AND (ar.company_id = public.my_company_id())))));


--
--



--
--



--
--



--
--



--
--



--
--



--
--

   FROM approval.approver ap
  WHERE ((ap.company_id = approval_request.company_id) AND (ap.user_id = auth.uid())))))) WITH CHECK ((status = ANY (ARRAY['approved'::text, 'rejected'::text])));


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: checkout_session; Type: ROW SECURITY; Schema: billing; Owner: -
--

ALTER TABLE billing.checkout_session ENABLE ROW LEVEL SECURITY;

--
-- Name: invoice; Type: ROW SECURITY; Schema: billing; Owner: -
--

ALTER TABLE billing.invoice ENABLE ROW LEVEL SECURITY;

--
--


--
-- Name: invoice_send_retry; Type: ROW SECURITY; Schema: billing; Owner: -
--

ALTER TABLE billing.invoice_send_retry ENABLE ROW LEVEL SECURITY;

--
-- Name: issuer_profile; Type: ROW SECURITY; Schema: billing; Owner: -
--

ALTER TABLE billing.issuer_profile ENABLE ROW LEVEL SECURITY;

--
-- Name: checkout_session p_billing_checkout_session_company; Type: POLICY; Schema: billing; Owner: -
--

CREATE POLICY p_billing_checkout_session_company ON billing.checkout_session TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: invoice p_billing_invoice_company; Type: POLICY; Schema: billing; Owner: -
--

CREATE POLICY p_billing_invoice_company ON billing.invoice TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
-- Name: invoice_send_retry p_billing_invoice_send_retry_company; Type: POLICY; Schema: billing; Owner: -
--

CREATE POLICY p_billing_invoice_send_retry_company ON billing.invoice_send_retry TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
-- Name: issuer_profile p_billing_issuer_profile_company; Type: POLICY; Schema: billing; Owner: -
--

CREATE POLICY p_billing_issuer_profile_company ON billing.issuer_profile TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: schema_change_request p_ci_schema_change_request_company; Type: POLICY; Schema: ci; Owner: -
--

CREATE POLICY p_ci_schema_change_request_company ON ci.schema_change_request TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: schema_change_request; Type: ROW SECURITY; Schema: ci; Owner: -
--

ALTER TABLE ci.schema_change_request ENABLE ROW LEVEL SECURITY;

--
--


--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: iso_clause p_compliance_iso_clause_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
--



--
-- Name: iso_standard p_compliance_iso_standard_admin_bypass; Type: POLICY; Schema: compliance; Owner: -
--



--
--


--
-- Name: accounts; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.accounts ENABLE ROW LEVEL SECURITY;

--
-- Name: app_user; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.app_user ENABLE ROW LEVEL SECURITY;

--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
--


--
-- Name: company; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.company ENABLE ROW LEVEL SECURITY;

--
-- Name: company_license; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.company_license ENABLE ROW LEVEL SECURITY;

--
--


--
-- Name: company_users; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.company_users ENABLE ROW LEVEL SECURITY;

--
-- Name: document_sequence; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.document_sequence ENABLE ROW LEVEL SECURITY;

--
-- Name: journal_entries; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.journal_entries ENABLE ROW LEVEL SECURITY;

--
--



--
-- Name: accounts p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: app_user p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: company p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: company_license p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
--



--
-- Name: company_users p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: document_sequence p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: journal_entries p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
--



--
--



--
-- Name: posting_profile p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: status_history p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
-- Name: sync_queue p_admin_bypass; Type: POLICY; Schema: core; Owner: -
--



--
--



--
--



--
--



--
--



--
-- Name: accounts p_core_accounts_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_accounts_company ON core.accounts USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: accounts p_core_accounts_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_accounts_company_rls ON core.accounts USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: app_user p_core_app_user_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_app_user_company ON core.app_user USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: app_user p_core_app_user_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_app_user_company_rls ON core.app_user USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: company p_core_company_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_company ON core.company USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: company p_core_company_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_company_rls ON core.company USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: company_license p_core_company_license_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_license_company ON core.company_license USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: company_license p_core_company_license_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_license_company_rls ON core.company_license USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
--



--
--



--
-- Name: company_users p_core_company_users_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_users_company ON core.company_users USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: company_users p_core_company_users_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_company_users_company_rls ON core.company_users USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: document_sequence p_core_document_sequence_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_document_sequence_company ON core.document_sequence USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: document_sequence p_core_document_sequence_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_document_sequence_company_rls ON core.document_sequence USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: journal_entries p_core_journal_entries_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_journal_entries_company ON core.journal_entries USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: journal_entries p_core_journal_entries_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_journal_entries_company_rls ON core.journal_entries USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: posting_profile p_core_posting_profile_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_posting_profile_company ON core.posting_profile USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: posting_profile p_core_posting_profile_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_posting_profile_company_rls ON core.posting_profile USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: status_history p_core_status_history_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_status_history_company ON core.status_history USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: status_history p_core_status_history_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_status_history_company_rls ON core.status_history USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: sync_queue p_core_sync_queue_company; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_sync_queue_company ON core.sync_queue USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: sync_queue p_core_sync_queue_company_rls; Type: POLICY; Schema: core; Owner: -
--

CREATE POLICY p_core_sync_queue_company_rls ON core.sync_queue USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--


--
--


--
-- Name: posting_profile; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.posting_profile ENABLE ROW LEVEL SECURITY;

--
-- Name: status_history; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.status_history ENABLE ROW LEVEL SECURITY;

--
-- Name: sync_queue; Type: ROW SECURITY; Schema: core; Owner: -
--

ALTER TABLE core.sync_queue ENABLE ROW LEVEL SECURITY;

--
-- Name: bank_account; Type: ROW SECURITY; Schema: finance; Owner: -
--

ALTER TABLE finance.bank_account ENABLE ROW LEVEL SECURITY;

--
-- Name: bank_account p_admin_bypass; Type: POLICY; Schema: finance; Owner: -
--



--
-- Name: payment p_admin_bypass; Type: POLICY; Schema: finance; Owner: -
--



--
-- Name: bank_account p_finance_bank_account_company; Type: POLICY; Schema: finance; Owner: -
--

CREATE POLICY p_finance_bank_account_company ON finance.bank_account USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: bank_account p_finance_bank_account_company_rls; Type: POLICY; Schema: finance; Owner: -
--

CREATE POLICY p_finance_bank_account_company_rls ON finance.bank_account USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: payment p_finance_payment_company; Type: POLICY; Schema: finance; Owner: -
--

CREATE POLICY p_finance_payment_company ON finance.payment USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: payment p_finance_payment_company_rls; Type: POLICY; Schema: finance; Owner: -
--

CREATE POLICY p_finance_payment_company_rls ON finance.payment USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: payment; Type: ROW SECURITY; Schema: finance; Owner: -
--

ALTER TABLE finance.payment ENABLE ROW LEVEL SECURITY;

--
-- Name: business_rule; Type: ROW SECURITY; Schema: governance; Owner: -
--

ALTER TABLE governance.business_rule ENABLE ROW LEVEL SECURITY;

--
-- Name: contract_header; Type: ROW SECURITY; Schema: governance; Owner: -
--

ALTER TABLE governance.contract_header ENABLE ROW LEVEL SECURITY;

--
-- Name: document_archive; Type: ROW SECURITY; Schema: governance; Owner: -
--

ALTER TABLE governance.document_archive ENABLE ROW LEVEL SECURITY;

--
-- Name: business_rule p_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: contract_header p_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: document_archive p_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: business_rule_action p_governance_business_rule_action_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: business_rule p_governance_business_rule_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: business_rule p_governance_business_rule_company; Type: POLICY; Schema: governance; Owner: -
--

CREATE POLICY p_governance_business_rule_company ON governance.business_rule USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: business_rule_condition p_governance_business_rule_condition_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
--



--
-- Name: contract_header p_governance_contract_header_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: contract_header p_governance_contract_header_company; Type: POLICY; Schema: governance; Owner: -
--

CREATE POLICY p_governance_contract_header_company ON governance.contract_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: document_archive p_governance_document_archive_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: document_archive p_governance_document_archive_company; Type: POLICY; Schema: governance; Owner: -
--

CREATE POLICY p_governance_document_archive_company ON governance.document_archive USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: document_category p_governance_document_category_admin_bypass; Type: POLICY; Schema: governance; Owner: -
--



--
-- Name: policy_change_queue p_pcq_select; Type: POLICY; Schema: governance; Owner: -
--

CREATE POLICY p_pcq_select ON governance.policy_change_queue FOR SELECT TO authenticated USING (true);


--
-- Name: policy_change_queue p_pcq_update_admin; Type: POLICY; Schema: governance; Owner: -
--

CREATE POLICY p_pcq_update_admin ON governance.policy_change_queue FOR UPDATE TO authenticated USING (public.is_admin()) WITH CHECK (public.is_admin());


--
-- Name: policy_change_queue; Type: ROW SECURITY; Schema: governance; Owner: -
--

ALTER TABLE governance.policy_change_queue ENABLE ROW LEVEL SECURITY;

--
-- Name: attendance_log; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.attendance_log ENABLE ROW LEVEL SECURITY;

--
-- Name: employee; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.employee ENABLE ROW LEVEL SECURITY;

--
-- Name: employment_contract; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.employment_contract ENABLE ROW LEVEL SECURITY;

--
-- Name: hr_department; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.hr_department ENABLE ROW LEVEL SECURITY;

--
-- Name: hr_position; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.hr_position ENABLE ROW LEVEL SECURITY;

--
-- Name: leave_request; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.leave_request ENABLE ROW LEVEL SECURITY;

--
-- Name: attendance_log p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: employee p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: employment_contract p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: hr_department p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: hr_position p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: leave_request p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: payroll_run p_admin_bypass; Type: POLICY; Schema: hr; Owner: -
--



--
-- Name: attendance_log p_hr_attendance_log_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_attendance_log_company ON hr.attendance_log USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: attendance_log p_hr_attendance_log_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_attendance_log_company_rls ON hr.attendance_log USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: employee p_hr_employee_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_employee_company ON hr.employee USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: employee p_hr_employee_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_employee_company_rls ON hr.employee USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: employment_contract p_hr_employment_contract_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_employment_contract_company ON hr.employment_contract USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: employment_contract p_hr_employment_contract_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_employment_contract_company_rls ON hr.employment_contract USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: hr_department p_hr_hr_department_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_hr_department_company ON hr.hr_department USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: hr_department p_hr_hr_department_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_hr_department_company_rls ON hr.hr_department USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: hr_position p_hr_hr_position_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_hr_position_company ON hr.hr_position USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: hr_position p_hr_hr_position_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_hr_position_company_rls ON hr.hr_position USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: leave_request p_hr_leave_request_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_leave_request_company ON hr.leave_request USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: leave_request p_hr_leave_request_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_leave_request_company_rls ON hr.leave_request USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: payroll_run p_hr_payroll_run_company; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_payroll_run_company ON hr.payroll_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: payroll_run p_hr_payroll_run_company_rls; Type: POLICY; Schema: hr; Owner: -
--

CREATE POLICY p_hr_payroll_run_company_rls ON hr.payroll_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: payroll_run; Type: ROW SECURITY; Schema: hr; Owner: -
--

ALTER TABLE hr.payroll_run ENABLE ROW LEVEL SECURITY;

--
--


--
-- Name: external_system; Type: ROW SECURITY; Schema: integration; Owner: -
--

ALTER TABLE integration.external_system ENABLE ROW LEVEL SECURITY;

--
--



--
-- Name: external_system p_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: siem_delivery_queue p_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: siem_endpoint p_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: api_credential p_integration_api_credential_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
--



--
--



--
-- Name: external_system p_integration_external_system_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: external_system p_integration_external_system_company; Type: POLICY; Schema: integration; Owner: -
--

CREATE POLICY p_integration_external_system_company ON integration.external_system USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: integration_job p_integration_integration_job_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: integration_log p_integration_integration_log_admin_bypass; Type: POLICY; Schema: integration; Owner: -
--



--
-- Name: siem_delivery_queue p_integration_siem_delivery_queue_company; Type: POLICY; Schema: integration; Owner: -
--

CREATE POLICY p_integration_siem_delivery_queue_company ON integration.siem_delivery_queue USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: siem_endpoint p_integration_siem_endpoint_company; Type: POLICY; Schema: integration; Owner: -
--

CREATE POLICY p_integration_siem_endpoint_company ON integration.siem_endpoint USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: siem_delivery_queue; Type: ROW SECURITY; Schema: integration; Owner: -
--

ALTER TABLE integration.siem_delivery_queue ENABLE ROW LEVEL SECURITY;

--
-- Name: siem_endpoint; Type: ROW SECURITY; Schema: integration; Owner: -
--

ALTER TABLE integration.siem_endpoint ENABLE ROW LEVEL SECURITY;

--
-- Name: bom_header; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.bom_header ENABLE ROW LEVEL SECURITY;

--
-- Name: manufacturing_cost_snapshot; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.manufacturing_cost_snapshot ENABLE ROW LEVEL SECURITY;

--
-- Name: manufacturing_execution; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.manufacturing_execution ENABLE ROW LEVEL SECURITY;

--
-- Name: mps_run; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.mps_run ENABLE ROW LEVEL SECURITY;

--
-- Name: mrp_run; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.mrp_run ENABLE ROW LEVEL SECURITY;

--
-- Name: bom_header p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: manufacturing_cost_snapshot p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: manufacturing_execution p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: mps_run p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: mrp_run p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: process_master p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: yield_metric p_admin_bypass; Type: POLICY; Schema: manufacturing; Owner: -
--



--
-- Name: bom_header p_manufacturing_bom_header_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_bom_header_company ON manufacturing.bom_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: bom_header p_manufacturing_bom_header_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_bom_header_company_rls ON manufacturing.bom_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: manufacturing_cost_snapshot p_manufacturing_manufacturing_cost_snapshot_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_manufacturing_cost_snapshot_company ON manufacturing.manufacturing_cost_snapshot USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: manufacturing_cost_snapshot p_manufacturing_manufacturing_cost_snapshot_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_manufacturing_cost_snapshot_company_rls ON manufacturing.manufacturing_cost_snapshot USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: manufacturing_execution p_manufacturing_manufacturing_execution_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_manufacturing_execution_company ON manufacturing.manufacturing_execution USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: manufacturing_execution p_manufacturing_manufacturing_execution_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_manufacturing_execution_company_rls ON manufacturing.manufacturing_execution USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: mps_run p_manufacturing_mps_run_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_mps_run_company ON manufacturing.mps_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: mps_run p_manufacturing_mps_run_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_mps_run_company_rls ON manufacturing.mps_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: mrp_run p_manufacturing_mrp_run_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_mrp_run_company ON manufacturing.mrp_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: mrp_run p_manufacturing_mrp_run_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_mrp_run_company_rls ON manufacturing.mrp_run USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: process_master p_manufacturing_process_master_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_process_master_company ON manufacturing.process_master USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: process_master p_manufacturing_process_master_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_process_master_company_rls ON manufacturing.process_master USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: yield_metric p_manufacturing_yield_metric_company; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_yield_metric_company ON manufacturing.yield_metric USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: yield_metric p_manufacturing_yield_metric_company_rls; Type: POLICY; Schema: manufacturing; Owner: -
--

CREATE POLICY p_manufacturing_yield_metric_company_rls ON manufacturing.yield_metric USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: process_master; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.process_master ENABLE ROW LEVEL SECURITY;

--
-- Name: yield_metric; Type: ROW SECURITY; Schema: manufacturing; Owner: -
--

ALTER TABLE manufacturing.yield_metric ENABLE ROW LEVEL SECURITY;

--
-- Name: asset; Type: ROW SECURITY; Schema: media; Owner: -
--

ALTER TABLE media.asset ENABLE ROW LEVEL SECURITY;

--
-- Name: asset_link; Type: ROW SECURITY; Schema: media; Owner: -
--

ALTER TABLE media.asset_link ENABLE ROW LEVEL SECURITY;

--
-- Name: asset_link p_media_asset_link_owner; Type: POLICY; Schema: media; Owner: -
--

CREATE POLICY p_media_asset_link_owner ON media.asset_link USING ((created_by = auth.uid())) WITH CHECK ((created_by = auth.uid()));


--
-- Name: asset p_media_asset_owner; Type: POLICY; Schema: media; Owner: -
--

CREATE POLICY p_media_asset_owner ON media.asset USING ((created_by = auth.uid())) WITH CHECK ((created_by = auth.uid()));


--
-- Name: ai_event; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.ai_event ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_rule; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.ai_rule ENABLE ROW LEVEL SECURITY;

--
-- Name: approval_action_log; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.approval_action_log ENABLE ROW LEVEL SECURITY;

--
-- Name: approval_request; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.approval_request ENABLE ROW LEVEL SECURITY;

--
--


--
-- Name: notification_log; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.notification_log ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_route; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.notification_route ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_template; Type: ROW SECURITY; Schema: notify; Owner: -
--

ALTER TABLE notify.notification_template ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_event p_notify_ai_event_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_ai_event_company ON notify.ai_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: ai_rule p_notify_ai_rule_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_ai_rule_company ON notify.ai_rule TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: approval_action_log p_notify_approval_action_log_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_approval_action_log_company ON notify.approval_action_log TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: approval_request p_notify_approval_request_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_approval_request_company ON notify.approval_request TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
-- Name: notification_log p_notify_notification_log_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_notification_log_company ON notify.notification_log TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: notification_route p_notify_notification_route_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_notification_route_company ON notify.notification_route TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: notification_template p_notify_notification_template_company; Type: POLICY; Schema: notify; Owner: -
--

CREATE POLICY p_notify_notification_template_company ON notify.notification_template TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: business_event; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.business_event ENABLE ROW LEVEL SECURITY;

--
-- Name: document_file; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.document_file ENABLE ROW LEVEL SECURITY;

--
-- Name: document_send_history; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.document_send_history ENABLE ROW LEVEL SECURITY;

--
-- Name: notification_outbox; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.notification_outbox ENABLE ROW LEVEL SECURITY;

--
-- Name: ops_job_queue; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.ops_job_queue ENABLE ROW LEVEL SECURITY;

--
-- Name: ops_job_result; Type: ROW SECURITY; Schema: ops; Owner: -
--

ALTER TABLE ops.ops_job_result ENABLE ROW LEVEL SECURITY;

--
-- Name: business_event p_ops_business_event_company; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_business_event_company ON ops.business_event TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: document_file p_ops_document_file_user; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_document_file_user ON ops.document_file USING ((generated_by = auth.uid()));


--
-- Name: document_send_history p_ops_document_send_history_company; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_document_send_history_company ON ops.document_send_history TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: ops_job_queue p_ops_job_queue_owner; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_job_queue_owner ON ops.ops_job_queue USING (true);


--
-- Name: ops_job_result p_ops_job_result_owner; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_job_result_owner ON ops.ops_job_result USING (true);


--
-- Name: notification_outbox p_ops_notification_owner; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_notification_owner ON ops.notification_outbox USING (true);


--
-- Name: document_send_history p_ops_send_history_user; Type: POLICY; Schema: ops; Owner: -
--

CREATE POLICY p_ops_send_history_user ON ops.document_send_history USING ((created_by = auth.uid()));


--
-- Name: purchase_invoice p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_order_header p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_quotation p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_receipt p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_requisition p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_three_way_match p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: supplier_master p_admin_bypass; Type: POLICY; Schema: purchase; Owner: -
--



--
-- Name: purchase_invoice p_purchase_purchase_invoice_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_invoice_company ON purchase.purchase_invoice USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_invoice p_purchase_purchase_invoice_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_invoice_company_rls ON purchase.purchase_invoice USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_order_header p_purchase_purchase_order_header_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_order_header_company ON purchase.purchase_order_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_order_header p_purchase_purchase_order_header_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_order_header_company_rls ON purchase.purchase_order_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_quotation p_purchase_purchase_quotation_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_quotation_company ON purchase.purchase_quotation USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_quotation p_purchase_purchase_quotation_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_quotation_company_rls ON purchase.purchase_quotation USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_receipt p_purchase_purchase_receipt_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_receipt_company ON purchase.purchase_receipt USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_receipt p_purchase_purchase_receipt_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_receipt_company_rls ON purchase.purchase_receipt USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_requisition p_purchase_purchase_requisition_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_requisition_company ON purchase.purchase_requisition USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_requisition p_purchase_purchase_requisition_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_requisition_company_rls ON purchase.purchase_requisition USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_three_way_match p_purchase_purchase_three_way_match_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_three_way_match_company ON purchase.purchase_three_way_match USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: purchase_three_way_match p_purchase_purchase_three_way_match_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_purchase_three_way_match_company_rls ON purchase.purchase_three_way_match USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: supplier_master p_purchase_supplier_master_company; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_supplier_master_company ON purchase.supplier_master USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: supplier_master p_purchase_supplier_master_company_rls; Type: POLICY; Schema: purchase; Owner: -
--

CREATE POLICY p_purchase_supplier_master_company_rls ON purchase.supplier_master USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
-- Name: purchase_invoice; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_invoice ENABLE ROW LEVEL SECURITY;

--
-- Name: purchase_order_header; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_order_header ENABLE ROW LEVEL SECURITY;

--
-- Name: purchase_quotation; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_quotation ENABLE ROW LEVEL SECURITY;

--
-- Name: purchase_receipt; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_receipt ENABLE ROW LEVEL SECURITY;

--
-- Name: purchase_requisition; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_requisition ENABLE ROW LEVEL SECURITY;

--
-- Name: purchase_three_way_match; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.purchase_three_way_match ENABLE ROW LEVEL SECURITY;

--
-- Name: supplier_master; Type: ROW SECURITY; Schema: purchase; Owner: -
--

ALTER TABLE purchase.supplier_master ENABLE ROW LEVEL SECURITY;

--
-- Name: billing_header; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.billing_header ENABLE ROW LEVEL SECURITY;

--
-- Name: customer; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.customer ENABLE ROW LEVEL SECURITY;

--
-- Name: invoice_pdf; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.invoice_pdf ENABLE ROW LEVEL SECURITY;

--
-- Name: item_category; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.item_category ENABLE ROW LEVEL SECURITY;

--
-- Name: order_header; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.order_header ENABLE ROW LEVEL SECURITY;

--
-- Name: billing_header p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: customer p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: invoice_pdf p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: item_category p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: order_header p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: return_header p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
--



--
-- Name: shipping_header p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
--



--
-- Name: quotation_order_link p_quotation_order_link_company; Type: POLICY; Schema: sales; Owner: -
--

CREATE POLICY p_quotation_order_link_company ON sales.quotation_order_link USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: shipping_revision p_shipping_revision_company; Type: POLICY; Schema: sales; Owner: -
--

CREATE POLICY p_shipping_revision_company ON sales.shipping_revision USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));


--
-- Name: quotation_order_link; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.quotation_order_link ENABLE ROW LEVEL SECURITY;

--
-- Name: return_header; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.return_header ENABLE ROW LEVEL SECURITY;

--
--


--
-- Name: shipping_header; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.shipping_header ENABLE ROW LEVEL SECURITY;

--
-- Name: shipping_revision; Type: ROW SECURITY; Schema: sales; Owner: -
--

ALTER TABLE sales.shipping_revision ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_signal; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.ai_signal ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_task; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.ai_task ENABLE ROW LEVEL SECURITY;

--
-- Name: db_session; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.db_session ENABLE ROW LEVEL SECURITY;

--
-- Name: exec_command; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.exec_command ENABLE ROW LEVEL SECURITY;

--
-- Name: exec_run_request; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.exec_run_request ENABLE ROW LEVEL SECURITY;

--
-- Name: loop_config; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.loop_config ENABLE ROW LEVEL SECURITY;

--
-- Name: operation_log; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.operation_log ENABLE ROW LEVEL SECURITY;

--
-- Name: ai_signal p_ai_signal_all; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_ai_signal_all ON system.ai_signal USING (true) WITH CHECK (true);


--
-- Name: ai_task p_ai_task_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_ai_task_owner ON system.ai_task USING ((requested_by = auth.uid())) WITH CHECK ((requested_by = auth.uid()));


--
-- Name: db_session p_db_session_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_db_session_owner ON system.db_session USING (((started_by = auth.uid()) OR (ended_by = auth.uid())));


--
-- Name: exec_command p_exec_command_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_exec_command_owner ON system.exec_command USING ((created_by = auth.uid())) WITH CHECK ((created_by = auth.uid()));


--
-- Name: exec_run_request p_exec_run_request_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_exec_run_request_owner ON system.exec_run_request USING (((requested_by = auth.uid()) OR (picked_by = auth.uid()))) WITH CHECK ((requested_by = auth.uid()));


--
-- Name: runtime_killswitch p_killswitch_read; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_killswitch_read ON system.runtime_killswitch FOR SELECT USING (true);


--
-- Name: loop_config p_loop_config_open; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_loop_config_open ON system.loop_config FOR SELECT USING (true);


--
-- Name: loop_config p_loop_config_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_loop_config_owner ON system.loop_config USING (true) WITH CHECK (true);


--
-- Name: operation_log p_operation_log_owner; Type: POLICY; Schema: system; Owner: -
--

CREATE POLICY p_operation_log_owner ON system.operation_log USING ((operated_by = auth.uid()));


--
-- Name: runtime_killswitch; Type: ROW SECURITY; Schema: system; Owner: -
--

ALTER TABLE system.runtime_killswitch ENABLE ROW LEVEL SECURITY;

--
--


--
--


--
--


--
--



--
--



--
--



--
--



--
--



--
--



--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: -
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: -
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


--
-- PostgreSQL database dump complete
--

\unrestrict qq4MFVTP4RPPei7tSmc2EDgNrRthOCI2DJGsFqVA9XN2TnKVeem2vq8TozYrWKB


