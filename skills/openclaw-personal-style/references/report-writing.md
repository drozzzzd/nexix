# Report Writing

Use reports for multi-step setup, audits, debugging, config changes, and handoffs.

Keep reports factual:

- Say exactly what changed.
- Cite command outputs or logs by summary, not by dumping secrets.
- Separate verified facts from assumptions.
- Include failed commands when they matter.
- Include the next safe command only if the task is blocked.

Avoid:

- marketing tone
- "should work" without a test
- hiding partial failure
- copying tokens, cookies, private URLs, auth headers, or one-time links

Minimal report shape:

```text
# <title>

## What changed

## Verified

## Not done / not verified

## Risks

## Next step
```
