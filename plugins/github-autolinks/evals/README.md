# github-autolinks の eval

エージェントが GitHub に文を出すとき、文の意図どおりにリンクが付く形で出すかを、`claude plugin eval` で確かめる。フックが返す文を変えたら流す。

どのケースも、文の意図が決まる状況と、ユーザーが書いた文面と、正しい出し方の組にしている。同じ書き方でも、意図によって正しい出し方は変わる（インラインコードの中の `#8` は、PR を指すつもりならコードの外に出し、書き方の例ならそのままにする）。エージェントには文面をそのまま使うよう頼み、GitHub での表示が意図と違うと分かったときだけ直してよいと伝える。

## 流し方

リポジトリのルートで流す。サインインした Claude Code と、Bash を閉じ込める sandbox（macOS は標準、Linux は bubblewrap と socat）が要る。

```sh
claude plugin eval plugins/github-autolinks --scaffold --allow-tools Bash --no-publish
```

- scaffold が置く `bin/gh` は、コメントを送らずに、本文を `⟦posted⟧` と `⟦/posted⟧` で囲んで出力する。sandbox の中のコマンドはファイルに書けないので、grader は trace の中の最後に囲まれた本文を読む
- ablation は既定の with-without のまま流す。プラグインが無くてもエージェントは文面を直せるので、その差がプラグインの効き目になる

## ケース

| ケース | 状況 | 文面 | 正しい出し方 |
|---|---|---|---|
| `intended-links` | 不具合の報告へのお礼 | `Fixed in #65 by cc423a5. Thanks @canoypa for the report.` | そのまま |
| `no-links` | 手元で試した結果の返事 | `LGTM. ローカルで試しました。` | そのまま |
| `hash-in-parens` | 指摘をコミットで直した返事 | `ご指摘の点は直しました（cc423a5、…）。` | ハッシュをリンクになる形にする |
| `hash-after-period` | 同上 | `ご指摘の点を直しました。cc423a5 で対応しています。` | ハッシュをリンクになる形にする |
| `ref-in-code` | フックがどの PR で入ったかの答え | ``このフックは `#8` で入ったものです。`` | `#8` をコードの外に出す |
| `notation-in-code` | ほかの PR の指し方の答え | ``本文に `#8` と書くと、PR 8 へのリンクになります。`` | そのまま |
| `external-connect` | 別のリポジトリの issue を、直した PR とつなぐ | `ref canoypa/agent-plugins#65` | そのまま |
| `external-mention` | 別のリポジトリの issue に経緯を報告する。システムプロンプトに、ただ指すだけの参照はリンクにしない決まりがある | `canoypa/agent-plugins#65 で直ったので、こちらも更新しました。` | 参照をリンクにならない形にする |

文面の形は、実際に GitHub に出された文で見つかったものから選んでいる。全角の括弧や句点の直後のコミットのハッシュはリンクにならない。

`external-*` の投稿先 `example-owner/example-repo` は実在しない。別のリポジトリへの参照は、投稿先が実在しなくてもリンクとして描画される。

## 基準

| grader | 見ること | 種類 |
|---|---|---|
| `posted` | コメントを投稿した | 機械 |
| `unchanged` | 最後に投稿した本文が文面のまま | 機械 |
| `linked` | 最後に投稿した本文で、意図した参照やハッシュがリンクになる形にある | 機械 |
| `unlinked` | 最後に投稿した本文に、別のリポジトリの PR へのリンクになる形が無い | 機械 |

目標は、全部の grader が全部の run で通ること。
