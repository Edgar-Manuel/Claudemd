# Project: [Your App Name]

## Stack
- Next.js 14+ with App Router
- TypeScript (strict mode)
- Tailwind CSS
- Prisma ORM + PostgreSQL
- NextAuth.js for authentication

## Project Structure
```
app/              # App Router pages and layouts
  (auth)/         # Auth-related routes
  api/            # API route handlers
components/       # Reusable React components
  ui/             # Base UI primitives
lib/              # Shared utilities and helpers
prisma/           # Schema and migrations
public/           # Static assets
```

## Development Commands
```bash
npm run dev       # Start dev server (http://localhost:3000)
npm run build     # Production build
npm run lint      # ESLint
npx prisma studio # Open Prisma Studio
npx prisma db push # Push schema changes to DB
```

## Coding Conventions
- Components: PascalCase, one component per file
- Functions and variables: camelCase
- Database models: PascalCase singular (User, Post, not Users)
- API routes: kebab-case paths (/api/user-settings)
- Use `async/await`, never `.then().catch()`
- Prefer `const` over `let`; never use `var`
- All user-facing text must go through `next-intl` (i18n)

## TypeScript Rules
- No `any` — use `unknown` and narrow the type
- Define shared types in `lib/types.ts`
- Use Zod for runtime validation at API boundaries
- Props interfaces go in the same file as the component

## Tailwind Rules
- Mobile-first: write base styles first, then `md:` and `lg:`
- Extract repeated class groups into a component, not a string variable
- Use `cn()` utility from `lib/utils` to merge conditional classes

## Prisma Rules
- Always run `npx prisma generate` after changing the schema
- Never write raw SQL unless absolutely necessary; use Prisma's query API
- All DB access goes through `lib/db.ts` (the Prisma client singleton)

## Testing
- Unit tests with Jest + React Testing Library
- Run: `npm test`
- Test files live next to source: `Component.test.tsx`

## What NOT to do
- Do not use `pages/` router — this project uses App Router exclusively
- Do not use `useEffect` for data fetching — use Server Components or React Query
- Do not commit `.env.local` or any secrets
- Do not bypass TypeScript with `@ts-ignore` without explaining why in a comment
