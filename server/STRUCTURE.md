# CityGamers — Backend Folder Structure

This document shows how the completed `server/` directory will look once all features are implemented.

## Completed Structure

```text
server/
├── .env                              # Secrets (gitignored): DATABASE_URL, JWT_SECRET, PORT, CLIENT_URL, CLOUDINARY_*
├── .env.example                      # Template of required env vars (committed to Git)
├── .gitignore                        # Ignores node_modules/, dist/, .env
├── package.json
├── package-lock.json
├── tsconfig.json
├── STRUCTURE.md                      # This file
├── migrations/                       # Versioned SQL files that create/alter tables
│   ├── 001_create_cities.sql         # Normalized cities list (referenced by users.city_id)
│   ├── 002_create_users.sql
│   ├── 003_create_games.sql
│   ├── 004_create_user_games.sql
│   ├── 005_create_friendships.sql
│   ├── 006_create_conversations.sql  # 1-on-1 chat threads (CHECK user1_id < user2_id, UNIQUE pair)
│   ├── 007_create_messages.sql       # Messages linked to conversation_id
│   ├── 008_create_notifications.sql
│   └── 009_create_blocks_reports.sql
├── seeds/                            # Idempotent SQL to populate initial or dummy data (ON CONFLICT DO NOTHING)
│   ├── cities.seed.sql               # Supported cities for the dropdown
│   ├── games.seed.sql                # 5 MVP games: Valorant, Apex Legends, CS:GO, Among Us, Rust
│   └── dev_users.seed.sql            # Optional local test users
├── scripts/                          # CLI runners for database setup
│   ├── migrate.ts                    # Runs migrations/ in order & tracks them in schema_migrations
│   └── seed.ts                       # Runs seeds/ SQL files
└── src/
    ├── index.ts                      # Entry point: creates HTTP server, attaches Socket.IO, starts listening
    ├── app.ts                        # Configures Express: trust proxy, helmet, CORS, cookies, JSON parser, routes, error handler
    ├── config/                       # Centralized configuration & external clients
    │   ├── env.ts                    # Loads and validates process.env variables (fail fast)
    │   ├── db.ts                     # PostgreSQL connection pool (pg)
    │   └── cloudinary.ts             # Cloudinary client setup for profile pictures
    ├── routes/                       # Maps URL paths → middleware → controllers
    │   ├── index.ts                  # Combines and mounts all feature routes under /api
    │   ├── auth.routes.ts            # /api/auth (register, login, logout, me)
    │   ├── user.routes.ts            # /api/users (view profile, edit profile, avatar, city, delete account)
    │   ├── game.routes.ts            # /api/games (list catalogue, manage user's selected games & ranks)
    │   ├── discover.routes.ts        # /api/discover (city feed, search, game/rank/age filters)
    │   ├── friend.routes.ts          # /api/friends (send, accept, reject, list friends/pending, remove)
    │   ├── message.routes.ts         # /api/messages (conversations list, message history)
    │   ├── notification.routes.ts    # /api/notifications (list, mark read, unread count)
    │   └── safety.routes.ts          # /api/safety (block, unblock, blocked list, report user)
    ├── controllers/                  # Reads req, calls service, sends res (no SQL here)
    │   ├── auth.controller.ts
    │   ├── user.controller.ts
    │   ├── game.controller.ts
    │   ├── discover.controller.ts
    │   ├── friend.controller.ts
    │   ├── message.controller.ts
    │   ├── notification.controller.ts
    │   └── safety.controller.ts
    ├── services/                     # Business logic + raw SQL queries (pg)
    │   ├── auth.service.ts
    │   ├── user.service.ts
    │   ├── game.service.ts
    │   ├── discover.service.ts
    │   ├── friend.service.ts
    │   ├── message.service.ts
    │   ├── notification.service.ts   # Persists notifications & emits via getIO() from sockets/index.ts
    │   └── safety.service.ts
    ├── middleware/                   # Code that runs before controllers (or after, for errors)
    │   ├── auth.middleware.ts        # Verifies JWT from httpOnly cookie and attaches req.user
    │   ├── rateLimit.middleware.ts   # Rate limiting (stricter limits on login/register)
    │   ├── validate.middleware.ts    # Validates req.body / query / params with Zod
    │   ├── upload.middleware.ts      # Multer config for profile picture uploads (type & 5MB limit)
    │   └── error.middleware.ts       # Global error handler (formats AppError & unexpected errors)
    ├── schemas/                      # Zod validation schemas (derive input types with z.infer<typeof schema>)
    │   ├── auth.schema.ts
    │   ├── user.schema.ts
    │   ├── game.schema.ts
    │   ├── discover.schema.ts
    │   ├── friend.schema.ts
    │   ├── message.schema.ts
    │   └── safety.schema.ts
    ├── sockets/                      # Real-time Socket.IO layer
    │   ├── index.ts                  # Initializes Socket.IO server, CORS, and exports getIO()
    │   ├── socketAuth.middleware.ts  # Authenticates socket connections via JWT cookie
    │   └── message.handler.ts        # Real-time DM events (send, receive, typing, etc.)
    ├── utils/                        # Small, pure, reusable helpers
    │   ├── appError.ts               # Custom Error class with HTTP status code
    │   ├── jwt.ts                    # Sign/verify JWT & httpOnly cookie options
    │   └── age.ts                    # Server-side 18+ age calculation & check from DOB
    └── types/                        # DB row shapes, API response shapes & Express augmentations (not Zod duplicates)
        ├── express.d.ts              # Extends Express Request with user property
        ├── user.types.ts
        ├── game.types.ts
        ├── friend.types.ts
        ├── message.types.ts
        └── notification.types.ts
```

## Request Flow

```text
Client Request
  → app.ts (trust proxy, helmet, CORS, cookies, JSON)
  → routes/*.routes.ts
  → middleware/ (rateLimit, auth, validate, upload)
  → controllers/*.controller.ts
  → services/*.service.ts  (business logic + SQL via config/db.ts)
  → response (or thrown error → middleware/error.middleware.ts)
```

## Real-Time Flow (Socket.IO)

```text
Incoming DM event:
  Client Socket → sockets/index.ts → sockets/socketAuth.middleware.ts
  → sockets/message.handler.ts → services/message.service.ts
  → emit event to target user room

Server-pushed notification (friend request, accept, new message):
  services/*.service.ts → services/notification.service.ts
  → getIO() from sockets/index.ts → emit to target user room
```

## Notes

- **Excluded features (per `Inspiration UI/NOTE.txt`):** Gaming playstyles and favourite games are intentionally excluded from the current scope.
- **Express 5:** Async errors in route handlers are forwarded automatically to `error.middleware.ts`, so no `asyncHandler` wrapper is needed.
- **Request vs. DB types:** Use `z.infer<typeof schema>` inside `schemas/` for request input types; keep `types/` for DB row shapes, response shapes, and `express.d.ts`.
- **Deployment security:** Behind a reverse proxy (Render/Railway), call `app.set('trust proxy', 1)` in `app.ts` so `express-rate-limit` reads real client IPs.
- **Cities & Conversations:** Cities are stored in a normalized `cities` table (`users.city_id`), and 1-on-1 DMs use a `conversations` table with `CHECK (user1_id < user2_id)` and `UNIQUE (user1_id, user2_id)` to prevent duplicate threads.
- **Avoiding circular imports:** If importing `getIO()` directly inside services ever creates a circular dependency, move room emission into a small helper (e.g. `emitToUser()`).
- **MVP games:** `Valorant`, `Apex Legends`, `CS:GO`, `Among Us`, `Rust`.
