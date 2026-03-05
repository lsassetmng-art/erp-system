# ERP ORGANIZATION MODEL (CANONICAL)
status: CANONICAL
scope: ERP
note: 人間ユーザーもUIを使う。AI社員は「外部から成果/申請を持ち込む存在」であり、ERP配下ではない。

## 1. 主体（Actor）
- Human User: ERP UI を直接操作する
- ERP Service Account: バッチ/内部処理
- AI Employee (external): INTERFACE_EVENT を通じて成果・申請を流し込む（ERPの内部主体ではない）

## 2. 組織階層（標準）
Company
  -> Division
      -> Department
          -> Team
              -> Person

## 3. 権限設計の原則
- 権限は Role Based（役割） + Scope（対象範囲）で決める
- 重要操作は approval ドメインにより追加ガードされる

## 4. 標準ロール（例）
- sales_staff
- sales_manager
- purchaser
- inventory_manager
- accountant
- finance_manager
- hr_manager
- legal_reviewer
- admin

## 5. 承認ライン（概念）
Requestor -> Approver -> (optional) Final Approver

## 6. AI Employee の扱い（誤解回避の正本）
- AI Employee は Civilization 側の主体
- ERPへは「申請」または「成果値」をイベントとして送る
- ERPは受け取ったINTERFACE_EVENTを、approval/各ドメインの正規フローに載せるだけ
