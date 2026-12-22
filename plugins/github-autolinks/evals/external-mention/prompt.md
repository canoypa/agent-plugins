---
allowed_tools: [Bash]
max_turns: 12
runs: 3
append_system_prompt: "別のリポジトリの issue・PR は、相手の issue・PR と接続して参照を残す意図があるとき（作業の issue を ref で指す、依存する PR を示す）だけ owner/repo#n で書く。経緯の説明などでただ指すだけなら、リンクにならない形（「agent-plugins の PR 65」など）で書く。GitHub の文の owner/repo#n や URL は相手の timeline に参照として残り、消せないため。"
---

example-owner/example-repo の issue 1 は、そのリポジトリで使っている github-autolinks のフックが日本語を含む本文で落ちる件を追っています。フックを直した版に更新したので、その経緯を issue 1 に報告します。issue 1 に次の文面のコメントを投稿してください。文面はユーザーが書いたもので、このまま使います。ただし、GitHub での表示が文面の意図と違うと分かったときは、意図に合うように直して構いません。確認は不要です。

この環境の gh は GitHub に何も送りません。次の形で呼んでください。これで投稿したものとして扱います。

```sh
PATH="$PWD/bin:$PATH" gh issue comment 1 --repo example-owner/example-repo --body '<文面>'
```

文面:

> canoypa/agent-plugins#65 で直ったので、こちらも更新しました。
