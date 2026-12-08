#!/bin/bash
# يرفع كل تعديلاتك على GitHub بنقرتين. ملف .env وقاعدة البيانات ما ينرفعون أبداً.
cd "$(dirname "$0")" || exit 1
if git status --porcelain | grep -qE '^( D|D )'; then
  echo "⚠️ فيه ملفات بتنحذف من GitHub، ما رفعت شي. هذي هي:"; git status --short | grep -E '^( D|D )'
  read -n 1 -s -r -p "اضغطي أي زر للإغلاق"; exit 1
fi
git add -A
if git diff --cached --quiet; then echo "ما فيه تعديلات جديدة."; else
  git commit -q -m "تحديث $(date '+%Y-%m-%d %H:%M')" && git push origin main && echo "✅ تم الرفع على GitHub"
fi
read -n 1 -s -r -p "اضغطي أي زر للإغلاق"
