-- Name: workflow; Type: SCHEMA; Schema: -; Owner: -
CREATE SCHEMA workflow;
  perform workflow.decide_approval(p_approval_request_id, p_decision, p_approved_by, p_note);
    perform workflow.apply_approval(p_approval_request_id);
    select * from workflow.v_pending_approvals
  v_id := workflow.request_approval(
-- Name: apply_approval(bigint); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.apply_approval(p_approval_request_id bigint) RETURNS void
  v workflow.approval_request%rowtype;
    from workflow.approval_request
  update workflow.approval_request
-- Name: apply_approval_effect(); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.apply_approval_effect() RETURNS trigger
-- Name: approve_request(bigint, text); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.approve_request(p_id bigint, p_decided_by text DEFAULT 'admin'::text) RETURNS void
  r workflow.approval_request%rowtype;
  select * into r from workflow.approval_request where approval_request_id = p_id for update;
  update workflow.approval_request
-- Name: decide_approval(bigint, text, text, text); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.decide_approval(p_approval_request_id bigint, p_decision text, p_approved_by text, p_note text DEFAULT NULL::text) RETURNS void
  update workflow.approval_request
-- Name: reject_request(bigint, text, text); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.reject_request(p_id bigint, p_decided_by text DEFAULT 'admin'::text, p_reason text DEFAULT ''::text) RETURNS void
  r workflow.approval_request%rowtype;
  select * into r from workflow.approval_request where approval_request_id = p_id for update;
  update workflow.approval_request
-- Name: request_approval(uuid, text, text, text, text, text, text, text, jsonb); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.request_approval(p_company_id uuid, p_request_type text, p_title text, p_body text DEFAULT NULL::text, p_requested_by text DEFAULT 'system'::text, p_ref_schema text DEFAULT NULL::text, p_ref_entity text DEFAULT NULL::text, p_ref_id text DEFAULT NULL::text, p_detail jsonb DEFAULT '{}'::jsonb) RETURNS bigint
  insert into workflow.approval_request(
-- Name: tg_approval_enqueue_notify(); Type: FUNCTION; Schema: workflow; Owner: -
CREATE FUNCTION workflow.tg_approval_enqueue_notify() RETURNS trigger
-- Name: approval_request; Type: TABLE; Schema: workflow; Owner: -
CREATE TABLE workflow.approval_request (
           FROM workflow.approval_request
           FROM workflow.approval_request
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE; Schema: workflow; Owner: -
CREATE SEQUENCE workflow.approval_request_approval_request_id_seq
-- Name: approval_request_approval_request_id_seq; Type: SEQUENCE OWNED BY; Schema: workflow; Owner: -
ALTER SEQUENCE workflow.approval_request_approval_request_id_seq OWNED BY workflow.approval_request.approval_request_id;
-- Name: system_control; Type: TABLE; Schema: workflow; Owner: -
CREATE TABLE workflow.system_control (
-- Name: v_pending_approvals; Type: VIEW; Schema: workflow; Owner: -
CREATE VIEW workflow.v_pending_approvals AS
   FROM workflow.approval_request
-- Name: approval_request approval_request_id; Type: DEFAULT; Schema: workflow; Owner: -
ALTER TABLE ONLY workflow.approval_request ALTER COLUMN approval_request_id SET DEFAULT nextval('workflow.approval_request_approval_request_id_seq'::regclass);
-- Name: approval_request approval_request_pkey; Type: CONSTRAINT; Schema: workflow; Owner: -
ALTER TABLE ONLY workflow.approval_request
-- Name: system_control system_control_pkey; Type: CONSTRAINT; Schema: workflow; Owner: -
ALTER TABLE ONLY workflow.system_control
-- Name: ix_approval_company_status; Type: INDEX; Schema: workflow; Owner: -
CREATE INDEX ix_approval_company_status ON workflow.approval_request USING btree (company_id, status, created_at DESC);
-- Name: approval_request tr_workflow_approval_enqueue_notify; Type: TRIGGER; Schema: workflow; Owner: -
CREATE TRIGGER tr_workflow_approval_enqueue_notify AFTER INSERT ON workflow.approval_request FOR EACH ROW EXECUTE FUNCTION workflow.tg_approval_enqueue_notify();
-- Name: approval_request trg_apply_approval; Type: TRIGGER; Schema: workflow; Owner: -
CREATE TRIGGER trg_apply_approval AFTER UPDATE OF status ON workflow.approval_request FOR EACH ROW WHEN ((old.status = 'pending'::text)) EXECUTE FUNCTION workflow.apply_approval_effect();

