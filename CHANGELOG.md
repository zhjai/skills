# Changelog

Each entry pins the upstream commit every skill was copied from. This repo is a
**snapshot**, not a live mirror — upstream changes land here only when explicitly synced,
so you can test a skill set before adopting it.

## 2026-09-29

Added the `deliberative-analysis` companion from Agent Arena so the collection includes
both skills in that repository. Added the `deepwiki` skill from `seflless/deepwiki`; it
uses DeepWiki's public MCP service, while the skill and CLI client remain community
maintained. The copied skill pins its runtime examples to CLI 0.1.8; `npx` still fetches
that package from npm when a command runs. Each skill directory carries its own copied
files; both added directories also carry their upstream MIT license.

The `deepwiki` copy is based on `seflless/deepwiki@3ba9117` with local changes to pin the
CLI examples to `@0.1.8`, remove a duplicated trigger, and state the runtime prerequisites
and public-service privacy boundary.

| Skill | Version/source revision | Source | Commit |
|---|---|---|---|
| `deliberative-analysis` | 0.1.2 | [agent-arena](https://github.com/zhjai/agent-arena) | `f31c2a9` |
| `deepwiki` | skill unversioned; CLI 0.1.8 | [seflless/deepwiki](https://github.com/seflless/deepwiki) | `3ba9117` |

## 2026-08-05

Initial collection. Skills are copied as real files, not symlinked to sibling checkouts.

An earlier draft symlinked into `../../agent-lessonbook/...`. Those links resolved only on
the machine that created them: a `git clone` preserved the link but not its target, so
every skill was a dangling path and nothing installed. Copying is what makes
`npx skills add` work at all — verified by cloning into a clean directory.

| Skill | Version | Source | Commit |
|---|---|---|---|
| `agent-arena` | 0.2.6 | [agent-arena](https://github.com/zhjai/agent-arena) | `f31c2a9` |
| `lesson-propose` | 0.6.1 | [agent-lessonbook](https://github.com/zhjai/agent-lessonbook) | `a0507aa` |
| `resume-context` | 0.5.0 | [agent-lessonbook](https://github.com/zhjai/agent-lessonbook) | `41b23a5` |
| `correction-capture` | 0.3.1 | [agent-lessonbook](https://github.com/zhjai/agent-lessonbook) | `41b23a5` |
| `grill-me` | — | [agent-lessonbook](https://github.com/zhjai/agent-lessonbook) | `41b23a5` |
| `experiment-grill-feishu` | — | [experiment-grill-feishu](https://github.com/zhjai/experiment-grill-feishu) | `d2e0357` |

Bundled files travel with their skill, because `npx skills add` copies the whole skill
directory and nothing outside it: `lesson-propose/scripts/` (the `lessonbook` CLI,
`init.sh` scaffolder, templates) and `grill-me/agents/`.

### Syncing an upstream change

```bash
cp -r ../agent-lessonbook/skills/lesson-propose skills/
find skills -name __pycache__ -prune -exec rm -rf {} +
```

Then update the row above with the new version and commit, so the table never claims a
version this repo does not actually contain.
