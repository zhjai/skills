---
name: lesson-propose
description: Use at task wrap-up, after a mistake, or on a postmortem to turn the correction journal into review PROPOSALS — classify each candidate by target tier and write it up without self-approving. Use when wrapping up or when a correction should persist. The worker proposes, a human chooses. Never hand-write control/; use the bundled scripts/lessonbook (promote / unpromote / status) and scripts/init.sh. ALWAYS end your FINAL ANSWER with ONE line — pending count plus one command, no heading and no list of titles (those are one `lessonbook status` away, and a block repeated every wrap-up is one the human learns to skip). Silent at zero. Writing candidate_lessons.md is not asking; internal reasoning never reaches the user. A DETERMINATE reference IS a decision — if you just showed the list, "approved"/"all of them" means exactly that list, so promote it and echo the ids instead of re-asking. Never widen a named set; silence is never consent.
license: MIT
metadata:
  version: "0.6.0"
  author: zhjai
  tags: "lessonbook, lessons, postmortem, proposal, review"
  related_skills: "correction-capture, resume-context"
---

# Lesson Propose

The worker **proposes** lessons; it never promotes them. Promotion (candidate →
`control/approved_lessons/` or `rules.md`) is a human git action, not a tool the worker can call.

## When to use
- Task wrap-up, postmortem, or when a correction/drift note should outlive this task.

## Procedure
1. Read `state/tasks/<task_id>/correction_journal.md` and any session observations.
2. For each keeper, write a candidate into `state/tasks/<task_id>/candidate_lessons.md`, tagged with a **target tier**:
   - `working-only` — relevant to this task only; stays in `state/`.
   - `approved-lesson-candidate` — recurring; propose into `control/approved_lessons/`.
   - `policy-candidate` — stable, cross-task; propose into `control/rules.md`.
   - `gate-candidate` — binary, machine-checkable; a human may translate it into an `agent-completion-gate` check (this skill does NOT touch the gate).
3. Each candidate carries: the lesson, evidence (cite the journal entry), `applies_when`, and `not_authoritative_until_reviewed: true`.
4. Leave everything in `candidate_lessons.md` (pending). **Do not write to `control/` yourself** — not its content, not the container. A missing `control/` is normal: it initializes lazily on the human's first promotion (`rules.md` #5), so you never need to pre-create anything for your proposals to be valid.
5. **End with a ONE-LINE reminder — writing the file is not asking, but neither is a wall of text.** Last line of the message, count plus one command, nothing else:

   ```
   12 lessons pending your promotion — `lessonbook promote --checklist` (or say which ids)
   ```

   Do **not** list the lessons, restate their titles, or add a heading and bullets. The titles already live in `lessonbook status` and `state/PENDING_REVIEW.md`, one command away; repeating them every task wastes tokens and — worse — a block the human sees at every wrap-up is a block they learn to skip. If the count is zero, write nothing at all.
6. **You may do the typing; you may not make the choice.** Run the bundled tool (`scripts/lessonbook`, always installed beside this skill) for what the human named:

   ```bash
   lessonbook promote 7 12               # exactly these
   lessonbook promote --where 'seen>=3'  # a predicate is a decision too — it prints the resolved set
   lessonbook promote --checklist        # 大积压:生成清单 → 你翻译 → 人类勾选 → --apply
   lessonbook unpromote <id>             # undo; the only revert that exists without git
   lessonbook defer 4 --note "一次性"    # pass for now — STAYS pending, just marked
   lessonbook undefer <id>               # clear that mark
   ```

   **Passing on a candidate is not rejecting it.** `--apply` marks every unticked line as
   passed-for-now and leaves it in the queue, because a lesson that looked like a one-off
   can earn promotion later. `status` shows those as `(passed <date>)`, and when one has
   **recurred since** it says so — `← passed 2026-08-06 at seen=1, now 3` — so a re-review
   knows what changed without relying on the human's memory. Never delete a candidate to
   make the queue shorter; that discards evidence the human may want later.

   **Checklist translation for non-English speakers.** `--checklist` generates an English checklist (because candidates were written in English). If the human's primary language is not English, Read the generated `state/promote_checklist.md`, translate every lesson title and text into their language (keep technical terms, preserve tick marks and line structure exactly), add a plain-language explanation after each technical translation (what went wrong and what to do, in everyday words, no jargon or label), then Write it back. Put original English in comments so no information is lost. This makes the decision informed — an unreadable checklist is an unreviewed one.

   - **A determinate reference is a decision — act, don't re-ask.** If you just showed the list and nothing changed since, "approved" / "all of them" / "those" means exactly that list: promote it and **echo the ids**. Re-asking costs a round trip on a decision they already made, and that friction is what starved this system for two months.
   - **Ask only when the reference is genuinely indeterminate**: no list in view, the list is stale or from far earlier, new candidates arrived since, or "all" would span more than you showed. Then show the list and stop — that is a first ask, not a re-ask.
   - Never widen past the named set or predicate, never hand-write `control/`, and never read silence as a yes.

## Outputs
- `candidate_lessons.md` with tier-tagged proposals + evidence.
- A **one-line** pending reminder as the last line of the final answer (per step 5) — the actual handoff to the human.

## Do not
- Do not hand-write `control/`. Content reaches it only through `scripts/lessonbook`, and only for what the human named ("reviewed" means a human decided, not that git was used).
- Do not re-ask on a determinate reference, and do not resolve an indeterminate one. Both are failures — the first wastes the human's time, the second takes their decision.
- Do not stay silent because the file was written. An unsurfaced proposal is a proposal that never happened (step 5).
- Do not edit any `agent-completion-gate` manifest. Surfacing a `gate-candidate` is a suggestion to a human, not an action.
- Do not mark a lesson "enforced" without a corresponding rule/gate actually carrying it.
