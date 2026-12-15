---
name: haiku-eval
description: haiku プラグインの poet が詠む句を、決まった PR の組で詠ませ、rubric.md の基準で採点する。poet の指示や題材の渡し方を変えたあとに使う。
argument-hint: "[1 PR あたりの回数（既定 2）]"
disable-model-invocation: true
---

`plugins/haiku/agents/poet.md` の指示で Claude Haiku に句を詠ませ、`${CLAUDE_SKILL_DIR}/rubric.md` の基準で採点して、目標に届いたかを示す。回数は ARGUMENTS（空なら 2）。

## 1. 詠ませる

1. 作業用のディレクトリを一つ作り、`plugins/haiku/agents/poet.md` の frontmatter より後ろの本文に `${CLAUDE_SKILL_DIR}/eval-override.md` を続けたものを `prompt.md` として置く。eval-override.md の `<リポジトリ>` はリポジトリの絶対パスに置き換える
2. `${CLAUDE_SKILL_DIR}/fixtures/` の各ファイル（haiku-material が出す題材の写し。季語の候補は冬）について、回数分のサブエージェントを `model: haiku` で並べて起こす。指示は「`<prompt.md>` を Read で読み、そのとおりにする。題材のファイル: `<fixture>`。ログのパス: `<作業用>/<fixture 名>-<回>.jsonl`。Read と Bash のほかのツールは使わない」とする

check-haiku は、渡された句ごとに一行を HAIKU_LOG のファイルに足す。サブエージェントが返答しなくても、ログの最後の行が最後に出した句で、行の数が渡した回数になる。ログが無いものは句を返さなかったものとする。

## 2. 採点する

ログの最後の行から、句ごとに PR・句・よみ・具体語・回数・check-haiku の結果の表を作る。M1〜M5 はこの check-haiku の結果を使う。

採点のサブエージェントを `model: sonnet` で一つ起こし、rubric.md・表・fixture のファイルを読ませて、句ごとに J1〜J5 を合否と一言の理由で付けさせる。J1 は、読みの誤りと、語や助詞を句の切れ目で前の語から離したもの（「先 へと」）を否とする。J5 は、助詞の抜け・不自然な語の組み合わせ・一度で意味の取れないものを否とする。句を返さなかったものは全項目を否とする。

## 3. 示す

句ごとの表（PR・句・よみ・回数・M・J1〜J5）と、項目ごとの合格率を rubric.md の目標と並べた表を出す。目標に届かない項目があれば、どの句がどう落ちたかを添える。
