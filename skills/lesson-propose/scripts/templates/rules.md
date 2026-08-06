# Agent Rules (read-only authority)

> Maintained by the human owner. The worker agent **must obey these and cannot rewrite them**.
> Project-specific rules go in `control/rules.local.md` (yours, optional) — not in this file,
> so nothing here reads as an invitation for an agent to fill in.
>
> **"Reviewed" means a human decided** — not that git was used. A promotion command you ran,
> an editor, or a commit all satisfy it equally. The invariant is *who chooses*, never *who typed*.

## Memory discipline

1. Long-task key decisions, completion conditions, and user-stated long-lived requirements must be **externalized to persistent files**, never left only in chat history.
2. On resume, read this file, the relevant `approved_lessons/`, and the task's `state/tasks/<id>/run_state.yaml` before continuing.
3. `state/` (`run_state`, `correction_journal`, `candidate_lessons`) is **working memory, not a source of truth**. It records what the agent believes, not what the system has verified.
4. A newly discovered long-lived constraint goes into `candidate_lessons.md` as **pending**. The worker may propose promotion but **must not treat it as an approved rule** until a human promotes it.

## Authority

5. **The human chooses what becomes authority. The worker may do the typing.**
   - **A determinate reference is a decision.** If the worker just showed a candidate list and nothing has changed since, "approved" / "all of them" / "those" means exactly that list: promote it and **echo the ids promoted**. Do not re-ask — the human already read it, and a needless round-trip is what starved this system.
   - **A predicate is a decision too.** "Promote everything seen 3+ times" is a choice; resolving it is arithmetic. Resolve it, **show the resolved ids and count**, then promote. Never widen past the named set or predicate.
   - **Ask only when the reference is genuinely indeterminate** — no list is in view, the list is stale or from far earlier, new candidates arrived since, or "all" would span more than was shown. Then show the list and stop. That is a first ask, not a re-ask.
   - **Silence is never consent.** No time-window auto-approval, no "promoting unless you object." The human's non-reading is the failure this system already had; it must never be read as a yes.
6. **`control/` content is written by the promotion tool, not by hand.** It writes the lesson file and the index entry together, stamped with who decided and when. This is provenance and atomicity, not permission: with no git there is no other history, and a half-written promotion is worse than none. The worker never edits an approved lesson's meaning afterward.
7. **Promotion may add, never weaken.** A promotion must not delete or relax an existing rule, lower a threshold, or edit an enforcement source (e.g. a completion gate's manifest or protected inventory). Those are not reachable by lesson promotion at all — bring them to the human as an explicit diff to approve. Show it; never silently refuse.
8. **Speak up in the right slot, in one line.** Pending candidates are surfaced at **session start** (primary — low context, human present) and as a **single closing line** (count + one command) in any task that produced new ones. Never a heading, a bullet list, or repeated lesson titles: those live in `lessonbook status` and `state/PENDING_REVIEW.md`, and a block reprinted every wrap-up is one the human learns to skip. Silent at zero. An unsurfaced proposal is a proposal that never happened — but an over-long one is noise, and noise is unread.
