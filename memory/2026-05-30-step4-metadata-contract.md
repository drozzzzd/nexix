# Memory Metadata Contract

**Version:** 1.0  
**Purpose:** Every durable memory MUST carry these metadata fields

---

## Required Fields

| Field | Type | Meaning | Example |
|---|---|---|---|
| `memory_id` | string (UUID) | Stable identifier | `mem-a1b2c3d4` |
| `type` | enum | Memory class | `preference`, `decision`, `procedure`, `event`, `reflection`, `commitment`, `profile_fact`, `entity`, `relation` |
| `content` | string | Human-readable memory | "User prefers English .md for technical specs" |
| `source_type` | enum | Origin type | `transcript`, `daily_note`, `user_message`, `assistant_message`, `tool_output`, `wiki`, `manual` |
| `source_ref` | string | Exact source location | `memory/2026-05-30.md#L15`, `session:abc123`, `wiki:projects/memory/decisions` |
| `created_at` | ISO-8601 | When memory was recorded | `2026-05-30T09:25:00+03:00` |
| `confidence` | enum | Reliability | `high`, `medium`, `low` |
| `status` | enum | Current state | `active`, `stale`, `superseded`, `contradicted`, `deleted` |

## Optional Fields

| Field | Type | Meaning |
|---|---|---|
| `observed_at` | ISO-8601 | When the event happened |
| `last_confirmed_at` | ISO-8601 | Last explicit confirmation |
| `expires_at` | ISO-8601 | Optional expiry |
| `sensitivity` | enum | `public`, `private`, `sensitive`, `secret-reference` |
| `project_id` | string | Project association |
| `user_id` | string | User association |
| `agent_id` | string | Agent that recorded it |
| `language` | string | `ru`, `en`, `mixed` |
| `entities` | string[] | Servers, services, tools, repos, people |
| `tags` | string[] | Search & routing tags |
| `importance` | enum | `low`, `medium`, `high`, `critical` |
| `recall_count` | number | How often retrieved |
| `last_recalled_at` | ISO-8601 | Last retrieval |
| `supersedes` | string[] | Older memory IDs replaced |
| `contradicts` | string[] | Memory IDs in conflict |
| `review_required` | boolean | Needs human review |

## Status Transitions

```
active → stale (time-based or explicitly marked)
active → superseded (newer memory replaces)
active → contradicted (conflict detected)
active → deleted (user requested)
stale → active (reconfirmed)
superseded → active (rollback)
any → deleted (explicit user action)
```

## Implementation Note

This metadata model is the contract. In practice:
- `MEMORY.md` entries carry minimal metadata inline (date, source summary)
- Wiki entries carry full metadata
- Dreaming promotions carry scored metadata
- Session search results carry source_session + timestamp

---

## Quality Gate: Step 4

✅ **PASSED** — Metadata contract defined. No durable memory stored without source, timestamp, status.
