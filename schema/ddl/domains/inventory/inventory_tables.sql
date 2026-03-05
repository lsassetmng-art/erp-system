-- Name: trg_v_inventory_inventory_valuation_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_inventory_valuation_iud() RETURNS trigger
           INSERT INTO inventory.inventory_valuation (company_id, item_id, valuation_date, method, unit_cost, created_at)
           UPDATE inventory.inventory_valuation
            WHERE inventory_valuation_id = OLD.inventory_valuation_id;
           DELETE FROM inventory.inventory_valuation
            WHERE inventory_valuation_id = OLD.inventory_valuation_id;
-- Name: trg_v_inventory_stock_balance_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stock_balance_iud() RETURNS trigger
-- Name: trg_v_inventory_stock_lot_balance_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stock_lot_balance_iud() RETURNS trigger
-- Name: trg_v_inventory_stock_lot_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stock_lot_iud() RETURNS trigger
-- Name: trg_v_inventory_stock_reservation_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stock_reservation_iud() RETURNS trigger
-- Name: trg_v_inventory_stock_transfer_detail_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stock_transfer_detail_iud() RETURNS trigger
-- Name: trg_v_inventory_stocktaking_plan_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stocktaking_plan_iud() RETURNS trigger
-- Name: trg_v_inventory_stocktaking_result_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_stocktaking_result_iud() RETURNS trigger
-- Name: trg_v_inventory_warehouse_iud(); Type: FUNCTION; Schema: public; Owner: -
CREATE FUNCTION public.trg_v_inventory_warehouse_iud() RETURNS trigger
-- Name: v_inventory_reflected_event_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_reflected_event_read AS
    'inventory_reflected'::text AS event_type,
   FROM analytics.v_inventory_reflected_event_read re;
-- Name: v_inventory_balance_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_balance_read AS
-- Name: v_inventory_event_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_inventory_event_read AS
-- Name: v_inventory_event_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_event_read AS
   FROM public.v_inventory_event_read;
-- Name: v_inventory_out_event_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_inventory_out_event_read AS
-- Name: v_inventory_outflow_trend; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_outflow_trend AS
   FROM public.v_inventory_out_event_read
-- Name: VIEW v_inventory_outflow_trend; Type: COMMENT; Schema: analytics; Owner: -
COMMENT ON VIEW analytics.v_inventory_outflow_trend IS 'Phase12: 在庫出庫量トレンド（原価判断の根拠）。';
-- Name: v_inventory_recommendation_candidate; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_recommendation_candidate AS
    jsonb_build_array(jsonb_build_object('source', 'inventory_event', 'ref', (event_id)::text)) AS evidence_refs,
   FROM analytics.v_inventory_event_read e;
-- Name: v_inventory_reflection_kpi_daily; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_reflection_kpi_daily AS
-- Name: v_inventory_reflection_pending_read; Type: VIEW; Schema: analytics; Owner: -
CREATE VIEW analytics.v_inventory_reflection_pending_read AS
-- Name: v_inventory_change_history_read; Type: VIEW; Schema: public; Owner: -
CREATE VIEW public.v_inventory_change_history_read AS
-- Name: reflected_event uq_inventory_reflected_once; Type: CONSTRAINT; Schema: inventory; Owner: -
    ADD CONSTRAINT uq_inventory_reflected_once UNIQUE (shipment_line_id);

