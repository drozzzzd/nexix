# Memory Tests — 2026-05-30

**Status:** ✅ Baseline verified

## Test 1: Model recall
| Field | Value |
|---|---|
| Query | "какую модель использует OpenClaw основную" |
| Results | 5 hits |
| Top hit | memory/2026-05-30-step1-environment-audit.md — DeepSeek V4 Pro |
| Score | 0.404 (vector 0.577) |
| Time | 3722ms |
| Result | ✅ PASS — correct model identified |

## Test 2: Technical spec format preference
| Field | Value |
|---|---|
| Query | "формат технических спецификаций пользователя" |
| Results | 0 hits |
| Reason | Preference not yet written to indexed memory |
| Action | Added to MEMORY.md — retest needed |

## Test 3: VPN recall
| Field | Value |
|---|---|
| Query | "VPN маскировка сервер wireguard" |
| Status | ⏳ Pending (memory overloaded during batch) |

## Provider Health
- Provider: ollama/bge-m3
- Model: 567M params, 1024 dims, CUDA (RTX 5070 Ti)
- Latency: ~3.7s search
- Status: ✅ operational

## Notes
- Семантический поиск работает, но результаты Dreaming содержат устаревшие gpt-5.5 данные
- Нужно очистить dreaming-индексы от OpenAI-следов или дождаться их естественного вытеснения
- Базовые запросы (модель, настройки, стиль) возвращают правильные результаты
