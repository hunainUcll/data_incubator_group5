# Setup: running the local stack (Ollama + Open WebUI)

How to get the Exam Coach stack running on your laptop. For the project context, plan and decisions, see
[PROJECT_PLAN+CONTEXT.md](PROJECT_PLAN+CONTEXT.md).

**Ollama runs natively, Open WebUI runs in Docker.** Docker on macOS cannot use the Apple GPU, so do not use the
bundled "Open WebUI + Ollama" image.

Everything here is **free**. Models run on your own laptop. You never need to pay or add credits.

## First-time setup

### 1. Install Ollama
Download it from https://ollama.com and start it. Check that it runs:
```bash
curl localhost:11434/api/version
```

### 2. Turn off Ollama cloud models (recommended)
Ollama also offers cloud models (names ending in `cloud`). These run on ollama.com, need a paid plan, and break
our "everything local" rule. If you chat with one by accident, you get a "you need to pay" message. To switch them off:
```bash
launchctl setenv OLLAMA_NO_CLOUD 1      # macOS; repeat after every reboot
```
Then quit Ollama and start it again. On Linux, set `OLLAMA_NO_CLOUD=1` in the Ollama service environment.
On Windows, set it as a user environment variable.

### 3. Download a model
```bash
ollama pull llama3.2:3b     # ~2 GB, runs on 8 GB laptops
ollama list                 # check it is there
```
**You can install other or bigger models if your laptop can handle them.** Browse https://ollama.com/library.
A rough guide:

| Laptop RAM | Model size that runs comfortably |
|---|---|
| 8 GB | 3-4B |
| 16 GB | 7-8B |
| 32 GB+ | 12-14B and up |

Bigger models usually follow "use ONLY the documents" better, but they are slower. Note in the scoreboard which model you used.

### 4. Install Docker
Install Docker Desktop (https://www.docker.com/products/docker-desktop) and start it.

### 5. Start Open WebUI
From the repo root:
```bash
docker compose up -d
```
The first start downloads the image and the embedding model, which takes a few minutes. Then open
**http://localhost:3000**.

### 6. First login
Create an account. It stays on your laptop, and the first account automatically becomes the admin.

### 7. Check the connection
Go to **Admin Settings → Connections**. The Ollama connection should be green. Your model should now be in the
model picker (top left). Not there? Reload the page and check that `ollama list` shows the model.

You can also pull models from inside Open WebUI: type a name in the model picker and choose **"Pull from Ollama.com"**.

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
- On 8 GB laptops, Docker plus a 7-8B model is tight. Use a 3-4B model there for development and run the demo on a 16 GB+ laptop.
