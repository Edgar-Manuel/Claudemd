# Project: [Your App Name]

## Stack
- React 18 + TypeScript
- Vite
- TanStack Query (React Query) for server state
- Zustand for client state
- React Router v6
- Tailwind CSS

## Project Structure
```
src/
  components/       # Shared UI components
    ui/             # Base primitives (Button, Input, etc.)
  features/         # Feature-based modules
    users/
      components/
      hooks/
      api.ts        # API calls for this feature
  hooks/            # Shared custom hooks
  lib/              # Utilities, API client setup
  routes/           # Route components (pages)
  store/            # Zustand stores
  types/            # Shared TypeScript types
```

## Development Commands
```bash
npm run dev         # Start dev server (http://localhost:5173)
npm run build       # Production build
npm run preview     # Preview production build locally
npm run lint        # ESLint
npm run typecheck   # tsc --noEmit
npm test            # Vitest
```

## Coding Conventions
- Co-locate: keep hooks, types, and tests close to the component that uses them
- Feature folders own their API calls, state, and components
- No prop drilling beyond 2 levels — lift state up or use Zustand
- Prefer composition over configuration in component design
- Custom hooks for any logic that touches React state or effects

## State Management Rules
- **Server state** (data from API): TanStack Query exclusively
- **Global UI state** (sidebar open, user session): Zustand
- **Local UI state** (input value, toggle): `useState` in the component
- Never store server data in Zustand — that's what React Query is for

## TypeScript Rules
- No `any` — use `unknown` and narrow
- Define API response types in `lib/types.ts` or the feature's own `types.ts`
- Use `satisfies` operator to validate literals against a type without widening

## Tailwind Rules
- Mobile-first responsive design
- Use `cn()` from `lib/utils.ts` for conditional classes
- Extract repeated patterns into a component, not a utility string

## Testing (Vitest + Testing Library)
- Test behavior, not implementation
- Use `userEvent` over `fireEvent`
- Mock network calls with `msw` (Mock Service Worker)
- Test files: `Component.test.tsx` next to the component

## Performance
- Lazy-load routes: `const Page = lazy(() => import('./routes/Page'))`
- Memoize expensive computations with `useMemo`; stable callbacks with `useCallback`
- Avoid putting large objects in React state — derive from minimal state
