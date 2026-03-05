-- Name: accounting_candidate; Type: TABLE; Schema: accounting; Owner: -
CREATE TABLE accounting.accounting_candidate (
    accounting_candidate_id uuid DEFAULT gen_random_uuid() NOT NULL,
-- Name: TABLE accounting_candidate; Type: COMMENT; Schema: accounting; Owner: -
COMMENT ON TABLE accounting.accounting_candidate IS 'Phase4 会計連携候補（未確定）';
-- Name: v_accounting_event_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_accounting_event_read AS
-- Name: v_accounting_daily_summary; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_accounting_daily_summary AS
   FROM analytics.v_accounting_event_read e
-- Name: v_accounting_journal_draft_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_accounting_journal_draft_read AS
-- Name: v_accounting_journal_kpi_daily; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_accounting_journal_kpi_daily AS
   FROM analytics.v_accounting_journal_draft_read
-- Name: v_accounting_pending_candidate; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_accounting_pending_candidate AS
-- Name: v_accounting_journal_draft_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_accounting_journal_draft_read AS
-- Name: VIEW v_accounting_journal_draft_read; Type: COMMENT; Schema: public; Owner: -
COMMENT ON VIEW public.v_accounting_journal_draft_read IS 'Phase11: 会計ドラフトREAD ONLY一覧。裁定前・仕訳未反映。操作禁止。';
   FROM public.v_accounting_journal_draft_read j
-- Name: accounting_period; Type: TABLE; Schema: core; Owner: -
CREATE TABLE core.accounting_period (
    CONSTRAINT accounting_period_period_month_check CHECK (((period_month >= 1) AND (period_month <= 12)))
ALTER TABLE ONLY core.accounting_period FORCE ROW LEVEL SECURITY;
-- Name: accounting_period_period_id_seq; Type: SEQUENCE; Schema: core; Owner: -
CREATE SEQUENCE core.accounting_period_period_id_seq
-- Name: accounting_period_period_id_seq; Type: SEQUENCE OWNED BY; Schema: core; Owner: -
ALTER SEQUENCE core.accounting_period_period_id_seq OWNED BY core.accounting_period.period_id;
-- Name: accounting_period; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.accounting_period AS
   FROM core.accounting_period;
-- Name: accounting_period period_id; Type: DEFAULT; Schema: core; Owner: -
ALTER TABLE ONLY core.accounting_period ALTER COLUMN period_id SET DEFAULT nextval('core.accounting_period_period_id_seq'::regclass);
-- Name: accounting_candidate accounting_candidate_pkey; Type: CONSTRAINT; Schema: accounting; Owner: -
ALTER TABLE ONLY accounting.accounting_candidate
    ADD CONSTRAINT accounting_candidate_pkey PRIMARY KEY (accounting_candidate_id);
-- Name: accounting_period accounting_period_company_id_period_year_period_month_key; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.accounting_period
    ADD CONSTRAINT accounting_period_company_id_period_year_period_month_key UNIQUE (company_id, period_year, period_month);
-- Name: accounting_period accounting_period_pkey; Type: CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.accounting_period
    ADD CONSTRAINT accounting_period_pkey PRIMARY KEY (period_id);
-- Name: accounting_period trg_audit_iud; Type: TRIGGER; Schema: core; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON core.accounting_period FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: accounting_period accounting_period_company_id_fkey; Type: FK CONSTRAINT; Schema: core; Owner: -
ALTER TABLE ONLY core.accounting_period
    ADD CONSTRAINT accounting_period_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;
    ADD CONSTRAINT journal_entries_period_id_fkey FOREIGN KEY (period_id) REFERENCES core.accounting_period(period_id);
-- Name: accounting_period; Type: ROW SECURITY; Schema: core; Owner: -
ALTER TABLE core.accounting_period ENABLE ROW LEVEL SECURITY;
-- Name: accounting_period p_admin_bypass; Type: POLICY; Schema: core; Owner: -
-- Name: accounting_period p_core_accounting_period_company; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_accounting_period_company ON core.accounting_period USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: accounting_period p_core_accounting_period_company_rls; Type: POLICY; Schema: core; Owner: -
CREATE POLICY p_core_accounting_period_company_rls ON core.accounting_period USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));

