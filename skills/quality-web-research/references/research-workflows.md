# Research Workflows

## Parallel Sub-Agent Workflow

Use this workflow for Standard or Deep tasks with independent search branches:

- The parent researcher defines 2 to 3 narrow branches, such as official sources, recent reporting, contradiction checks, pricing/licensing, or risk review.
- Spawn each branch with `sessions_spawn` and explicit `agentId: "researcher"`. Keep child prompts bounded and ask for opened URLs, evidence, dates, and uncertainty.
- Use one `sessions_yield` after spawning instead of repeatedly polling. If a child times out, continue with available evidence and say what was not verified.
- The parent synthesizes. Do not let a child decide the final answer, and do not cite a child note unless the underlying source was opened/fetched and supports the claim.
- For bot-detection, JS-heavy, or suspicious search-result pages, instruct children to switch to Camofox and close tabs when done.

## Stable Fact

- Search the exact query.
- Find the best primary or official source.
- Verify with one backup source if needed.

## Recent Fact Or News

- Use the Parallel Sub-Agent Workflow when multiple event timelines, official statements, or regions need checking.
- Search the exact query and a recent/date-filtered query.
- Compare publication dates and event dates.
- Prioritize direct reporting and official statements.
- Verify key claims across more than one source.

## Technical Docs

- Search official docs first.
- Prefer standards, release notes, changelogs, repositories, maintainers, and source code.
- Use secondary blogs only for context, not as final authority.
- For OpenAI/OpenClaw/Codex behavior, prefer local installed docs/code or official documentation before community posts.

## Comparison Task

- Use the Parallel Sub-Agent Workflow when the criteria can be researched independently.
- Define criteria before choosing a winner.
- Split the comparison into sub-questions:
  - feature coverage
  - pricing or licensing
  - recency
  - ecosystem and support
  - risks and limitations
- Collect evidence per sub-question.
- Do not collapse disagreement into fake certainty.

## High-Stakes Topics

- Use the Parallel Sub-Agent Workflow for independent official, specialist, and contradiction checks.
- Increase the evidence threshold.
- Prefer regulators, official medical/legal/financial sources, standards bodies, or first-party filings.
- State jurisdiction, date, scope, and uncertainty.
- Avoid personalized medical, legal, or financial instructions unless the user has supplied adequate context and the response includes clear limits.
