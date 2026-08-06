---
name: resume-context
description: Use at the start or resume of any task (especially long or multi-session tasks) to load the lessonbook before acting — read the read-only control rules and approved lessons plus the task's working state, and surface the active constraints for this run. Use when starting/resuming work, picking up a long task, or when continuity across sessions matters. Do not use for one-shot factual lookups with no prior state. FIRST run `lessonbook status` (bundled at ../lesson-propose/scripts/) and report the pending count + the one command in your opening summary — session start is the primary notification slot because context is low and the human is present, unlike task end where a notice competes with a long report. If control/ is missing, run the bundled init.sh to create the empty container (deterministic cp, grants zero authority, promotes nothing); never hand-write it, and never let its absence be a reason to stay quiet — that silence is how a real project accumulated 52 unseen candidates over two months.
license: MIT
metadata:
  version: "0.5.0"
  author: zhjai
  tags: "lessonbook, resume, context, active-constraints, long-task, continuity"
  related_skills: "correction-capture, lesson-propose"
---

# Resume Context

## When to use
- Starting or resuming a task that has prior state, rules, or lessons.
- Long / multi-session / multi-stage work where chat context is unreliable.

## Procedure
0. **Surface the pending queue first — this is the primary notification slot.** Run the bundled tool (it lives beside this skill, so it is always present):

   ```bash
   python3 <skill-dir>/../lesson-propose/scripts/lessonbook status   # exit 1 == something is pending
   ```

   Report the count and the one command in your opening summary. Session start is the reliable slot: context is low and the human is present by definition — unlike task end, where a notice competes with a long report. If `control/` does not exist, run `sh <skill-dir>/../lesson-propose/scripts/init.sh` to create the empty container (`cp` of a shipped template; grants zero authority, promotes nothing) — then continue. Never hand-write the container, and never treat its absence as a reason to stay quiet: an absent container plus a candidate backlog is exactly how a real project accumulated 52 unseen candidates over two months.
1. Read `control/rules.md` if it exists (read-only authority — you must obey, cannot edit).
2. Read `control/approved_lessons/index.yaml` if it exists; pull the lessons relevant to this task by their summaries (load full lesson files only as needed — progressive disclosure).
3. Read the task's `state/tasks/<task_id>/run_state.yaml` (working memory — what was believed/done so far; **not** ground truth) and its `correction_journal.md` if present.
4. Produce an **active_constraints** list (from rules + relevant approved lessons + any journal entries from earlier in this task) and a short **relevant_lessons** summary.
5. If `state/lessonbook/inbox.md` (`$LESSONBOOK_INBOX`) has `UNREVIEWED` placeholders left by a `PreCompact` hook, surface them — they may hold a correction from before a compaction. Hand them to `correction-capture` to triage.
6. Any unmet precondition or open question → record it in `state/tasks/<task_id>/run_state.yaml` (do not silently proceed past it).

## Outputs
- Updated `run_state.yaml` (resume marker, active_constraints).
- A short "active constraints + relevant lessons" summary for this session.

## Do not
- Do not treat `run_state.yaml` as proof a condition is met — it records belief, not verified state.
- Do not write to `control/` at all — not its content, not the container. If a rule seems wrong, file a `candidate_lessons` proposal; do not change authority yourself.
- Do not go quiet about a backlog just because `control/` is missing. An absent container is the *reason* to speak up, not an excuse to skip step 0.
