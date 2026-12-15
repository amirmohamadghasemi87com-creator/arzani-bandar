
FROM python:3.12-slim

WORKDIR /app

COPY arzani-bandar-store.zip /tmp/project.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/project.zip').extractall('/app')"

RUN pip install --no-cache-dir -r requirements.txt gunicorn

CMD ["sh", "-c", "gunicorn --workers 1 --bind 0.0.0.0:${PORT:-3000} 'shop:create_app()'"]
