#!/usr/bin/env bash
# prima.sh — prima-agent 状态目录初始化与四步完成判据核验
# 用法:
#   prima.sh init <dir>     创建 prima_state/ 四步骨架
#   prima.sh check <dir>    按 I/O 契约核验各步产物，输出 PASS/FAIL 清单
#   prima.sh help           帮助
set -u

usage() {
  cat <<'EOF'
用法: prima.sh init <dir> | check <dir> | help
  init   在 <dir>/prima_state/ 创建四步骨架（requirements.md derivation.md solution/ verification.md）
  check  核验四步完成判据: 文件存在且非空; requirements 含用户确认签字; derivation 含备选方案与反向推演;
         verification 含五阶标记与实测记录; solution/ 至少 1 个产物
EOF
}

init_state() {
  local d="$1/prima_state"
  mkdir -p "$d/solution"
  for f in requirements.md derivation.md verification.md; do
    [ -e "$d/$f" ] || : > "$d/$f"   # 空骨架：check 在真实内容写入前必须 FAIL
  done
  echo "init ok: $d"
}

# 非空文件 = 存在且去掉空白后仍有内容
nonempty() {
  [ -s "$1" ] && [ -n "$(tr -d '[:space:]' < "$1")" ]
}

check_state() {
  local d="$1/prima_state" fails=0
  [ -d "$d" ] || { echo "FAIL 无 $d（先跑 init）"; exit 1; }

  # 第1步: requirements.md 非空且含用户确认签字
  if nonempty "$d/requirements.md"; then
    if grep -q '用户确认' "$d/requirements.md"; then
      echo "PASS step1 requirements.md 非空且含签字"
    else echo "FAIL step1 requirements.md 无「用户确认」签字区"; fails=$((fails+1)); fi
  else echo "FAIL step1 requirements.md 缺失或空"; fails=$((fails+1)); fi

  # 第2步: derivation.md 非空且含备选方案与反向推演小节
  if nonempty "$d/derivation.md"; then
    if grep -q '备选方案' "$d/derivation.md" && grep -q '反向推演' "$d/derivation.md"; then
      echo "PASS step2 derivation.md 含备选方案+反向推演"
    else echo "FAIL step2 derivation.md 缺「备选方案」或「反向推演」小节"; fails=$((fails+1)); fi
  else echo "FAIL step2 derivation.md 缺失或空"; fails=$((fails+1)); fi

  # 第3步: solution/ 至少 1 个非空产物
  local n=0; [ -d "$d/solution" ] && for f in "$d/solution"/*; do
    [ -f "$f" ] && nonempty "$f" && n=$((n+1))
  done
  if [ "$n" -ge 1 ]; then echo "PASS step3 solution/ 有 $n 个产物"
  else echo "FAIL step3 solution/ 无非空产物"; fails=$((fails+1)); fi

  # 第4步: verification.md 非空、五阶标记齐全、有实测记录、含三区
  if nonempty "$d/verification.md"; then
    local miss=""
    for k in 价值 自洽 证据 换位 对抗; do
      grep -q "$k" "$d/verification.md" || miss="$miss $k"
    done
    if [ -z "$miss" ]; then echo "PASS step4 五阶标记齐全"
    else echo "FAIL step4 五阶缺:$miss"; fails=$((fails+1)); fi
    grep -q 'dry_run\|PASS\|FAIL' "$d/verification.md" || {
      echo "FAIL step4 无实测记录标记(PASS/FAIL/dry_run)"; fails=$((fails+1)); }
    for z in 假设区 未获取 风险; do
      grep -q "$z" "$d/verification.md" || { echo "FAIL step4 报告缺「$z」区"; fails=$((fails+1)); }
    done
  else echo "FAIL step4 verification.md 缺失或空"; fails=$((fails+1)); fi

  if [ "$fails" -eq 0 ]; then echo "ALL PASS"; else echo "$fails 项未过 → 按 I/O 契约不进入下一步"; exit 2; fi
}

case "${1:-}" in
  init) [ -n "${2:-}" ] || { usage; exit 1; }; init_state "$2" ;;
  check) [ -n "${2:-}" ] || { usage; exit 1; }; check_state "$2" ;;
  help|--help|-h) usage ;;
  *) usage; exit 1 ;;
esac
