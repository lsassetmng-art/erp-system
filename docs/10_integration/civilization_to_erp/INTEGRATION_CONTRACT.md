# Civilization → ERP Integration Contract (ERP SIDE)

## Purpose
ERP receives **approved requests** from Civilization (fictional world).
ERP executes them in the real world. ERP remains closed.

## Inputs (from Civilization)
- Source world: `business` (fictional)
- Mandatory gate: `business.approval` (approved only)
- Payload examples:
  - business card (名刺) registration request
  - travel/expense (旅費交通費) application request
  - AI employee dispatch request (派遣)

## Security / Governance (ERP side expectation)
- Only accept requests that are marked as **approved**.
- Request must carry:
  - request_id
  - approved_at
  - approved_by (human or AI employee identity)
  - request_type
  - request_payload

## Output / Callback
- **No callback** to Civilization.
- ERP internal processing is closed.
