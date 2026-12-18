# Gelo Koi Backend (Next.js + Prisma + PostgreSQL)

Online-first backend API and delta sync server for the **Gelo Koi** Flutter personal finance app ([`../app`](../app)), with full schema parity for all 13 Drift tables, JWT access/refresh authentication, and Last-Write-Wins (LWW) conflict resolution.

## Tech Stack
- **Framework**: Next.js (App Router, TypeScript)
- **Database & ORM**: PostgreSQL + Prisma ORM v6 (works with Neon, Supabase, or local PostgreSQL)
- **Auth**: Email/password (`bcryptjs`) + JWT access & rotating refresh tokens (`jose`)
- **Validation**: `zod`

## Setup & Deployment

See the [root README](../README.md).

## API Endpoints

### Health
- `GET /api/health` - Checks PostgreSQL connectivity and returns server UTC time.

### Auth
- `POST /api/auth/register` - `{ email, password, name? }` → `{ user, accessToken, refreshToken, expiresAt }`
- `POST /api/auth/login` - `{ email, password }` → `{ user, accessToken, refreshToken, expiresAt }`
- `POST /api/auth/refresh` - `{ refreshToken }` → rotates refresh token and returns new pair
- `POST /api/auth/logout` - `{ refreshToken }` → revokes refresh token
- `GET /api/auth/me` - Returns current authenticated user

### Online-First Sync Engine
- `POST /api/sync` - Combined push + delta pull in a single round-trip:
  - Request: `{ since?: ISOString | null, push?: { accounts, categories, ... } }`
  - Response: `{ pushResult: { accepted, skippedStale, serverTime }, serverTime, changes: { ... } }`
- `POST /api/sync/push` - Push a batch of client mutations (LWW by `updatedAt`, scoped to `userId`).
- `GET /api/sync/pull?since=<ISO>` - Pull all server changes strictly newer than `since` (or full snapshot if omitted).

### Direct REST CRUD
All routes require `Authorization: Bearer <accessToken>` and automatically update `serverUpdatedAt` for delta sync:
- `/api/accounts` & `/api/accounts/[id]`
- `/api/categories` & `/api/categories/[id]`
- `/api/transactions` & `/api/transactions/[id]`
- `/api/people` & `/api/people/[id]`
- `/api/debts` & `/api/debts/[id]`
- `/api/subscriptions` & `/api/subscriptions/[id]`
- `/api/settings`
