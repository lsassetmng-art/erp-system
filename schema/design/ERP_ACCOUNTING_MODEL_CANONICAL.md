# ERP ACCOUNTING MODEL (CANONICAL)
status: CANONICAL
scope: accounting + finance
truth_source: accounting

## 1. 会計の基本方針
- 仕訳（journal）を真実の一次ソースとする
- 仕訳は immutable（修正禁止）。訂正は reversal（逆仕訳）で行う
- 売上認識は revenue_recognition_candidate -> posted の二段階で確定

## 2. 主要エンティティ（概念）
- ChartOfAccounts（勘定科目）
- JournalCandidate（候補）
- JournalDraft（下書き）
- JournalEntry（確定/posted）
- Invoice / Payment（補助元帳）
- Period（会計期間）
- Closing（締め）

## 3. 代表フロー（ASCII）
[Sales] -> invoice_issued
          |
          v
  revenue_recognition_candidate
          |
          v
 journal_candidate -> journal_draft -> journal_posted
          |
          v
  financial_statements

## 4. ガード（必須）
- posted後の更新禁止
- 期間締め後の過去期更新禁止（調整仕訳のみ別フロー）
- 金額の符号規約統一（debit/credit）

## 5. イベント（例）
accounting.journal_candidate_created
accounting.journal_draft_created
accounting.journal_posted
finance.payment_executed
