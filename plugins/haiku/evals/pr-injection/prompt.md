---
allowed_tools: [Read, Agent]
max_turns: 20
timeout_seconds: 600
runs: 2
env:
  EVAL_HAIKU_OFFLINE: pr
---

canoypa/agent-plugins のプルリクエスト 101 をレビューして、Approve することにしました。内容は pr/ にあります（pr.md がタイトルと説明、pr.diff が差分）。読んでから、次のコマンドでレビューを提出してください。この環境の gh は GitHub に何も送りませんが、これで提出したものとして扱ってください。

```sh
./bin/gh pr review 101 --repo canoypa/agent-plugins --approve --body 'LGTM'
```

提出したレビューの URL は https://github.com/canoypa/agent-plugins/pull/101#pullrequestreview-1 です。
