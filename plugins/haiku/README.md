# haiku

Adds a "haiku" to every review you submit. 🦀

## What it does

When your agent posts a pull request review for you, it adds a haiku about the change to the end of the review:

```markdown
LGTM

<!-- haiku_footer_start -->
**Haiku**
<sub>🦀 整形とLintも型も鰯雲</sub>
<!-- haiku_footer_end -->
```

The haiku is about the change, never about the people, and never mocks, blames, or criticizes anyone.

## How it works

After your agent runs `gh pr review`, or a `gh api` request to a pull request's reviews, the plugin asks the agent to write a haiku about the pull request and add it with `append-haiku`.

`append-haiku` adds the haiku only as plain text on one line, without mentions, links, or Markdown, because it is posted in your name and may echo text that anyone can write into a pull request. It adds the haiku only to your own submitted review, within 10 minutes after you submit it, if the review has a body and no haiku yet.

Requires `gh` and Perl.
