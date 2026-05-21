# Project: [Your Monorepo Name]

## Stack
- Turborepo
- pnpm workspaces
- TypeScript (shared config)
- Changesets for versioning

## Workspace Structure
```
apps/
  web/              # Next.js web app
  api/              # Node/Express API
  docs/             # Documentation site
packages/
  ui/               # Shared React component library
  config/           # Shared configs (eslint, tsconfig, tailwind)
  types/            # Shared TypeScript types
  utils/            # Shared utility functions
turbo.json          # Turborepo pipeline config
pnpm-workspace.yaml
```

## Development Commands
```bash
pnpm dev                        # Run all apps in dev mode (parallel)
pnpm dev --filter=web           # Run only the web app
pnpm build                      # Build all packages and apps
pnpm build --filter=web...      # Build web and its dependencies
pnpm test                       # Run all tests
pnpm lint                       # Lint everything
pnpm changeset                  # Create a changeset for a release
pnpm changeset version          # Bump versions based on changesets
```

## Monorepo Rules
- Shared code goes in `packages/` — never import across `apps/`
- Each package has its own `package.json`, `tsconfig.json`, and exports
- Use workspace protocol in dependencies: `"@myrepo/ui": "workspace:*"`
- Do not install the same dependency in multiple packages if it can be shared
- Build order is defined by Turborepo — do not manually sequence builds

## TypeScript
- `packages/config/tsconfig/` has the base configs
- Each package extends the appropriate base: `"extends": "@myrepo/config/tsconfig/base.json"`
- Package exports must be properly typed — run `tsc --noEmit` in each package

## Package Conventions
- Each `packages/*` package must export from its `index.ts`
- Use `"exports"` field in `package.json` to define public API
- Internal helpers that shouldn't be consumed externally: no export, no barrel file entry

## Adding a New Package
1. Create `packages/<name>/`
2. Add `package.json` with `"name": "@myrepo/<name>"`
3. Add `tsconfig.json` extending the shared base
4. Add to `pnpm-workspace.yaml` if not covered by glob
5. Add to relevant `turbo.json` pipeline if it needs to be built

## CI
- Turborepo caching: enabled with `turbo.json` `"cache": true`
- Remote caching: configure `TURBO_TOKEN` and `TURBO_TEAM` env vars for CI speed
