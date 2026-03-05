# ERP DATA LIFECYCLE (CANONICAL)
status: CANONICAL
scope: ERP data governance

## 1. ライフサイクル段階
Create -> Validate -> Approve(optional) -> Post/Apply -> Archive -> (Legal Hold) -> Purge(optional)

## 2. データ種別ごとの原則
- financial records: 原則 purge しない（法令/監査）
- personal data: 保持期間を定義し purge 可能（法令順守）
- logs/events: 改ざん禁止、保持期間は別途定義

## 3. オフラインデータ
- SQLiteは「実行と一時保管」
- 正本は Supabase PostgreSQL 側（ただし offline-first の整合を優先）
- outbox が DONE になるまで “未同期” として扱う

## 4. ASCII 図（データ循環）
UI/Command
  -> SQLite commit
     -> Outbox (PENDING->DONE)
        -> Supabase (domain tables)
           -> DOMAIN_EVENT
              -> (optional) INTERFACE_EVENT
