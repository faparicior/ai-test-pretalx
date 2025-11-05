# Dockerfile
FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    gcc \
    libpq-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Set workdir
WORKDIR /app

# Create venv
RUN python -m venv /app/.venv

# Upgrade pip
RUN . /app/.venv/bin/activate && \
    pip install --upgrade pip

# Create data directory for pretalx configuration and database
RUN mkdir -p /app/data

# Create a basic pretalx configuration file
RUN echo "[filesystem]" > /app/data/.pretalx.cfg && \
    echo "data = /app/data" >> /app/data/.pretalx.cfg && \
    echo "static = /app/data/static" >> /app/data/.pretalx.cfg && \
    echo "" >> /app/data/.pretalx.cfg && \
    echo "[site]" >> /app/data/.pretalx.cfg && \
    echo "debug = True" >> /app/data/.pretalx.cfg && \
    echo "url = http://localhost:8000" >> /app/data/.pretalx.cfg && \
    echo "" >> /app/data/.pretalx.cfg && \
    echo "[database]" >> /app/data/.pretalx.cfg && \
    echo "backend = sqlite3" >> /app/data/.pretalx.cfg && \
    echo "name = /app/data/db.sqlite3" >> /app/data/.pretalx.cfg

EXPOSE 8000

# Keep container alive and allow exec
CMD ["/bin/bash", "-c", "while true; do sleep 1000; done"]