#!/usr/bin/env bash
# 배포된 페이지(공식 홈페이지·데모 9종)가 실제로 열리는지 확인한다.
# 사용법: ./verify.sh [base_url]   (기본: https://yunkiwang0248-cloud.github.io/dangol-demos)
set -uo pipefail
BASE="${1:-https://yunkiwang0248-cloud.github.io/dangol-demos}"
BASE="${BASE%/}"
PATHS=("/" "/company/" "/check/" "/demo/" "/seller/" "/db/tax/" "/db/policy/" "/db/rent/" "/db/interior/" "/yoto/" "/hope-accounting/")
fail=0
for p in "${PATHS[@]}"; do
  url="$BASE$p"
  out=$(curl -s -m 20 -w '\n%{http_code} %{size_download}' "$url" || true)
  code=$(printf '%s' "$out" | tail -n1 | cut -d' ' -f1)
  size=$(printf '%s' "$out" | tail -n1 | cut -d' ' -f2)
  title=$(printf '%s' "$out" | grep -o '<title>[^<]*</title>' | head -1 | sed 's/<[^>]*>//g')
  if [ "$code" = "200" ] && [ "${size:-0}" -gt 2000 ]; then
    printf 'OK   %-70s %s bytes  %s\n' "$url" "$size" "$title"
  else
    printf 'FAIL %-70s HTTP %s (%s bytes)\n' "$url" "$code" "$size"
    fail=1
  fi
done
exit $fail
