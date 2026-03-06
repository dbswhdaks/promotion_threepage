# R-ONE API 터미널 호출 스크립트

## 빠른 실행

### Bash (Git Bash, WSL, Linux, macOS)
```bash
./scripts/reb-api.sh
```

### Windows CMD
```cmd
scripts\reb-api.bat
```

### curl 직접 호출 (가장 간단)
```bash
curl "https://www.reb.or.kr/r-one/openapi/SttsApiTblData.do?KEY=f31c8dee66944d6aac6c9ae43a3b0e63&STATBL_ID=A_2024_00900&DTACYCLE_CD=YY&WRTTIME_IDTFR_ID=2022&Type=json&pIndex=1&pSize=100"
```

## reb-api.sh 옵션

| 옵션 | 설명 | 기본값 |
|------|------|--------|
| `-k` | 인증키 | f31c8dee66944d6aac6c9ae43a3b0e63 |
| `-s` | 통계표ID | A_2024_00900 |
| `-d` | 데이터주기 (YY/MM/QQ) | YY |
| `-w` | 기준시점 | 2022 |
| `-t` | 출력형식 (json/xml) | json |
| `-i` | 페이지 | 1 |
| `-z` | 페이지당 건수 | 100 |
| `-o` | 결과 저장 파일 | - |
| `-p` | JSON 예쁘게 출력 (jq 필요) | - |
| `-h` | 도움말 | - |

### 예시
```bash
# 기본 호출
./scripts/reb-api.sh

# 2023년 데이터, 예쁘게 출력
./scripts/reb-api.sh -w 2023 -p

# 결과를 파일로 저장
./scripts/reb-api.sh -o result.json

# XML 형식으로 요청
./scripts/reb-api.sh -t xml
```
