# Commit messages

Prefixes name the engineering activity that took place, not the files that
changed.

1. Pick the prefix for what you did (table below).
2. Write the subject as `<prefix>: <what changed>`. For work on one feature,
   add its ID as the scope: `want(F001): ...`. Aim for 50 characters, never
   more than 72, and leave off the trailing period.
3. If the change needs explaining, leave a blank line after the subject, then
   write a body that says why, wrapped at 72 characters.
4. After committing, check the subject length:
   `git log -1 --format=%s | awk '{ print length }'`. Too long? Fix it with
   `git commit --amend` before you push.

| Prefix | Activity | Commit when... |
|---|---|---|
| `discover:` | Discover a project idea or user need. | You can articulate the opportunity. |
| `want:` | Identify a feature. | Its intended outcome and scope are recorded. |
| `design:` | Model, explore and make decisions. | You understand the behavior sufficiently to specify it. |
| `formulate:` | Formalize behavioral scenarios. | The Gherkin accurately expresses the intended behavior. |
| `test:` | Implement executable verification. | A meaningful test establishes a missing behavior. |
| `feat:` | Implement behavior. | The corresponding test passes. |
| `refactor:` | Improve implementation structure. | Existing behavioral tests still pass. |
| `verify:` | Close the feature. | Acceptance criteria pass and the roadmap is updated. |
| `methodology:` | Draft or update the methodology. | You want to use this methodology on the next turn of this kind. |
| `fix:` | Correct broken behavior. | A test that reproduces the bug now passes. |
| `chore:` | Tooling, config and housekeeping; no behavior change. | The change is done and the repo still works. |
| `learn:` | Capture a learning note in `docs/learn/`. | You'd want it the next time this comes up. |

- Template: [docs/templates/commit-message.txt](../templates/commit-message.txt).
  To have git pre-fill it in your editor, run this once per clone:
  `git config commit.template docs/templates/commit-message.txt`
- Why 50 and 72: [docs/learn/commit-messages.md](../learn/commit-messages.md)
