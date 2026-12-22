# github-autolinks

GitHub turns parts of the text you post into links. `@name` notifies someone, `#123` leaves a reference on that issue's timeline, and `closes #123` closes it on merge. A commit hash next to the wrong character stays plain text.

This plugin shows your coding agent which parts become links before it posts, and warns about links in commit messages.

## Issues and pull requests

When the agent posts with `gh` or a GitHub MCP tool, the plugin stops the call once and shows which parts of the text GitHub will turn into links. The agent then edits the text, or repeats the call to post it as is.

This works in Claude Code as soon as the plugin is enabled. It has not been tested in other agents that support the same hook format. It needs Perl, and `gh` or `curl`.

- The text is sent to GitHub's [Markdown API](https://docs.github.com/en/rest/markdown/markdown#render-a-markdown-document) before you are asked to allow the post. That includes any file passed with `--body-file`. It is not published.
- Titles are not checked, and neither are MCP servers without `github` in their name.

## Commit messages

A Git hook prints a warning when a commit message contains mentions, references, or closing keywords. The commit still goes through, so fix the message before you push. The hook covers every repository on your machine, whichever agent makes the commit, or if you make it yourself.

To install it, run this once per machine, and again after updating the plugin:

```text
/github-autolinks:setup
```

It adds a `commit-msg` hook to `~/.gitconfig` and runs alongside each repository's own hooks. It needs Perl and a Git version that supports config-based hooks (`hook.<name>.command`). To remove it, run `/github-autolinks:setup --uninstall`.

The warning is based on patterns, so it can miss a link or flag text that GitHub ignores. It does not tell you when a commit hash will stay plain text.
