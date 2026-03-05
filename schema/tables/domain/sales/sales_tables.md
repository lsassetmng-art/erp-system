TABLE: accounting.invoice_period
================================================
schema: accounting
table: invoice_period

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| invoice_period_id | uuid | YES | gen_random_uuid() |
| invoice_line_id | uuid | YES |  |
| period_from | date | YES |  |
| period_to | date | YES |  |
| period_type | text | YES |  |
| amount | numeric | YES |  |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | 'system'::text |

PRIMARY KEY
PRIMARY KEY (invoice_period_id)

FOREIGN KEYS
FOREIGN KEY (invoice_line_id) REFERENCES billing.invoice_line(invoice_line_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX invoice_period_pkey ON accounting.invoice_period USING btree (invoice_period_id)
CREATE INDEX idx_invoice_period_line ON accounting.invoice_period USING btree (invoice_line_id)


================================================
TABLE: approval.billing_invoice
================================================
schema: approval
table: billing_invoice

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| invoice_id | uuid | YES | gen_random_uuid() |
| customer_code | text | YES |  |
| ym | text | YES |  |
| amount_yen | numeric | YES |  |
| status | text | YES | 'draft'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (invoice_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX billing_invoice_pkey ON approval.billing_invoice USING btree (invoice_id)


================================================
TABLE: approval.invoice_delivery_log
================================================
schema: approval
table: invoice_delivery_log

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| delivery_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| to_email | text | YES |  |
| channel | text | YES | 'email'::text |
| status | text | YES | 'queued'::text |
| sent_at | timestamp with time zone | NO |  |
| last_error | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (delivery_id)

FOREIGN KEYS
FOREIGN KEY (invoice_id) REFERENCES approval.billing_invoice(invoice_id)

INDEX
CREATE UNIQUE INDEX invoice_delivery_log_pkey ON approval.invoice_delivery_log USING btree (delivery_id)
CREATE INDEX idx_invoice_delivery_invoice ON approval.invoice_delivery_log USING btree (invoice_id, created_at DESC)


================================================
TABLE: billing.invoice
================================================
schema: billing
table: invoice

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| invoice_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| billing_month | date | YES |  |
| total_amount | numeric | YES |  |
| currency | text | YES | 'JPY'::text |
| pdf_url | text | NO |  |
| status | text | YES | 'issued'::text |
| created_at | timestamp with time zone | YES | now() |
| customer_code | text | NO |  |
| due_date | date | NO |  |
| tax_rate | numeric | NO |  |
| tax_amount | numeric | NO |  |
| subtotal_amount | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (invoice_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX invoice_pkey ON billing.invoice USING btree (invoice_id)


================================================
TABLE: billing.invoice_line
================================================
schema: billing
table: invoice_line

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| invoice_line_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| description | text | YES |  |
| quantity | integer | YES |  |
| unit_price | numeric | YES |  |
| amount | numeric | YES |  |
| tax_category | text | NO | 'standard'::text |

PRIMARY KEY
PRIMARY KEY (invoice_line_id)

FOREIGN KEYS
FOREIGN KEY (invoice_id) REFERENCES billing.invoice(invoice_id)

INDEX
CREATE UNIQUE INDEX invoice_line_pkey ON billing.invoice_line USING btree (invoice_line_id)


================================================
TABLE: billing.invoice_send_audit
================================================
schema: billing
table: invoice_send_audit

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| audit_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| company_id | uuid | YES |  |
| channel | text | YES |  |
| status | text | YES |  |
| attempt_no | integer | YES | 1 |
| error_message | text | NO |  |
| requested_at | timestamp with time zone | YES | now() |
| processed_at | timestamp with time zone | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (audit_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX invoice_send_audit_pkey ON billing.invoice_send_audit USING btree (audit_id)
CREATE INDEX idx_invoice_send_audit_invoice ON billing.invoice_send_audit USING btree (invoice_id, created_at DESC)


================================================
TABLE: billing.invoice_send_retry
================================================
schema: billing
table: invoice_send_retry

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| retry_id | uuid | YES | gen_random_uuid() |
| invoice_id | uuid | YES |  |
| company_id | uuid | YES |  |
| next_retry_at | timestamp with time zone | YES |  |
| retry_count | integer | YES | 0 |
| last_error | text | NO |  |
| status | text | YES | 'pending'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (retry_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX invoice_send_retry_pkey ON billing.invoice_send_retry USING btree (retry_id)
CREATE UNIQUE INDEX uq_invoice_retry_once ON billing.invoice_send_retry USING btree (invoice_id) WHERE (status = 'pending'::text)


================================================
TABLE: billing.invoice_template
================================================
schema: billing
table: invoice_template

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| template_code | text | YES |  |
| locale | text | YES | 'ja-JP'::text |
| html_template | text | YES |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (template_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX invoice_template_pkey ON billing.invoice_template USING btree (template_code)


================================================
TABLE: manufacturing.work_order
================================================
schema: manufacturing
table: work_order

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| work_order_id | bigint | YES | nextval('manufacturing.work_order_work_order_id_seq'::regclass) |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| status_code | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (work_order_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX work_order_pkey ON manufacturing.work_order USING btree (work_order_id)


================================================
TABLE: purchase.purchase_invoice
================================================
schema: purchase
table: purchase_invoice

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_invoice_id | bigint | YES | nextval('purchase.purchase_invoice_purchase_invoice_id_seq'::regclass) |
| company_id | uuid | YES |  |
| supplier_id | bigint | YES |  |
| invoice_no | text | YES |  |
| invoice_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'POSTED'::text |
| total_amount | numeric | YES | 0 |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_invoice_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id)

INDEX
CREATE UNIQUE INDEX purchase_invoice_pkey ON purchase.purchase_invoice USING btree (purchase_invoice_id)
CREATE UNIQUE INDEX purchase_invoice_company_id_invoice_no_key ON purchase.purchase_invoice USING btree (company_id, invoice_no)


================================================
TABLE: purchase.purchase_invoice_detail
================================================
schema: purchase
table: purchase_invoice_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_invoice_detail_id | bigint | YES | nextval('purchase.purchase_invoice_detail_purchase_invoice_detail_id_seq'::regclass) |
| invoice_id | bigint | YES |  |
| line_no | integer | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| amount | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (purchase_invoice_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX purchase_invoice_detail_pkey ON purchase.purchase_invoice_detail USING btree (purchase_invoice_detail_id)


================================================
TABLE: purchase.purchase_order_detail
================================================
schema: purchase
table: purchase_order_detail

description: 購買の入荷予定（事実のみ・残高判断なし）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_order_detail_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| expected_date | date | YES |  |
| expected_qty | numeric | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_order_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX purchase_order_detail_pkey ON purchase.purchase_order_detail USING btree (purchase_order_detail_id)


================================================
TABLE: purchase.purchase_order_header
================================================
schema: purchase
table: purchase_order_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| purchase_order_id | bigint | YES | nextval('purchase.purchase_order_header_purchase_order_id_seq'::regclass) |
| company_id | uuid | YES |  |
| purchase_order_no | text | YES |  |
| supplier_id | bigint | YES |  |
| order_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'OPEN'::text |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (purchase_order_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (supplier_id) REFERENCES purchase.supplier_master(supplier_id)

INDEX
CREATE UNIQUE INDEX purchase_order_header_pkey ON purchase.purchase_order_header USING btree (purchase_order_id)
CREATE UNIQUE INDEX purchase_order_header_company_id_purchase_order_no_key ON purchase.purchase_order_header USING btree (company_id, purchase_order_no)


================================================
TABLE: sales.billing_detail
================================================
schema: sales
table: billing_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| billing_detail_id | bigint | YES | nextval('sales.billing_detail_billing_detail_id_seq'::regclass) |
| billing_id | bigint | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| amount | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (billing_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX billing_detail_pkey ON sales.billing_detail USING btree (billing_detail_id)


================================================
TABLE: sales.billing_header
================================================
schema: sales
table: billing_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| billing_id | bigint | YES | nextval('sales.billing_header_billing_id_seq'::regclass) |
| company_id | uuid | YES |  |
| billing_no | text | YES |  |
| customer_id | bigint | YES |  |
| billing_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'ISSUED'::text |
| total_amount | numeric | YES | 0 |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |
| original_billing_id | bigint | NO |  |

PRIMARY KEY
PRIMARY KEY (billing_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id)

INDEX
CREATE UNIQUE INDEX billing_header_pkey ON sales.billing_header USING btree (billing_id)
CREATE UNIQUE INDEX billing_header_company_id_billing_no_key ON sales.billing_header USING btree (company_id, billing_no)


================================================
TABLE: sales.customer
================================================
schema: sales
table: customer

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_id | bigint | YES | nextval('sales.customer_customer_id_seq'::regclass) |
| company_id | uuid | YES |  |
| customer_code | text | YES |  |
| customer_name | text | YES |  |
| billing_address | text | NO |  |
| shipping_address | text | NO |  |
| payment_term | text | NO |  |
| credit_limit | numeric | NO |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (customer_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX customer_pkey ON sales.customer USING btree (customer_id)
CREATE UNIQUE INDEX customer_company_id_customer_code_key ON sales.customer USING btree (company_id, customer_code)


================================================
TABLE: sales.customer_address
================================================
schema: sales
table: customer_address

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_address_id | bigint | YES | nextval('sales.customer_address_customer_address_id_seq'::regclass) |
| customer_id | bigint | YES |  |
| address_type | text | YES |  |
| postal_code | text | NO |  |
| country_code | text | YES | 'JP'::text |
| prefecture | text | NO |  |
| city | text | NO |  |
| address_line1 | text | YES |  |
| address_line2 | text | NO |  |
| is_default | boolean | YES | false |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (customer_address_id)

FOREIGN KEYS
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX customer_address_pkey ON sales.customer_address USING btree (customer_address_id)
CREATE INDEX idx_customer_address_customer ON sales.customer_address USING btree (customer_id)


================================================
TABLE: sales.customer_contact
================================================
schema: sales
table: customer_contact

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_contact_id | bigint | YES | nextval('sales.customer_contact_customer_contact_id_seq'::regclass) |
| customer_id | bigint | YES |  |
| contact_name | text | YES |  |
| department_name | text | NO |  |
| email | text | NO |  |
| phone | text | NO |  |
| mobile | text | NO |  |
| is_primary | boolean | YES | false |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (customer_contact_id)

FOREIGN KEYS
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX customer_contact_pkey ON sales.customer_contact USING btree (customer_contact_id)
CREATE INDEX idx_customer_contact_customer ON sales.customer_contact USING btree (customer_id)


================================================
TABLE: sales.customer_payment_term
================================================
schema: sales
table: customer_payment_term

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_payment_term_id | bigint | YES | nextval('sales.customer_payment_term_customer_payment_term_id_seq'::regclass) |
| customer_id | bigint | YES |  |
| payment_term_id | bigint | YES |  |
| payment_method_code | text | NO |  |
| valid_from | date | YES | CURRENT_DATE |
| valid_to | date | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (customer_payment_term_id)

FOREIGN KEYS
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id) ON DELETE CASCADE
FOREIGN KEY (payment_method_code) REFERENCES core.payment_method(payment_method_code)
FOREIGN KEY (payment_term_id) REFERENCES core.payment_term(payment_term_id)

INDEX
CREATE UNIQUE INDEX customer_payment_term_pkey ON sales.customer_payment_term USING btree (customer_payment_term_id)
CREATE UNIQUE INDEX customer_payment_term_customer_id_valid_from_key ON sales.customer_payment_term USING btree (customer_id, valid_from)


================================================
TABLE: sales.invoice_pdf
================================================
schema: sales
table: invoice_pdf

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| invoice_pdf_id | bigint | YES | nextval('sales.invoice_pdf_invoice_pdf_id_seq'::regclass) |
| company_id | uuid | YES |  |
| billing_id | bigint | YES |  |
| file_path | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (invoice_pdf_id)

FOREIGN KEYS
FOREIGN KEY (billing_id) REFERENCES sales.billing_header(billing_id) ON DELETE CASCADE
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX invoice_pdf_pkey ON sales.invoice_pdf USING btree (invoice_pdf_id)


================================================
TABLE: sales.item
================================================
schema: sales
table: item

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_id | uuid | YES |  |
| item_code | text | YES |  |
| item_name | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (item_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX item_pkey ON sales.item USING btree (item_id)


================================================
TABLE: sales.item_category
================================================
schema: sales
table: item_category

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_category_id | bigint | YES | nextval('sales.item_category_item_category_id_seq'::regclass) |
| company_id | uuid | NO |  |
| category_code | text | YES |  |
| category_name | text | YES |  |
| parent_category_id | bigint | NO |  |
| category_level | integer | YES | 1 |

PRIMARY KEY
PRIMARY KEY (item_category_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (parent_category_id) REFERENCES sales.item_category(item_category_id)

INDEX
CREATE UNIQUE INDEX item_category_pkey ON sales.item_category USING btree (item_category_id)
CREATE UNIQUE INDEX item_category_company_id_category_code_key ON sales.item_category USING btree (company_id, category_code)


================================================
TABLE: sales.item_price_master
================================================
schema: sales
table: item_price_master

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_price_master_id | bigint | YES | nextval('sales.item_price_master_item_price_master_id_seq'::regclass) |
| item_id | uuid | YES |  |
| price | numeric | YES |  |
| effective_from | date | NO |  |

PRIMARY KEY
PRIMARY KEY (item_price_master_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX item_price_master_pkey ON sales.item_price_master USING btree (item_price_master_id)


================================================
TABLE: sales.item_uom
================================================
schema: sales
table: item_uom

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| item_uom_id | bigint | YES | nextval('sales.item_uom_item_uom_id_seq'::regclass) |
| item_id | uuid | YES |  |
| uom | text | YES |  |

PRIMARY KEY
PRIMARY KEY (item_uom_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX item_uom_pkey ON sales.item_uom USING btree (item_uom_id)


================================================
TABLE: sales.order_detail
================================================
schema: sales
table: order_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| order_detail_id | bigint | YES | nextval('sales.order_detail_order_detail_id_seq'::regclass) |
| order_id | bigint | YES |  |
| item_id | uuid | YES |  |
| ordered_qty | numeric | YES |  |
| shipped_qty | numeric | NO | 0 |
| shipping_status | text | NO |  |

PRIMARY KEY
PRIMARY KEY (order_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX order_detail_pkey ON sales.order_detail USING btree (order_detail_id)


================================================
TABLE: sales.order_header
================================================
schema: sales
table: order_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| order_id | bigint | YES | nextval('sales.order_header_order_id_seq'::regclass) |
| company_id | uuid | YES |  |
| order_no | text | YES |  |
| customer_id | bigint | YES |  |
| order_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'OPEN'::text |
| remarks | text | NO |  |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (order_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id)

INDEX
CREATE UNIQUE INDEX order_header_pkey ON sales.order_header USING btree (order_id)
CREATE UNIQUE INDEX order_header_company_id_order_no_key ON sales.order_header USING btree (company_id, order_no)


================================================
TABLE: sales.price_history
================================================
schema: sales
table: price_history

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| price_history_id | uuid | YES |  |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| price | numeric | YES |  |
| effective_date | date | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (price_history_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX price_history_pkey ON sales.price_history USING btree (price_history_id)
CREATE INDEX idx_price_company_item ON sales.price_history USING btree (company_id, item_id)
CREATE INDEX idx_price_effective ON sales.price_history USING btree (company_id, effective_date)
CREATE UNIQUE INDEX ux_price_item_effective ON sales.price_history USING btree (company_id, item_id, effective_date)


================================================
TABLE: sales.quotation_order_link
================================================
schema: sales
table: quotation_order_link

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| quotation_order_link_id | bigint | YES | nextval('sales.quotation_order_link_quotation_order_link_id_seq'::regclass) |
| company_id | uuid | YES |  |
| quotation_id | bigint | YES |  |
| order_id | bigint | YES |  |
| converted_by | uuid | NO |  |
| converted_at | timestamp with time zone | YES | now() |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (quotation_order_link_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX quotation_order_link_pkey ON sales.quotation_order_link USING btree (quotation_order_link_id)
CREATE UNIQUE INDEX quotation_order_link_quotation_id_order_id_key ON sales.quotation_order_link USING btree (quotation_id, order_id)
CREATE INDEX idx_qol_company ON sales.quotation_order_link USING btree (company_id)


================================================
TABLE: sales.return_detail
================================================
schema: sales
table: return_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| return_detail_id | bigint | YES | nextval('sales.return_detail_return_detail_id_seq'::regclass) |
| return_id | bigint | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |

PRIMARY KEY
PRIMARY KEY (return_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX return_detail_pkey ON sales.return_detail USING btree (return_detail_id)


================================================
TABLE: sales.return_header
================================================
schema: sales
table: return_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| return_id | bigint | YES | nextval('sales.return_header_return_id_seq'::regclass) |
| company_id | uuid | YES |  |
| return_no | text | YES |  |
| billing_id | bigint | NO |  |
| return_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'REQUESTED'::text |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |
| shipping_id | bigint | NO |  |

PRIMARY KEY
PRIMARY KEY (return_id)

FOREIGN KEYS
FOREIGN KEY (shipping_id) REFERENCES sales.shipping_header(shipping_id)
FOREIGN KEY (billing_id) REFERENCES sales.billing_header(billing_id)
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)

INDEX
CREATE UNIQUE INDEX return_header_pkey ON sales.return_header USING btree (return_id)
CREATE UNIQUE INDEX return_header_company_id_return_no_key ON sales.return_header USING btree (company_id, return_no)


================================================
TABLE: sales.sale_event
================================================
schema: sales
table: sale_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sale_event_id | uuid | YES |  |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| sale_event_type | text | YES |  |
| event_date | timestamp with time zone | YES |  |
| reason | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (sale_event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sale_event_pkey ON sales.sale_event USING btree (sale_event_id)
CREATE INDEX idx_sale_event_company ON sales.sale_event USING btree (company_id)
CREATE INDEX idx_sale_event_item ON sales.sale_event USING btree (item_id)
CREATE INDEX idx_sale_event_event_date ON sales.sale_event USING btree (event_date)


================================================
TABLE: sales.sales_quotation
================================================
schema: sales
table: sales_quotation

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sales_quotation_id | bigint | YES | nextval('sales.sales_quotation_sales_quotation_id_seq'::regclass) |
| company_id | uuid | YES |  |
| quotation_no | text | YES |  |
| customer_id | bigint | YES |  |
| quotation_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'DRAFT'::text |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (sales_quotation_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (customer_id) REFERENCES sales.customer(customer_id)

INDEX
CREATE UNIQUE INDEX sales_quotation_pkey ON sales.sales_quotation USING btree (sales_quotation_id)
CREATE UNIQUE INDEX sales_quotation_company_id_quotation_no_key ON sales.sales_quotation USING btree (company_id, quotation_no)


================================================
TABLE: sales.sales_quotation_detail
================================================
schema: sales
table: sales_quotation_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| sales_quotation_detail_id | bigint | YES | nextval('sales.sales_quotation_detail_sales_quotation_detail_id_seq'::regclass) |
| quotation_id | bigint | YES |  |
| line_no | integer | YES |  |
| item_id | uuid | YES |  |
| qty | numeric | YES |  |
| unit_price | numeric | NO |  |

PRIMARY KEY
PRIMARY KEY (sales_quotation_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX sales_quotation_detail_pkey ON sales.sales_quotation_detail USING btree (sales_quotation_detail_id)


================================================
TABLE: sales.shipping_detail
================================================
schema: sales
table: shipping_detail

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| shipping_detail_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| shipping_id | bigint | YES |  |
| item_id | uuid | YES |  |
| shipped_qty | numeric | YES |  |
| shipped_date | date | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (shipping_detail_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX shipping_detail_pkey ON sales.shipping_detail USING btree (shipping_detail_id)


================================================
TABLE: sales.shipping_header
================================================
schema: sales
table: shipping_header

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| shipping_id | bigint | YES | nextval('sales.shipping_header_shipping_id_seq'::regclass) |
| company_id | uuid | YES |  |
| shipping_no | text | YES |  |
| order_id | bigint | YES |  |
| shipping_date | date | YES | CURRENT_DATE |
| status_code | text | YES | 'PICKING'::text |
| shipping_fee | numeric | YES | 0 |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (shipping_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (order_id) REFERENCES sales.order_header(order_id)

INDEX
CREATE UNIQUE INDEX shipping_header_pkey ON sales.shipping_header USING btree (shipping_id)
CREATE UNIQUE INDEX shipping_header_company_id_shipping_no_key ON sales.shipping_header USING btree (company_id, shipping_no)


================================================
TABLE: sales.shipping_revision
================================================
schema: sales
table: shipping_revision

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| shipping_revision_id | bigint | YES | nextval('sales.shipping_revision_shipping_revision_id_seq'::regclass) |
| company_id | uuid | YES |  |
| shipping_id | bigint | YES |  |
| revision_no | integer | YES |  |
| before_qty | numeric | YES |  |
| after_qty | numeric | YES |  |
| before_unit_price | numeric | YES |  |
| after_unit_price | numeric | YES |  |
| reason | text | YES |  |
| revised_by | uuid | NO |  |
| revised_at | timestamp with time zone | YES | now() |
| approved_by | uuid | NO |  |
| approved_at | timestamp with time zone | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (shipping_revision_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX shipping_revision_pkey ON sales.shipping_revision USING btree (shipping_revision_id)
CREATE UNIQUE INDEX shipping_revision_shipping_id_revision_no_key ON sales.shipping_revision USING btree (shipping_id, revision_no)
CREATE INDEX idx_shipping_revision_shipping ON sales.shipping_revision USING btree (shipping_id)
CREATE INDEX idx_shipping_revision_company ON sales.shipping_revision USING btree (company_id)


================================================
TABLE: sales.system_control
================================================
schema: sales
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
CREATE UNIQUE INDEX system_control_pkey ON sales.system_control USING btree (control_key)


================================================
