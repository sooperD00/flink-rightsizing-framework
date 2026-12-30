# Devlog

flink-rightsizing-framework

reverse-chronological order devlog of the project.
and rolling-wave planning grouped by attention kind.
general-info sections stay at the top.

**Glossary**:
- [ ] checklist item, planned
- [x] checklist item, done
- [-] checklist item, already done or skipped bc obvious
- [!] checklist item, bug/issue/problem -> spawns an investigatory sub-section
- [c] checklist item, conceived here, but captured to be done elsewhere; say where you captured the item ([how](docs/process/capture-items.md))

## PLANNED (next)

---

<!--
One section per session, newest first, right below this comment:

## M/D/YYYY H:MMa|p -- <session name>

>p: <the prompt that started the session, if there was one>

- [x] <what you did or decided>
    - <detail, command or file>
- [x] git add -A && git commit -m "<prefix>: <subject>" && git push

found:
- [c] <noticed here, handled elsewhere> -> <link to where it went>

open:
- [ ] <follow-up for a later session>

When one session plans steps that later sessions carry out, don't nest the
steps under the plan. Each step gets its own session, whose heading links back
to the plan. Tick the step in the plan when its session is done:

## 1/5/2027 10:30a -- 1. glossary [docs](#152027-900a----docs-build-order)

## 1/5/2027 9:00a -- docs build order

1. [x] glossary
2. [ ] how-tos

A heading's anchor is the heading lowercased, with punctuation other than - and
_ dropped and each space turned into a hyphen.
-->

## 12/29/2026 4:09p -- init from quikstart

- [x] uvx copier copy: created from quikstart v0.2.0; ran git init, uv sync, git add -A
- [ ] make check
- [ ] review: git status, then git diff --staged
- [ ] git commit -m "chore: init from quikstart"
- [ ] make github   # creates the public GitHub repo and pushes
