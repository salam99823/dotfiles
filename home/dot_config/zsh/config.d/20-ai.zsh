: "${AI_SSH_HOST:=winpc}"
: "${AI_REMOTE_DIR:=C:\Users\Redmi\Repos\tabbyAPI}"
: "${AI_START_CMD:=venv\Scripts\python.exe main.py}"
: "${AI_PROC_MATCH:=%main.py%}"

function ai() {
  local action="${1:-status}"
  local host="${2:-$AI_SSH_HOST}"

  case "$action" in
    on|start)
      ssh -T -o ClearAllForwardings=yes "$host" \
        "Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{CommandLine='cmd /c set PYTHONUTF8=1&& $AI_START_CMD > tabby.out.log 2> tabby.err.log'; CurrentDirectory='$AI_REMOTE_DIR'}" >/dev/null
      pgrep -f "ssh -f -N -T $host" >/dev/null || ssh -f -N -T "$host"
      echo "Remote AI server started & SSH tunnel active ($host)"
      ;;
    off|stop)
      ssh -T -o ClearAllForwardings=yes "$host" \
        "Get-CimInstance Win32_Process -Filter \"CommandLine LIKE '$AI_PROC_MATCH'\" | Invoke-CimMethod -MethodName Terminate" >/dev/null
      pkill -f "ssh -f -N -T $host"
      echo "Remote AI server stopped & SSH tunnel closed ($host)"
      ;;
    status)
      ssh -T -o ClearAllForwardings=yes "$host" \
        "Get-Process python -ErrorAction SilentlyContinue"
      ;;
    logs)
      ssh -T -o ClearAllForwardings=yes "$host" \
        "Get-Content '$AI_REMOTE_DIR\\tabby.out.log', '$AI_REMOTE_DIR\\tabby.err.log' -Tail 30 -ErrorAction SilentlyContinue"
      ;;
    *)
      echo "Usage: ai {on|off|status|logs} [host]"
      return 1
      ;;
  esac
}
