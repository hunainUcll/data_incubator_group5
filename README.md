# Exam Coach (Data Incubator, group 5)

A local "Exam Coach" built with Open WebUI, RAG and MCP on top of Ollama. It answers questions and quizzes you
using only your own course material, and we use it to show how far RAG reduces hallucination (and where it doesn't).

## Where to find what

| File | What's in it |
|---|---|
| [PROJECT_PLAN+CONTEXT.md](PROJECT_PLAN+CONTEXT.md) | **Start here.** Context, the idea, demo script, decisions, task plan, evaluation and risks. The source of truth for the project |
| [SETUP.md](SETUP.md) | How to install and run the local stack (Ollama + Open WebUI via Docker) |
| [test_questions.md](test_questions.md) | The test set with answer key and scoring rules |
| [docker-compose.yml](docker-compose.yml) | Runs Open WebUI (pinned version) |
| `data/` | Course material: original PDFs, extracted text and hand-written supplements |
| `scripts/` | Helper scripts (e.g. PDF to text extraction) |
| `demo/` | Material per demo step |

## Quick start

```bash
# Ollama must be installed and running on the host first (see SETUP.md)
docker compose up -d
# then open http://localhost:3000
```
