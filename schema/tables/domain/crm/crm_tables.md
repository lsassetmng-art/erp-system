TABLE: approval.billing_customer
================================================
schema: approval
table: billing_customer

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_code | text | YES |  |
| billing_email | text | YES |  |
| stripe_customer_id | text | NO |  |

PRIMARY KEY
PRIMARY KEY (customer_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX billing_customer_pkey ON approval.billing_customer USING btree (customer_code)


================================================
TABLE: billing.customer_profile
================================================
schema: billing
table: customer_profile

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| customer_code | text | YES |  |
| customer_name | text | YES |  |
| customer_postal_code | text | NO |  |
| customer_address1 | text | NO |  |
| customer_address2 | text | NO |  |
| customer_tel | text | NO |  |
| customer_email | text | NO |  |
| updated_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (customer_code)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX customer_profile_pkey ON billing.customer_profile USING btree (customer_code)


================================================
