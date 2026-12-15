# 데모 사이트 백업 (GitHub Pages)

이엔컴퍼니 · 단골커넥트의 Netlify 데모 8종을 **한 저장소**에 그대로 담은 백업입니다.
각 페이지는 외부 라이브러리·이미지 없이 자체 완결된 단일 HTML이라 어떤 정적 호스팅에서도 동작합니다.

| 경로 | 데모 | 원본(Netlify) |
|---|---|---|
| `/company/` | **이엔컴퍼니 공식 홈페이지** (회사 소개·4대 서비스·라이브 데모 7종·문의) | — (직접 제작) |
| `/` | 데모 모음 목차 (내부용, noindex) | — |
| `/check/` | 1분 자가진단 랜딩 | https://dangol-check.netlify.app |
| `/demo/` | 단골커넥트 상담 접수 데모 | https://dangolconnect-demo.netlify.app |
| `/seller/` | 당근 판매자 1기 판매보고 데모 | https://danggeun-seller-1gi.netlify.app |
| `/market-seller/` | **마켓셀러 주문·송장·품절·일일정산 자동화 데모** (쿠팡·스마트스토어·지마켓·옥션·11번가) | — (직접 제작) |
| `/hope-accounting/` | **통장 엑셀 → 희망이음 회계 자동 입력 4단계 데모** (은행 3종·과목 자동 분류·결의서 등록) | — (직접 제작) |
| `/rose-ngo/` | **사단법인 로즈인터내셔널 NGO 홈페이지 제안 시안** (15개 메뉴·30페이지 구조, 일시/결연 후원 탭, 캠페인 상세, 공지·활동소식, MRM 연결 안내) | — (직접 제작) |
| `/db/tax/` | 법인 세무·경정청구 DB | https://dangol-tax-db.netlify.app |
| `/db/policy/` | 정책자금·정부지원금 진단 DB | https://boisterous-marigold-14d555.netlify.app |
| `/db/rent/` | 장기렌트·리스 견적 DB | https://incomparable-bienenstitch-c63c5c.netlify.app |
| `/db/interior/` | 병원·상가 인테리어 상담 DB | https://astounding-mousse-75843f.netlify.app |

공개 URL 형식: `https://yunkiwang0248-cloud.github.io/dangol-demos/check/` 처럼 `<저장소>/<경로>`.

**현재 상태 (2026-12-11 12:01 KST): 배포 완료 · 라이브.**
저장소 `yunkiwang0248-cloud/dangol-demos`(Public) → Settings → Pages → Source: Deploy from a branch → `main` / `(root)` → 상태 `built`.
8개 경로 전부 HTTP 200, 원본 파일과 바이트 동일 확인.

| 데모 | 백업(GitHub Pages) |
|---|---|
| **공식 홈페이지** | https://yunkiwang0248-cloud.github.io/dangol-demos/company/ |
| 1분 자가진단 랜딩 | https://yunkiwang0248-cloud.github.io/dangol-demos/check/ |
| 단골커넥트 상담 데모 | https://yunkiwang0248-cloud.github.io/dangol-demos/demo/ |
| 당근셀러 판매보고 | https://yunkiwang0248-cloud.github.io/dangol-demos/seller/ |
| 마켓셀러 주문·송장·정산 | https://yunkiwang0248-cloud.github.io/dangol-demos/market-seller/ |
| 통장 엑셀→희망이음 4단계 | https://yunkiwang0248-cloud.github.io/dangol-demos/hope-accounting/ |
| **로즈인터내셔널 NGO 시안** | https://yunkiwang0248-cloud.github.io/dangol-demos/rose-ngo/ |
| 법인 세무·경정청구 DB | https://yunkiwang0248-cloud.github.io/dangol-demos/db/tax/ |
| 정책자금 진단 DB | https://yunkiwang0248-cloud.github.io/dangol-demos/db/policy/ |
| 장기렌트 견적 DB | https://yunkiwang0248-cloud.github.io/dangol-demos/db/rent/ |
| 인테리어 상담 DB | https://yunkiwang0248-cloud.github.io/dangol-demos/db/interior/ |
| 전체 목차(내부용) | https://yunkiwang0248-cloud.github.io/dangol-demos/ |

## 배포 (다시 올릴 때)

전제: 공개 저장소 `yunkiwang0248-cloud/dangol-demos` 가 있고, Pickle GitHub 앱이 그 저장소를 볼 수 있어야 합니다.

```bash
cd sites/dangol-demos
./deploy.sh yunkiwang0248-cloud dangol-demos
```

`deploy.sh`가 푸시 → 8개 URL HTTP 200 확인까지 합니다.
- Pages는 **이미 켜져 있으므로** 푸시만으로 몇십 초 안에 반영됩니다.
- Pickle 앱 토큰에는 Pages 관리 권한이 없어(`Resource not accessible by integration`) API로는 Pages를 새로 켜지 못합니다.
  새 저장소에 처음 켜야 할 때는 저장소 → **Settings → Pages → Source: Deploy from a branch → main / (root) → Save** 를 소유자가 한 번 눌러야 합니다(2026-12-11 이렇게 켰습니다).

## 주의 (기능 차이)

- `/seller/`의 판매보고 제출은 원본에서 **Netlify Forms** 접수함으로 POST합니다. GitHub Pages에는 그 접수함이 없어
  전송 실패 시 페이지가 **기기 로컬 보관(outbox)** 으로 넘어갑니다. 페이지 안 `CONFIG.appsScriptUrl` 또는
  브라우저 localStorage `LS_ENDPOINT`에 Apps Script 웹앱 주소를 넣으면 시트 직결 모드로 동작합니다.
- 그 외 6종은 서버 기능을 쓰지 않아 원본과 동일하게 동작합니다.
- Netlify 원본은 그대로 두고 병행 운영합니다(이미 발송한 메일 링크 보호).

## 공식 홈페이지 (`/company/`)

- 외부 공개용 1페이지 사이트. 로고는 `company/logo.png`(원본)와 `company/logo-mark-140.png`(투명 마크, 네비·푸터용).
- 파비콘 `company/favicon-64.png`, 애플터치아이콘 `company/apple-touch-icon.png`, `og:image`는 `company/logo.png`.
- 회사 정보(상호·대표자·사업자등록번호·주소·연락처)는 `company/index.html` 푸터에서 수정합니다.

## 수정 방법

각 폴더의 `index.html` 한 파일만 고치고 푸시하면 1분 안에 반영됩니다.
