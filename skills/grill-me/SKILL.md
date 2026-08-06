---
name: grill-me
description: Use when the user explicitly invokes a relentless interview to sharpen a plan or design and decisions must survive context compaction or a later resume.
---

Run a `/grilling` session.

## Session Checkpoint

Before the first question, derive a short, stable, filesystem-safe topic slug
from the interview objective. Use the user's explicit topic when available.
Read or create the relative task-state file:

```text
state/tasks/<task_id>/grill_<topic-slug>_session.md
```

This uses the same project or task state root as `correction-capture`; do not
hard-code a user-home path or add a separate state-root resolver. If an active
checkpoint for the topic exists, read it and resume from its next question. Do
not overwrite a completed or different-topic session: choose a more specific
slug, or ask the user which session to resume when candidates are ambiguous.

Create the checkpoint before asking the first question. Keep it compact and
structured:

```markdown
# Grill Session: <topic>

Status: active | completed
Task: <task_id>
Updated: <timestamp>

## Shared Understanding
<current synthesis>

## Active Constraints
- <constraint>

## Decision Log
### Round <n>
Question: <question asked>
Recommendation: <recommended answer>
User answer: <verbatim or faithful concise answer>
Decision: <result and rationale>

## Open Questions
- <unresolved question or disagreement>

## Next Question
<the exact next question>
```

After every user answer, first use `/correction-capture` when it surfaces a
qualifying correction, drift, negative constraint, proven pitfall, or
architecture constraint. Then update the grill checkpoint with the resolved
round, current synthesis, unresolved items, and exact next question. Complete
both writes before asking the next question. If either required write fails,
surface the failure and pause the interview instead of relying on chat context.

On shared understanding, mark the checkpoint `completed` and record the final
agreed synthesis. On a later session, read this file first; do not re-ask
resolved questions merely because the chat context is missing.

Keep ordinary answers, design choices, and structured rounds in the grill
checkpoint, not `correction_journal.md`. Do not put detailed interview rounds
in `run_state.yaml`; it may hold only compact task status or a checkpoint
reference when the surrounding task state convention requires one. Do not store
the full chat transcript. Time pressure, an imminent compaction, or a desire to
ask the next question quickly never removes the checkpoint requirement.
