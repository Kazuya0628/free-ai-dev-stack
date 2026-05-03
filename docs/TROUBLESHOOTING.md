# トラブルシューティング

## LiteLLMが起動しない

- `.env` に4つの必須キーが入っているか確認
- `.venv` を再作成して再インストール

```bash
rm -rf .venv
bash scripts/setup_macos.sh
```

## `/health` は通るが `/v1/models` が失敗する

- `LITELLM_MASTER_KEY` が一致しているか確認
- `Authorization: Bearer` 形式で送っているか確認

## 文字起こしが失敗する

- `GROQ_API_KEY` が有効か確認
- 入力ファイル形式が `mp3/mp4/wav` など対応形式か確認

## Colab MCPで認証が進まない

- デフォルトブラウザが開くか確認
- 一度 `uvx` を再インストール

```bash
source .venv/bin/activate
python -m pip install --upgrade uv
```
