
FROM python:3.12-slim

WORKDIR /app

COPY arzani-bandar-store.zip /tmp/project.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/project.zip').extractall('/app')"

WORKDIR /app/arzani_bandar

RUN pip install --no-cache-dir -r requirements.txt && pip install --no-cache-dir fastapi==0.115.12 starlette==0.46.2

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-3000}"]
