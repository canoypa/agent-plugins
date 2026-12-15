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

Claude Haiku writes the haiku from the pull request's title, description, and diff. It uses a seasonal word that matches today's date.

## How it works

After your agent runs `gh pr review`, or a `gh api` request that creates or submits a review, the plugin finds your latest review on that pull request through the GitHub REST API. If the review is submitted, recent, and has no haiku yet, the plugin tells the agent to start its `poet` subagent with the review's URL. The subagent runs on Claude Haiku in the background. It reads the pull request and adds the haiku to the review through the GitHub REST API.

Before the haiku is added, `check-haiku` checks it: plain text on one line, a 5-7-5 reading in kana that lines up with the haiku, a seasonal word for today as the first phrase, and a word that appears in the pull request. A haiku that fails is sent back to the subagent to rewrite.

The subagent reads text that anyone can write into a pull request, so the plugin lets it run only its two scripts, `haiku-material` and `append-haiku`, and blocks any other command.

Only your own review gets a haiku, only if it was submitted after the command started, and only within 10 minutes. The haiku is written inside the session, so a review submitted just before the session ends may get none.

Requires `gh` and Perl.
