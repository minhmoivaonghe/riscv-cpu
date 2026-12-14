#!/bin/bash
cd "$(dirname "$0")"

git pull --rebase --autostash -q || { echo "Pull lỗi, dừng."; exit 1; }
git add -A

if git diff --cached --quiet; then
    echo "Không có thay đổi mới."
else
    git commit -q -m "${1:-update}"
    echo "Đã commit."
fi

git push -q && echo "Đã đẩy lên GitHub. Xem tab Actions."
