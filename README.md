# Gatherly — Event Management & Registration Platform

A full-stack event platform built for the Addon Shareware hiring assignment. This repository is an original implementation based on the supplied assignment brief; review and understand it before submission.

## Stack
- Node.js 18+ and Express 4 for the HTTP server and REST API.
- SQLite with better-sqlite3 for relational data and local development without a separate database service.
- bcryptjs for password hashing and JWT for organization authentication.
- Vanilla JavaScript, HTML and CSS for a no-build frontend.

SQLite was selected to keep the take-home project simple to run locally. For multi-instance production deployment, use a managed relational database such as PostgreSQL and persistent file storage.

## Run on Windows
1. Install Node.js 18 LTS or newer.
2. Extract this folder and open it in VS Code.
3. Open a terminal in this folder and run `npm install`.
4. Copy `.env.example` to `.env` and replace `JWT_SECRET` with a long random value.
5. Run `npm start` and open `http://localhost:3000`.

The SQLite database is created automatically in `data/events.db` on first start. The `data` directory is ignored by Git.

## Run on macOS / Linux
```bash
npm install
cp .env.example .env
# Edit .env and set a strong JWT_SECRET
npm start
```

## Implemented workflows
- Organization registration, login and logout; organization name, contact phone, logo URL and description.
- bcrypt password hashing, JWT authentication and organization ownership checks on private event APIs.
- Organization dashboard with event counts and recent registrations.
- Event creation with event details, location, mode, date/time, capacity, banner URL and theme color.
- Landing page section editor: add/remove sections, edit headings/content, enable/disable and move sections up/down; public preview.
- Dynamic registration fields: short/long text, email, phone, number, dropdown, radio, checkbox and date; required flag and choice options.
- Multiple free ticket categories with per-category quantity and event-level capacity.
- Publish/unpublish and readable public event URL.
- Public landing page renders saved sections and registration fields; participant chooses a ticket category.
- Server-side required-field/email validation, registration window checks, capacity checks and unique registration ID.
- Participant list, search by name/email/phone and CSV export.

## Known limitations to disclose
- The supplied assignment also requests confirmation email. This implementation currently displays a registration confirmation and ID but does not send email.
- File uploads are represented by image URLs; actual upload/storage integration is not included.
- Registration filtering by ticket/date, event cancellation/close action, charts, admin panel, QR tickets, automated tests and production deployment configuration are not included.
- Review ticket editing if registrations already exist: changing ticket definitions after registrations have been collected should be handled carefully.
- The code has been syntax-checked in this environment, but dependency installation and full end-to-end browser testing could not be completed here. Run and test locally before submission.

## API routes
| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/auth/register` | Create organization |
| POST | `/api/auth/login` | Login |
| GET | `/api/me` | Current organization profile |
| GET | `/api/dashboard` | Dashboard totals and recent registrations |
| GET/POST | `/api/events` | List/create owned events |
| PUT | `/api/events/:id` | Update event details |
| GET/PUT | `/api/events/:id/builder` | Read/save page sections, fields and tickets |
| POST | `/api/events/:id/publish` | Publish or unpublish |
| GET | `/api/events/:slug/public` | Public event data |
| POST | `/api/events/:slug/register` | Participant registration |
| GET | `/api/events/:id/registrations` | Participant list |
| GET | `/api/events/:id/export.csv` | CSV export |
| DELETE | `/api/events/:id` | Delete owned event |

Authenticated API routes require `Authorization: Bearer <JWT>`.

## Data model
`users` owns many `events`. Each event owns ordered `page_sections`, `form_fields`, `tickets` and `registrations`. Registrations store the selected ticket, generated registration code, contact details and a JSON object containing submitted dynamic answers. Foreign keys enforce cascading deletion and ticket references.

## Before submitting
1. Install dependencies and complete the end-to-end test flow on your computer.
2. Test with two organization accounts and verify that one organization cannot access another organization's events.
3. Add email confirmation if time permits; test registration capacity and opening/closing dates.
4. Create your own Git repository and commit changes incrementally. Do not invent or backdate commit history.
5. Deploy the app and verify persistent database storage.
6. Record the requested 3–5 minute demo: signup → create event → edit landing page → build form → tickets → publish → visitor registration → participant search/export.
7. Add your own test credentials, deployment URL and actual completed/skipped feature list before submission.

## Security notes
Never commit `.env`, API secrets or the local database. Use a strong `JWT_SECRET`, HTTPS and persistent storage in deployment. This is a hiring-assignment project, not a production security-certified service.
