#!/usr/bin/env bash
# Copia a personalidade, as regras e as skills da Judite para o workspace do OpenClaw.
# Não mexe em memory/ (memória e tarefas do dia ficam só no seu PC).
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORKSPACE="${OPENCLAW_WORKSPACE_DIR:-$HOME/.openclaw/workspace}"

mkdir -p "$WORKSPACE/skills" "$WORKSPACE/memory/tarefas"
for f in AGENTS.md SOUL.md USER.md IDENTITY.md; do
  cp "$REPO_DIR/workspace/$f" "$WORKSPACE/$f"
done
cp -R "$REPO_DIR/workspace/skills/." "$WORKSPACE/skills/"

echo "Workspace atualizado em $WORKSPACE"
