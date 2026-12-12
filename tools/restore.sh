#!/usr/bin/env bash
# 题库+资料仓 一键恢复脚本（环境重置后用）
# 用法: bash tools/restore.sh [题库目标目录] [资料仓目标目录]（默认 /tmp/obs/RuanKaoTiKu /tmp/ruankao/repo）
set -e
TK="${1:-/tmp/obs/RuanKaoTiKu}"; MT="${2:-/tmp/ruankao/repo}"
git clone --depth 1 https://github.com/AndruGuo/RuanKaoTiKu.git "$TK" || { cd "$TK" && git pull; }
git -C "$TK" remote remove gitee 2>/dev/null || true
git -C "$TK" remote add gitee https://gitee.com/andruguo/RuanKaoTiKu.git
git clone --depth 1 https://github.com/AndruGuo/ruankao-materials.git "$MT" || { cd "$MT" && git pull; }
echo "== 门禁自检 =="
cd "$MT" && python3 tools/validate.py "$TK"
echo "== 恢复完成 =="
echo "题库   $TK  HEAD $(git -C "$TK" rev-parse --short HEAD)"
echo "资料仓 $MT  HEAD $(git -C "$MT" rev-parse --short HEAD)"
echo "推送前先在 $MT 配置凭据（/root/hermes-secrets/），git remote set-url 注入 token。"
