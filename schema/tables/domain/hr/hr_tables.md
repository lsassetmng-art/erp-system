TABLE: hr.employee
================================================
schema: hr
table: employee

description: (none)

COLUMNS
| column | type | not_null | default |
|---|---|---|---|
| employee_id | bigint | YES | nextval('hr.employee_employee_id_seq'::regclass) |
| company_id | uuid | YES |  |
| employee_code | text | YES |  |
| employee_name | text | YES |  |
| department_id | bigint | NO |  |
| position_id | bigint | NO |  |
| hired_date | date | NO |  |
| is_active | boolean | YES | true |

PRIMARY KEY
PRIMARY KEY (employee_id)

FOREIGN KEYS
FOREIGN KEY (company_id) REFERENCES core.company(company_id) ON DELETE CASCADE
FOREIGN KEY (department_id) REFERENCES hr.hr_department(department_id)
FOREIGN KEY (position_id) REFERENCES hr.hr_position(position_id)

INDEX
CREATE UNIQUE INDEX employee_pkey ON hr.employee USING btree (employee_id)
CREATE UNIQUE INDEX employee_company_id_employee_code_key ON hr.employee USING btree (company_id, employee_code)


================================================
