#!/bin/bash
# ربط هذا المجلد بمستودع GitHub — يُشغَّل مرة وحدة فقط. النتيجة في github_log.txt
cd "$(dirname "$0")" || exit 1
{
  if ! git --version; then
    echo "GIT_MISSING"; xcode-select --install
  else
    [ -d .git ] || git init -q -b main
    git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/Ghalaabdu/digital-sports-academy.git
    git config user.name "Ghala Abdullah"
    git config user.email "Ghalaabdu@users.noreply.github.com"
    git fetch -q origin main && git reset -q --mixed origin/main   # يربط بدون ما يغيّر ملفاتك
    echo "== STATUS"; git status --short
    echo "== OK"
  fi
} > github_log.txt 2>&1
cat github_log.txt
echo "✅ انتهى — تقدرين تسكّرين النافذة"
