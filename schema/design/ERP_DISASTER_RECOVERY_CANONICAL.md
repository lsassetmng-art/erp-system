# ERP DISASTER RECOVERY MODEL (CANONICAL)
status: CANONICAL
scope: ERP runtime + sync
priority: 現状優先（オフラインSQLiteを最優先に守る）

## 1. 想定障害
- 端末故障（SQLite喪失）
- ネットワーク断（長期）
- Supabase障害（DB/Edge）
- 二重送信/整合崩れ

## 2. 基本方針
- offline-first: ローカルの作業を失わない
- outbox で再送可能にする
- 不整合は “再計算/再同期” できる形で保管する

## 3. 復旧手順（最小）
### A) 端末は生きている（一般）
1) outbox の PENDING / IN_PROGRESS を確認
2) ネット復帰後、再送（backoff付き）
3) DONE を確認
4) remote 反映を監査ログで確認

### B) 端末喪失（最悪）
1) 直近バックアップから SQLite を復元（推奨: 定期export）
2) outbox を再送
3) 409（重複）を “成功” 扱い（冪等）
4) 差分監査（帳票/仕訳）

## 4. ASCII 図（障害点と復旧）
[UI] -> [SQLite] -> [Outbox] -> [Network] -> [Supabase]
          ^           ^
          |           |
      backup/restore  retry/backoff

## 5. 終端失敗（DEAD）の扱い
- DEAD は自動復旧しない
- last_error を起点に手動対応
- 手動で replay する場合は “新イベント” として再起票（監査のため）
