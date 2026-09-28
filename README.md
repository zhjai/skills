# Skills for Project Execution

Curated agent skills for project work: reviewed memory, plan sharpening, code and design
review, public-repository documentation, and async decisions for when you are away.

Every skill here is a **copy**, pinned to an upstream commit in [CHANGELOG.md](CHANGELOG.md).
Nothing updates behind your back — sync when you choose to.

## Install

```bash
npx skills add zhjai/skills
```

The installer lets you **pick which skills to take** and which agents to install them on
(Claude Code, Codex, others) — it is not all-or-nothing. It copies each entire skill
directory, so bundled tools travel with it: `lesson-propose` ships a `lessonbook` CLI and a
scaffolder, `grill-me` ships an agent policy.

One skill only:

```bash
npx skills add zhjai/skills --skill lesson-propose
```

## Skills

### Reviewed memory — [agent-lessonbook](https://github.com/zhjai/agent-lessonbook)

These three are **one loop**, and each is weaker alone:

| Skill | When | What it does |
|---|---|---|
| `resume-context` | task start / resume | Loads rules, approved lessons, task state; surfaces active constraints and anything awaiting your review |
| `correction-capture` | mid-task | You correct the agent, or a check exposes drift → recorded with evidence |
| `lesson-propose` | wrap-up | Turns the journal into *candidate* lessons; **proposes, never promotes** |

The loop: `resume-context` reads → `correction-capture` records → `lesson-propose` proposes
→ **you** promote. The worker cannot grant its own notes authority; promotion is your call,
made with the bundled `lessonbook` CLI (`status` / `promote` / `unpromote`).

Install all three for the loop. Only `lesson-propose` gives you proposals with nothing
feeding them; only `resume-context` gives you a reader with nothing to read.

### Plan sharpening

| Skill | What it does |
|---|---|
| `grill-me` | A relentless interview that hardens a plan or design. Checkpoints to disk, so it survives context compaction and resumes instead of re-asking |

Uses the same `state/` root as `correction-capture`, so it composes with the memory loop —
but works standalone.

### Adversarial review — [agent-arena](https://github.com/zhjai/agent-arena)

| Skill | What it does |
|---|---|
| `deliberative-analysis` | Reframes a design decision, expands beyond obvious options, and identifies evidence that would change the recommendation |
| `agent-arena` | Independent heterogeneous agents answer first, debate second; evidence over consensus, dissent preserved |

Use `deliberative-analysis` to decide how to frame a difficult choice; use `agent-arena`
when independent reviewers or evidence checking will help. Arena wants a second agent of a
different family (Codex ↔ Claude Code, or an alternative backend). With only one available
it degrades to solo red-team and says so.

### Public repository docs — [DeepWiki client](https://github.com/seflless/deepwiki)

| Skill | What it does |
|---|---|
| `deepwiki` | Reads the table of contents and documentation for a public GitHub repository, or asks a question across repositories |

The copied skill is maintained by [seflless](https://github.com/seflless/deepwiki) and its
CLI 0.1.8 uses the public DeepWiki MCP service at [`mcp.deepwiki.com`](https://mcp.deepwiki.com/mcp).
It is a community client, not a skill published by CognitionAI. Each command fetches the
version-pinned CLI from npm at run time, so this skill also needs Node.js, `npx`, and npm
registry access.

### Async decisions — [experiment-grill-feishu](https://github.com/zhjai/experiment-grill-feishu)

| Skill | What it does |
|---|---|
| `experiment-grill-feishu` | A long run hits a decision only you can make, but you are away: routes the question, waits, then falls back to a provisional path or `agent-arena` instead of blocking or guessing |

Needs a transport configured (agent harness, Feishu CLI, or webhook) — see its
[setup docs](https://github.com/zhjai/experiment-grill-feishu).

## Prerequisites

- The memory loop and `grill-me` write under `state/` in your project — run them from a
  project root, not `$HOME`.
- `lesson-propose`'s CLI needs `python3`.
- `agent-arena` earns its keep only when a second agent CLI is callable.
- `deepwiki` needs Node.js with `npx`, npm registry access, and a public GitHub repository
  supported by DeepWiki. Its `ask` command sends the question to the public service; do not
  include private code or secrets.
- No vector store, no graph DB, no backend. Plain files that diff and review like code.

## License

MIT
