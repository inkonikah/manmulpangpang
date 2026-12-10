#!/usr/bin/env bash
# 만물팡팡 링크 페이지 배포
#   이 폴더(= inkonikah/manmulpangpang 의 main 브랜치 체크아웃)의 내용을
#   GitHub Pages(main 브랜치)로 푸시합니다.
#   사용: bash deploy.sh ["커밋 메시지"]
set -euo pipefail
cd "$(dirname "$0")"

if [ "$(git rev-parse --abbrev-ref HEAD)" != "main" ]; then
  echo "main 브랜치가 아닙니다. 먼저: git checkout main"
  exit 1
fi

MSG="${1:-만물팡팡 링크 페이지 업데이트: $(date '+%Y-%m-%d %H:%M KST')}"

git add -A
if git diff --cached --quiet; then
  echo "변경 사항 없음 — 배포할 것이 없습니다."
  exit 0
fi
git -c user.name="inkonikah" -c user.email="inkonikah@inkonikah.com" commit -m "$MSG"
git push origin main
echo "푸시 완료: $(git rev-parse --short HEAD)"
echo "→ https://inkonikah.github.io/manmulpangpang/  (반영까지 30~60초)"
