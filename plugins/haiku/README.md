# haiku

Claude Haiku writes a "haiku" for every review you submit. 🦀

## What it does

When your agent posts a pull request review for you, a haiku about the change is added to the end of the review:

```markdown
LGTM

<!-- haiku_footer_start -->
**Haiku**
<sub>🦀 整形と Lint も型も鰯雲</sub>
<!-- haiku_footer_end -->
```

Claude Haiku writes the haiku from the pull request's title, description, and diff. It uses a seasonal word that matches today's date.

## How it works

When your agent runs a shell command that mentions `review`, the plugin tells the agent how to add a haiku. If the command submitted a review, the agent starts the plugin's `poet` subagent with the review's URL. The subagent runs on Claude Haiku in the background. It reads the pull request and adds the haiku to the review through the GitHub REST API.

The subagent reads text that anyone can write into a pull request, so the plugin lets it run only its two scripts, `haiku-material` and `append-haiku`, and blocks any other command.

Any command that submits a review works, such as `gh pr review`, `gh api`, or a `gh` extension.

Only your own review gets a haiku, and only within 10 minutes after you submit it.

Requires `gh` and Perl.
