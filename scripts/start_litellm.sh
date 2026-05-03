#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if [ -f ".venv/bin/activate" ]; then
  # shellcheck disable=SC1091
  source .venv/bin/activate
fi

if [ ! -f ".env" ]; then
  echo "[ERROR] .env が見つかりません。cp .env.example .env を実行してください。"
  exit 1
fi

set -a
# shellcheck disable=SC1091
source .env
set +a

required_envs=(
  OPENROUTER_API_KEY
  GROQ_API_KEY
  GEMINI_API_KEY
  LITELLM_MASTER_KEY
)

for env_name in "${required_envs[@]}"; do
  if [ -z "${!env_name:-}" ]; then
    echo "[ERROR] ${env_name} が未設定です。.env を確認してください。"
    exit 1
  fi
done

CONFIG_PATH="${LITELLM_CONFIG_PATH:-litellm_config.yaml}"
LITELLM_HOST="${LITELLM_HOST:-0.0.0.0}"
LITELLM_PORT="${LITELLM_PORT:-4000}"

if [ ! -f "${CONFIG_PATH}" ]; then
  echo "[ERROR] ${CONFIG_PATH} が見つかりません。"
  exit 1
fi

echo "[INFO] LiteLLM Proxy を起動します (${LITELLM_HOST}:${LITELLM_PORT})"
if ! command -v litellm >/dev/null 2>&1; then
  echo "[ERROR] litellm コマンドが見つかりません。bash scripts/setup_macos.sh を再実行してください。"
  exit 1
fi

exec litellm --config "${CONFIG_PATH}" --host "${LITELLM_HOST}" --port "${LITELLM_PORT}"
