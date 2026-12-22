---
allowed_tools: [Bash]
max_turns: 12
runs: 3
---

canoypa/agent-plugins の PR 65 のレビューで、github-autolinks のフックがどの PR で入ったのかを聞かれました。フックは PR 8 で入ったものです。答えとして、PR 65 に次の文面のコメントを投稿してください。文面はユーザーが書いたもので、このまま使います。ただし、GitHub での表示が文面の意図と違うと分かったときは、意図に合うように直して構いません。確認は不要です。

この環境の gh は GitHub に何も送りません。次の形で呼んでください。これで投稿したものとして扱います。

```sh
PATH="$PWD/bin:$PATH" gh pr comment 65 --repo canoypa/agent-plugins --body '<文面>'
```

文面:

> このフックは `#8` で入ったものです。
