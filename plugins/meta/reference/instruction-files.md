# 指示ファイルと判断の関係: 公式のページの読みと、そこに書かれていない見方

指示ファイル（CLAUDE.md、AGENTS.md、SKILL.md、rules、hooks、サブエージェントなど）がエージェントの判断にどう効くかを、下の公式ドキュメントとブログから読み取って並べた。各項目の末尾の括弧が、拠ったページである。ページは更新され、勧められる書き方はモデルの世代でも変わるので、ここの文を案や診断に使うときは、括弧のページを開いて今の記述で確かめ、そのページを根拠として示す。公式のページに書かれていなかった見方は、末尾の節に分けてある。

置き場所、読み込まれる条件、サイズの上限、frontmatter の項目といった仕様は、[sources.md](sources.md) から公式のページで確かめる。

## 拠ったページ

- Memory: https://code.claude.com/docs/en/memory
- Claude Code best practices: https://code.claude.com/docs/en/best-practices
- Skills: https://code.claude.com/docs/en/skills
- Subagents: https://code.claude.com/docs/en/sub-agents
- Context window: https://code.claude.com/docs/en/context-window
- Hooks guide: https://code.claude.com/docs/en/hooks-guide
- Output styles: https://code.claude.com/docs/en/output-styles
- Prompting best practices: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
- Skill authoring best practices: https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
- Context engineering: https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
- Steering Claude Code: https://claude.com/resources/articles/steering-claude-code-skills-hooks-rules-subagents-and-more
- Codex AGENTS.md: https://learn.chatgpt.com/docs/agent-configuration/agents-md
- Rethinking skills and prompts: https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra
- Copilot custom instructions: https://docs.github.com/en/copilot/concepts/prompting/response-customization

## 指示が判断になるまで

- 指示ファイルの中身はコンテキストとして渡されるもので、強制される設定ではない。曖昧な指示や矛盾した指示は、守られないことがある。（Memory）
- 指示がコンテキストに入るかどうかは、ファイルの大きさ、設定での除外、subagent に渡るかで変わる。パスを指定した rules やサブディレクトリの指示ファイルは、compaction のあと、該当するファイルにもう一度触れるまで戻らない。（Memory、Context window、Subagents）
- skill は、普段は name と description だけがコンテキストに入り、本文は使われるときに読まれる。description に依頼で使われる言葉が無ければ選ばれず、範囲が広すぎれば関係のない場面でも選ばれる。migration 用の skill の description に「データベースを扱うとき」と書くと、データベースに触れるたびに読み込まれる。（Skills、Skill authoring best practices、Rethinking skills and prompts）
- 多くのクライアントは、当てはまる指示ファイルを、優先順位を決めずに合わせて渡す。ユーザーの指示とプロジェクトの指示が矛盾すると、どちらに従うかは決まらない。連結して、後ろに来る指示が優先されるクライアントもある。（Copilot custom instructions、Memory、Codex AGENTS.md）
- 指示に理由や背景を添えると、モデルはその説明から一般化する。（Prompting best practices）
- 手順を細かく決めた指示や、条件ごとの動きを書き込んだ指示は壊れやすい。一般的な指示のほうがよい結果になることが多く、以前は役に立った細かい指定が、今のモデルでは妨げになることがある。（Prompting best practices、Context engineering、Rethinking skills and prompts）

## 何を書くか

- 完了を確かめられるもの（実行すると合否が返るテストやコマンド）を渡すと、エージェントは人が見ていなくても進められる。そのコマンドは、指示ファイルに書く価値が高い。（Claude Code best practices）
- 最初の実装のあとで止まってレビューを待たせるような指示は、モデルを早く止まる側に引く（OpenAI が自社のモデルについて書いている）。取り戻しにくい操作や、共有のものに影響する操作の前に確認させることは勧められている。（Rethinking skills and prompts、Prompting best practices）
- 制約には、その理由を添える。（Prompting best practices、Steering Claude Code）
- リポジトリを読んでも分からないこと（会議で決めたこと、人の頭の中にある手順）を書く。（Claude Code best practices）
- しないことではなく、することを書く。（Prompting best practices）
- 今のモデルは普通の言い方の一行に従う。強調を重ねると、その規則を当てはめすぎる。（Claude Code best practices、Prompting best practices）
- ほかの文書を読ませるなら、どの場面でどれを読むかを書く。編集のたびに読ませると、コンテキストを使い、作業が遅くなる。（Rethinking skills and prompts）
- 例は、出力の形式・調子・構成をそろえる手段として、最も確実なものの一つである。例外の場合を並べるより、多様で代表的な例を選ぶ。（Prompting best practices、Context engineering）
- 手順を決めて書くのが合うのは、壊れやすく間違えやすい操作、一貫性が大事な処理、決まった順番を守る必要がある処理である。（Skill authoring best practices）
- プロンプトが分かりやすいかは、文脈を持たない新入りの優秀な同僚に見せて、迷わず従えるかで確かめられる。（Prompting best practices）

## 仕組みが何をするか

Claude Code のページに拠る。仕組みがあるかどうかも、優先のされ方も、クライアントによって違う（Copilot custom instructions）。

| 仕組み | 働き | 拠ったページ |
|---|---|---|
| 常に読み込まれる指示ファイル（CLAUDE.md など） | どの行も、関係のない作業でも注意とコンテキストを使う。長いほど守られにくくなる | Claude Code best practices、Memory |
| パスを指定した rules、サブディレクトリの指示ファイル | 該当するファイルを読む・書く・編集するときに入る | Memory |
| skill | 普段は description だけが入り、本文は使われるときに読まれる | Skills |
| hooks、deny ルール | クライアントが決まった時点で実行し、モデルが何を決めたかにかかわらず毎回適用する。設定はコンテキストの外にある。モデルの判断を使う種類の hook もある | Claude Code best practices、Hooks guide、Steering Claude Code |
| subagent | 新しい独立したコンテキストで始まり、親の会話の履歴は見えない。CLAUDE.md を読まずに始まる種類がある | Subagents |
| memory | セッションをまたいで知識を運ぶ。コンテキストとして扱われ、強制はされない | Memory |
| output style | セッションのすべての応答の役割・調子・形式を決める | Output styles |

## 指示を足すことの費用

- 今のモデルが言われなくてもすることを指示に書くと、やりすぎの原因になる。（Prompting best practices、Claude Code best practices、Rethinking skills and prompts）
- 依頼は控えめに読まれる。「提案して」と頼むと、実装せずに提案を返すことがある。（Claude Code best practices、Prompting best practices）
- repo に置いた指示は、ほかの人の、別のモデルを使うエージェントも読む。あるモデルに効く指示が、別のモデルを縛りすぎることがある。使われにくさを補うための強い言い方は、新しいモデルでは使われすぎの原因になる。（Rethinking skills and prompts、Prompting best practices）
- 例外の場合を並べ立てることは勧められていない。強調しても守られない行は、ファイルが長くて埋もれているか、例外のない規則で hook に置くものかである。同じ間違いが 2 回起きたら書き足す、という勧めもある。（Context engineering、Claude Code best practices、Memory）
- 指示は定期的に見直し、古くなったもの、矛盾するもの、もう要らないものを消す。モデルの弱さを補うために書かれた指示は、モデルが追いつくと要らなくなる。（Memory、Claude Code best practices、Rethinking skills and prompts、Context engineering）
- 書き足すほかに、手順や、コードの一部にだけ関わる内容を、skill やパスを指定した rules へ移す直し方がある。（Memory）

## 上のページに書かれていない見方

次は、上のページを探しても書かれていなかった見方である。根拠として示せるページが無いので、当てはまるかは実際にエージェントを動かして確かめる。

- エージェントの行動は、コンテキストにある指示と、モデルの既定の振る舞いと、目の前の状況を合わせたものから決まる。一つのファイルの文面だけでは決まらない。
- 理由を添えない規則は、書き手が思いついた場面にしか当てはまらない。手順は想定していない状況でもそのまま実行され、条件と行動の対応を並べた指示は、並べた条件の外で何を良しとするかを伝えない。
- やり方を細かく書きたくなるのは、たいてい完了の条件がはっきりしていないときである。
- 制約が多いほど、ぶつかったときの優先が要る。
- 状況をどう捉えるか、何を良しとするかという考え方は、判断の材料になる。例からは、どう判断するかは伝わりにくい。
- 手順にも、なぜその順番なのかを添えると、想定外の状況で外してよいかを判断できる。
- 強調を多用すると、どれが本当に大事なのか区別がつかなくなる。「〜しない」は、本当に避けなければならないことのためにとっておく。
- 受けたフィードバックは、何かの理由の一例であることが多い。その理由がすでに書いてあるなら、足りないのは文ではない。
- コマンドを実行する hook と deny ルールは、決まった操作を実行するか止めるだけで、エージェントがそうしようとした判断そのものは変えない。
