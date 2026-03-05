# ERP DOMAIN INTERACTION MAP

Domain interactions occur only through DOMAIN_EVENT.

sales → inventory  
sales → accounting  

purchase → inventory  
purchase → accounting  

inventory → accounting  

hr → accounting  

approval → all domains (authorization only)

Rules:

- Cross-domain mutation is prohibited
- Communication occurs via DOMAIN_EVENT
- Approval domain authorizes state transitions but does not mutate other domains directly
