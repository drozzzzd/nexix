# Verification Checklist

Use the smallest check that proves the requested outcome.

For file or config changes:

- inspect the created or changed files
- validate JSON/YAML/TOML when possible
- run the relevant CLI status/info command
- keep a backup before editing live OpenClaw config

For runtime behavior:

- run a smoke test
- record the model/provider/tool actually used when relevant
- inspect stderr or logs on failure
- distinguish gateway success from agent success

For desktop or browser actions:

- inspect state before acting
- verify with screenshot, window text, visible text, or status output
- do not claim UI input succeeded without a visible or structured proof

For research:

- open/fetch sources before citing
- do not cite snippets
- state weak evidence and conflicting evidence directly

If the check fails, the status is not complete.
