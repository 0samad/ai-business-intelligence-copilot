FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    g++ \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --default-timeout=300 --retries 5 --no-cache-dir \
    fastapi==0.115.0 \
    uvicorn[standard]==0.30.6 \
    sqlalchemy[asyncio]==2.0.35 \
    asyncpg==0.29.0 \
    alembic==1.13.2 \
    pydantic==2.9.2 \
    pydantic-settings==2.5.2 \
    "python-jose[cryptography]==3.3.0" \
    passlib==1.7.4 \
    bcrypt==4.0.1 \
    python-multipart==0.0.12 \
    pandas==2.2.3 \
    numpy==1.26.4 \
    scikit-learn==1.5.2 \
    openpyxl==3.1.5 \
    fastparquet==2024.5.0 \
    python-dotenv==1.0.1 \
    httpx==0.27.2 \
    pytest==8.3.3 \
    pytest-asyncio==0.24.0 \
    email-validator==2.2.0 \
    reportlab==4.2.5

RUN pip install --default-timeout=300 --retries 5 --no-cache-dir \
    google-generativeai==0.8.3 \
    prophet==1.1.6

COPY . .

RUN mkdir -p uploads

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
