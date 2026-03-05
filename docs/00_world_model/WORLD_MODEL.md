# WORLD MODEL (ERP SIDE) — CANONICAL

## 0. Absolute Definitions (DO NOT INFER)
- **ERP = Real World** execution system.
- **Civilization = Fictional World** (架空世界).
- `business` schema belongs to **Civilization world**.
- `business` schema is **NOT ERP data**.

## 1. Allowed Link (One-way)
Civilization may send **requests** to ERP.
ERP does **not** send operational data back to Civilization.

## 2. Gate Rule (Mandatory)
All requests to ERP MUST pass:
`business.approval` (approval flow) → ERP request.

## 3. What flows into ERP (only)
- Application data stored in Civilization `business` world (e.g., 名刺, 旅費交通費)
- AI employee dispatch as **human/agent assignment** concept (派遣)

## 4. What NEVER happens
- ERP is NOT the source of Civilization world truth.
- No ERP sync-back, no ERP as master DB for Civilization.
