# BMS2 Tasks: Initial User Login

## Goal

Build the first working login for BMS2 (use case **UC1: Login**), covering the database, backend, and frontend.

When this is done, a user can sign in with an email and password, see a starter dashboard for their role, and log out.

**In scope:** test users, login API, JWT and role checks, login page, starter dashboard, logout.

**Later:** UC2 Manage Users (admins create and deactivate accounts), the real dashboard, devices, energy, alerts, and logs. There is no public sign-up because admins create accounts.

## Requirements

Based on `BMS-System-Diagrams.docx` and `docs/API-SPEC.md`.

| Part | Requirement |
|---|---|
| Database | MySQL, `users` table in `database/schema.sql` |
| Backend | Node.js + Express on port **5000** |
| Frontend | React 18 + Vite + Tailwind CSS on port **3000** |
| Auth | JWT valid for 8 hours, sent as `Authorization: Bearer <token>` |
| Passwords | bcrypt hash with cost 10, never returned by the API |
| Roles | `admin`, `staff`, `viewer` |
| SQL | Parameterized queries only |
| Middleware | CORS, Helmet, rate limiting, validation, JWT, RBAC, error handling |

Response format:

```json
{ "success": true, "data": {} }
{ "success": false, "error": "human-readable message" }
```

| Status | Meaning |
|---|---|
| 200 | Success |
| 400 | Invalid input |
| 401 | Wrong credentials, or missing, invalid, or expired token |
| 403 | Role not allowed |
| 404 | Unknown route |
| 500 | Unexpected server error (no internal details in the response) |

## How to use this list

- Write your name after `Owner:` when you take a task.
- Work on your own branch, for example `git checkout -b feature/login-api`.
- Mark a task `[x]` only when its "Done when" check passes.
- Never commit `.env`. Add any new setting to `.env.example` with a placeholder value.

## 1. Database

- [x] **1.1 Set up MySQL and the `users` table**
- [x] **1.2 Add test users** (Owner: )
  - Create `database/seed.sql` with one admin, one staff, and one viewer.
  - Generate new bcrypt hashes. The hashes in the old draft do not work.
  - Make the file safe to run more than once.
  - Mount it in `docker-compose.yml` as `/docker-entrypoint-initdb.d/02-seed.sql`.
  - Existing databases need it loaded once by hand.
  - **Done when:** `SELECT email, role FROM users;` returns three users.

## 2. Backend

- [ ] **2.1 Create the Express server** (Owner: )
  - [x] Set up the project in `backend/` (`npm init`, install Express).
  - [x] Create `backend/src/server.js` with `GET /api/health`.
  - [x] Add the `npm run dev` script.
  - [x] Read `PORT` from `.env`.
  - [ ] Add CORS (allow `http://localhost:3000`), Helmet, rate limiting on login, and error handling.
  - **Done when:** the server starts on port 5000 and an unknown route returns 404 in the error format.
- [ ] **2.2 Connect to MySQL** (Owner: )
  - Use a connection pool with settings from `.env`.
  - From your computer, MySQL is at `127.0.0.1` port `3307`.
  - **Done when:** the server runs a test query at startup.
- [ ] **2.3 Build `POST /api/auth/login`** (Owner: )
  - Validate `email` and `password`.
  - Find the user, check the bcrypt hash, and require `is_active = 1`.
  - Return `token` and `user` (`id`, `name`, `role`).
  - Use the same 401 message for an unknown email and a wrong password.
  - **Done when:** correct credentials return a token and wrong ones return 401.
- [ ] **2.4 Add JWT middleware** (Owner: )
  - Verify the token and confirm in MySQL that the user still exists and is active.
  - **Done when:** a missing, expired, or modified token returns 401.
- [ ] **2.5 Add role middleware and `GET /api/users`** (Owner: )
  - Make the role check reusable, for example `requireRole('admin')`.
  - `GET /api/users` is admin-only and returns `id`, `name`, `email`, `role`, `is_active`, `created_at`.
  - **Done when:** admin gets 200, and staff and viewer get 403.
- [ ] **2.6 Test the backend** (Owner: )
  - Cover success, invalid input, wrong password, inactive user, bad token, and wrong role.
  - **Done when:** all cases pass and no response contains `password_hash`.

## 3. Frontend

- [ ] **3.1 Create the React app** (Owner: )
  - Set up React 18, Vite, and Tailwind in `frontend/` on port 3000.
  - Vite installs a newer React by default, so pin React 18.
  - **Done when:** the app opens at `http://localhost:3000`.
- [ ] **3.2 Build the login page** (Owner: )
  - Email and password fields, submit button, and loading state.
  - Show clear messages for wrong credentials and an unreachable server.
  - **Done when:** a test user can sign in through the page.
- [ ] **3.3 Build the starter dashboard** (Owner: )
  - Redirect signed-out visitors to the login page.
  - Show the user's name and role, plus placeholder menu items for that role.
  - Hiding menu items is for usability only. The backend enforces access.
  - **Done when:** each role sees only its own menu items.

  | Role | Menu items |
  |---|---|
  | Admin | Dashboard, Energy, Alerts, Logs, Users, Buildings, Devices, Thresholds |
  | Staff | Dashboard, Energy, Alerts, Logs |
  | Viewer | Dashboard, Energy, Alert history, Logs |

- [ ] **3.4 Handle the session** (Owner: )
  - Keep the token and user info so a refresh keeps the user signed in.
  - Send the token with every API request.
  - Logout clears the session.
  - On token expiry or a 401 response, clear the session and go to login.
  - **Done when:** refresh, logout, and expiry all behave as described.

## 4. Finish

- [ ] **4.1 End-to-end test** (Owner: )
  - Test all three roles in the browser.
  - **Done when:** every "Done when" check above passes.
- [ ] **4.2 Document setup** (Owner: )
  - Update `.env.example` and add run instructions to `README.md`.
  - **Done when:** a teammate can run the app from a fresh clone.

## Suggested structure

```
backend/
├── package.json
└── src/
    ├── server.js
    ├── app.js
    ├── db.js
    ├── middleware/
    └── routes/
frontend/src/
├── pages/
├── auth/
└── api.js
```

## Notes

- On macOS, AirPlay Receiver may use port 5000. Turn it off in System Settings → General → AirDrop & Handoff, or set a different `PORT` in your own `.env`.
- Frontend work on layout can start early. Connecting it needs task 2.3.
