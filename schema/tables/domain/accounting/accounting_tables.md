TABLE: accounting.account_dictionary
================================================
schema: accounting
table: account_dictionary

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| account_dictionary_id | uuid | YES | gen_random_uuid() |
| account_code | text | YES |  |
| account_name | text | YES |  |
| account_type | text | YES |  |
| is_active | boolean | YES | true |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | 'system'::text |

PRIMARY KEY
PRIMARY KEY (account_dictionary_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX account_dictionary_pkey ON accounting.account_dictionary USING btree (account_dictionary_id)
CREATE UNIQUE INDEX uq_account_dictionary_code ON accounting.account_dictionary USING btree (account_code)


================================================
TABLE: accounting.accounting_candidate
================================================
schema: accounting
table: accounting_candidate

description: Phase4 会計連携候補（未確定）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| accounting_candidate_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| source_ref | text | YES |  |
| amount | numeric | NO |  |
| currency | text | NO | 'JPY'::text |
| status | text | YES | 'PENDING'::text |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (accounting_candidate_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX accounting_candidate_pkey ON accounting.accounting_candidate USING btree (accounting_candidate_id)


================================================
TABLE: accounting.journal_candidate
================================================
schema: accounting
table: journal_candidate

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_candidate_id | uuid | YES | gen_random_uuid() |
| invoice_period_id | uuid | YES |  |
| revenue_bucket | text | YES |  |
| debit_account | text | YES |  |
| credit_account | text | YES |  |
| amount | numeric | YES |  |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | 'system'::text |

PRIMARY KEY
PRIMARY KEY (journal_candidate_id)

FOREIGN KEYS
FOREIGN KEY (invoice_period_id) REFERENCES accounting.invoice_period(invoice_period_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX journal_candidate_pkey ON accounting.journal_candidate USING btree (journal_candidate_id)
CREATE UNIQUE INDEX uq_jc_period_accounts ON accounting.journal_candidate USING btree (invoice_period_id, debit_account, credit_account)
CREATE INDEX idx_jc_bucket ON accounting.journal_candidate USING btree (revenue_bucket)


================================================
TABLE: accounting.journal_draft
================================================
schema: accounting
table: journal_draft

description: Phase11: 会計ドラフト（裁定前）。仕訳・元帳には一切反映されない。

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_draft_id | uuid | YES |  |
| company_id | uuid | YES |  |
| source_domain | text | YES |  |
| source_event_id | text | YES |  |
| source_view | text | YES |  |
| draft_type | text | YES |  |
| amount | numeric | YES |  |
| currency | text | YES | 'JPY'::text |
| occurred_at | timestamp with time zone | YES |  |
| generated_at | timestamp with time zone | YES | now() |
| status | text | YES |  |
| note | text | NO |  |

PRIMARY KEY
PRIMARY KEY (journal_draft_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX journal_draft_pkey ON accounting.journal_draft USING btree (journal_draft_id)


================================================
TABLE: accounting.paper_send_fee_journal
================================================
schema: accounting
table: paper_send_fee_journal

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_id | bigint | YES | nextval('accounting.paper_send_fee_journal_journal_id_seq'::regclass) |
| send_history_id | bigint | YES |  |
| journal_date | date | YES | CURRENT_DATE |
| document_type_code | text | YES |  |
| fee_amount | numeric | YES |  |
| currency_code | text | YES | 'JPY'::text |
| account_code | text | YES | '8001'::text |
| description | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (journal_id)

FOREIGN KEYS
FOREIGN KEY (send_history_id) REFERENCES ops.document_send_history(send_history_id)

INDEX
CREATE UNIQUE INDEX paper_send_fee_journal_pkey ON accounting.paper_send_fee_journal USING btree (journal_id)


================================================
TABLE: accounting.revenue_recognition_candidate
================================================
schema: accounting
table: revenue_recognition_candidate

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| revenue_recognition_candidate_id | uuid | YES | gen_random_uuid() |
| invoice_period_id | uuid | YES |  |
| revenue_bucket | text | YES |  |
| target_fiscal_month | character | YES |  |
| note | text | NO |  |
| created_at | timestamp with time zone | YES | now() |
| created_by | text | YES | 'system'::text |

PRIMARY KEY
PRIMARY KEY (revenue_recognition_candidate_id)

FOREIGN KEYS
FOREIGN KEY (invoice_period_id) REFERENCES accounting.invoice_period(invoice_period_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX revenue_recognition_candidate_pkey ON accounting.revenue_recognition_candidate USING btree (revenue_recognition_candidate_id)
CREATE UNIQUE INDEX uq_rrc_period_month ON accounting.revenue_recognition_candidate USING btree (invoice_period_id, target_fiscal_month)
CREATE INDEX idx_rrc_bucket ON accounting.revenue_recognition_candidate USING btree (revenue_bucket)


================================================
TABLE: accounting.system_control
================================================
schema: accounting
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
CREATE UNIQUE INDEX system_control_pkey ON accounting.system_control USING btree (control_key)


================================================
TABLE: core.accounting_period
================================================
schema: core
table: accounting_period

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| period_id | bigint | YES | nextval('core.accounting_period_period_id_seq'::regclass) |
| company_id | uuid | YES |  |
| period_year | integer | YES |  |
| period_month | integer | YES |  |
| is_closed | boolean | YES | false |
| closed_at | timestamp with time zone | NO |  |

PRIMARY KEY
PRIMARY KEY (period_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX accounting_period_pkey ON core.accounting_period USING btree (period_id)
CREATE UNIQUE INDEX accounting_period_company_id_period_year_period_month_key ON core.accounting_period USING btree (company_id, period_year, period_month)


================================================
TABLE: core.accounts
================================================
schema: core
table: accounts

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| account_id | bigint | YES | nextval('core.accounts_account_id_seq'::regclass) |
| company_id | uuid | YES |  |
| account_code | text | YES |  |
| account_name | text | YES |  |
| account_type | text | YES |  |
| is_active | boolean | YES | true |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (account_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX accounts_pkey ON core.accounts USING btree (account_id)
CREATE UNIQUE INDEX accounts_company_id_account_code_key ON core.accounts USING btree (company_id, account_code)


================================================
TABLE: core.journal_entries
================================================
schema: core
table: journal_entries

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_id | bigint | YES | nextval('core.journal_entries_journal_id_seq'::regclass) |
| company_id | uuid | YES |  |
| period_id | bigint | NO |  |
| journal_date | date | YES |  |
| description | text | NO |  |
| source_type | text | NO |  |
| source_id | text | NO |  |
| created_by | uuid | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (journal_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (created_by) REFERENCES core.app_user(user_id)
FOREIGN KEY (period_id) REFERENCES core.accounting_period(period_id)

INDEX
CREATE UNIQUE INDEX journal_entries_pkey ON core.journal_entries USING btree (journal_id)


================================================
TABLE: core.journal_lines
================================================
schema: core
table: journal_lines

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_line_id | bigint | YES | nextval('core.journal_lines_journal_line_id_seq'::regclass) |
| journal_id | bigint | YES |  |
| line_no | integer | YES |  |
| account_id | bigint | YES |  |
| debit_amount | numeric | YES | 0 |
| credit_amount | numeric | YES | 0 |
| memo | text | NO |  |

PRIMARY KEY
PRIMARY KEY (journal_line_id)

FOREIGN KEYS
FOREIGN KEY (account_id) REFERENCES core.accounts(account_id)
FOREIGN KEY (journal_id) REFERENCES core.journal_entries(journal_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX journal_lines_pkey ON core.journal_lines USING btree (journal_line_id)
CREATE UNIQUE INDEX journal_lines_journal_id_line_no_key ON core.journal_lines USING btree (journal_id, line_no)


================================================
TABLE: core.journal_source_link
================================================
schema: core
table: journal_source_link

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| journal_source_link_id | bigint | YES | nextval('core.journal_source_link_journal_source_link_id_seq'::regclass) |
| journal_id | bigint | YES |  |
| source_type | text | YES |  |
| source_id | text | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (journal_source_link_id)

FOREIGN KEYS
FOREIGN KEY (journal_id) REFERENCES core.journal_entries(journal_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX journal_source_link_pkey ON core.journal_source_link USING btree (journal_source_link_id)
CREATE UNIQUE INDEX journal_source_link_journal_id_source_type_source_id_key ON core.journal_source_link USING btree (journal_id, source_type, source_id)


================================================
TABLE: finance.bank_account
================================================
schema: finance
table: bank_account

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| bank_account_id | bigint | YES | nextval('finance.bank_account_bank_account_id_seq'::regclass) |
| company_id | uuid | YES |  |
| bank_name | text | YES |  |
| branch_name | text | NO |  |
| account_type | text | YES |  |
| account_number | text | YES |  |
| account_name | text | YES |  |
| currency_code | text | YES | 'JPY'::text |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (bank_account_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE

INDEX
CREATE UNIQUE INDEX bank_account_pkey ON finance.bank_account USING btree (bank_account_id)


================================================
