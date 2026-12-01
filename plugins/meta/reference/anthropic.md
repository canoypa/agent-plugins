# Claude（Anthropic）

Claude に読ませる指示を書く・直すとき、Claude Code での読み込まれ方を確かめるときに読む。前半は公式のページの一覧、後半はそのページから読み取ったことである。ページは更新され、勧められる書き方はモデルの世代でも変わるので、後半の文を案や診断の根拠にするときは、括弧のページを開いて今の記述で確かめ、そのページを根拠として示す。

## 公式のページ

ここにないページは、ページ一覧とブログから探す。

- ページ一覧
  - Claude Code: https://code.claude.com/docs/llms.txt
  - Claude Platform（プロンプティング、モデル別ガイド、Agent Skills）: https://platform.claude.com/llms.txt
- ブログ
  - Anthropic Engineering: https://www.anthropic.com/engineering
  - Claude（製品の記事）: https://claude.com/resources/articles
  - Claude（開発者向け）: https://claude.dev/
- 書き方
  - Prompting best practices（モデルごとのガイドへのリンクもある）: https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices
  - Skill authoring best practices（skill を書く前に評価を用意する手順もある）: https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
  - Claude Code best practices（CLAUDE.md の書き方と機能の使い分け）: https://code.claude.com/docs/en/best-practices
  - Context engineering: https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
  - Steering Claude Code（CLAUDE.md・skills・hooks・subagents の使い分け）: https://claude.com/resources/articles/steering-claude-code-skills-hooks-rules-subagents-and-more
- どこに置くと、いつ何が読まれるか（Claude Code）
  - Memory（CLAUDE.md・rules・auto memory、CLAUDE.md 同士の矛盾）: https://code.claude.com/docs/en/memory
  - Skills（評価と使用状況もある）: https://code.claude.com/docs/en/skills
  - Subagents: https://code.claude.com/docs/en/sub-agents
  - hooks（指示ファイルが読み込まれたことを記録する InstructionsLoaded もある）: https://code.claude.com/docs/en/hooks
  - Hooks guide: https://code.claude.com/docs/en/hooks-guide
  - Output styles: https://code.claude.com/docs/en/output-styles
  - plugins（構文チェックもある）: https://code.claude.com/docs/en/plugins-reference
  - Context window（セッション中のコンテキストの構成と compaction）: https://code.claude.com/docs/en/context-window
- 複数の指示がどう組み合わさるか（Claude Code）
  - 機能ごとの重なり方: https://code.claude.com/docs/en/features-overview
  - settings の優先順位: https://code.claude.com/docs/en/settings
- 症状から原因を探す、読み込まれた指示を確かめる（Claude Code）
  - 症状と原因の対応表、原因を絞り込む進め方: https://code.claude.com/docs/en/debug-your-config
  - 確認用のコマンド（複数セッションを分析する /insights もある）: https://code.claude.com/docs/en/commands
- 試す、評価する、振り返る（Claude Code）
  - skill が使われるか、出力が期待どおりかの評価: https://code.claude.com/docs/en/plugin-evals
  - セッションの保存とエクスポート: https://code.claude.com/docs/en/sessions

## 公式のページから読み取ったこと

括弧は、上の一覧にあるページの名前である。

### 指示が判断になるまで

- 指示ファイルの中身はコンテキストとして渡されるもので、強制される設定ではない。曖昧な指示や矛盾した指示は、守られないことがある。（Memory）
- 指示がコンテキストに入るかどうかは、ファイルの大きさ、設定での除外、subagent に渡るかで変わる。パスを指定した rules やサブディレクトリの指示ファイルは、compaction のあと、該当するファイルにもう一度触れるまで戻らない。（Memory、Context window、Subagents）
- skill は、普段は name と description だけがコンテキストに入り、本文は使われるときに読まれる。description に依頼で使われる言葉が無ければ選ばれず、範囲が広すぎれば関係のない場面でも選ばれる。（Skills、Skill authoring best practices）
- ユーザーの指示とプロジェクトの指示が矛盾すると、どちらに従うかは決まらない。（Memory）
- 指示に理由や背景を添えると、モデルはその説明から一般化する。（Prompting best practices）
- 手順を細かく決めた指示や、条件ごとの動きを書き込んだ指示は壊れやすい。一般的な指示のほうがよい結果になることが多い。（Prompting best practices、Context engineering）

### 何を書くか

- 完了を確かめられるもの（実行すると合否が返るテストやコマンド）を渡すと、エージェントは人が見ていなくても進められる。そのコマンドは、指示ファイルに書く価値が高い。（Claude Code best practices）
- 取り戻しにくい操作や、共有のものに影響する操作の前に確認させることは勧められている。（Prompting best practices）
- 制約には、その理由を添える。（Prompting best practices、Steering Claude Code）
- リポジトリを読んでも分からないこと（会議で決めたこと、人の頭の中にある手順）を書く。（Claude Code best practices）
- しないことではなく、することを書く。（Prompting best practices）
- 今のモデルは普通の言い方の一行に従う。強調を重ねると、その規則を当てはめすぎる。（Claude Code best practices、Prompting best practices）
- 例は、出力の形式・調子・構成をそろえる手段として、最も確実なものの一つである。例外の場合を並べるより、多様で代表的な例を選ぶ。（Prompting best practices、Context engineering）
- 手順を決めて書くのが合うのは、壊れやすく間違えやすい操作、一貫性が大事な処理、決まった順番を守る必要がある処理である。（Skill authoring best practices）
- プロンプトが分かりやすいかは、文脈を持たない新入りの優秀な同僚に見せて、迷わず従えるかで確かめられる。（Prompting best practices）

### Claude Code の仕組みが何をするか

| 仕組み | 働き | 拠ったページ |
|---|---|---|
| 常に読み込まれる指示ファイル（CLAUDE.md など） | どの行も、関係のない作業でも注意とコンテキストを使う。長いほど守られにくくなる | Claude Code best practices、Memory |
| パスを指定した rules、サブディレクトリの指示ファイル | 該当するファイルを読む・書く・編集するときに入る | Memory |
| skill | 普段は description だけが入り、本文は使われるときに読まれる | Skills |
| hooks、deny ルール | クライアントが決まった時点で実行し、モデルが何を決めたかにかかわらず毎回適用する。設定はコンテキストの外にある。モデルの判断を使う種類の hook もある | Claude Code best practices、Hooks guide、Steering Claude Code |
| subagent | 新しい独立したコンテキストで始まり、親の会話の履歴は見えない。CLAUDE.md を読まずに始まる種類がある | Subagents |
| memory | セッションをまたいで知識を運ぶ。コンテキストとして扱われ、強制はされない | Memory |
| output style | セッションのすべての応答の役割・調子・形式を決める | Output styles |

### 指示を足すことの費用

- 今のモデルが言われなくてもすることを指示に書くと、やりすぎの原因になる。（Prompting best practices、Claude Code best practices）
- 依頼は控えめに読まれる。「提案して」と頼むと、実装せずに提案を返すことがある。（Claude Code best practices、Prompting best practices）
- 使われにくさを補うための強い言い方は、新しいモデルでは使われすぎの原因になる。（Prompting best practices）
- 例外の場合を並べ立てることは勧められていない。強調しても守られない行は、ファイルが長くて埋もれているか、例外のない規則で hook に置くものかである。同じ間違いが 2 回起きたら書き足す、という勧めもある。（Context engineering、Claude Code best practices、Memory）
- 指示は定期的に見直し、古くなったもの、矛盾するもの、もう要らないものを消す。モデルの弱さを補うために書かれた指示は、モデルが追いつくと要らなくなる。（Memory、Claude Code best practices、Context engineering）
- 書き足すほかに、手順や、コードの一部にだけ関わる内容を、skill やパスを指定した rules へ移す直し方がある。（Memory）
