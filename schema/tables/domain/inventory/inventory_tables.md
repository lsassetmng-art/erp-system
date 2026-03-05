TABLE: inventory.event
================================================
schema: inventory
table: event

description: 在庫の唯一の事実イベント（残高・集計・判断なし）

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| event_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| item_id | uuid | YES |  |
| event_type | text | YES |  |
| event_date | timestamp with time zone | YES |  |
| quantity | numeric | YES |  |
| source_ref | text | NO |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (event_id)

FOREIGN KEYS
(none)

INDEX
CREATE UNIQUE INDEX event_pkey ON inventory.event USING btree (event_id)


================================================
TABLE: inventory.reflected_event
================================================
schema: inventory
table: reflected_event

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| reflected_event_id | uuid | YES | gen_random_uuid() |
| company_id | uuid | YES |  |
| shipment_line_id | uuid | YES |  |
| item_id | uuid | YES |  |
| quantity | numeric | YES |  |
| reflected_at | timestamp with time zone | YES |  |
| created_at | timestamp with time zone | YES | now() |

PRIMARY KEY
PRIMARY KEY (reflected_event_id)

FOREIGN KEYS
FOREIGN KEY (shipment_line_id) REFERENCES shipping.shipment_line(shipment_line_id)

INDEX
CREATE UNIQUE INDEX reflected_event_pkey ON inventory.reflected_event USING btree (reflected_event_id)
CREATE UNIQUE INDEX uq_inventory_reflected_once ON inventory.reflected_event USING btree (shipment_line_id)


================================================
TABLE: inventory.system_control
================================================
schema: inventory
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
CREATE UNIQUE INDEX system_control_pkey ON inventory.system_control USING btree (control_key)


================================================
