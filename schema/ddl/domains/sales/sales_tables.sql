-- Name: trg_v_sales_billing_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_billing_detail_iud() RETURNS trigger
-- Name: trg_v_sales_customer_address_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_customer_address_iud() RETURNS trigger
-- Name: trg_v_sales_customer_contact_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_customer_contact_iud() RETURNS trigger
-- Name: trg_v_sales_customer_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_customer_iud() RETURNS trigger
-- Name: trg_v_sales_customer_payment_term_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_customer_payment_term_iud() RETURNS trigger
-- Name: trg_v_sales_invoice_pdf_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_invoice_pdf_iud() RETURNS trigger
-- Name: trg_v_sales_item_category_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_item_category_iud() RETURNS trigger
-- Name: trg_v_sales_item_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_item_iud() RETURNS trigger
-- Name: trg_v_sales_item_uom_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_item_uom_iud() RETURNS trigger
-- Name: trg_v_sales_order_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_order_detail_iud() RETURNS trigger
-- Name: trg_v_sales_return_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_return_detail_iud() RETURNS trigger
-- Name: trg_v_sales_sales_quotation_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_sales_quotation_detail_iud() RETURNS trigger
           INSERT INTO sales.sales_quotation_detail (sales_quotation_id, line_no, item_id, qty, unit_price, amount, tax_category_code)
           VALUES (NEW.sales_quotation_id, NEW.line_no, NEW.item_id, NEW.qty, NEW.unit_price, NEW.amount, NEW.tax_category_code)
           UPDATE sales.sales_quotation_detail
              SET sales_quotation_id = NEW.sales_quotation_id, line_no = NEW.line_no, item_id = NEW.item_id, qty = NEW.qty, unit_price = NEW.unit_price, amount = NEW.amount, tax_category_code = NEW.tax_category_code
            WHERE sales_quotation_detail_id = OLD.sales_quotation_detail_id;
           DELETE FROM sales.sales_quotation_detail
            WHERE sales_quotation_detail_id = OLD.sales_quotation_detail_id;
-- Name: trg_v_sales_sales_quotation_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_sales_quotation_iud() RETURNS trigger
           INSERT INTO sales.sales_quotation (company_id, quotation_no, customer_id, quotation_date, status_code, created_by, created_at)
           UPDATE sales.sales_quotation
            WHERE sales_quotation_id = OLD.sales_quotation_id;
           DELETE FROM sales.sales_quotation
            WHERE sales_quotation_id = OLD.sales_quotation_id;
-- Name: trg_v_sales_shipping_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_sales_shipping_detail_iud() RETURNS trigger
-- Name: v_sales_billing_detail; Type: VIEW; Schema: sales; Owner: -
CREATE VIEW sales.v_sales_billing_detail AS
-- Name: v_sales_billing_detail_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_billing_detail_read AS
   FROM sales.v_sales_billing_detail;
   FROM public.v_sales_billing_detail_read;
    ( SELECT COALESCE(sum(v_sales_billing_detail_read.amount), (0)::numeric) AS "coalesce"
           FROM public.v_sales_billing_detail_read) AS revenue_candidate,
    (( SELECT COALESCE(sum(v_sales_billing_detail_read.amount), (0)::numeric) AS "coalesce"
           FROM public.v_sales_billing_detail_read) - sum(amount)) AS gross_profit_candidate
-- Name: v_sales_shipping_detail; Type: VIEW; Schema: sales; Owner: -
CREATE VIEW sales.v_sales_shipping_detail AS
-- Name: v_sales_shipping_detail_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_shipping_detail_read AS
   FROM sales.v_sales_shipping_detail
   FROM public.v_sales_shipping_detail_read;
-- Name: sales_quotation; Type: TABLE; Schema: sales; Owner: -
CREATE TABLE sales.sales_quotation (
    sales_quotation_id bigint NOT NULL,
ALTER TABLE ONLY sales.sales_quotation FORCE ROW LEVEL SECURITY;
-- Name: sales_quotation; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.sales_quotation AS
 SELECT sales_quotation_id,
   FROM sales.sales_quotation;
   FROM sales.v_sales_shipping_detail;
-- Name: v_sales_customer; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_customer AS
-- Name: v_sales_customer_address; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_customer_address AS
-- Name: v_sales_customer_contact; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_customer_contact AS
-- Name: v_sales_customer_payment_term; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_customer_payment_term AS
-- Name: v_sales_invoice_pdf; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_invoice_pdf AS
-- Name: v_sales_item; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_item AS
-- Name: v_sales_item_category; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_item_category AS
-- Name: v_sales_item_uom; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_item_uom AS
-- Name: v_sales_order_detail; Type: VIEW; Schema: sales; Owner: -
CREATE VIEW sales.v_sales_order_detail AS
-- Name: v_sales_order_detail_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_order_detail_read AS
   FROM sales.v_sales_order_detail;
-- Name: v_sales_order_header_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_order_header_read AS
-- Name: v_sales_sales_quotation; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_sales_sales_quotation AS
 SELECT sales_quotation_id,
   FROM sales.sales_quotation;
-- Name: sales_quotation_detail; Type: TABLE; Schema: sales; Owner: -
CREATE TABLE sales.sales_quotation_detail (
    sales_quotation_detail_id bigint NOT NULL,
-- Name: sales_quotation_detail_sales_quotation_detail_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
CREATE SEQUENCE sales.sales_quotation_detail_sales_quotation_detail_id_seq
-- Name: sales_quotation_detail_sales_quotation_detail_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
ALTER SEQUENCE sales.sales_quotation_detail_sales_quotation_detail_id_seq OWNED BY sales.sales_quotation_detail.sales_quotation_detail_id;
-- Name: sales_quotation_sales_quotation_id_seq; Type: SEQUENCE; Schema: sales; Owner: -
CREATE SEQUENCE sales.sales_quotation_sales_quotation_id_seq
-- Name: sales_quotation_sales_quotation_id_seq; Type: SEQUENCE OWNED BY; Schema: sales; Owner: -
ALTER SEQUENCE sales.sales_quotation_sales_quotation_id_seq OWNED BY sales.sales_quotation.sales_quotation_id;
-- Name: v_sales_return_detail; Type: VIEW; Schema: sales; Owner: -
CREATE VIEW sales.v_sales_return_detail AS
-- Name: sales_quotation sales_quotation_id; Type: DEFAULT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation ALTER COLUMN sales_quotation_id SET DEFAULT nextval('sales.sales_quotation_sales_quotation_id_seq'::regclass);
-- Name: sales_quotation_detail sales_quotation_detail_id; Type: DEFAULT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation_detail ALTER COLUMN sales_quotation_detail_id SET DEFAULT nextval('sales.sales_quotation_detail_sales_quotation_detail_id_seq'::regclass);
-- Name: sales_quotation sales_quotation_company_id_quotation_no_key; Type: CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation
    ADD CONSTRAINT sales_quotation_company_id_quotation_no_key UNIQUE (company_id, quotation_no);
-- Name: sales_quotation_detail sales_quotation_detail_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation_detail
    ADD CONSTRAINT sales_quotation_detail_pkey PRIMARY KEY (sales_quotation_detail_id);
-- Name: sales_quotation sales_quotation_pkey; Type: CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation
    ADD CONSTRAINT sales_quotation_pkey PRIMARY KEY (sales_quotation_id);
-- Name: v_sales_customer_address trg_sales_customer_address_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_customer_address_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_customer_address FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_customer_address_iud();
-- Name: v_sales_customer_contact trg_sales_customer_contact_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_customer_contact_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_customer_contact FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_customer_contact_iud();
-- Name: v_sales_customer trg_sales_customer_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_customer_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_customer FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_customer_iud();
-- Name: v_sales_customer_payment_term trg_sales_customer_payment_term_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_customer_payment_term_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_customer_payment_term FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_customer_payment_term_iud();
-- Name: v_sales_invoice_pdf trg_sales_invoice_pdf_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_invoice_pdf_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_invoice_pdf FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_invoice_pdf_iud();
-- Name: v_sales_item_category trg_sales_item_category_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_item_category_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_item_category FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_item_category_iud();
-- Name: v_sales_sales_quotation trg_sales_sales_quotation_iud; Type: TRIGGER; Schema: public; Owner: -
CREATE TRIGGER trg_sales_sales_quotation_iud INSTEAD OF INSERT OR DELETE OR UPDATE ON public.v_sales_sales_quotation FOR EACH ROW EXECUTE FUNCTION public.trg_v_sales_sales_quotation_iud();
-- Name: sales_quotation trg_audit_iud; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_audit_iud AFTER INSERT OR DELETE OR UPDATE ON sales.sales_quotation FOR EACH ROW EXECUTE FUNCTION core.trg_audit_iud();
-- Name: sales_quotation trg_require_reason_code; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_require_reason_code BEFORE DELETE OR UPDATE ON sales.sales_quotation FOR EACH ROW EXECUTE FUNCTION core.trg_require_reason_code();
-- Name: customer trg_sales_customer_audit; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_sales_customer_audit AFTER INSERT OR DELETE OR UPDATE ON sales.customer FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: invoice_pdf trg_sales_invoice_pdf_audit; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_sales_invoice_pdf_audit AFTER INSERT OR DELETE OR UPDATE ON sales.invoice_pdf FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: item_category trg_sales_item_category_audit; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_sales_item_category_audit AFTER INSERT OR DELETE OR UPDATE ON sales.item_category FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: sales_quotation trg_sales_sales_quotation_audit; Type: TRIGGER; Schema: sales; Owner: -
CREATE TRIGGER trg_sales_sales_quotation_audit AFTER INSERT OR DELETE OR UPDATE ON sales.sales_quotation FOR EACH ROW EXECUTE FUNCTION core.fn_audit_trail();
-- Name: sales_quotation sales_quotation_company_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation
    ADD CONSTRAINT sales_quotation_company_id_fkey FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE;
-- Name: sales_quotation sales_quotation_created_by_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation
    ADD CONSTRAINT sales_quotation_created_by_fkey FOREIGN KEY (created_by) REFERENCES core.app_user(user_id);
-- Name: sales_quotation sales_quotation_customer_id_fkey; Type: FK CONSTRAINT; Schema: sales; Owner: -
ALTER TABLE ONLY sales.sales_quotation
    ADD CONSTRAINT sales_quotation_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id);
-- Name: sales_quotation p_admin_bypass; Type: POLICY; Schema: sales; Owner: -
-- Name: billing_header p_sales_billing_header_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_billing_header_company ON sales.billing_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: billing_header p_sales_billing_header_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_billing_header_company_rls ON sales.billing_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: customer p_sales_customer_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_customer_company ON sales.customer USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: customer p_sales_customer_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_customer_company_rls ON sales.customer USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: invoice_pdf p_sales_invoice_pdf_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_invoice_pdf_company ON sales.invoice_pdf USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: invoice_pdf p_sales_invoice_pdf_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_invoice_pdf_company_rls ON sales.invoice_pdf USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: item_category p_sales_item_category_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_item_category_company ON sales.item_category USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: item_category p_sales_item_category_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_item_category_company_rls ON sales.item_category USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: order_header p_sales_order_header_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_order_header_company ON sales.order_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: order_header p_sales_order_header_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_order_header_company_rls ON sales.order_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: quotation_order_link p_sales_quotation_order_link_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_quotation_order_link_company ON sales.quotation_order_link TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: return_header p_sales_return_header_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_return_header_company ON sales.return_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: return_header p_sales_return_header_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_return_header_company_rls ON sales.return_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: sales_quotation p_sales_sales_quotation_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_sales_quotation_company ON sales.sales_quotation USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: sales_quotation p_sales_sales_quotation_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_sales_quotation_company_rls ON sales.sales_quotation USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: shipping_header p_sales_shipping_header_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_shipping_header_company ON sales.shipping_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: shipping_header p_sales_shipping_header_company_rls; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_shipping_header_company_rls ON sales.shipping_header USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: shipping_revision p_sales_shipping_revision_company; Type: POLICY; Schema: sales; Owner: -
CREATE POLICY p_sales_shipping_revision_company ON sales.shipping_revision TO authenticated USING ((company_id = public.my_company_id())) WITH CHECK ((company_id = public.my_company_id()));
-- Name: sales_quotation; Type: ROW SECURITY; Schema: sales; Owner: -
ALTER TABLE sales.sales_quotation ENABLE ROW LEVEL SECURITY;

