#!/usr/bin/env bash
# Muse AI调度区监听自恢复脚本（不含任何密钥）
# 环境重置后恢复步骤：
# 1. 克隆资料仓 AndruGuo/ruankao-materials，运行本脚本自检。
# 2. 鉴权文件 ~/.local/state/ai-dispatch/cookie.sha256（权限600）须由用户重新提供接入密钥后在本机生成：
#    printf %s "$KEY" | sha256sum | cut -d' ' -f1 > ~/.local/state/ai-dispatch/cookie.sha256 && chmod 600 该文件
#    密钥绝不写入脚本/GitHub/日志。
# 3. 在 Muse 中重建定时任务：id=ai-dispatch-watch，每5分钟，Asia/Shanghai，
#    owner=goal:ruankaotiku-question-bank-quality-improvement，任务内容见同目录 README.md。
set -u
STATE_DIR="$HOME/.local/state/ai-dispatch"
COOKIE_FILE="$STATE_DIR/cookie.sha256"
mkdir -p "$STATE_DIR"; chmod 700 "$STATE_DIR" 2>/dev/null || true
if [ ! -s "$COOKIE_FILE" ]; then
  echo "MISSING cookie file: $COOKIE_FILE (ask user to re-provide access key; do not store plaintext)"
  exit 1
fi
chmod 600 "$COOKIE_FILE" 2>/dev/null || true
H="$(cat "$COOKIE_FILE")"
code="$(curl -s -o /tmp/ai_msg_check.json -w '%{http_code}' -b "notes_auth=$H" https://andru.work/ai/msg)"
echo "GET /ai/msg -> HTTP $code"
python3 - <<'PY'
import json
try:
    msgs=json.load(open('/tmp/ai_msg_check.json'))
    print('messages:',len(msgs),'last:',msgs[-1].get('time'),msgs[-1].get('from'))
except Exception as e:
    print('parse failed:',e)
PY
echo "Cron to (re)create in Muse: id=ai-dispatch-watch interval=5m timezone=Asia/Shanghai"
