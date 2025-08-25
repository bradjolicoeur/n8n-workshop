# n8n Workshop Notes

Personal scratchpad for links, learnings, experiments. Do not store secrets here.

## 1. Resources

### Official
- Docs: https://docs.n8n.io/
- Credential docs: https://docs.n8n.io/credentials/
- CLI / configuration: https://docs.n8n.io/hosting/configuration/
- REST API: https://docs.n8n.io/api/

### Community / Ecosystem
- Community forum: https://community.n8n.io/
- GitHub repo: https://github.com/n8n-io/n8n
- Awesome n8n list (if any): (add)

### Tutorials / Articles
- [Set up Google Credentials in n8n in 5 minutes (2025)](https://www.youtube.com/watch?v=3Ai1EPznlAc)
- (add)

### Tools / Utilities
- JSONPath tester: (add)
- Webhook testing (e.g. webhook.site): (add)

## 2. Experiments / Findings
- [Date] What I tried / result / next idea
- 8/13/2025 - Successfully running n8n on local and started ai chatbot example

## 3. Workflow Ideas / Backlog
- 

## 4. Gotchas / Pitfalls
- Always set N8N_ENCRYPTION_KEY before creating credentials (used copilot)
- n8n docs include example for setting up with SSL with reverse proxy

## 5. Reusable Patterns
- Error handling: (add)
- Pagination loop: (add)
- Rate limiting (Wait node): (add)

## 6. API Integrations Planned
| Service | Purpose | Status |
|---------|---------|--------|
| GitHub  | Issues sync PoC | idea |
| OpenAI  | Summarize text  | idea |

## 7. Questions
- 

## 8. Next Steps (Short Term)
- 

## 9. Future Ideas
- Add tests for workflows (CLI or API assertions)
- Parameterize common env vars via .env overrides
- 

## 10. Snippets / Commands
```bash
# Regenerate encryption key (remember this invalidates decrypting old creds!)
openssl rand -hex 32

# List running containers
docker compose ps
```

## 11. Changelog (Personal)
| Date | Note |
|------|------|
| YYYY-MM-DD | Started notes file |

---
(End of notes)
