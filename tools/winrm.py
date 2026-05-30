#!/usr/bin/env python3
"""
Nexi + Hermes: WinRM PowerShell Channel
Direct Windows system operations without WSL command-line translation.
Usage: winrm.py "Get-Process | Sort-Object CPU -Desc | Select -First 5"
       winrm.py "Get-Service | Where Status -eq Running | Measure"
"""
import subprocess, json, sys

PSHELL = "/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe"

def ps_command(script, timeout=30):
    """Execute PowerShell command on Windows via WSL interop."""
    try:
        result = subprocess.run(
            [PSHELL, "-NoProfile", "-Command", script],
            capture_output=True, text=True, timeout=timeout,
            env={**__import__('os').environ, "PYTHONIOENCODING": "utf-8"}
        )
        return {
            "status": "ok" if result.returncode == 0 else "error",
            "exitCode": result.returncode,
            "stdout": result.stdout[:2000],
            "stderr": result.stderr[:500] if result.stderr else ""
        }
    except subprocess.TimeoutExpired:
        return {"status": "timeout", "error": f"timed out after {timeout}s"}
    except Exception as e:
        return {"status": "error", "error": str(e)}

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(json.dumps({"error": "usage: winrm.py <powershell_command>"}))
        sys.exit(1)
    
    cmd = " ".join(sys.argv[1:])
    result = ps_command(cmd)
    print(json.dumps(result, ensure_ascii=False, indent=2))
