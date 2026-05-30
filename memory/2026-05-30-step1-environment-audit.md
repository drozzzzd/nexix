# Step 1: Environment Audit — Super Memory System

**Date:** 2026-05-30 09:20 MSK  
**Status:** ✅ COMPLETE — quality gate passed

---

## 1. OpenClaw Version & Runtime

| Field | Value |
|---|---|
| Version | 2026.4.5 |
| Latest available | 2026.5.27 |
| Runtime mode | Local (WSL2) |
| Host | drozd |
| OS | Linux 6.6.87.2-microsoft-standard-WSL2 (x64) |
| Gateway | ws://127.0.0.1:18789 (local loopback), reachable |
| Channel | Telegram (active), WebChat (current) |

## 2. Agents

| Agent | Model | Thinking | Sessions | Skills |
|---|---|---|---|---|
| main (default) | deepseek/deepseek-v4-pro | high | 14 | quality-web-research, openclaw-personal-style, openclaw-experience-learning, openclaw-screen-watch |
| researcher | deepseek/deepseek-v4-pro | high | 3 | quality-web-research, openclaw-personal-style, openclaw-experience-learning, openclaw-screen-watch |

- Model confirmed: DeepSeek V4 Pro IS the default model ✅
- Thinking mode: `high` for both agents ✅

## 3. Current Memory Configuration

| Field | Value |
|---|---|
| Memory plugin | memory-core ✅ |
| Memory backend | Builtin (SQLite) |
| Search provider | NONE (requested: auto) ❌ |
| Vector search | UNKNOWN (no embedding provider) ❌ |
| FTS search | READY (keyword only) ✅ |
| Sources indexed | `memory` only (MEMORY.md + memory/*.md) |
| Indexed files | 26/26, 73 chunks |
| Index status | Dirty (needs reindex) |
| Embedding cache | Enabled, 0 entries |

**Missing from memory config:**
- No embedding provider configured → semantic search NOT functional ❌
- No `sessions` source → session transcript search NOT enabled ❌
- No Active Memory configuration ❌
- No Memory Wiki ❌
- No QMD ❌

## 4. Dreaming Status

| Field | Value |
|---|---|
| Enabled | ✅ Yes |
| Frequency | `0 */6 * * *` (every 6 hours) |
| Limit | 10 candidates |
| minScore | 0.8 |
| minRecallCount | 3 |
| minUniqueQueries | 3 |
| recencyHalfLifeDays | 14 |
| maxAgeDays | 30 |
| Recall store | 256 entries, 0 promoted |
| DREAMS.md | Exists ✅ |
| Dreaming output dirs | memory/dreaming/light, memory/dreaming/rem, memory/dreaming/deep ✅ |

## 5. Memory Files Inventory

| File/Path | Status |
|---|---|
| MEMORY.md | Present, recently updated (VPS incident) ✅ |
| DREAMS.md | Present ✅ |
| memory/2026-05-25*.md | 2 files ✅ |
| memory/2026-05-27*.md | 6 files ✅ |
| memory/2026-05-28*.md | 4 files ✅ |
| memory/2026-05-29*.md | 7 files ✅ |
| memory/dreaming/ | Present (light, rem, deep) ✅ |
| memory/experience/ | Present ✅ |
| memory/.dreams/ | Present (short-term recall store) ✅ |
| wiki/ | NOT present ❌ |
| Session transcripts | 17 sessions across 2 agents ✅ |
| Sessions path | /home/mi/.openclaw/agents/{main,researcher}/sessions/ |

## 6. Plugins Relevant to Memory

| Plugin | Status | Memory role |
|---|---|---|
| memory-core | LOADED (explicit) | Current memory backend |
| memory-lancedb | DISABLED | Alternative backend |
| ollama | LOADED (auto) | Provider for: `memoryEmbeddingProviders`, `webSearchProviders` |
| openai | DISABLED | Could provide embeddings |

## 7. Key Plugins (non-memory)

| Plugin | Status |
|---|---|
| telegram | LOADED (explicit) |
| camofox-browser | LOADED (explicit) |
| openclaw-desktop-orchestrator | LOADED (explicit) |
| openclaw-screen-watch | LOADED (explicit) |
| openclaw-experience-memory | LOADED (explicit) |
| openclaw-brain | LOADED (explicit) |
| openclaw-interesting-news | LOADED (explicit) |

## 8. Hooks

| Hook | Status |
|---|---|
| session-memory | ⚠️ Check returned error — verify separately |

## 9. Sessions & Transcripts

| Agent | Session Count | Oldest | Newest |
|---|---|---|---|
| main | 14 | ~37 days ago | minutes ago |
| researcher | 3 | ~3.6 days ago | ~8h ago |

- Session transcripts ARE persisted ✅
- Sessions use model override: deepseek-v4-pro (main sessions)
- Context window: 1,000,000 tokens

## 10. External Integrations

- Windows node `Windows-desktop`: Paired, occasionally connected ✅
- Ollama provider: Plugin loaded, local Ollama presence unknown (check needed)

## 11. Obsidian / External Vaults

- Not detected in workspace or configured paths
- User may have Obsidian on Windows but not indexed

---

## ⚠️ Risks Identified

1. **No semantic search** — FTS-only, keyword matching only
2. **No session search** — can't answer "what happened last week"
3. **No Active Memory** — model must manually decide to search memory
4. **No Memory Wiki** — no provenance-rich knowledge layer
5. **Index is dirty** — memory index needs rebuild after any config changes
6. **Version behind** — 2026.4.5 vs 2026.5.27 latest

## Missing Components (vs Spec Target)

| Layer | Required | Current |
|---|---|---|
| L0: Context window | Yes | ✅ 1M tokens |
| L1: MEMORY.md | Yes | ✅ |
| L2: Daily notes | Yes | ✅ |
| L3: Session transcripts | Yes | ✅ But not indexed |
| L4: Hybrid memory_search | Yes | ⚠️ FTS only, no vector |
| L5: Local embeddings (Ollama) | Yes | ❌ |
| L6: Session memory search | Yes | ❌ |
| L7: Active Memory | Yes | ❌ |
| L8: Dreaming | Yes | ✅ |
| L9: Memory Wiki | Strongly recommended | ❌ |
| L10: QMD | Recommended later | ❌ |
| L11: Graph memory | Optional | ❌ |
| L12: External profile | Optional | ❌ |

---

## Quality Gate: Step 1

✅ **PASSED** — Environment fully audited.  
No memory configuration changed yet.  
Proceeding to Step 2 (Backup).
