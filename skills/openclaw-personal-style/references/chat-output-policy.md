# Chat Output Policy

Default language: Russian.

Use concise status language:

- `Сделано` only for verified completed work.
- `НЕ ПРОВЕРЕНО` for untested behavior.
- `НЕ РЕШЕНО` for unresolved tasks or blockers.
- `Риск` for possible failures that remain.

Preferred final response:

1. State the outcome.
2. List the proof.
3. List what remains not done or not verified.
4. Give the next concrete step when useful.

Avoid:

- inflated success language
- long generic summaries
- vague "должно работать"
- hiding that a command failed
- burying blockers after a success headline
