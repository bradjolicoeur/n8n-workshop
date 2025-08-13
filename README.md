# n8n-workshop

Hands-on playground for learning and experimenting with **n8n**. This repo gives you a batteries-included local environment plus example workflows and helper scripts to export/import workflows via the n8n REST API.

## Contents

- `docker-compose.yml` – Run n8n + Postgres locally with persistence
- `workflows/` – Organized example workflows
	- `basic/` – Intro / starter flows
	- `apis/` – External API integration examples (placeholder)
	- `ai/` – AI / LLM related examples (placeholder)
- `scripts/` – Bash helper scripts for exporting & importing workflows
- `.env.example` – Environment variable template

## Quick Start

1. Copy environment template and adjust (set a strong encryption key):

```bash
cp .env.example .env
openssl rand -hex 32 >> encryption.key && sed -i "s|CHANGE_ME_LONG_RANDOM|$(cat encryption.key)|" .env && rm encryption.key
```

2. Launch stack:

```bash
docker compose up -d
```

3. Open n8n: http://localhost:5678

4. Import the sample workflow (HTTP Echo):
	 - In the n8n UI: Workflows > Import from File > choose `workflows/basic/http_echo.json`.
	 - Activate (or keep inactive for testing via UI execution).

5. Test the HTTP Trigger:

```bash
curl -X POST http://localhost:5678/webhook-test/echo -H 'Content-Type: application/json' -d '{"hello":"world"}'
```

If the workflow is activated (production URL), use `/webhook/echo` instead of `/webhook-test/echo`.

## Helper Scripts

All scripts live in `scripts/` and rely on the n8n REST API.

Set `N8N_BASE_URL` (defaults to `http://localhost:5678`) and optionally `N8N_API_KEY` (if you enabled user management / API key auth). If `N8N_API_KEY` is set, scripts send `X-N8N-API-KEY` header.

| Script | Purpose |
|--------|---------|
| `scripts/export-workflows.sh` | Export all workflows into `workflows/exported/` (one JSON per workflow) |
| `scripts/import-workflow.sh <file>` | Import a workflow JSON (creates a new workflow) |
| `scripts/list-workflows.sh` | List workflow IDs and names |

Examples:

```bash
./scripts/list-workflows.sh
./scripts/export-workflows.sh
./scripts/import-workflow.sh workflows/basic/http_echo.json
```

## Environment Variables (Key Ones)

| Variable | Description | Example |
|----------|-------------|---------|
| `N8N_HOST` | Hostname n8n uses internally | `localhost` |
| `N8N_PORT` | Port exposed | `5678` |
| `WEBHOOK_URL` | Public base URL for webhooks (set if behind tunnel/reverse proxy) | `https://your-tunnel.ngrok.app/` |
| `N8N_ENCRYPTION_KEY` | Long random string for encrypting credentials | (generate) |
| `DB_POSTGRESDB_*` | Postgres connection params | See `.env.example` |
| `GENERIC_TIMEZONE` | Default timezone | `UTC` |
| `N8N_API_KEY` | (Optional) API key for scripts (user management) | (generate in UI) |

Never commit a real `.env` containing secrets.

## Credential Handling Best Practices

1. Always set a strong `N8N_ENCRYPTION_KEY` before creating credentials.
2. Do not export credentials to version control—workflow export JSON does not include raw secret values, but still treat carefully.
3. Use environment variables for any static tokens; reference them in credentials where possible.
4. If sharing example workflows, mock or parameterize sensitive values.
5. Rotate secrets periodically and after sharing environment access.

## Workflow Import/Export Notes

- The export script pulls each workflow individually for cleaner diffs.
- On import, the script strips the `id` field so n8n assigns a new one.
- To update an existing workflow intentionally, edit in UI or adapt the script to `PUT /rest/workflows/:id`.

## Roadmap Ideas

- Add example API integration (GitHub issues sync)
- Add AI flow (OpenAI summarizer) using environment-based API key
- Add tests (n8n CLI execution assertions) – optional
- Provide Makefile wrappers for scripts

## Cleanup / Shutdown

```bash
docker compose down
```

Remove volumes (danger – deletes data):

```bash
docker compose down -v
```

## License

MIT (feel free to adapt). Replace or add a license file if needed.

---

Happy automating!
