# セットアップ手順 (macOS)

前提:

- Python 3.10 以上 (推奨 3.11)

## 1. APIキー取得

- OpenRouter: <https://openrouter.ai/keys>
- Groq: <https://console.groq.com/keys>
- Google AI Studio: <https://aistudio.google.com/apikey>

## 2. 環境変数を設定

```bash
cp .env.example .env
```

`.env` に以下を設定してください。

- `OPENROUTER_API_KEY`
- `GROQ_API_KEY`
- `GEMINI_API_KEY`
- `LITELLM_MASTER_KEY`

## 3. 依存をインストール

```bash
bash scripts/setup_macos.sh
```

## 4. LiteLLM起動

```bash
bash scripts/start_litellm.sh
```

## 5. ヘルスチェック

```bash
bash scripts/check_litellm_health.sh
```

## 6. Cline設定

Clineの設定値:

- API Provider: OpenAI Compatible
- Base URL: `http://localhost:4000/v1`
- API Key: `LITELLM_MASTER_KEY`
- Model: `coding-primary`

MCP設定は `config/cline_mcp_settings.sample.json` をベースに反映してください。
