# Setup: running the local stack (Ollama + Open WebUI)

How to get the Exam Coach stack running on your laptop. For the project context, plan and decisions, see
[PROJECT_PLAN+CONTEXT.md](PROJECT_PLAN+CONTEXT.md).

**Ollama runs natively, Open WebUI runs in Docker.** Docker on macOS cannot use the Apple GPU, so do not use the
bundled "Open WebUI + Ollama" image.

## First-time setup

1. Install and start Ollama (https://ollama.com). Check: `curl localhost:11434/api/version`.
2. Pull the models (see open questions, section 12 of the plan): `ollama pull <chat-model>`.
3. Install Docker Desktop and start it.
4. From the repo root: `docker compose up -d`. Open http://localhost:3000. The first account you create becomes the admin (local only).
5. In **Admin Settings → Connections**, the Ollama connection should be green and your models should be in the model picker.

## Everyday commands

| Command | What it does |
|---|---|
| `docker compose up -d` | start |
| `docker compose down` | stop (keeps users, chats, knowledge) |
| `docker compose down -v` | **wipe everything** (fresh start, e.g. before a clean scoreboard run) |
| `docker compose logs -f open-webui` | logs |

## Notes

- The version is **pinned** (`v0.13.5`) in [docker-compose.yml](docker-compose.yml) so everyone has the same RAG defaults. Change it only as a team decision.
- The first start downloads the default embedding model (`sentence-transformers/all-MiniLM-L6-v2`) into the Docker volume.
  After that, uncomment `OFFLINE_MODE` in `docker-compose.yml` on the demo laptop.
- Cloud (OpenAI-style) connections and telemetry are off in the compose file.
- RAM: on 8 GB machines, Docker plus a 7-8B model is tight. Use a 3-4B model there for development and run the demo on a 16 GB+ laptop.
