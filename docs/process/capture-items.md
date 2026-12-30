# Capture an item

Ideas turn up mid-session, in a `found:` or `open:` list, and nobody rereads
old sessions. Capturing moves an item to where its work will happen, and the
`[c]` left behind says where it went.

1. Pick the destination: the place you'll be looking when the work happens.
   - A step in a plan, such as a build order, when the item belongs to that
     step.
   - `## PLANNED (next)` at the top of the devlog, under the group that fits.
   - A doc, when writing it down is the whole job (a note in `docs/learn/`).
2. Add the item there as a `[ ]` that makes sense on its own. If the reasons
   are back in the original session, end it with a link back.
3. Mark the original `[c]` and end its line with `->` and a link to the
   destination: a heading anchor in the devlog, or a file path. Anchors only
   reach headings, so name the step too: `-> step 7 in [bootstrap](#...)`.

From then on the destination holds the status: tick it there, not at the
`[c]`.

Example: step 5 noticed that `template/` repeats the kit's config files, and
step 7 (CI) is where a drift check would run.

```text
## 12/1/2026 4:22p -- 5. Template v0
found:
- [c] template/ repeats the kit's config files -> step 7 in [bootstrap](#1212026-200p----bootstrap-build-order)

## 12/1/2026 2:00p -- bootstrap build order
7. [ ] CI: GitHub Actions runs make check.
    - [ ] drift check: template/'s Makefile and pyproject.toml vs the kit's
```

To get a heading's anchor, lowercase it, drop punctuation other than `-` and
`_`, and turn each space into `-`: `12/1/2026 2:00p -- bootstrap build order`
becomes `#1212026-200p----bootstrap-build-order`. In VS Code, typing `](#`
lists the file's headings to pick from.
