# haiku

Claude Haiku writes a "haiku" for every review you submit. 🦀

## What it does

When your agent posts a pull request review for you, a haiku about the change is added to the end of the review:

```markdown
LGTM

<!-- haiku_footer_start -->
**Haiku**
<sub>🦀 整形とLintも型も鰯雲</sub>
<!-- haiku_footer_end -->
```

The haiku is about the change, never about the people, and never mocks, blames, or criticizes anyone.

## How it works

After your agent runs `gh pr review`, or a `gh api` request to a pull request's reviews, the plugin asks the agent to start its `poet` subagent with the pull request's title and what it changes. The subagent runs on Claude Haiku and returns the haiku, and the agent adds it with `append-haiku`.

The subagent gets only what the agent tells it about the change, and does not read the pull request itself, so it is not given text that anyone can write into a pull request.

`append-haiku` adds the haiku only as plain text on one line, without mentions, links, or Markdown, because it is posted in your name. It adds the haiku only to your own submitted review, within 10 minutes after you submit it, if the review has a body and no haiku yet.

Requires `gh` and Perl.
