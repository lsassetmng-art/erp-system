# ERP MIGRATION MODEL (CANONICAL)

Purpose
- Evolve DB schema, commands, and events safely.

Principles
- Additive migrations first.
- No destructive updates for financial truth.
- Version bump when breaking changes are unavoidable.

Migration types
1) schema migration (DDL)
2) data migration (backfill)
3) event evolution (new version)
4) projection migration (rebuild)

Process (ASCII)
Design update
  |
  v
Additive DDL
  |
  v
Deploy
  |
  v
Backfill (optional)
  |
  v
Switch reads/writes
  |
  v
Deprecate old fields after window

Rollback strategy
- Prefer forward-fix
- Keep compatibility until stable
