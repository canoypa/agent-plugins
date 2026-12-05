# OpenAI（GPT、Codex）

OpenAI のモデルに読ませる指示を書く・直すとき、Codex での読み込まれ方を確かめるときに読む。前半は公式のページの一覧、後半はある時点でそのページから読み取ったことである。

## 公式のページ

ここにないページは、ページ一覧とブログから探す。

- ページ一覧
  - ChatGPT / Codex: https://learn.chatgpt.com/docs/llms.txt
  - OpenAI for developers（モデルごとのプロンプトガイド、skills や AGENTS.md の書き方の記事）: https://developers.openai.com/llms.txt
- ブログ
  - OpenAI for developers: https://developers.openai.com/blog
- 書き方
  - プロンプトの書き方: https://learn.chatgpt.com/docs/prompting
  - Rethinking skills and prompts（モデルの世代に合わせた skill と AGENTS.md の見直し）: https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra
- どこに置くと、いつ何が読まれるか（Codex）
  - Codex AGENTS.md（連結のされ方もある）: https://learn.chatgpt.com/docs/agent-configuration/agents-md
  - skills: https://learn.chatgpt.com/docs/build-skills
  - subagents: https://learn.chatgpt.com/docs/agent-configuration/subagents
  - rules: https://learn.chatgpt.com/docs/agent-configuration/rules
  - hooks: https://learn.chatgpt.com/docs/hooks
  - memories: https://learn.chatgpt.com/docs/customization/memories
  - plugins: https://learn.chatgpt.com/docs/plugins
  - config のレイヤー: https://learn.chatgpt.com/docs/config-file/config-advanced
- 症状から原因を探す、セッションを振り返る（Codex）
  - ログとセッションの記録: https://learn.chatgpt.com/docs/reference/troubleshooting

## 公式のページから読み取ったこと

括弧は、上の一覧にあるページの名前である。

### Codex での読み込まれ方

- Codex は指示ファイルをルートから順に連結し、後ろに来る、作業ディレクトリに近いファイルの指示が優先される。（Codex AGENTS.md）

### モデルの世代に合わせた見直し（ブログ記事 1 本からの読み取り）

次の 7 項目はすべて、特定の世代のモデルについて書かれたブログ記事「Rethinking skills and prompts」1 本から読み取ったことである。

- 以前は役に立った細かい手順の指定が、今のモデルでは妨げになることがある。（Rethinking skills and prompts）
- 最初の実装のあとで止まってレビューを待たせるような指示は、モデルを早く止まる側に引く。（Rethinking skills and prompts）
- 今のモデルが言われなくてもすること（テストの実行など）を指示に書くと、やりすぎの原因になる。（Rethinking skills and prompts）
- skill の description が広すぎると、関係のない場面でも読み込まれる。migration 用の skill の description に「データベースを扱うとき」と書くと、データベースに触れるたびに読み込まれる。（Rethinking skills and prompts）
- ほかの文書を読ませるなら、どの場面でどれを読むかを書く。編集のたびに読ませると、コンテキストを使い、作業が遅くなる。（Rethinking skills and prompts）
- repo に置いた指示は、ほかの人の、別のモデルを使うエージェントも読む。あるモデルに効く指示が、別のモデルを縛りすぎることがある。（Rethinking skills and prompts）
- 指示は定期的に見直し、まだ要るかを確かめる。新しいモデルが出たときは、見直す機会になる。（Rethinking skills and prompts）
