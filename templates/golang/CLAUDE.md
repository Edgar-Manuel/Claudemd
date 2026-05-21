# Project: [Your App Name]

## Stack
- Go 1.22+
- net/http (or chi/gin — update if using a framework)
- pgx / sqlc for PostgreSQL
- zerolog for structured logging
- testify for assertions

## Project Structure
```
cmd/
  server/main.go    # Entry point
internal/
  config/           # Configuration
  handler/          # HTTP handlers
  service/          # Business logic
  repository/       # DB queries
  domain/           # Core types (no dependencies)
pkg/                # Exported, reusable packages
migrations/         # SQL migration files
```

## Development Commands
```bash
go run ./cmd/server       # Run dev server
go test ./...             # Run all tests
go test -race ./...       # Run with race detector (use in CI)
go vet ./...              # Vet
golangci-lint run         # Lint (install: brew install golangci-lint)
go build ./...            # Build
sqlc generate             # Regenerate DB query code (if using sqlc)
```

## Coding Conventions
- Follow `gofmt` without exceptions
- Error check everything — never `_` an error unless it's intentionally harmless
- Return errors; do not panic in library code
- Use `context.Context` as the first parameter of any function doing I/O
- Name receiver variables consistently per type (e.g. `u` for `UserService`, not `this`)
- Unexported types in `internal/`; only expose what must be public

## Error Handling
```go
// Wrap errors with context using fmt.Errorf + %w
if err := doSomething(); err != nil {
    return fmt.Errorf("doSomething: %w", err)
}

// Use errors.Is and errors.As for checking wrapped errors
if errors.Is(err, ErrNotFound) { ... }
```

## Concurrency
- Use `sync.WaitGroup` for fan-out, channels for pipelines
- Document which goroutines own which data
- Always handle goroutine leaks — cancel contexts, close channels

## Testing
- Table-driven tests for functions with multiple cases
- Use `t.Parallel()` at the top of each test and sub-test
- Mock interfaces, not concrete types
- Place test helpers in a `testutil` package or `_test.go` files

## Logging
- Use structured logging (zerolog): `log.Info().Str("user_id", id).Msg("created user")`
- Log at the boundary (handlers); libraries return errors, not logs
- Never log secrets, tokens, or passwords
