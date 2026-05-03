#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if command -v python3.12 >/dev/null 2>&1; then
  PYTHON_BIN="python3.12"
elif command -v python3.11 >/dev/null 2>&1; then
  PYTHON_BIN="python3.11"
elif command -v python3.10 >/dev/null 2>&1; then
  PYTHON_BIN="python3.10"
elif command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
else
  echo "[ERROR] Python が見つかりません。先に Python 3.10+ をインストールしてください。"
  exit 1
fi

if ! "${PYTHON_BIN}" -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)'; then
  echo "[ERROR] ${PYTHON_BIN} のバージョンが古いです。Python 3.10+ が必要です。"
  exit 1
fi

if [ -x ".venv/bin/python" ] && ! .venv/bin/python -c 'import sys; raise SystemExit(0 if sys.version_info >= (3, 10) else 1)'; then
  echo "[WARN] .venv が Python 3.10 未満のため再作成します。"
  rm -rf .venv
fi

if [ ! -d ".venv" ]; then
  echo "[INFO] Python 仮想環境 .venv を作成します (${PYTHON_BIN})。"
  "${PYTHON_BIN}" -m venv .venv
fi

# shellcheck disable=SC1091
source .venv/bin/activate

python -m pip install --upgrade pip
python -m pip install -r requirements.txt

echo "[OK] セットアップ完了。次を実行してください:"
echo "  cp .env.example .env"
echo "  bash scripts/start_litellm.sh"
