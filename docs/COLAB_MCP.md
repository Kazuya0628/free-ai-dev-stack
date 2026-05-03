# Colab MCP 接続手順

## 1. preflight確認

```bash
bash scripts/check_colab_mcp.sh
```

## 2. スモークテスト

```bash
bash scripts/check_colab_mcp.sh smoke
```

## 3. 本接続 (OAuth)

```bash
uvx git+https://github.com/googlecolab/colab-mcp
```

初回はブラウザでGoogle OAuth認証が必要です。

## 4. Cline設定への反映

`config/cline_mcp_settings.sample.json` を利用して、Cline側設定に `colab` サーバーを追加してください。
