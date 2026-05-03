#!/usr/bin/env bash
set -euo pipefail

MODE="${1:-preflight}"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

if [ -f ".venv/bin/activate" ]; then
  # shellcheck disable=SC1091
  source .venv/bin/activate
fi

if ! command -v uvx >/dev/null 2>&1; then
  echo "[ERROR] uvx が見つかりません。先に bash scripts/setup_macos.sh を実行してください。"
  exit 1
fi

echo "[OK] uvx が利用可能です。"

if [ "${MODE}" = "smoke" ]; then
  echo "[INFO] Colab MCP の起動スモークテストを実行します。"
  uvx git+https://github.com/googlecolab/colab-mcp --help >/dev/null
  echo "[OK] colab-mcp --help が成功しました。"
fi

echo "[INFO] 本接続確認 (OAuth) は次を実行してください:"
echo "  uvx git+https://github.com/googlecolab/colab-mcp"
