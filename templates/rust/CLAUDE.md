# Project: [Your App Name]

## Stack
- Rust (edition 2021)
- tokio for async runtime
- axum for HTTP (if web service)
- sqlx for DB (if applicable)
- serde / serde_json for serialization
- thiserror + anyhow for error handling

## Project Structure
```
src/
  main.rs         # Entry point, runtime setup
  lib.rs          # Library root (if dual crate)
  error.rs        # Error types (thiserror)
  config.rs       # Configuration structs
  handlers/       # HTTP handlers (axum)
  models/         # Domain types
  db/             # DB queries (sqlx)
tests/            # Integration tests
```

## Development Commands
```bash
cargo build                  # Build debug
cargo build --release        # Build release
cargo run                    # Run
cargo test                   # Run all tests
cargo clippy -- -D warnings  # Lint (treat warnings as errors)
cargo fmt                    # Format
cargo check                  # Fast type check without building
```

## Coding Conventions
- Follow `rustfmt` defaults; never override formatting manually
- Run `clippy` before committing; fix all warnings
- Use `thiserror` for library errors, `anyhow` for application/binary errors
- Prefer `?` over `.unwrap()` everywhere except tests and examples
- Never use `.unwrap()` or `.expect()` in production paths — propagate errors with `?`
- Derive `Debug` on all public types

## Error Handling
```rust
// Define errors with thiserror
#[derive(thiserror::Error, Debug)]
pub enum AppError {
    #[error("not found: {0}")]
    NotFound(String),
    #[error(transparent)]
    Database(#[from] sqlx::Error),
}
```

## Async Rules
- Use `tokio::spawn` for background tasks, not blocking calls on the async runtime
- Mark functions `async` only if they actually await something
- Use `tokio::task::spawn_blocking` for CPU-heavy synchronous work

## Performance
- Prefer `&str` over `String` in function parameters when ownership isn't needed
- Use `Arc<T>` for shared read-only state, `Arc<Mutex<T>>` for shared mutable state
- Profile before optimizing — use `cargo flamegraph` or `samply`

## Testing
- Unit tests in the same file as the code (`#[cfg(test)]` module at the bottom)
- Integration tests in `tests/`
- Use `tokio::test` for async tests: `#[tokio::test]`
- For DB tests, use a test transaction that rolls back after each test

## Safety
- No `unsafe` blocks without a documented justification and review
- All `unsafe` blocks must have a `// SAFETY:` comment explaining the invariants
