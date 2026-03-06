# 네이버 서치어드바이저 웹마스터 도구 등록 가이드

## 1. 사이트 등록 절차

### 1단계: 서치어드바이저 접속
- [네이버 서치어드바이저](https://searchadvisor.naver.com/) 접속
- 네이버 로그인 후 **사이트 등록** 클릭

### 2단계: 사이트 URL 입력
- **사이트 주소**: `https://kboat.shop`
- HTTPS 사용 (SSL 필수)
- 쿼리 문자열 없이 최상위 URL만 입력

### 3단계: 소유권 확인 (둘 중 하나 선택)

#### 방법 A: HTML 메타태그 (현재 적용됨)
`index.html`의 `<head>` 내에 이미 적용됨:
```html
<meta name="naver-site-verification" content="ffbb3eece36eba67b70400780904406adc81de90" />
```
- ⚠️ **주의**: 메타태그는 1년마다 갱신 필요

#### 방법 B: HTML 파일 업로드 (권장 - 갱신 불필요)
1. 서치어드바이저에서 **HTML 파일 업로드** 방식 선택
2. `naververify.html` 파일 다운로드
3. `https://kboat.shop/naververify.html` 경로에 업로드
4. 서치어드바이저에서 **확인** 클릭

> **소유확인 시 주의사항** (네이버 공식)
> - 메타태그는 반드시 `<head>` 태그 내에만 배치
> - JavaScript, meta refresh, 쿠키 기반 리다이렉션 미지원
> - frame 태그 내 배치 불가

---

## 2. 수집 요청 제출 (등록 후)

### RSS 제출 (필수 권장)
- **경로**: 요청 > RSS 제출
- **RSS 주소**: `https://kboat.shop/feed.xml`
- **조건**: item 1개 이상 ✓, 전체 본문 공개 ✓, 10MB 미만 ✓

### 사이트맵 제출
- **경로**: 요청 > 사이트맵 제출
- **사이트맵 주소**: `https://kboat.shop/sitemap.xml`
- robots.txt에 이미 명시되어 있어 자동 인식 가능

### 수집요청 확인
- **경로**: 요청 > 수집요청 현황
- 제출 후 1~2일 내 반영 확인

---

## 3. 적용된 최적화 항목

| 항목 | 파일 | 상태 |
|------|------|------|
| 소유권 확인 (메타태그) | index.html | ✅ |
| 소유권 확인 (HTML 파일) | naververify.html | ✅ (선택) |
| robots.txt | robots.txt | ✅ Yeti Allow |
| 사이트맵 | sitemap.xml | ✅ |
| RSS 피드 | feed.xml | ✅ (ttl, copyright, webMaster 포함) |
| 네이버 봇 메타 | naverbot, Yeti | ✅ index, follow |
| Open Graph | og:title, og:description, og:image, og:url | ✅ |
| canonical URL | index.html | ✅ |
| 모바일 최적화 | viewport, mobile-web-app | ✅ |

---

## 4. 등록 체크리스트

- [ ] [서치어드바이저](https://searchadvisor.naver.com/) 접속 및 로그인
- [ ] 사이트 등록 (`https://kboat.shop`)
- [ ] 소유확인 완료 (메타태그 또는 HTML 파일)
- [ ] RSS 제출 (`https://kboat.shop/feed.xml`)
- [ ] 사이트맵 제출 (`https://kboat.shop/sitemap.xml`)
- [ ] 수집요청 현황에서 확인

---

## 5. 색인 및 노출

- **색인 기간**: 등록 후 약 **14~16일** 소요
- **노출**: 네이버 검색 로직에 따라 결정 (등록만으로 100% 노출 보장 아님)
- **리포트**: 소유확인 후 웹마스터도구에서 수집/색인/노출 정보 확인 가능

---

## 6. 참고사항

- **og-image.png**: 1200×630px 권장 (소셜 미리보기)
- **RSS 갱신**: 콘텐츠 추가 시 feed.xml의 `lastBuildDate`, `pubDate` 업데이트
- **사이트맵 갱신**: 페이지 추가 시 sitemap.xml의 `lastmod` 업데이트
- **HTTPS 리다이렉션**: HTTP 접속 시 HTTPS로 301/302 리다이렉트 권장
