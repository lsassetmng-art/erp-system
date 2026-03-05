# ============================================================
# Civilization Event Standard v2 (CANONICAL)
# Status: CANONICAL
# Owner: Boss
# Prepared_by: Zero
# ============================================================

purpose:
- 全World / 全Domain が共通で使うイベント契約（憲法）
- Dispatcher / Apply / Audit / Snapshot がこの契約に依存する

core_invariant:
- Fail-Closed（曖昧な互換や暗黙の補完は禁止）
- Contract is Immutable（後方互換はVersionで管理）
- schema_hash は Deterministic（同じSchema → 同じHash）
- signature は必須（検証前に Apply は禁止）

------------------------------------------------------------
# 1. EVENT TYPES（分類）
------------------------------------------------------------

1) WORLD_EVENT
- Life / Streaming / Game / Social / Learning など「世界」起点
- Persona Core を直接更新しない
- Persona Core が検証・適用する

2) DOMAIN_EVENT
- ERPドメイン（sales/purchase/inventory/accounting/hr/crm/approval 等）
- ドメイン間の連携は DOMAIN_EVENT のみ
- Accounting が財務の真実

3) INTERFACE_EVENT
- ERP ↔ Persona など境界を跨ぐ接続専用
- 直接DB参照/直接更新は禁止（永久禁止）

------------------------------------------------------------
# 2. CANONICAL ENVELOPE（必須フィールド）
------------------------------------------------------------

event_id: uuid
- 必須 / グローバル一意
- 冪等キーの最小単位

event_type: text
- 必須 / 例: "order.created"

event_version: integer
- 必須 / 例: 1,2,3...
- 互換性は version で管理

schema_hash: text
- 必須 / schemaの決定的ハッシュ（例: sha256 hex）
- Dispatcher は schema_hash を検証して Fail-Closed

signature: text
- 必須 / Ed25519 署名（base64）
- 署名対象は「署名対象フィールド集合（後述）」に厳密一致

key_id: text
- 必須 / 署名鍵ID（rotation対応）

occurred_at: timestamptz (ISO8601)
- 必須 / イベント発生時刻（ビジネス上の時刻）

created_at: timestamptz (ISO8601)
- 必須 / 生成・記録時刻（技術上の時刻）

world: text
- 必須 / 発生World（life/business/streaming/game/governance...）

domain: text
- 任意（推奨） / business(ERP)なら sales, accounting 等
- WORLD_EVENT の場合は null 可

app_namespace: text
- 必須 / 発行アプリ識別（例: "erp.moneyselffoundation"）
- Persona系なら "personaos.*" 等

producer: object
- 必須 / 例:
  producer_id: uuid|text
  producer_type: "system" | "user" | "service"
  auth_subject: text (optional)

payload: object
- 必須 / 具体的なイベント内容（schemaに従う）
- payload は schema_hash の対象

meta: object
- 任意 / 追跡情報
  trace_id: text
  run_id: text
  request_id: text
  ip: text (optional)
  user_agent: text (optional)

idempotency: object
- 必須（推奨運用）:
  idempotency_key: text (stable)
  scope: text (world/domain/app)
- event_id との二重冪等も可

------------------------------------------------------------
# 3. SIGNING（署名仕様）
------------------------------------------------------------

署名対象（canonical）:
- event_id
- event_type
- event_version
- schema_hash
- key_id
- occurred_at
- created_at
- world
- domain（nullの場合はnullとして固定）
- app_namespace
- payload（正規化JSON）

署名対象外（推奨）:
- meta（traceは改ざん許容、ただしログ整合は別途保証）
- transport headers

JSON正規化（必須）:
- UTF-8
- オブジェクトのキー順ソート
- 数値/文字列表現は正規化
- 空白や改行は無視（正規化後に署名）

verification:
- Dispatcher は verify OK のみ Apply 可能
- verify NG は DEAD（再試行しない）

------------------------------------------------------------
# 4. SCHEMA HASH（決定的ハッシュ）
------------------------------------------------------------

schema_hash は「イベントSchema定義」から生成する。
例（推奨）:
- schema JSON（canonical order）を sha256 → hex

rules:
- 同じSchemaなら常に同じschema_hash
- payloadの値ではなく、payloadのSchema（形）に対してhash

fail-closed:
- schema_hash 未設定 → DEAD
- event_registry に存在しない schema_hash → DEAD

------------------------------------------------------------
# 5. VERSION POLICY（互換性ポリシー）
------------------------------------------------------------

MAJOR（破壊的変更）:
- フィールド削除
- 必須化
- 意味変更
- 型変更（int→text等）

MINOR（後方互換拡張）:
- optionalフィールド追加
- enum拡張（受け手が許容する場合のみ）

PATCH（文書/運用変更）:
- 説明補強、例の追加
- 仕様そのものの意味は不変

compatibility table:
- event_registry に「互換表」を持つ（推奨）
- 受け手が許容する version の範囲を明示

------------------------------------------------------------
# 6. DISPATCH & APPLY RULES（境界と順序）
------------------------------------------------------------

order:
1) claim（排他）
2) load event_registry
3) validate envelope
4) verify signature
5) validate schema_hash
6) apply endpoint call
7) mark done / mark retry / DEAD

boundary:
- World は Persona Core を直接更新禁止
- Domain は他Domainを直接更新禁止
- ERP ↔ Persona は INTERFACE_EVENT のみ

------------------------------------------------------------
# 7. FAILURE HANDLING（Fail-Closed）
------------------------------------------------------------

DEAD（即時・終端）:
- signature invalid
- key invalid / unknown
- schema_hash missing
- schema mismatch
- required fields missing

RETRY:
- apply 500 / timeout
- transient network
- mark_retry RPC fail（fallback update）

IDEMPOTENT SUCCESS:
- duplicate event（409等）→ SUCCESS扱い

------------------------------------------------------------
# 8. MINIMAL EXAMPLE（例）
------------------------------------------------------------

{
  "event_id": "067b86c3-9482-4a93-bff1-800d45a01a1d",
  "event_type": "order.created",
  "event_version": 1,
  "schema_hash": "sha256:....",
  "signature": "base64....",
  "key_id": "erp_ed25519_20260304_....",
  "occurred_at": "2026-03-04T05:40:00+09:00",
  "created_at": "2026-03-04T05:40:02+09:00",
  "world": "business",
  "domain": "sales",
  "app_namespace": "erp.moneyselffoundation",
  "producer": {
    "producer_type": "user",
    "producer_id": "..."
  },
  "idempotency": {
    "idempotency_key": "order:123:create",
    "scope": "business.sales"
  },
  "payload": {
    "order_id": "...",
    "customer_id": "...",
    "total": 12345
  },
  "meta": {
    "trace_id": "trace_...",
    "run_id": "run_..."
  }
}

------------------------------------------------------------
# END
------------------------------------------------------------
