# ERP DEPENDENCY MATRIX (CANONICAL)

Purpose
- List allowed domain-to-domain dependencies.
- Prevent accidental cross-domain coupling.

Rule
- Cross-domain mutation is prohibited.
- Dependencies are coordination only (DOMAIN_EVENT -> command in target domain).

Allowed dependencies (ASCII)

sales      -> inventory -> accounting
purchase   -> inventory -> accounting
inventory  -> accounting
hr         -> accounting
approval   -> all domains (authorization only)

Prohibited
- sales directly updates inventory tables
- purchase directly updates accounting tables
- any domain directly updates another domain's aggregates
