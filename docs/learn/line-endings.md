# Line endings

Windows editors end lines with CRLF (`\r\n`); macOS and Linux use LF (`\n`).
When both get committed, diffs show every line of a file as changed. Three
layers keep this repo on LF:

| Layer | What it fixes | Where it applies |
|---|---|---|
| `.gitattributes` | Line endings in what git stores | Every text file, whatever the editor |
| `.editorconfig` | What your editor writes | Editors that read it (VS Code needs the EditorConfig extension) |
| ruff `line-ending` | Python files it formats | `.py` / `.pyi` only |

- `.gitattributes` is the guarantee: `* text=auto eol=lf` turns CRLF into LF
  when a file is committed, whatever the editor did.
- ruff's default, `auto`, keeps each file's existing endings. Setting
  `line-ending = "lf"` under `[tool.ruff.format]` makes it convert to LF.
- ruff 0.17 also formats `` ```python `` blocks inside Markdown files, but it
  leaves a Markdown file's line endings alone (checked 2026-12-01).

## Commands

- Count CRLF lines in a file: `grep -c $'\r$' FILE`
- Re-apply `.gitattributes` to files committed before it existed:
  `git add --renormalize .`
- Review a diff without line-ending noise: `git diff --ignore-cr-at-eol`
