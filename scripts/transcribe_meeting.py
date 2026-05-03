#!/usr/bin/env python3
"""Groq Whisperで会議録音を文字起こしするCLI。"""

from __future__ import annotations

import argparse
import os
from pathlib import Path

from dotenv import load_dotenv
from groq import AuthenticationError, Groq


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Groq Whisper文字起こし")
    parser.add_argument("input", type=Path, help="入力音声ファイルパス (mp3/mp4/wav など)")
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=Path("meeting_transcript.txt"),
        help="出力テキストファイル",
    )
    parser.add_argument("--language", default="ja", help="言語コード (既定: ja)")
    return parser.parse_args()


def transcribe(input_path: Path, output_path: Path, language: str) -> None:
    if not input_path.exists():
        raise FileNotFoundError(f"入力ファイルが見つかりません: {input_path}")

    load_dotenv()
    api_key = os.environ.get("GROQ_API_KEY")
    if not api_key:
        raise RuntimeError("GROQ_API_KEY が未設定です。.env を確認してください。")

    client = Groq(api_key=api_key)
    with input_path.open("rb") as audio_file:
        result = client.audio.transcriptions.create(
            file=audio_file,
            model="whisper-large-v3",
            language=language,
            response_format="text",
        )

    output_path.write_text(str(result), encoding="utf-8")


def main() -> int:
    args = parse_args()
    try:
        transcribe(args.input, args.output, args.language)
    except FileNotFoundError as exc:
        print(f"[ERROR] {exc}")
        return 1
    except RuntimeError as exc:
        print(f"[ERROR] {exc}")
        return 1
    except AuthenticationError:
        print("[ERROR] Groq API認証に失敗しました。GROQ_API_KEY を確認してください。")
        return 1
    except Exception as exc:
        print(f"[ERROR] 文字起こしに失敗しました: {exc}")
        return 1

    print(f"文字起こし完了 -> {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
