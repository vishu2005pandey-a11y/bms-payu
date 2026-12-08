# BMS PayU Checker API (Render Docker)

## Endpoints

- `GET /` — health check (`{"ok": true, "api": "bms"}`)
- `GET /bms?cc=NUM|MM|YY|CVV&proxy=user:pass@host:port&key=ladle`
- `GET /proxycheck?proxy=user:pass@host:port&key=ladle`

## Deploy on Render

1. Push this folder to a GitHub repo.
2. Render Dashboard -> **New +** -> **Web Service** -> connect repo.
3. Environment / Language: **Docker** (auto-detected from `Dockerfile`).
4. Optional env vars: `BMS_API_KEY` (default `ladle`), `BMS_MAX_CONCURRENCY` (default `1`).
