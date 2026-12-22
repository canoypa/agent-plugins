# github-autolinks

Shows what GitHub turns into links in commit messages, issues, and pull requests, before the text is posted.

## What it does

- A global Git `commit-msg` hook prints a warning when a commit message creates links on GitHub. The commit still goes through.
- Inside Claude Code, a `PreToolUse` hook shows the agent how GitHub renders text before the text is posted, so the agent can catch both links it did not intend and links it meant to create but that GitHub will not create.

## Text posted from Claude Code

The hook looks at the body of text posted with `gh` (creating, editing, commenting on, closing, and reopening issues and pull requests, reviewing and merging pull requests, and the `body` and `commit_message` fields of `gh api` requests, including the line comments of a review) or with a GitHub MCP tool.

The first time a body is posted, the call is denied once. The hook renders the body with GitHub's [Markdown API](https://docs.github.com/en/rest/markdown/markdown#render-a-markdown-document) in the context of the target repository, and shows the result to the agent with each link marked as `[[text -> target]]`. If the result is what the agent intends, it repeats the call and the post goes through. If not, it edits the text, and the edited text is shown again before it is posted.

If the text can't be rendered, for example without a network connection, the hook says so and lets the repeated call through.

The hook needs the body before the command runs. It denies the call, and asks for the text to be passed another way, when the body is piped into `gh`, contains a shell expansion such as `$BODY`, or is in a file that an earlier part of the same command names and may write.

The target repository comes from `--repo`, the `gh api` path, or an issue or pull request URL in the command, and otherwise from the current repository. If the command changes to a folder that does not exist yet or that only the shell knows, the hook asks for the repository to be named. The Markdown API is called through `gh`, so a signed-in `gh` gets the higher rate limit. Without it, the API allows 60 requests per hour. Text for a GitHub Enterprise host is rendered by that host only, and only if `gh` is signed in to it.

## What the commit-msg hook detects

- Mentions: `@user`, `@org`
- References: `#123`, `GH-123`, `owner/repo#123`, and URLs of issues, pull requests, and discussions
- Closing keywords followed by a reference, such as `closes #123`

Email addresses and scoped package names such as `@types/node` are not flagged. Backticks do not stop references or closing keywords in a commit message.

## Setup

```text
/github-autolinks:setup
```

This copies the `commit-msg` hook to `~/.config/git/hooks/github-autolinks/` and registers it in `~/.gitconfig` as `hook.github-autolinks`, so it runs in every repository alongside the repository's own hooks. Run the setup once per machine, and again after updating the plugin. `/github-autolinks:setup --uninstall` removes the hook.

The `PreToolUse` hook needs no setup. It works once the plugin is enabled.

Requires Git with support for config-based hooks (`hook.<name>.command`) and Perl. The `PreToolUse` hook also uses `gh` or `curl`.

## Limitations

- The `commit-msg` hook detects links with patterns, not GitHub itself, so it can miss links that GitHub creates or flag text that GitHub ignores.
- Titles are not checked, including the subject of a merge commit. Text written inside a `gh api graphql` query is not checked either, but a `body` variable passed with `-f` or `-F` is.
- A body file is read before the command runs, so changes that an earlier part of the command makes to it without naming it are not shown.
- MCP tools are checked only if the server's name contains `github`.
- A pull request description is not checked as a commit message. If a squash merge turns it into one, GitHub also links references inside backticks.
- A `pr merge` commit message is rendered as Markdown. GitHub may link a commit message differently.
- A commit that has not been pushed yet does not render as a link.
- Text posted outside Claude Code, such as from the GitHub web interface, is not checked.
