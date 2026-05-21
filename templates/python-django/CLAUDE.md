# Project: [Your App Name]

## Stack
- Python 3.11+
- Django 5.x
- Django REST Framework (DRF)
- PostgreSQL
- Celery + Redis (background tasks)
- pytest-django for testing

## Project Structure
```
project_name/
  settings/
    base.py       # Shared settings
    local.py      # Local dev overrides
    production.py # Prod overrides
apps/
  users/          # One Django app per domain
  orders/
manage.py
requirements/
  base.txt
  local.txt
  production.txt
```

## Development Commands
```bash
python manage.py runserver        # Dev server
python manage.py makemigrations   # Create migration
python manage.py migrate          # Apply migrations
python manage.py shell_plus       # Enhanced Django shell (django-extensions)
celery -A project worker -l info  # Start Celery worker
pytest                            # Run tests
ruff check .                      # Lint
```

## Coding Conventions
- One app per domain, not per model
- Fat models, thin views: put business logic in model methods or service classes
- Service layer in `apps/<app>/services.py` for complex operations
- Serializers validate and transform data only — no business logic
- Use `select_related` / `prefetch_related` on every queryset with foreign keys
- Never use `objects.all()` without filtering in production views

## Migrations
- Never edit a migration after it has been applied to production
- Keep migrations small and focused
- Name them descriptively: `python manage.py makemigrations --name add_user_avatar`

## DRF Rules
- ViewSets for CRUD; APIViews for custom actions
- Always define `permission_classes` explicitly — do not rely on defaults
- Use `serializer.is_valid(raise_exception=True)` to get automatic 400 responses

## Testing
- Use `pytest-django` fixtures and `@pytest.mark.django_db`
- Use `APIClient` from DRF for API tests
- Use `factory_boy` for creating test data
- Test files: `tests/test_<model_or_view>.py` inside each app

## Security
- Never put secrets in settings files — use `django-environ` and `.env`
- Always use `get_object_or_404` in views; never `.get()` without a try/except
- CSRF protection is on by default — do not disable it without good reason
- Use `django.contrib.auth.hashers` for passwords; never hash manually
