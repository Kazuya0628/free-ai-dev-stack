# 音声 -> 仕様書 ワークフロー

## 1. 会議録音を文字起こし

```bash
# 例: meeting.mp3 を文字起こし
source .venv/bin/activate
python scripts/transcribe_meeting.py meeting.mp3 -o meeting_transcript.txt
```

## 2. 画像・文字起こしをClineに添付

以下を入力して `spec.md` を生成します。

```text
以下の会議録とモック画像をもとに spec.md を生成してください。
ユーザーストーリー・API定義・データモデル・Acceptance Criteria を含めてください。
```

## 3. 生成後の確認

- ユーザーストーリー形式で記述されているか
- API定義がOpenAPI形式か
- データモデルと受け入れ条件が含まれるか
