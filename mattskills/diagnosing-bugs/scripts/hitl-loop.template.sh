#!/usr/bin/env bash
# 人在回路（Human-in-the-loop）中的复现回路。
# 复制此文件，修改下面的步骤，然后运行。
# agent 运行该脚本；用户在终端里按提示操作。
#
# 用法：
#   bash hitl-loop.template.sh
#
# 两个辅助函数：
#   step "<instruction>"          → 显示指令，等待按回车
#   capture VAR "<question>"      → 显示问题，读取回答存入 VAR
#
# 结束时，捕获到的值以 KEY=VALUE 形式打印出来，供 agent 解析。
#
# `capture` 会把值回显到终端，agent 可以从那里读到，
# 所以用它来捕获观察结果；需要用户登录之类的事情留给 `step`。

set -euo pipefail

step() {
  printf '\n>>> %s\n' "$1"
  read -r -p "    [完成后按回车] " _
}

capture() {
  local var="$1" question="$2" answer
  printf '\n>>> %s\n' "$question"
  read -r -p "    > " answer
  printf -v "$var" '%s' "$answer"
}

# --- 在下方编辑 ---------------------------------------------------------

step "在 http://localhost:3000 打开应用并登录。"

capture ERRORED "点击 'Export' 按钮。它抛出错误了吗？(y/n)"

capture ERROR_MSG "粘贴错误信息（或输入 'none'）："

# --- 在上方编辑 ---------------------------------------------------------

printf '\n--- 捕获结果 ---\n'
printf 'ERRORED=%s\n' "$ERRORED"
printf 'ERROR_MSG=%s\n' "$ERROR_MSG"
