# Project: [Your App Name]

## Stack
- Python 3.11+
- FastAPI
- SQLAlchemy 2.0 (async) + PostgreSQL
- Pydantic v2 for validation
- Alembic for migrations
- pytest for testing

## Project Structure
```
app/
  api/            # Route handlers grouped by domain
    v1/
  core/           # Config, security, dependencies
  models/         # SQLAlchemy ORM models
  schemas/        # Pydantic request/response schemas
  services/       # Business logic (no DB calls here)
  repositories/   # All DB access (no business logic here)
  main.py         # FastAPI app factory
migrations/       # Alembic migration files
tests/
```

## Development Commands
```bash
uvicorn app.main:app --reload   # Start dev server
pytest                          # Run tests
alembic upgrade head            # Apply migrations
alembic revision --autogenerate -m "description"  # Create migration
ruff check .                    # Lint
ruff format .                   # Format
mypy app/                       # Type check
```

## Coding Conventions
- All functions that touch I/O must be `async`
- Use dependency injection via FastAPI's `Depends()` for DB sessions and services
- Separate schemas from models: models are DB shape, schemas are API shape
- Repository pattern: all SQL queries live in `repositories/`, services call repositories
- Never put business logic in route handlers — route handlers only call services

## Python Style
- Type hints on all function signatures, no exceptions
- Pydantic models for all request bodies and responses
- Use `from __future__ import annotations` at the top of files with forward refs
- f-strings only; no `.format()` or `%`
- Line length: 100 characters

## SQLAlchemy Rules
- Use the async session: `AsyncSession` from `sqlalchemy.ext.asyncio`
- Never use `Session.execute(text(...))` for user-supplied input — always parameterize
- Define relationships explicitly; do not rely on lazy loading in async context

## Security
- Passwords: bcrypt via `passlib`
- JWT: `python-jose`
- Never log passwords, tokens, or PII
- Validate and sanitize all user input through Pydantic schemas before it reaches services

## Testing
- Fixtures in `tests/conftest.py`
- Use `httpx.AsyncClient` for API integration tests
- Mock external HTTP calls with `pytest-httpx` or `respx`
- Each test should be independent — use transaction rollbacks to isolate DB state

## Environment Variables
- Defined in `app/core/config.py` via Pydantic `BaseSettings`
- Local dev: `.env` file (never commit it)
- Required vars: `DATABASE_URL`, `SECRET_KEY`
