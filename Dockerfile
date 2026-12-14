FROM python:3.12-slim

WORKDIR /app

COPY arzani_bandar.zip /tmp/project.zip

RUN python -c "import zipfile; zipfile.ZipFile('/tmp/project.zip').extractall('/app')"

WORKDIR /app/arzani_bandar

RUN pip install --no-cache-dir -r requirements.txt

CMD sh -c 'uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-3000}'
