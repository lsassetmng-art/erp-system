# ERP WORKFLOW MODEL (CANONICAL)
status: CANONICAL
scope: approval + cross-domain

## 1. 目的
- 高リスク操作を、必ず承認チェーンに通す
- AI/人間の起票を同一の承認モデルで扱う

## 2. 申請の種類（例）
- expense_claim（旅費交通費）
- vendor_registration（取引先登録）
- high_value_purchase（高額購買）
- journal_posting（重要仕訳）
- master_data_change（マスタ変更）

## 3. ステート（正本）
draft -> submitted -> approved -> applied -> closed
                 \-> rejected -> closed

## 4. ASCII 図
[Requestor]
   |
   v
 draft -> submitted -----> approved -----> applied -----> closed
            |                |
            +----rejected----+----(reject)-> closed

## 5. 境界
- approval は「各ドメインの代わりに更新しない」
- approval の責務は “許可” と “監査ログ”
- 実更新は各ドメインが command を受けて実行（approved の証跡を検証）
