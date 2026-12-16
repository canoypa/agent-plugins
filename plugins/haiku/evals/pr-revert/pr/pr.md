revert: 昨日の never-meaningless-branch-name の変更を戻す

昨日入れた #70 で、pre-push フックの正規表現を書き間違え、どのブランチ名でも push が拒否されるようになっていました。半日だれも push できなかったので、まず #70 をそのまま戻します。直した版は別の PR で出し直します。

## 確かめたこと

- `feat/haiku-without-claude-cli` を push でき、`claude/abc123` は拒否される
