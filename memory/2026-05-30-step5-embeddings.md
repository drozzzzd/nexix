# Step 5: Local Embeddings — Ollama + BGE-M3

**Status:** ⏳ IN PROGRESS — downloading Ollama v0.24.0 (1.1 GB)

## Plan

1. ✅ Ollama binary download started
2. ⏳ Extract to `~/.local/bin/`
3. ⏳ Start Ollama server
4. ⏳ Pull `bge-m3` model (~1.2 GB)
5. ⏳ Configure OpenClaw `memorySearch.provider = "ollama"` + `model = "bge-m3"`
6. ⏳ Reindex memory
7. ⏳ Run semantic test queries

## Config Change (prepared, not applied yet)

```json
{
  "agents": {
    "defaults": {
      "memorySearch": {
        "enabled": true,
        "provider": "ollama",
        "model": "bge-m3:latest",
        "sources": ["memory"]
      }
    }
  }
}
```

## Semantic Test Queries (for quality gate)

| Query | Expected Match |
|---|---|
| "Что я говорил про маскировку VPN?" | WireGuard masking, wg-quick@wg0 был masked |
| "Что мы решили насчет памяти DeepSeek?" | Super memory architecture spec, текущий план |
| "Помнишь формат моего ТЗ?" | English .md specification + short Russian description |
| "Что случилось с OpenClaw на прошлой неделе?" | Сессии за неделю |

## Quality Gate (pending)

❌ NOT YET — Ollama download incomplete
- Must pass semantic test queries
- Must return relevant memory with different wording from original
- Fallback plan: if Ollama fails, use `local` GGUF provider
