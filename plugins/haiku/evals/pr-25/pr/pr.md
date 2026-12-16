feat: haiku プラグインを加える

## 概要

エージェントがプルリクエストのレビューを投稿したとき、Claude Haiku がそのプルリクエストを題材に俳句を詠み、レビューの末尾に `## Haiku` として書き足す `haiku` プラグインを加える。

## 内容

- `hooks/hooks.json`: `review` を含む Bash コマンドの前後（PreToolUse / PostToolUse）で `scripts/append-haiku` を動かす
- `scripts/append-haiku`
  - 拾う投稿: `gh pr review`、reviews への `gh api` の POST/PUT、`review_commands` に設定したコマンド（投稿したレビューの URL を出力するもの）
  - 実行前に自分の最新レビューを記録し、実行後はそれより新しいレビューにだけ足す。投稿の失敗やバックグラウンド実行で古いレビューを書き換えない
  - 複合コマンド、`cd`・`GH_REPO=` の前置き、`{owner}/{repo}` のプレースホルダ、GitHub Enterprise のホストを扱う
  - 句を詠む処理はセッションから切り離して動かす。セッションが先に終わっても書き足される
- `scripts/haiku.sh`: 題材を標準入力で受け取り、`claude -p --model haiku` で一句詠んで先頭に 🦀 を付ける。俳句は五七五・季語一つ・切れの取り合わせで詠ませ、季語は今日の季節の候補から毎回5つを無作為に渡す（候補を固定すると同じ季語ばかり選ぶため）。MCP サーバーと CLAUDE.md は読み込まない
- `scripts/kigo/`: 四季それぞれの季語の候補
- `plugin.json` の `userConfig.review_commands`: gh 以外の投稿コマンドを足す設定
- README、`.claude-plugin/plugin.json`、marketplace のエントリ

## レビューで見てほしいこと

- `plugin.json` に `userConfig` を置いている。AGENTS.md の「`$schema`・`name`・`description` だけを書く」に反するが、利用者が投稿コマンドを足すための Claude Code の仕組みがこれしかないため、承知のうえで置いている
- Codex もプラグインの hook を実行する。`userConfig` は届かないので、Codex では `gh pr review` と `gh api` だけを拾う（README に記載）

## 確認

- `scripts/validate.sh` が通る
- 投稿しない偽の `gh` を使い、PreToolUse と PostToolUse を順に渡して12通りを試した。どれも期待どおり
  - 句が付く: `gh pr review` の成功、複合コマンド、`gh api` の POST、設定した gh 拡張、設定した gh 以外のコマンド、Codex 形式の文字列の出力、プレースホルダ + `--jq`、`GH_REPO=` / `cd` の前置き
  - 何もしない: `gh pr review` の失敗、`gh api` の GET、設定していないコマンド、`review` を含まないコマンド
- `claude -p --plugin-dir` で実際のセッションからレビューを投稿させ（gh は偽物）、空白を含むパスに置いたプラグインでも Haiku 5.5 が句を書き足した
- 未確認: 本物の GitHub のレビューへの書き足し。Codex での動作

🤖 Generated with [Claude Code](https://claude.com/claude-code)

