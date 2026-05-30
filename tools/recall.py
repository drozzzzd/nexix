#!/usr/bin/env python3
"""
Nexi Active Recall Engine
- Embeds memory/*.md files with Ollama bge-m3
- On query, returns top-k relevant chunks with source, score, and content
- Usage: recall.py "query" [--limit 5] [--reindex]
"""
import json, os, sys, hashlib, glob, urllib.request, argparse
from pathlib import Path

MEMORY_DIR = os.path.expanduser("~/.openclaw/workspace/memory")
MEMORY_FILE = os.path.expanduser("~/.openclaw/workspace/MEMORY.md")
CACHE_DIR = os.path.expanduser("~/.openclaw/workspace/.recall_cache")
OLLAMA = "http://127.0.0.1:11434"
MODEL = "bge-m3:latest"
CHUNK_SIZE = 400
CHUNK_OVERLAP = 80

def ollama_embed(text: str) -> list[float]:
    """Get embedding from Ollama."""
    try:
        data = json.dumps({"model": MODEL, "prompt": text}).encode()
        req = urllib.request.Request(f"{OLLAMA}/api/embeddings", data,
            {"Content-Type": "application/json"})
        resp = urllib.request.urlopen(req, timeout=15)
        return json.loads(resp.read())["embedding"]
    except Exception as e:
        print(f"recall: embed error: {e}", file=sys.stderr)
        return []

def cosine(a: list[float], b: list[float]) -> float:
    """Cosine similarity."""
    if not a or not b: return 0.0
    dot = sum(x*y for x,y in zip(a,b))
    na = (sum(x*x for x in a)) ** 0.5
    nb = (sum(x*x for x in b)) ** 0.5
    return dot / (na * nb) if na and nb else 0.0

def chunk_text(text: str, source: str) -> list[dict]:
    """Split text into overlapping chunks."""
    words = text.split()
    chunks = []
    i = 0
    while i < len(words):
        chunk = " ".join(words[i:i+CHUNK_SIZE])
        chunks.append({"source": source, "text": chunk, "offset": i})
        i += CHUNK_SIZE - CHUNK_OVERLAP
    return chunks

def load_sources():
    """Load all memory source files."""
    texts = []
    for pattern in [f"{MEMORY_DIR}/*.md", MEMORY_FILE]:
        for f in glob.glob(pattern):
            try:
                with open(f) as fh:
                    content = fh.read()
                    texts.append({"source": str(Path(f).relative_to(Path(MEMORY_DIR).parent)), "content": content})
            except: pass
    return texts

def get_cache_path(text: str) -> str:
    h = hashlib.sha256(text.encode()).hexdigest()[:16]
    return os.path.join(CACHE_DIR, f"{h}.json")

def build_index():
    """Build embedding index for all memory sources."""
    os.makedirs(CACHE_DIR, exist_ok=True)
    sources = load_sources()
    all_chunks = []
    for src in sources:
        all_chunks.extend(chunk_text(src["content"], src["source"]))
    
    index = {"chunks": all_chunks, "embeddings": [], "built_at": ""}
    for i, chunk in enumerate(all_chunks):
        sys.stderr.write(f"\rrecall: indexing {i+1}/{len(all_chunks)}...")
        sys.stderr.flush()
        emb = ollama_embed(chunk["text"])
        index["embeddings"].append(emb)
    
    sys.stderr.write("\n")
    from datetime import datetime
    index["built_at"] = datetime.now().isoformat()
    
    with open(os.path.join(CACHE_DIR, "index.json"), "w") as f:
        json.dump(index, f, ensure_ascii=False)
    return index

def load_index():
    """Load cached index or build new one."""
    idx_path = os.path.join(CACHE_DIR, "index.json")
    if not os.path.exists(idx_path):
        return build_index()
    try:
        with open(idx_path) as f:
            idx = json.load(f)
        if not idx.get("embeddings"):
            return build_index()
        return idx
    except:
        return build_index()

def search(query: str, limit: int = 5) -> list[dict]:
    """Search for relevant memory chunks."""
    query_emb = ollama_embed(query)
    if not query_emb:
        return [{"error": "embedding_failed"}]
    
    idx = load_index()
    results = []
    for i, chunk in enumerate(idx["chunks"]):
        if i < len(idx["embeddings"]):
            score = cosine(query_emb, idx["embeddings"][i])
            if score > 0.3:  # threshold
                results.append({**chunk, "score": round(float(score), 4)})
    
    results.sort(key=lambda x: x["score"], reverse=True)
    return results[:limit]

if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("query", nargs="*")
    p.add_argument("--limit", type=int, default=5)
    p.add_argument("--reindex", action="store_true")
    p.add_argument("--build", action="store_true")
    args = p.parse_args()
    
    if args.build:
        build_index()
        print(json.dumps({"status": "index_built"}, ensure_ascii=False))
        sys.exit(0)
    
    if args.reindex:
        import shutil
        if os.path.exists(CACHE_DIR): shutil.rmtree(CACHE_DIR)
    
    query = " ".join(args.query) if args.query else ""
    if not query:
        print(json.dumps({"error": "no_query"}, ensure_ascii=False))
        sys.exit(1)
    
    results = search(query, args.limit)
    print(json.dumps({
        "query": query,
        "results": results,
        "count": len(results)
    }, ensure_ascii=False, indent=2))
