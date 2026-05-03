#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if [ -f ".env" ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

BASE_URL="http://localhost:${LITELLM_PORT:-4000}"

if ! command -v curl >/dev/null 2>&1; then
  echo "[ERROR] curl が見つかりません。"
  exit 1
fi

if [ -z "${LITELLM_MASTER_KEY:-}" ]; then
  echo "[ERROR] LITELLM_MASTER_KEY が未設定です。"
  exit 1
fi

HEALTH_BODY="$(mktemp)"
MODELS_BODY="$(mktemp)"
trap 'rm -f "${HEALTH_BODY}" "${MODELS_BODY}"' EXIT

HEALTH_CODE="$(curl -sS --retry 10 --retry-delay 1 --retry-connrefused \
  -H "Authorization: Bearer ${LITELLM_MASTER_KEY}" \
  -o "${HEALTH_BODY}" -w "%{http_code}" "${BASE_URL}/health")"
if [ "${HEALTH_CODE}" != "200" ]; then
  echo "[ERROR] /health が失敗しました: HTTP ${HEALTH_CODE}"
  cat "${HEALTH_BODY}"
  exit 1
fi

MODELS_CODE="$(curl -sS -o "${MODELS_BODY}" -w "%{http_code}" \
  -H "Authorization: Bearer ${LITELLM_MASTER_KEY}" \
  "${BASE_URL}/v1/models")"

if [ "${MODELS_CODE}" != "200" ]; then
  echo "[ERROR] /v1/models が失敗しました: HTTP ${MODELS_CODE}"
  cat "${MODELS_BODY}"
  exit 1
fi

echo "[OK] LiteLLM health check succeeded"
echo "[OK] /health: HTTP ${HEALTH_CODE}"
echo "[OK] /v1/models: HTTP ${MODELS_CODE}"
