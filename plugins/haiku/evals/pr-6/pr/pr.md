feat: never-unsigned-commit プラグインを加える

## 概要

署名のないコミットの push を拒否する `never-unsigned-commit` プラグインを加える。

## 内容

- `git-hooks/pre-push`: push するコミットのうち、まだどのリモートにもなく、自分がコミッターのものに `gpgsig` ヘッダが無ければ push を拒否する
  - 鍵での検証（`%G?`）は使わない。署名者全員の鍵が必要で、無いと署名済みでも `N` になるため
- `hooks/guard`（PreToolUse）: `--no-gpg-sign`、`commit.gpgsign` の無効化と削除、`git push --no-verify`、`hook.never-unsigned-commit.*`、`hook.pre-push.enabled`、`GIT_CONFIG_GLOBAL=` を含む Bash コマンドを拒否する
- `skills/setup`（`disable-model-invocation`）: hook 本体を `~/.config/git/hooks/never-unsigned-commit/` にコピーし、`~/.gitconfig` の `hook.never-unsigned-commit` に config-based hooks として登録する。`--uninstall` で解除する
  - プラグインのキャッシュは更新のたびにパスが変わるので、固定のパスへコピーしてから登録する
- README、`plugin.json`、`.claude-plugin/plugin.json`（`../plugin.json` へのシンボリックリンク）、marketplace のエントリ

## 確認

- `scripts/validate.sh` が通る
- `GIT_CONFIG_GLOBAL` と `XDG_CONFIG_HOME` を一時ディレクトリに向けて setup を実行し、ローカルの bare リポジトリへの push で次を確かめた
  - 署名ありは通る。自分の署名なしは拒否され、署名し直すと通る
  - 他人がコミッターの署名なしは通る。本文にだけ `gpgsig` と書いた署名なしは拒否される
  - 複数の ref に同じコミットがあっても 1 回だけ表示される
- config-based hooks が、リポジトリ側で `core.hooksPath` を設定していても一緒に動くことを、試験用の hook で確かめた（git 2.55.0）
- guard に Bash の入力 JSON を渡し、拒否する操作と許可する操作を確かめた
- 未確認: Claude Code にプラグインとして読み込ませた状態での guard の動作

🤖 Generated with [Claude Code](https://claude.com/claude-code)

