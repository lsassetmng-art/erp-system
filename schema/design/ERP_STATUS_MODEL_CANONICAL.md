# ERP STATUS MODEL (CANONICAL)
status: CANONICAL
scope: ERP
goal: 全ドメイン共通の「状態」という言語を統一する

## 1. 状態の階層
ERPにおける「状態」は3階層で管理する。

(1) Aggregate State（業務状態）
(2) Command Processing State（処理状態）
(3) Sync/Outbox State（同期状態）

## 2. Aggregate State（例：代表）
### sales.order
draft -> confirmed -> shipped -> invoiced -> closed -> (optional) canceled

### purchase.request
requested -> approved -> ordered -> received -> closed -> (optional) rejected

### accounting.journal
candidate -> draft -> posted -> (optional) reversed

## 3. Command Processing State
- accepted: UIで受付、ローカル確定前
- committed_local: SQLiteに確定
- enqueued_outbox: outbox投入済み
- synced_remote: Supabase反映済み
- failed_retryable: 一時失敗（再送対象）
- failed_terminal: 終端失敗（要手動介入）

## 4. Sync/Outbox State（正本）
- PENDING
- IN_PROGRESS
- DONE
- DEAD

### 遷移
PENDING -> IN_PROGRESS -> DONE
PENDING -> IN_PROGRESS -> PENDING（retry/backoff）
PENDING -> IN_PROGRESS -> DEAD（非再送）

## 5. 状態遷移の禁止事項
- posted の journal を更新する mutation は禁止（reversed を使う）
- closed の order に shipment/invoice を追加する mutation は禁止（再オープンは新規フロー）

## 6. ASCII 状態図（Outbox）
PENDING
  |
  v
IN_PROGRESS ---retry---> PENDING
  |
  +----success----> DONE
  |
  +----terminal---> DEAD
