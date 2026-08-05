# Skills for Project Execution

My curated collection of agent skills for executing complex projects - memory management, review orchestration, planning, and async decision-making.

## Installation

```bash
npx skills add zhjai/skills
```

Pick the skills you want from the list below.

## Included Skills

### Memory & Learning
From [agent-lessonbook](https://github.com/zhjai/agent-lessonbook):
- **lesson-propose** — Turn correction journals into reviewed lessons with promotion workflow
- **correction-capture** — Capture user corrections and drift during tasks  
- **resume-context** — Load project rules, approved lessons, and task state
- **grill-me** — Relentless interview to sharpen plans with durable session state

### Code Review
From [agent-arena](https://github.com/zhjai/agent-arena):
- **agent-arena** — Orchestrate adversarial code review with multiple agents

### Experiment Planning
From [experiment-grill-feishu](https://github.com/zhjai/experiment-grill-feishu):
- **experiment-grill-feishu** — Async experiment decision-making with Feishu integration

## Usage

After installation, invoke skills directly:
- `/lesson-propose` — Generate candidate lessons at task wrap-up
- `/correction-capture` — Record a correction or drift lesson
- `/resume-context` — Load context at task start
- `/grill-me` — Start an interview session
- `/agent-arena` — Launch adversarial review

## License

MIT
