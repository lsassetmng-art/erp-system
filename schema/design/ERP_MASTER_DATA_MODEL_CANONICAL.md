# ERP MASTER DATA MODEL (CANONICAL)

## Purpose

Defines core master data shared across ERP modules.

---

## Core Master Data

product  
customer  
supplier  
currency  
tax  
unit  
warehouse  

---

## Tables

product
product_category
customer
supplier
currency
tax_rate
unit_of_measure
warehouse

---

## Relationships

product
 └ inventory

customer
 └ sales_order

supplier
 └ purchase_order
