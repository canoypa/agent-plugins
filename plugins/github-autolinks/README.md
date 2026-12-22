# github-autolinks

GitHub turns parts of the text you post into links. `@name` notifies someone, `#123` leaves a reference on that issue's timeline, and `closes #123` closes it on merge. A commit hash next to the wrong character stays plain text.

This plugin lets Claude Code see those links before it posts, and warns you about them when you commit.

## Issues and pull requests

When Claude posts with `gh` or a GitHub MCP tool, the plugin stops the call once and shows Claude how GitHub renders the text:

```text
Same cause as [[#8 -> https://github.com/canoypa/agent-plugins/pull/8]]. Fixed in `cc423a5`.
```

Here Claude can see that `#8` is a link and that the commit is not. It then edits the text, or repeats the call to post it as is.

This works as soon as the plugin is enabled. It needs Perl, and `gh` or `curl`.

- The text is sent to GitHub's [Markdown API](https://docs.github.com/en/rest/markdown/markdown#render-a-markdown-document) before you are asked to allow the post. That includes any file passed with `--body-file`. It is not published.
- Titles are not checked, and neither are MCP servers without `github` in their name.

## Commit messages

A Git hook prints a warning when a commit message contains mentions, references, or closing keywords. The commit still goes through. It covers every repository on your machine, including commits you make outside Claude Code.

To install it, run this once per machine, and again after updating the plugin:

```text
/github-autolinks:setup
```

It adds a `commit-msg` hook to `~/.gitconfig` and runs alongside each repository's own hooks. It needs Perl and a Git version that supports config-based hooks (`hook.<name>.command`). To remove it, run `/github-autolinks:setup --uninstall`.

The warning is based on patterns, so it can miss a link or flag text that GitHub ignores.
