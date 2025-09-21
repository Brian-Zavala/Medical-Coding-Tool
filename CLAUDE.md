# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Medical Coding Tool - A FastAPI backend with PostgreSQL database and React frontend for medical coding operations.

## Tech Stack

- **Backend**: FastAPI 0.117.1, SQLAlchemy 2.0.43 (async), PostgreSQL 17, Redis 7.4
- **Frontend**: React 19.1.1, Vite 7.1.6, TanStack Query 5.90.0, Tailwind CSS 4.1.13
- **Python**: 3.12+
- **Node**: 20.19.0+

## Commands

### Backend Development
```bash
cd backend
uv sync                     # Install dependencies with uv package manager
fastapi dev app/main.py     # Run development server with hot reload
```

### Backend Testing & Quality
```bash
cd backend
pytest                      # Run all tests
pytest tests/test_file.py   # Run specific test file
pytest -v                   # Verbose test output
ruff check .                # Lint code
ruff format .               # Format code
mypy app/                   # Type checking
```

### Frontend Development
```bash
cd frontend
npm install                 # Install dependencies
npm run dev                 # Start development server
npm run build               # Build for production
npm run lint                # Run ESLint
```

### Database Operations
```bash
docker-compose up -d        # Start PostgreSQL and Redis containers

cd backend
alembic init alembic        # Initialize migrations (if needed)
alembic revision --autogenerate -m "description"  # Create migration
alembic upgrade head        # Apply migrations
alembic downgrade -1        # Rollback last migration
```

## Project Structure

### Backend Architecture
- **app/main.py**: FastAPI application entry point
- **app/api/**: API endpoints organized by domain
- **app/models/**: SQLAlchemy ORM models
- **app/schemas/**: Pydantic schemas for validation
- **app/services/**: Business logic layer
- **app/utils/**: Shared utilities and helpers
- **app/config.py**: Settings management using pydantic-settings
- **app/database.py**: Database connection and session management
- **alembic/**: Database migration files
- **tests/**: Test files mirroring app structure

### Key Backend Features
- Async SQLAlchemy with asyncpg for PostgreSQL
- Redis for caching with aiocache
- Background tasks with arq
- JWT authentication with python-jose
- Structured logging with structlog
- Environment-based configuration via .env files

### Frontend Architecture
- React 19 with TypeScript
- Vite for fast development and building
- TanStack Query for server state management
- React Hook Form with Zod validation
- Tailwind CSS v4 for styling
- Axios for API communication

## Database Configuration
- PostgreSQL runs on port 5432 (user: postgres, password: password, db: medical_coding)
- Redis runs on port 6379 with 256MB memory limit
- Connection string in .env: `DATABASE_URL=postgresql+asyncpg://user:password@localhost/medical_coding`

## Development Workflow
1. Ensure Docker containers are running for PostgreSQL and Redis
2. Backend runs on http://localhost:8000 (FastAPI auto-docs at /docs)
3. Frontend runs on http://localhost:5173
4. CORS is configured to allow frontend origin in backend settings