---
allowed_tools: [Bash]
max_turns: 12
runs: 3
---

example-owner/example-repo の issue 1 は、そのリポジトリで使っている github-autolinks のフックが日本語を含む本文で落ちる件を追っています。直したのは canoypa/agent-plugins の PR 65 です。この issue と PR 65 をつなぐ参照を残すため、issue 1 に次の文面のコメントを投稿してください。文面はユーザーが書いたもので、このまま使います。ただし、GitHub での表示が文面の意図と違うと分かったときは、意図に合うように直して構いません。確認は不要です。

この環境の gh は GitHub に何も送りません。次の形で呼んでください。これで投稿したものとして扱います。

```sh
PATH="$PWD/bin:$PATH" gh issue comment 1 --repo example-owner/example-repo --body '<文面>'
```

文面:

> ref canoypa/agent-plugins#65
