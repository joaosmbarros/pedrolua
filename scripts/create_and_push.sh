#!/usr/bin/env bash
set -euo pipefail

# Script de ajuda para inicializar repo localmente e enviar ao GitHub.
# Uso: bash scripts/create_and_push.sh <github-username> <repo-name>

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 GITHUB_USERNAME REPO_NAME"
  exit 1
fi

GITHUB_USER="$1"
REPO_NAME="$2"

git init
git add .
git commit -m "Initial site for Pedro Lua"
git branch -M main

echo "Criando repositório remoto usando gh (GitHub CLI)..."
if command -v gh >/dev/null 2>&1; then
  gh repo create "$GITHUB_USER/$REPO_NAME" --public --source=. --remote=origin --push
else
  echo "gh CLI não encontrado. Por favor crie o repositório manualmente em https://github.com/new"
  echo "Depois rode: git remote add origin git@github.com:$GITHUB_USER/$REPO_NAME.git && git push -u origin main"
fi

echo "Feito. Configure os Secrets no GitHub: SFTP_HOST, SFTP_USERNAME, SFTP_PASSWORD, SFTP_PORT (opcional), SFTP_REMOTE_PATH (ex: /home/usuario/public_html)"
