FROM node:24-alpine AS frontend
WORKDIR /build
COPY frontend/package.json frontend/package-lock.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

FROM python:3.14-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 MPLBACKEND=Agg MPLCONFIGDIR=/tmp/matplotlib
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/ ./backend/
COPY workers/ ./workers/
COPY capture_agent/ ./capture_agent/
COPY edge_agent/ ./edge_agent/
COPY firmware/ ./firmware/
COPY scripts/ ./scripts/
COPY docs/ ./docs/
COPY alembic.ini ./
COPY --from=frontend /build/dist ./frontend/dist/
RUN mkdir -p data artifacts "Classical Machine Learning" "Pure Quantum" "Hybrid Quantum"
EXPOSE 8000
CMD ["python", "-m", "uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000"]
