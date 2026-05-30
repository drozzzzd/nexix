# Memory Taxonomy & Capture Policy

**Version:** 1.0  
**Date:** 2026-05-30  
**Applies to:** OpenClaw agents (main, researcher)  
**Purpose:** Classify every candidate memory before storage

---

## Memory Categories

| Category | Store in | Retention | Promotion |
|---|---|---|---|
| User preferences (explicit) | MEMORY.md, profile | Permanent until contradicted | Immediate |
| User preferences (inferred) | Daily note → Dreaming → MEMORY.md | Long-term | After 3+ confirmations |
| Communication style | MEMORY.md, procedural | Long-term | Immediate when explicit |
| Project decisions | Daily note → MEMORY.md or Wiki | Long-term if active | After project milestone |
| Technical procedures | Procedural memory / Wiki | Long-term | After proven useful 2+ times |
| Mistakes & lessons | Procedural memory / reflection | Long-term if recurring | After confirmed correction |
| Commitments / follow-ups | Daily note, commitments | Until completed/expired | N/A |
| One-off conversations | Daily note | 30 days (searchable) | Never promoted to MEMORY.md |
| Raw transcripts | Session storage | Until explicit cleanup | Never modified |
| Server / infra details | Daily note, project memory | Until superseded | Reviewed for staleness |
| Entity relationships | Wiki, optional graph | Long-term if active | After 2+ observations |
| Secrets / API keys | NEVER store raw value | — | Reference only |
| Unverified claims | Wiki low-confidence / daily note | Until confirmed | Marked for review |
| Contradictions | Wiki metadata, memory status | Until resolved | Flagged, not overwritten |
| Temporary tasks | Task/commitment memory | Until done/expired | N/A |
| User profile facts | MEMORY.md profile section | Long-term | Explicit or 3+ observations |
| Formatting requirements | Procedural memory | Long-term | Immediate when given as rule |

---

## Durable User Preferences (captured during audit)

1. **Language:** Russian by default for chat; English for technical specifications (`.md` downloads)
2. **Format:** Technical specs → downloadable `.md` + short non-technical Russian description
3. **Style:** Direct, factual status reports; no false completion; claims backed by evidence
4. **Address:** "босс" (boss)
5. **Timezone:** Europe/Moscow
6. **Privacy:** No secrets in memory, chat, docs, or reports
7. **Model:** DeepSeek V4 Pro is the main reasoning model
8. **Memory:** Do not propose Hermes in memory plans; use OpenClaw native memory stack
9. **Execution:** Pass quality gates after each step; do not "install everything at once"
10. **Node:** Windows-desktop node is paired, may be offline

---

## Capture Decision Rules

### ALWAYS capture to daily notes:
- Session summary after meaningful work
- Project decisions with date and source
- User corrections to agent behavior
- New explicit preferences
- Technical solutions that worked
- Errors and their resolutions

### PROMOTE to MEMORY.md when:
- User explicitly says "remember this"
- Stable user preference observed 3+ times
- Project decision confirmed
- Correction that changes future behavior
- Critical constraint or safety rule

### NEVER capture:
- Raw secrets, tokens, keys, passwords
- Trivial chat ("ok", "thanks", "lol")
- Temporary emotional tone
- Unconfirmed speculation about third parties
- Personal data not relevant to tasks
- Hidden chain-of-thought reasoning

### MARK FOR REVIEW when:
- Memory is sensitive or personal
- Inference is uncertain (confidence = low)
- Based on single ambiguous message
- Concerns another person
- Could affect material future decisions

---

## Quality Gate: Step 3

✅ **PASSED** — Taxonomy defined. All future memory writes must follow this policy.
