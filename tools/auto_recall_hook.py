#!/usr/bin/env python3
"""
Nexi Auto-Recall Hook
- Called before/after each message
- Injects relevant memory context into the conversation
- Uses the recall engine (bge-m3 embeddings)
"""
import json, sys, os, subprocess
from pathlib import Path

TOOLS_DIR = Path(os.path.expanduser("~/.openclaw/workspace/tools"))
RECALL = TOOLS_DIR / "recall.py"

def recall(query: str, limit: int = 3) -> list[dict]:
    """Run recall engine and return results."""
    try:
        result = subprocess.run(
            ["python3", str(RECALL), query, "--limit", str(limit)],
            capture_output=True, text=True, timeout=20, cwd=str(TOOLS_DIR.parent)
        )
        data = json.loads(result.stdout)
        return data.get("results", [])
    except Exception as e:
        return [{"error": str(e)}]

def format_context(results: list[dict]) -> str:
    """Format recall results as injection text."""
    if not results:
        return ""
    lines = ["\n## 🧠 Вспомнила из памяти:"]
    for i, r in enumerate(results[:3], 1):
        score = r.get("score", 0)
        if score < 0.4:
            continue
        source = r.get("source", "?")
        text = r.get("text", "")[:250]
        lines.append(f"[{score:.2f}] {source}: {text}...")
    return "\n".join(lines) if len(lines) > 1 else ""

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: recall_hook.py <query>")
        sys.exit(1)
    
    query = " ".join(sys.argv[1:])
    results = recall(query)
    ctx = format_context(results)
    print(ctx)
