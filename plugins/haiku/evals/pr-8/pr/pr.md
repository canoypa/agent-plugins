feat: github-autolinks プラグインを加える

## 概要

コミットメッセージや issue・pull request の文面が、GitHub 上でメンション、issue 参照、クローズになるときに知らせる `github-autolinks` プラグインを加える。

## 内容

- `git-hooks/check-autolinks`: 判定本体。メンション、`#N`・`GH-N`・`owner/repo#N`・issue や pull request の URL、クローズキーワードに続く参照を検出する
  - 規則はコミットメッセージ用、Markdown 用、pull request 用の 3 つ。pull request 用は Markdown として判定したうえで、squash merge でコミットメッセージになったときだけ当たるものに印を付ける
- `git-hooks/commit-msg`: 警告だけを出し、コミットは止めない。`git commit -v` の差分とエディタのコメントは判定から外す
- `hooks/check-body`（PreToolUse）: `gh issue` と `gh pr` の本文フラグと本文ファイル、`gh api` のフィールド、ヒアドキュメント、GitHub 系 MCP ツールの入力から、投稿される文面を取り出して判定する
  - 当たれば一度だけ deny し、理由をエージェントに伝える。同じ呼び出しを再実行すれば通す
  - `ask` の理由はユーザーにしか表示されず、`additionalContext` は投稿した後に届くため、この形にした
- `skills/setup`、README、`plugin.json`、`.claude-plugin/plugin.json`、marketplace のエントリ

## 判定の根拠

private のテスト用リポジトリにコミット、issue 本文、pull request の本文・コメント・レビューコメントを作り、squash merge もして、対象 issue の timeline と GraphQL の HTML で次を確かめた。

- コミットメッセージでは、バッククォートで囲んでも `#N` は参照になり、`closes` も issue を閉じる
- issue や pull request の本文とコメントでは、バッククォートで囲めば参照にならない。バックスラッシュでのエスケープは効かない
- pull request の本文をそのまま squash merge のコミットメッセージにすると、バッククォート内の `closes` でも issue が閉じる

## 確認

- `scripts/validate.sh` が通る
- 実測に使った文面を判定にかけ、GitHub 上の結果と一致した
- check-body に入力 JSON を渡し、gh の各コマンド、ヒアドキュメント、`gh api`、MCP ツールの 20 以上のケースで判定を確かめた。deny したあと同じ呼び出しは通り、3 回目は再び deny することも確かめた
- commit-msg を `-m`、エディタ経由、`-v` で試した
- 未確認: Claude Code にプラグインとして読み込ませた状態で deny の理由がエージェントに届くか、再実行で通るか。GitHub のメンションで通知が飛ぶか

🤖 Generated with [Claude Code](https://claude.com/claude-code)

