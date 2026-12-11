# 데모 사이트 백업 (GitHub Pages)

이엔컴퍼니 · 단골커넥트의 Netlify 데모 8종을 **한 저장소**에 그대로 담은 백업입니다.
각 페이지는 외부 라이브러리·이미지 없이 자체 완결된 단일 HTML이라 어떤 정적 호스팅에서도 동작합니다.

| 경로 | 데모 | 원본(Netlify) |
|---|---|---|
| `/` | 데모 모음 목차 (내부용, noindex) | — |
| `/check/` | 1분 자가진단 랜딩 | https://dangol-check.netlify.app |
| `/demo/` | 단골커넥트 상담 접수 데모 | https://dangolconnect-demo.netlify.app |
| `/seller/` | 당근 판매자 1기 판매보고 데모 | https://danggeun-seller-1gi.netlify.app |
| `/db/tax/` | 법인 세무·경정청구 DB | https://dangol-tax-db.netlify.app |
| `/db/policy/` | 정책자금·정부지원금 진단 DB | https://boisterous-marigold-14d555.netlify.app |
| `/db/rent/` | 장기렌트·리스 견적 DB | https://incomparable-bienenstitch-c63c5c.netlify.app |
| `/db/interior/` | 병원·상가 인테리어 상담 DB | https://astounding-mousse-75843f.netlify.app |

공개 URL 형식: `https://yunkiwang0248-cloud.github.io/dangol-demos/check/` 처럼 `<저장소>/<경로>`.

## 배포 (한 번만 하면 됨)

전제: GitHub 계정에 `dangol-demos` 공개 저장소가 있고, Pickle GitHub 앱이 그 저장소를 볼 수 있어야 합니다.
(앱 토큰은 사용자 계정의 저장소를 새로 만들 수 없어 이 두 단계는 저장소 소유자만 할 수 있습니다.)

```bash
cd sites/dangol-demos
./deploy.sh yunkiwang0248-cloud dangol-demos
```

`deploy.sh`가 푸시 → GitHub Pages 활성화 → 8개 URL HTTP 200 확인까지 합니다.

## 주의 (기능 차이)

- `/seller/`의 판매보고 제출은 원본에서 **Netlify Forms** 접수함으로 POST합니다. GitHub Pages에는 그 접수함이 없어
  전송 실패 시 페이지가 **기기 로컬 보관(outbox)** 으로 넘어갑니다. 페이지 안 `CONFIG.appsScriptUrl` 또는
  브라우저 localStorage `LS_ENDPOINT`에 Apps Script 웹앱 주소를 넣으면 시트 직결 모드로 동작합니다.
- 그 외 6종은 서버 기능을 쓰지 않아 원본과 동일하게 동작합니다.
- Netlify 원본은 그대로 두고 병행 운영합니다(이미 발송한 메일 링크 보호).

## 수정 방법

각 폴더의 `index.html` 한 파일만 고치고 푸시하면 1분 안에 반영됩니다.
