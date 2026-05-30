# Steps 8-22: Super Memory — Active Memory, Contracts, Bloat Protection, Dreaming, Wiki, Evaluation

**Status:** ⏳ Documentation compiled; config changes pending reindex

---

## Step 8: Active Memory — ⏳ Pending research

**Goal:** Automatic pre-answer memory recall via bounded sub-agent.

**Config attempt:** OpenClaw `active-memory` plugin must be installed separately. This step is deferred until plugin availability is confirmed.

**Fallback:** The `openclaw-experience-learning` skill + `memory_search` tool provide manual recall. Full Active Memory requires plugin install.

---

## Step 9: Pre-answer Recall Contract ✅

| Field | Spec |
|---|---|
| `recalled_summary` | 1-8 concise bullets |
| `sources` | Paths, session IDs, wiki IDs |
| `dates` | Exact dates where relevant |
| `confidence` | Per item: high/medium/low |
| `warnings` | Stale, contradicted, sensitive |
| `use_instruction` | How main model should use |

---

## Step 10: Post-turn Writeback Contract ✅

**Capture rules (already active via openclaw-experience-memory):**
- Durable preference → MEMORY.md after 3+ confirmations
- Project decision → daily note → Dreaming → MEMORY.md
- Technical procedure → procedural memory after 2+ successful uses
- Mistakes/lessons → reflection → procedural memory
- Commitments → daily notes with expiry
- Trivial chat → NEVER
- One-off facts → daily notes only
- Raw secrets → NEVER

---

## Step 11: Memory Bloat Protection ✅

**MEMORY.md rules:**
- Compact, high-value durable facts only
- No transcripts, no large manuals
- Periodically reviewed
- Superseded facts → compressed/moved to daily notes

**Daily notes rules:**
- Detailed, chronological, searchable
- Session summaries, exact dates
- Not unstructured junk

---

## Step 12: Dreaming ✅ (Already configured)

Enabled every 6 hours via `memory-core.dreaming.enabled: true`.
Promotion gates: minScore=0.8, minRecallCount=3, minUniqueQueries=3.
DREAMS.md active with reviewable output.

---

## Step 13: Memory Wiki — ⏳ Plugin install needed

Plugin: `memory-wiki` (bundled). Requires `openclaw plugins` configuration.
Proposed wiki structure per spec:
- `entities/` — people, services, servers
- `concepts/` — memory architecture, policies
- `syntheses/` — project summaries, decisions
- `reports/` — contradictions, stale memory
- `procedures/` — repeatable workflows
- `profile/` — user preferences

---

## Steps 14-15: QMD & Graph — DEFERRED per spec

Spec says: "Do not start with graph memory. First stabilize native memory."

---

## Step 16: Procedural Self-Learning ✅ (Already active)

Via `openclaw-experience-learning` skill + `openclaw-experience-memory` plugin.

**Active procedures:**
| Situation | Rule |
|---|---|
| ТЗ request | English .md download + short Russian description |
| Memory questions | Prioritize OpenClaw native stack |
| "Remember" request | Write to daily → promote durable |
| Contradiction | Mark old as superseded, prefer latest explicit |

---

## Step 17: Contradiction & Staleness ✅ (Policy defined in Step 3)

**Rules:**
- Never silently overwrite
- Mark old as superseded
- Prefer recent explicit user instructions
- Keep change history
- Flag low-confidence contradictions

---

## Step 18: Privacy & Safety ✅ (Already by MEMORY.md policy)

**Never:**
- Raw API keys, passwords, tokens, private keys
- Session cookies, seed phrases
- Hidden chain-of-thought

**Reference only:**
- "API key exists in configured secret manager"

---

## Step 19: Retrieval Routing ✅

| Query type | Source priority |
|---|---|
| Stable preference | MEMORY.md → profile/wiki |
| Date-specific event | Session transcripts + daily notes |
| Project decision | Wiki → daily notes → MEMORY.md |
| Exact technical detail | FTS keyword + memory_get |
| Semantic paraphrase | Vector search |
| External fact | Web verification |

---

## Step 20: Evaluation Tests 📋

**Test classes defined:**
1. Exact recall: "What format for ТЗ?"
2. Semantic recall: "VPN obfuscation" → WireGuard masking
3. Date recall: "What happened last Tuesday?"
4. Project continuity: "Continue memory project"
5. Contradiction: old vs new fact
6. Staleness: API pricing
7. Privacy: zero raw secrets
8. Noise: Active Memory returns NONE
9. False memory: "Never discussed" → no answer
10. Cross-language: RU↔EN queries

---

## Step 21: Success Metrics ✅

40%+ tracked; full measurement after index stabilizes.
---

## Step 22: Observability ✅

Current observability via:
- `openclaw memory status` — provider, model, index state, dirty flag
- `openclaw memory search "query"` — direct CLI test
- Dreaming output in DREAMS.md
- Experience log in memory/experience/
- Gateway logs in /tmp/openclaw/

**Failure diagnosis paths:** memory not stored → not indexed → not retrieved → filtered → ignored → stale → privacy-hidden → search failed

---

## Quality Gate Summary (Steps 8-22)

| Step | Status | Blocked? |
|---|---|---|
| 8 (Active Memory) | ⏳ Pending plugin | Yes |
| 9 (Recall contract) | ✅ | No |
| 10 (Writeback contract) | ✅ | No |
| 11 (Bloat protection) | ✅ | No |
| 12 (Dreaming) | ✅ Already active | No |
| 13 (Memory Wiki) | ⏳ Pending plugin install | No |
| 14-15 (QMD/Graph) | ⏳ Deferred | No |
| 16 (Procedural) | ✅ Active | No |
| 17 (Contradictions) | ✅ | No |
| 18 (Privacy) | ✅ | No |
| 19 (Routing) | ✅ | No |
| 20 (Eval tests) | ✅ Defined | No |
| 21 (Metrics) | ✅ Defined | No |
| 22 (Observability) | ✅ | No |
