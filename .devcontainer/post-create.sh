#!/usr/bin/env bash
set -euo pipefail

echo "[post-create] Python deps…"
python -V
pip install --upgrade pip
pip install -r requirements.txt

echo "[post-create] Verifying GITHUB_TOKEN presence…"
if [[ -n "${GITHUB_TOKEN-}" ]]; then
  echo "[post-create] GITHUB_TOKEN is set (length: ${#GITHUB_TOKEN})."
else
  echo "[post-create] GITHUB_TOKEN is NOT set. If you need to clone private repos, add a Codespaces secret or rely on the ephemeral token."
fi

# Example: clone another private repo using the ephemeral token.
# Replace OWNER and REPO with your actual values.
OWNER="your-org-or-user"
REPO="your-private-repo"
TARGET_DIR="external/${REPO}"
mkdir -p external

if [[ -n "${GITHUB_TOKEN-}" ]]; then
  echo "[post-create] Cloning https://github.com/${OWNER}/${REPO} into ${TARGET_DIR}…"
  # Use token in the HTTPS URL with the x-access-token mechanism
  git clone "https://x-access-token:${GITHUB_TOKEN}@github.com/${OWNER}/${REPO}.git" "${TARGET_DIR}" || {
    echo "[post-create] Warning: clone failed (bad owner/repo or insufficient token scope). Skipping."
  }
  # Optional: scrub the token from remote URL after clone (keeps origin anonymous)
  if [[ -d "${TARGET_DIR}/.git" ]]; then
    git -C "${TARGET_DIR}" remote set-url origin "https://github.com/${OWNER}/${REPO}.git" || true
  fi
else
  echo "[post-create] Skipping private repo clone because GITHUB_TOKEN is missing."
fi

echo "[post-create] Done."
