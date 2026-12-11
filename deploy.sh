#!/usr/bin/env bash
# 데모 사이트를 GitHub Pages로 배포한다.
# 사용법: ./deploy.sh [owner] [repo]
set -euo pipefail

OWNER="${1:-yunkiwang0248-cloud}"
REPO="${2:-dangol-demos}"
BRANCH="main"
DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$DIR"

echo "== 1) 저장소 접근 확인: $OWNER/$REPO"
if ! gh repo view "$OWNER/$REPO" --json name,visibility,url >/tmp/repo.json 2>/dev/null; then
  echo "!! 저장소를 볼 수 없습니다. 저장소가 있는지, Pickle GitHub 앱이 그 저장소를 볼 수 있는지 확인하세요."
  echo "   저장소 만들기: https://github.com/new?name=$REPO&visibility=public"
  echo "   앱 설치/저장소 추가: https://github.com/apps/pickle/installations/new"
  exit 2
fi
cat /tmp/repo.json; echo

echo "== 2) 커밋 & 푸시"
git add -A
git -c user.name="$OWNER" -c user.email="$OWNER@users.noreply.github.com" \
  commit -m "데모 8종 백업 (GitHub Pages)" || echo "   (커밋할 변경 없음)"
git branch -M "$BRANCH"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/$OWNER/$REPO.git"

# 저장소를 만들 때 README를 체크했다면 원격에 커밋이 있다 → 합친 뒤 푸시한다(우리 파일 우선).
if git fetch -q origin "$BRANCH" 2>/dev/null; then
  echo "   원격 $BRANCH 에 기존 커밋이 있어 병합합니다"
  git -c user.name="$OWNER" -c user.email="$OWNER@users.noreply.github.com" \
    merge --no-edit --allow-unrelated-histories -X ours "origin/$BRANCH" \
    || { echo "!! 병합 실패 — 원격 내용을 확인하세요"; exit 3; }
fi
git push -u origin "$BRANCH"

echo "== 3) GitHub Pages 활성화"
gh api -X POST "repos/$OWNER/$REPO/pages" \
  -f 'source[branch]='"$BRANCH" -f 'source[path]=/' 2>/dev/null \
  || gh api -X PUT "repos/$OWNER/$REPO/pages" \
       -f 'source[branch]='"$BRANCH" -f 'source[path]=/' 2>/dev/null \
  || { echo "   !! API로 켜지 못했습니다. 저장소 → Settings → Pages → Source: Deploy from a branch →"; echo "      Branch: $BRANCH / (root) → Save 를 한 번 눌러 주세요(권한이 있는 사람만 가능)."; }
gh api "repos/$OWNER/$REPO/pages" --jq '{status: .status, url: .html_url, source: .source}' || true

echo "== 4) 빌드 대기"
BASE="https://$OWNER.github.io/$REPO"
for i in $(seq 1 30); do
  code=$(curl -s -o /dev/null -w '%{http_code}' -m 15 "$BASE/check/" || true)
  echo "   [$i] $BASE/check/ -> $code"
  [ "$code" = "200" ] && break
  sleep 10
done

echo "== 5) 10개 경로 검증"
"$DIR/verify.sh" "$BASE"
