# CampusCare (Stage 1)
Campus maintenance complaints. Node.js 22.13+, built-in SQLite, no npm packages.

## Run
1. Copy `.env.example` to `.env`; set `ADMIN_EMAIL` and `ADMIN_PASSWORD` (8+ characters).
2. `npm start`, then open http://localhost:3000
3. Log in as admin and add staff. Students register themselves.

Test: `npm test`

## Works now
Login for student, staff and admin; issue reports with a JPEG/PNG photo; assignment; status updates; confirm or reopen.

## Not built yet
QR posters, "Me Too", SLA deadlines and escalation, dashboard, CSV export, real-time updates, installable PWA, guest reports, webhooks, first-time setup screen, demo data (`npm run seed`). Their settings in the config files currently do nothing.
