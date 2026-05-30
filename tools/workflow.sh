#!/bin/bash
# Nexi Workflow Engine — simple declarative pipeline runner
# Usage: workflow.sh run <workflow-name>
#        workflow.sh list
#        workflow.sh create <name>
#
# Workflow files live in ~/.openclaw/workspace/workflows/*.yaml
# Format (simple YAML):
#   name: morning-brief
#   steps:
#     - tool: exec
#       command: python3 ~/.openclaw/workspace/tools/recall.py "сегодняшние задачи" --limit 5
#       output: tasks
#     - tool: hermes
#       prompt: "Check Windows: pwsh.exe -Command 'Get-Process | Select-Object -First 5 Name,CPU'"
#       output: win_processes
#     - tool: message
#       message: "☀️ Утренний брифинг\n\n🧠 Память: {tasks}\n🖥️ Windows: {win_processes}"
#       target: 7378114144
#       channel: telegram

WORKFLOW_DIR="$HOME/.openclaw/workspace/workflows"
mkdir -p "$WORKFLOW_DIR"

WF="$WORKFLOW_DIR/${2}.yaml"

case "${1:-}" in
  list)
    echo "=== Workflows ==="
    for f in "$WORKFLOW_DIR"/*.yaml; do
        [ -f "$f" ] || continue
        name=$(basename "$f" .yaml)
        desc=$(python3 -c "import yaml; print(yaml.safe_load(open('$f')).get('name','?'))" 2>/dev/null || echo "$name")
        echo "  $name — $desc"
    done
    ;;
  run)
    shift
    # Simple runner: execute each step, capture outputs, substitute
    python3 -c "
import yaml, subprocess, json, sys, os

wf = yaml.safe_load(open('$WF'))
outputs = {}

for i, step in enumerate(wf.get('steps', [])):
    tool = step.get('tool', '')
    print(f'[{i+1}] {step.get(\"name\", tool)}', file=sys.stderr)
    
    if tool == 'exec':
        cmd = step['command']
        r = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=60, cwd=os.path.expanduser('~/.openclaw/workspace'))
        outputs[step.get('output', f'step_{i}')] = r.stdout[:2000] + (r.stderr[:500] if r.stderr else '')
        print(f'  ✓ {len(r.stdout)} chars output', file=sys.stderr)
    
    elif tool == 'hermes':
        prompt = step['prompt']
        r = subprocess.run(['hermes', 'chat', '-q', prompt, '-Q', '--yolo', '--max-turns', '3'], 
                          capture_output=True, text=True, timeout=120)
        outputs[step.get('output', f'step_{i}')] = r.stdout[:2000]
        print(f'  ✓ hermes responded', file=sys.stderr)
    
    elif tool == 'message':
        msg = step['message']
        for k, v in outputs.items():
            msg = msg.replace('{' + k + '}', str(v)[:500])
        subprocess.run(['/home/mi/.local/nodejs/bin/openclaw', 'message', 'send', 
                       '--channel', step.get('channel', 'telegram'),
                       '--target', step.get('target', '7378114144'),
                       '--message', msg[:4000]], timeout=15)
        print(f'  ✓ message sent', file=sys.stderr)

print(json.dumps({'status': 'done', 'steps': len(wf.get('steps', [])), 'outputs': {k: v[:100]+'...' for k,v in outputs.items()}}))
" 2>&1
    ;;
  *)
    echo "Usage: workflow.sh {list|run} [name]"
    ;;
esac
