---
description: Record a person's approval of the brief (name, role, what it covers). Only a person can approve; this command never signs on their behalf
agent: build
---

Fill in the approval block of `analysis/$1/MODERNIZATION_BRIEF.md`. This records a decision a person makes. It is never inferred from the conversation, from a "looks fine", or from the brief being complete. If `$1` is empty, ask the person for the system name with the question tool and stop.

This command is the OpenCode alternative to the sign-off dialog of the Claude Code progress pane, which is not ported (see MODERNIZATION-OPENCODE.md). It changes only the approval block.

## 1 — Check the brief

- If `analysis/$1/MODERNIZATION_BRIEF.md` does not exist, stop and say: run `/modernize-brief $1` first.
- Read the approval block (`Approved by:` / `Approval covers:`). If it is already signed, say by whom and when, and ask with the question tool whether to replace that signature. Keep it unless the person says replace.

## 2 — Ask (question tool, one call)

Unless `$ARGUMENTS` already holds them after the system name, ask:

1. **Who approves?** Name and role, as the person wants them written. Free text.
2. **What does the approval cover?** Options: "Phase 1 only", "Full plan". The person may type another answer; if the answer is not one of these two, do not write it: ask again.

If the person answers "don't know", or leaves either question empty, stop. Write nothing.

## 3 — Confirm the exact text

Show the two lines you will write, with today's date in YYYY-MM-DD, for example:

```
Approved by: <name>, <role>  Date: <YYYY-MM-DD>
Approval covers: Phase 1 only
```

Ask the question tool once more: "Sign" or "Cancel". Write only on "Sign".

## 4 — Write

Replace the blanks of the approval block with those two lines and change nothing else in the file. Do not tick any checkbox in §7 (Open Questions) or any exit criterion: those are the approver's own boxes.

## 5 — Finish

Refresh the report: `python3 ".opencode/code-modernization/scripts/build_report.py" $1` (a convenience: if it fails or `python3` is missing, say so in one line and carry on).

Tell the person: the brief is signed for the stated coverage. Its next step is the Phase 1 command named in the brief (`/modernize-uplift`, `/modernize-transform` or `/modernize-reimagine`). If the brief is regenerated later, it must be signed again, because the approval covered the old text.
