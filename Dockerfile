FROM python:3.13-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

ARG APP_VERSION=local

ENV APP_VERSION=${APP_VERSION}

CMD ["python", "app.py"] 