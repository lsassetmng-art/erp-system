# ERP FINANCIAL LEDGER MODEL (CANONICAL)

## Purpose

Defines accounting ledger structure.

---

## Core Concepts

journal  
ledger  
posting  
balance  

---

## Ledger Structure

journal_entry
 └ journal_line

---

## Tables

account
journal_entry
journal_line
ledger_balance
fiscal_period
tax_rate

---

## Accounting Flow

transaction
   ↓
journal_entry
   ↓
journal_line
   ↓
ledger_balance update
