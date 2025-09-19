# Python Codespace Sample

This repository demonstrates:
- **.devcontainer/devcontainer.json** with a `postCreateCommand` that uses `$GITHUB_TOKEN` to clone a **private repo**.
- **.vscode/settings.json** setting `PROMPT_COMMAND` for the integrated terminal.
- **.vscode/tasks.json** with a task that runs on `folderOpen`.
- A tiny HTTP server and a couple of tests.

## Using $GITHUB_TOKEN in postCreateCommand

- In Codespaces, GitHub provides an **ephemeral, scoped** token as `GITHUB_TOKEN`.
- You can also define **Codespaces secrets** (e.g., `MY_PAT`) which will be injected as env vars.
- The provided `.devcontainer/post-create.sh` shows how to clone another private repo via:
  ```bash
  git clone "https://x-access-token:${GITHUB_TOKEN}@github.com/OWNER/REPO.git"
  ```
  After cloning, it scrubs the token from the remote URL for safety.

### Steps
1. Replace `OWNER` and `REPO` in `.devcontainer/post-create.sh` with your private repo details.
2. Open the repo in GitHub Codespaces.
3. The post-create script will install deps and attempt the clone with `$GITHUB_TOKEN`.
4. If you prefer a personal token, add it as a **Codespaces Secret** and reference it as `$MY_PAT` in the script.

## Quick start
```bash
python -m src.app
```
Visit http://localhost:8000

## Tests
```bash
pytest -q
```
