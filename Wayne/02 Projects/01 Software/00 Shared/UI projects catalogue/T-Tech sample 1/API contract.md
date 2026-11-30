# T-Tech API contract (stubbed)
Shapes: `app/src/data/stub.ts`. Calls: `app/src/data/api.ts`.
- GET /home -> { hero, cards[], carousel[] }
- GET /projects -> Project[]; GET /invites -> Invite[]; POST /invites/:id/status
- GET /bag -> BagItem[]; POST /promo { code } (stub: CALM10, FREESHIP); POST /orders -> { ref }
- POST /newsletter { email }
