# 受け入れ判定チェックリスト

## A. LiteLLM起動確認

- [ ] `bash scripts/start_litellm.sh` で起動できる
- [ ] `bash scripts/check_litellm_health.sh` が成功する

## B. 音声 -> 仕様書フロー確認

- [ ] 有効な `GROQ_API_KEY` を設定している
- [ ] `python scripts/transcribe_meeting.py meeting.mp3 -o meeting_transcript.txt` が成功する
- [ ] `meeting_transcript.txt` が空ではない
- [ ] Clineに添付し、`spec.md` 生成プロンプトを実行できる

## C. Colab MCP接続確認

- [ ] `bash scripts/check_colab_mcp.sh` が成功する
- [ ] `bash scripts/check_colab_mcp.sh smoke` が成功する
- [ ] `uvx git+https://github.com/googlecolab/colab-mcp` でOAuth導線に到達する
