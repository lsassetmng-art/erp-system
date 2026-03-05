# ERP ORGANIZATION MODEL (CANONICAL)

## Purpose

Defines company organizational structure used across ERP modules.

---

## Core Entities

company  
department  
role  
employee  
team

---

## Hierarchy

company
 └ department
      └ team
           └ employee

---

## Tables

company
department
team
employee
employee_role
employee_department

---

## Example

company
 └ sales_department
     └ sales_team
         └ employee
