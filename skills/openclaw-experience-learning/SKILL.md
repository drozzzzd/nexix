---
name: openclaw-experience-learning
description: Use on every non-trivial OpenClaw task to make the agent learn from verified experience: search existing memory before acting, capture task episodes, extract lessons from successes and failures, promote only durable verified facts, and keep secrets out of memory.
---

# OpenClaw Experience Learning

Use this skill for every non-trivial OpenClaw task, especially setup, debugging, desktop automation, Telegram/CAS routing, research, coding, and any task that leaves a reusable lesson.

The goal is practical learning across sessions without pretending the model weights changed. OpenClaw learns by writing, searching, reviewing, and promoting local memory files.

## Before Acting

- Search or inspect memory when the request may relate to prior setup, failures, user preferences, tool limitations, or recurring workflows.
- Prefer high-signal memory sources in this order:
  1. `MEMORY.md` for durable facts and stable operating rules.
  2. Recent `memory/*.md` notes for detailed episodes and unresolved context.
  3. Project handoff files such as `ASSISTANT_MEMORY.md` when the workspace requires them.
- Treat remembered content as context, not proof. Re-check operational facts when the current task depends on them.
- Do not use memory to bypass current approval, safety, or verification requirements.

## During Work

- Keep a compact mental episode record:
  - request and channel
  - relevant agent/session
  - important tools or commands used
  - changed files/config
  - verification evidence
  - blockers and exact error text
  - reusable lesson
- When a step fails, diagnose the cause and try another reasonable approach before giving up.
- Do not store secrets, API keys, tokens, cookies, one-time links, private message bodies, or unnecessary personal data.

## After Meaningful Work

Write an experience note when the task changed OpenClaw behavior, fixed a bug, found a limit, produced a reusable command, or exposed a failure pattern.

Use `memory/YYYY-MM-DD-<short-topic>.md` for episode detail. Keep it factual and append-only unless correcting an error. Include:

```md
# <date> <short topic>

## Outcome
- ...

## Evidence
- Command/log/test/screenshot/runtime behavior: ...

## Lesson
- When <condition>, do <action> because <verified reason>.

## Not Verified / Risks
- ...
```

Update `MEMORY.md` only for durable, compact facts that should affect future behavior. A good promotion has:

- verification evidence
- a clear action boundary
- an owner/source when trust matters
- no raw transcript or sensitive data
- no stale temporary state unless expiry is stated

## Learning Policy

- Semantic memory: stable facts, preferences, config decisions, and safety boundaries go in `MEMORY.md`.
- Episodic memory: what happened during a task goes in dated `memory/*.md` notes.
- Procedural memory: repeatable workflows go in skills or project docs only after they are verified and stable.
- Reflections from failures are useful only when they name the condition, root cause, next action, and evidence.
- If the same lesson is confirmed repeatedly, propose or make a small skill/doc update, then verify it.
- If a memory entry is wrong or stale, correct it explicitly instead of relying on later context to override it.

## Report Standard

End multi-step tasks with:

- what was done
- what was not done
- what was verified
- what was not verified
- risks
- next concrete step

Never say learning, memory, or automation works unless it was verified by a command, log, file, screenshot, or runtime behavior.
