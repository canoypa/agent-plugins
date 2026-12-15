feat: haiku の句を付けるレビューを、提出したエージェントに URL で指定させる

## 概要

俳句を付けるレビューを、コマンド文字列から推し量るのをやめ、提出したエージェントが URL で指定する形にする。GraphQL の mutation で提出したレビューや、`…; }; gh api …` のように演算子が単語に付いた複合コマンドで出したレビューに、句が付かなかったため。

## 内容

- PostToolUse の `remind` が、`review` を含むコマンドの後に、`append-haiku` の使い方をエージェントに伝える
  - Bash ツールの環境には `CLAUDE_PLUGIN_ROOT` が入らないので、スクリプトの絶対パスを文面に入れる
- `append-haiku` はレビューの URL を引数に取る。句を付けるのは、次をすべて満たすレビューだけ
  - 自分のレビュー
  - PENDING ではない
  - まだ句がない
  - 提出から 10 分以内
- hooks の `if` を `Bash(*eview*)` にする
  - `if` は大文字小文字を区別し、`submitPullRequestReview` には小文字の `review` が無いため
  - `*review*` と `*Review*` の 2 つに分けると、両方を含むコマンドでスクリプトが 2 回走るため
- 投稿の形を問わなくなるので、`review_commands` の設定を外す

## 確認

- `if` の照合: `claude -p --settings` で `echo submitPullRequestReview` と `echo pr-review-lower` を実行し、`*review*`・`*Review*`・`*eview*` のどれに当たるかを確かめた（Claude Code 2.1.296）
- `remind`: hook の入力 JSON を直接渡し、提出のコマンドでは説明を返し、`append-haiku` 自身のコマンドや無関係なコマンドでは何も出さないことを確かめた
- `append-haiku`: 実在のレビューの URL を渡し、不正な URL、提出から 10 分を過ぎたレビュー、他人のレビューを拒否することを確かめた
- `scripts/validate.sh` が通る
- [x] 実際にレビューを提出し、エージェントが `append-haiku` を呼んで句が付く
  - インストール済みの旧版を無効にし、`claude -p --plugin-dir plugins/haiku` に `gh pr review --comment` でこの PR へのレビューを頼んだ。エージェントは提出後にレビューの URL を調べて `append-haiku` に渡し、数十秒後にそのレビューへ句が付いた

🤖 Generated with [Claude Code](https://claude.com/claude-code)

