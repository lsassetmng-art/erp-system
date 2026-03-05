# ERP CATEGORY MODEL (CANONICAL)
status: CANONICAL
scope: ERP
principle: UI/Command/Domain/Eventの全設計物を「カテゴリ」で一貫整理する

## 1. 目的
- 設計書・実装・DB・イベントを、同じ「分類軸」で追跡可能にする
- 境界（Domain=Schema）を保ったまま、可視化と検索性を最大化する

## 2. カテゴリ定義（正本）
ERPの全アーティファクトは、必ず1つのカテゴリに属する（複数禁止）。

- CORE: 原則 / 全体構造 / 共通契約
- DOMAIN: ドメイン仕様（sales等、業務意味の仕様）
- COMMAND: コマンド仕様（変更要求）
- EVENT: イベント標準 / カタログ / 契約
- FLOW: 業務フロー（Sales Flow等）
- STATE: ステートマシン（注文状態など）
- DATA: テーブル/マスタ/参照/依存
- WORKFLOW: 承認・申請・決裁
- INTEGRATION: 境界・I/F・Event Bridge契約
- RUNTIME: オフライン/Outbox/Sync/Edge
- GOVERNANCE: 監査/ガード/運用/セキュリティ
- RECOVERY: 障害回復/BCP/復旧手順
- PERFORMANCE: 性能/容量/スロットリング

## 3. 命名・配置規約（現状優先）
- ファイル名: ERP_<CATEGORY>_<SUBJECT>_CANONICAL.md を推奨（既存は維持）
- 保存場所:
  - 既存: $HOME/erp-system/schema/design/ （設計書の保管庫）
  - Bible: $HOME/erp-system/design/ERP_BIBLE.md （統合本）

## 4. 参照ルール
- 仕様の最終決定は ERP_BIBLE.md が正
- 個別設計書は「原本」だが、矛盾時は Bible の記述が優先（更新して整合させる）

## 5. 最低メタデータ（必須）
各設計書の先頭に以下を置く:
- status
- scope
- owner
- dependencies（必要なら）
