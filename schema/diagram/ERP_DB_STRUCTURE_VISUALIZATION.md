# ERP DATABASE STRUCTURE VISUALIZATION

## DOMAIN MAP

sales  
purchase  
inventory  
accounting  
finance  
hr  
manufacturing  
crm  
approval  
planning  
strategy  
project  
asset  
quality  
legal  


## DOMAIN INTERACTION

sales → inventory → accounting  
purchase → inventory → accounting  
inventory → accounting  
hr → accounting  
approval → all domains  


## CORE ER STRUCTURE

\`\`\`mermaid
erDiagram

CUSTOMER ||--o{ ORDER : places
ORDER ||--o{ ORDER_LINE : contains
ORDER ||--o{ SHIPMENT : ships
ORDER ||--o{ INVOICE : generates

VENDOR ||--o{ PURCHASE_ORDER : receives
PURCHASE_ORDER ||--o{ PURCHASE_ORDER_LINE : contains
PURCHASE_ORDER ||--o{ GOODS_RECEIPT : results

ITEM ||--o{ STOCK : tracked
STOCK ||--o{ STOCK_MOVEMENT : changes

JOURNAL ||--o{ JOURNAL_LINE : contains

EMPLOYEE ||--o{ PAYROLL : receives

PROJECT ||--o{ TASK : contains
PROJECT ||--o{ MILESTONE : tracks

ASSET ||--o{ MAINTENANCE_RECORD : serviced
\`\`\`

## STRUCTURE PRINCIPLES

Domain = Schema  
Entity = Table  
Relationship = Foreign Key  

Cross-domain dependencies minimized.
