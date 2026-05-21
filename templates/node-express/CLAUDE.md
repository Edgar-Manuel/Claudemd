# Project: [Your App Name]

## Stack
- Node.js 20+ (LTS)
- Express 5
- TypeScript
- Prisma ORM + PostgreSQL
- Jest + Supertest for testing
- Zod for runtime validation

## Project Structure
```
src/
  routes/           # Express routers, grouped by domain
  controllers/      # Request handlers (thin — delegate to services)
  services/         # Business logic
  repositories/     # All DB access via Prisma
  middleware/        # Express middleware
  lib/              # Shared utilities, Prisma client
  types/            # Shared TypeScript types
prisma/
  schema.prisma
tests/
```

## Development Commands
```bash
npm run dev           # Start with ts-node-dev (hot reload)
npm run build         # tsc → dist/
npm start             # Run compiled dist/
npm test              # Jest
npm run lint          # ESLint
npx prisma studio     # Open DB GUI
npx prisma migrate dev # Apply migrations in dev
```

## Coding Conventions
- Controllers only: validate input → call service → return response
- Services only: business logic, no `req`/`res` objects ever
- Repositories only: Prisma calls, no business logic
- All route parameters and request bodies validated with Zod before hitting the controller
- Use `express-async-errors` so async errors propagate to the error handler automatically

## Error Handling
```typescript
// Central error handler in middleware/errorHandler.ts
// All routes use async wrappers or express-async-errors
// Operational errors: throw AppError with status code
// Programmer errors: let them crash (process will restart via PM2/k8s)
```

## TypeScript
- `strict: true` in `tsconfig.json`
- No `any` — use `unknown` and narrow
- Return types on all exported functions
- Zod schemas as the single source of truth for request/response shapes

## Testing
- Unit tests for services (mock the repository)
- Integration tests for routes with Supertest (use a test DB)
- Test files: `*.test.ts` next to source files

## Environment
- Config in `src/lib/config.ts` using Zod to validate `process.env`
- App starts only if all required env vars are present and valid
- `.env` for local dev (never commit), `.env.example` in the repo
