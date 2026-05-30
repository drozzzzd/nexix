---
name: openclaw-screen-watch
description: Use this skill when implementing, debugging, reviewing, or extending OpenClaw's persistent screen observation, privacy gate, workflow learning, teach mode, or screen automation draft features. Do not use it for unrelated UI work.
---

# OpenClaw Screen Watch Skill

When working on this feature:

1. Preserve explicit consent, visible indicator, fast pause, local-first storage, and no raw screenshot persistence by default.
2. Run privacy/redaction tests before modifying observer, summarizer, or storage code.
3. Do not add global keylogging.
4. Do not allow high-risk actions without confirmation.
5. Use mock capture providers in tests.
6. Keep platform-specific capture behind adapters and prefer `desktop.window-text` with `desktop.window-list` as a metadata-only fallback.
7. Do not use `desktop.analyze-screen` in the persistent loop until the bridge supports no-persist screenshots or guaranteed cleanup.
