# 🪙 Bounty Scout — a self-improving bounty-triage agent on Hermes

> Built for the [DEV.to Hermes Agent Challenge](https://dev.to/challenges/hermes-agent-2026-05-15).

**Bounty Scout** is a small agent that does one job well: find funded open-source
bounties that are actually worth working on, and get *better at judging them every
time it runs*. It's built on [Nous Research's open-source **Hermes Agent**](https://github.com/NousResearch/hermes-agent)
with an [OpenRouter](https://openrouter.ai) model backend.

The interesting part isn't the scouting — it's that **Hermes writes its own skill**.
Give it the job once and it authors a reusable `bounty-triage` skill from the
experience; run it again and it *reuses and refines* that skill. That closed
learning loop is Hermes's signature, and this project is a tight demonstration of it.

## What it does

1. **Scouts** GitHub for open funded-bounty issues (`gh search issues --label bounty`).
2. **Triages** each against a 7-axis rubric (funded? AI-allowed? tractable scope?
   not saturated? stack fit? payout reachable? $/effort?) with hard **VETOs** for
   anti-AI gates — because in 2026 plenty of bounties explicitly reject AI work, and
   chasing those just burns time and reputation.
3. **Ranks** a top-5 shortlist with a `pursue / maybe / avoid` verdict per bounty.
4. **Writes itself a skill** (`bounty-triage`) capturing the method.
5. **On the next run, reuses + improves that skill** — e.g. it tightened its own
   dollar-amount parsing between run 1 and run 2 (see `SKILL.bounty-triage.md`).

## The self-improving loop (the demo)

| Run | What happened |
|-----|---------------|
| **Run 1** | Scouted + triaged 20 bounties, wrote `shortlist.md`, and **authored the `bounty-triage` skill** from scratch. |
| **Run 2** | **Loaded its own skill**, scored fresh bounties, appended new finds, then **edited the skill** — improving the `$`-amount parsing it found brittle. |

`demo-run-2.txt` is the raw transcript of run 2; `SKILL.bounty-triage.md` is the
skill Hermes wrote (and then revised) — not hand-written by me.

## Run it yourself

```bash
# prereqs: uv, gh (authenticated), and OPENROUTER_API_KEY in your env
./scout.sh
```

The script installs Hermes into an isolated venv, points it at OpenRouter, and runs
both passes. Total inference cost for the demo: **~$0.25** on `google/gemini-2.5-flash`.

## What's in here

```
scout.sh                  reproducible runner (install → configure → run 1 → run 2)
prompts/scout.txt         the run-1 task prompt
prompts/scout-run2.txt    the run-2 task prompt (reuse + improve the skill)
rubric.md                 the human-authored seed rubric
SKILL.bounty-triage.md    the skill HERMES wrote (and improved on run 2)
shortlist.md              ranked output of a real run
demo-run-2.txt            raw transcript of run 2 (skill reuse + self-improvement)
```

## How it uses Hermes Agent's capabilities

- **Terminal tool** — runs `gh` to pull live bounty data.
- **Skill creation + self-improvement** — the whole point: Hermes authors and then
  refines the `bounty-triage` skill across runs.
- **Autonomous multi-step execution** (`--yolo`) — fetch → triage → write file →
  author/refine skill, unattended.
- **OpenRouter backend** — any model; this demo uses `google/gemini-2.5-flash`.

## Honest notes

- The triage reasoning is solid-but-templated on a cheap fast model; a stronger
  model sharpens the verdicts. The architecture is the contribution, not SOTA judgment.
- Scouting is GitHub-label-based, which catches a lot but not every funded platform.
- This is a focused demo, not a production bounty-hunter.

Part of [money_maker](https://github.com/emaadshamsi/money_maker), an experiment in
legitimate, AI-driven income — where "find work an AI can actually win" is a real
sub-problem. Bounty Scout is the agent that answers it.
