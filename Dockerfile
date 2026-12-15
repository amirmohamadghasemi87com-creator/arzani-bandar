
FROM python:3.12-slim

WORKDIR /app

COPY arzani-bandar-store.zip /tmp/project.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/project.zip').extractall('/app')"

RUN find /app -type f \( -name requirements.txt -o -name manage.py -o -name config.py \)

RUN REQ_FILE=$(find /app -name requirements.txt -print -quit) && \
    test -n "$REQ_FILE" && \
    pip install --no-cache-dir -r "$REQ_FILE" gunicorn

ENV PYTHONUNBUFFERED=1

CMD ["sh", "-c", "APP_DIR=$(dirname \"$(find /app -name manage.py -print -quit)\"); cd \"$APP_DIR\" && gunicorn --workers 1 --bind 0.0.0.0:${PORT:-3000} 'shop:create_app()'"]
