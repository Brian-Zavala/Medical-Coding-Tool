# Medical Coding Tool

## Stack
- Backend: FastAPI 0.117.1, SQLAlchemy 2.0.43, PostgreSQL 17
- Frontend: React 19.1.1, Vite 7.1.6, TanStack Query 5.90.0, Tailwind CSS 4.1.13

## Setup

### Backend
```bash
cd backend
uv sync
fastapi dev app/main.py
```

### Frontend
```bash
cd frontend
npm install
npm run dev
```

### Database
```bash
docker-compose up -d
```