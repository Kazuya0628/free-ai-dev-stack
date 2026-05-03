# free-ai-dev-stack

ローカルLLMエージェント開発環境を、可能な限り無料構成で再現するための実装リポジトリです。

## 目的

- Cline + LiteLLM Proxy のローカル実行環境を作る
- 無料APIのフォールバック構成でコーディング支援を回す
- Google Colab MCP をGPUオフロード先として接続できる状態にする

## クイックスタート（macOS）

前提: Python 3.10 以上（推奨 3.11）

```bash
# 1) 環境変数を準備
cp .env.example .env

# 2) 依存をセットアップ
bash scripts/setup_macos.sh

# 3) LiteLLMを起動
bash scripts/start_litellm.sh

# 4) ヘルスチェック
bash scripts/check_litellm_health.sh
```

## 主要ファイル

- `litellm_config.yaml`: モデル優先順とフォールバック定義
- `.env.example`: 必須環境変数テンプレート
- `.clinerules`: 実装時の運用ルール
- `config/cline_mcp_settings.sample.json`: Cline向けMCP設定テンプレート
- `scripts/transcribe_meeting.py`: Groq Whisperによる文字起こしCLI

## ドキュメント

- `docs/SETUP.md`: 初期構築手順
- `docs/WORKFLOW.md`: 音声 -> 仕様書ワークフロー
- `docs/COLAB_MCP.md`: Colab MCP接続手順
- `docs/TROUBLESHOOTING.md`: 代表的なエラー対処
- `docs/ACCEPTANCE.md`: 受け入れ判定チェックリスト

## 注意

- 無料枠・モデル名・料金は変更される可能性があります。
- 実運用時は各公式ドキュメントで最新情報を確認してください。
