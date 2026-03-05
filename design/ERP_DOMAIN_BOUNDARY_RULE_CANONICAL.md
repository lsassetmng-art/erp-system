# ERP DOMAIN BOUNDARY RULE (CANONICAL)

Purpose
- Define strict boundary rules for DDD in ERP.

Core rules
1) Domain = Schema
2) A table belongs to exactly one domain schema
3) A command mutates only its own domain state
4) Cross-domain communication is via DOMAIN_EVENT
5) Approval domain authorizes, but does not mutate other domains
6) Accounting is financial truth; no destructive updates

Boundary enforcement (ASCII)

UI -> Command -> Guard -> Domain Service -> Aggregate -> Repo -> Domain Tables
                           |
                           v
                       DOMAIN_EVENT
                           |
                           v
                (subscriber/policy) -> next domain Command
