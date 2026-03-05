# ERP INTEGRATION BOUNDARY (CANONICAL)
status: CANONICAL
scope: ERP external integration
critical: 誤解防止（Civilizationは配下ではない / ERPも配下ではない）

## 1. 並列システム原則
- Civilization（仮想文明）と ERP（現実企業システム）は並列
- 従属関係は持たない

## 2. 連携はイベントのみ
許可される経路（正本）:

Civilization (AI Employees / business apps)
  -> Event Bridge
     -> ERP (INTERFACE_EVENT intake)
        -> approval / domain flows

ERP -> Civilization も INTERFACE_EVENT のみ（必要時）

## 3. 禁止事項
- 直接DB接続での相互更新
- cross-domain mutation の外部版（外部が domain state を直更新）
- 署名・schema_hash・version 不備のイベント受理

## 4. インターフェースイベント最小必須
- event_id
- event_type
- event_version
- schema_hash
- signature
- occurred_at
- payload

## 5. 誤解回避ラベル（文書内統一表記）
- Civilization Business Schema = “文明側アプリ置き場”
- ERP Business Data = “ERP domains (sales/purchase/...)”
※ “business=ERPデータ” は禁止表現
