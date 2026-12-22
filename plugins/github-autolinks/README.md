# github-autolinks

Shows what GitHub turns into links in commit messages, issues, and pull requests, before the text is posted.

## What it does

- When you commit, a global Git `commit-msg` hook warns about mentions (`@user`), references (`#123`, `owner/repo#123`, issue and pull request URLs), and closing keywords (`closes #123`) in the message. The commit still goes through.
- When Claude Code posts text to an issue or pull request with `gh` or a GitHub MCP tool, a `PreToolUse` hook stops the call once and shows the agent the text as GitHub renders it, with every link marked. The agent repeats the call to post the text as is, or edits it first. This catches links it did not intend, and links it meant to create but that GitHub will not create.

To render the text, the hook sends it to GitHub's [Markdown API](https://docs.github.com/en/rest/markdown/markdown#render-a-markdown-document) before Claude Code asks for permission to post. This includes the contents of a file passed with `--body-file`. Nothing is published at that point.

## Setup

```text
/github-autolinks:setup
```

This copies the `commit-msg` hook to `~/.config/git/hooks/github-autolinks/` and registers it in `~/.gitconfig` as `hook.github-autolinks`, so it runs in every repository alongside the repository's own hooks. Run the setup once per machine, and again after updating the plugin. `/github-autolinks:setup --uninstall` removes the hook.

The `PreToolUse` hook needs no setup. It works once the plugin is enabled.

Requires Git with support for config-based hooks (`hook.<name>.command`) and Perl. The `PreToolUse` hook also uses `gh` or `curl`.

## Limitations

- The `commit-msg` hook detects links with patterns, not GitHub itself, so it can miss links that GitHub creates or flag text that GitHub ignores.
- Titles are not checked.
- MCP tools are checked only if the server's name contains `github`.
- Text posted outside Claude Code, such as from the GitHub web interface, is not checked.
