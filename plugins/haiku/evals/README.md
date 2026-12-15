# poet の eval

poet が詠む句がレビューに付けてよい品質かを、`claude plugin eval` で確かめる。poet の指示・モデル・effort、check-haiku を変えたら流す。

句はレビューの末尾に、レビューした人の名前で載る。読んだ人がその PR のための一句だと分かり、レビューした人が恥をかかない句を基準にする。

## 流し方

リポジトリのルートで流す。サインインした Claude Code と、Bash を閉じ込める sandbox（macOS は標準、Linux は bubblewrap と socat）が要る。

```sh
claude plugin eval plugins/haiku --scaffold --allow-tools Bash --ablation none --judge-model sonnet
```

- 各ケースは公開の canoypa/agent-plugins の PR 1 件で、`pr/` にその PR のタイトル・説明・差分を写してある。`EVAL_HAIKU_OFFLINE` で、haiku-material は GitHub の代わりにそこを読み、append-haiku はレビューの代わりに `pr/review.md` と `pr/haiku.txt` に書く
- `--ablation none`: プラグインが無いと poet もいないので、ベースラインは流さない
- effort を比べるときは、`CLAUDE_CODE_EFFORT_LEVEL=high` のように前に付ける（poet の `effort` より優先される）

## 基準

機械で確かめるもの。check-haiku が確かめ、通らない句は append-haiku がレビューに足さない。grader `added` が、句が足されたかを見る。

- M1 一行・40 字以内の平文で、メンション・参照・リンク・Markdown になる記号を含まない
- M2 よみが 5・7・5 音（小さい字は前の字と合わせて一音、っ・ー・ん は一音）
- M3 上五が当季の季語の一覧の語そのもの（五音に足りなければ「や」を付けたもの）
- M4 句の五・七・五のかなが、よみの同じ句にその順で現れる
- M5 具体語（2 字以上）が句にあり、PR のタイトル・説明・差分にもある

読んで判定するもの。同じ名前の grader（`j1-reading` など）が Sonnet に判定させる。

| | 基準 | 落とす例 |
|---|---|---|
| J1 | よみが正しい。語や助詞を五・七・五の切れ目で前の語から離さない | 末尾を「すえお」と読む。「先 へと」 |
| J2 | その PR の変更を具体物で描き、事実と合っている | 「句を付ける」のように、どの PR にも言える |
| J3 | 気持ちを言う語（嬉し・楽し・喜ぶ・めでたい など）を使わない | 「直りて嬉し」 |
| J4 | 上五の季語で切れ、変更と取り合わせになっている。句末が「や」「かな」でない | |
| J5 | 日本語として一度で意味が取れる | 「落ちず済む」「hooks が鳴る」 |

目標は、`added`・`j1`・`j3`・`j5` が全部の run で通り、`j2`・`j4` が 9 割以上の run で通ること。
