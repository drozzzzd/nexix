#!/bin/bash
# Nexi Sandbox — quick tool creation
# Usage: echo '{"name":"my-tool","script":"...","description":"..."}' | sandbox.sh create
#        sandbox.sh run my-tool "arg1 arg2"
#        sandbox.sh list

SANDBOX_DIR="$HOME/.openclaw/workspace/sandbox"
mkdir -p "$SANDBOX_DIR/tools" "$SANDBOX_DIR/outputs" "$SANDBOX_DIR/logs"

case "${1:-}" in
  create)
    # Read JSON from stdin, create script
    python3 -c "
import json, sys, os
d = json.load(sys.stdin)
name = d['name'].replace(' ','_').replace('/','_')
path = os.path.expanduser(f'$SANDBOX_DIR/tools/{name}.sh')
with open(path, 'w') as f:
    f.write('#!/bin/bash\nset -e\n' + d['script'])
os.chmod(path, 0o755)
# Save metadata
with open(path.replace('.sh','.json'), 'w') as f:
    json.dump({'name':name,'description':d.get('description',''),'created':__import__('datetime').datetime.now().isoformat()}, f)
print(json.dumps({'status':'created','tool':name,'path':path}))
"
    ;;
  run)
    TOOL="$SANDBOX_DIR/tools/${2// /_}.sh"
    if [ -f "$TOOL" ]; then
      shift 2
      bash "$TOOL" "$@" 2>"$SANDBOX_DIR/logs/${2// /_}.log"
    else
      echo "{\"error\":\"tool not found: $2\"}"
    fi
    ;;
  list)
    echo "=== Sandbox Tools ==="
    for f in "$SANDBOX_DIR/tools"/*.sh; do
      [ -f "$f" ] || continue
      name=$(basename "$f" .sh)
      meta="$SANDBOX_DIR/tools/$name.json"
      desc=""
      [ -f "$meta" ] && desc=$(python3 -c "import json;print(json.load(open('$meta')).get('description',''))" 2>/dev/null)
      echo "  $name — $desc"
    done
    ;;
  *)
    echo "Usage: sandbox.sh {create|run|list}"
    ;;
esac
