# Commit messages: the 50/72 rule

The common standard for the first line (subject) of a git commit message is
50 characters as a soft target and 72 as the hard maximum, often called the
50/72 rule ([cbea.ms](https://cbea.ms/git-commit/),
[dev.to](https://dev.to/noelworden/improving-your-commit-message-with-the-50-72-rule-3g79)).

## Why these limits exist

- **50 characters (soft limit).** Derived from Linux kernel commit
  conventions, this length keeps summaries concise and readable in terminal
  output like `git log --oneline`. GitHub's web editor also shows a gentle
  warning once you pass 50 characters.
  ([source](https://blog.ssanj.net/posts/2015-10-22-git-commit-message-format.html))
- **72 characters (hard limit).** `git log` indents commit messages by 4
  spaces, so staying under 72 leaves a matching 4-space margin in an
  80-column terminal. GitHub also truncates any subject longer than 72
  characters with an ellipsis.
  ([source](https://github.com/orgs/community/discussions/12450))

## Quick formatting rules

- **Separate with a blank line.** Leave an empty second line before the body
  so git and hosting platforms parse the summary properly.
  ([source](https://cbea.ms/git-commit/))
- **Wrap the body at 72 characters**, for consistent terminal readability.
  ([source](https://dev.to/noelworden/improving-your-commit-message-with-the-50-72-rule-3g79))
- **Skip trailing periods** on the subject, to save space.
  ([source](https://cbea.ms/git-commit/))

## Related

The `prefix(scope): subject` shape comes from
[Conventional Commits](https://www.conventionalcommits.org/). The spec allows
types beyond `feat` and `fix`, so our activity prefixes fit it, but tools that
expect the usual set (changelog generators, commitlint's default config) would
need configuring.
