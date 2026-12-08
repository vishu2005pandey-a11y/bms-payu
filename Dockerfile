FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    BMS_MAX_CONCURRENCY=1

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    xvfb \
    xauth \
    libatomic1 \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt \
    && playwright install chromium --with-deps

COPY payu3.py payu3_api.py ./

CMD ["sh", "-c", "xvfb-run -a --server-args='-screen 0 1366x768x24' python payu3_api.py --host 0.0.0.0 --port ${PORT:-9400}"]
