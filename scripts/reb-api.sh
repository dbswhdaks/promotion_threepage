#!/usr/bin/env bash
# 부동산통계정보시스템(R-ONE) SttsApiTblData REST API 터미널 호출 스크립트

BASE_URL="https://www.reb.or.kr/r-one/openapi/SttsApiTblData.do"

# 기본 파라미터 (필요시 수정)
KEY="${KEY:-f31c8dee66944d6aac6c9ae43a3b0e63}"
STATBL_ID="${STATBL_ID:-A_2024_00900}"
DTACYCLE_CD="${DTACYCLE_CD:-YY}"
WRTTIME_IDTFR_ID="${WRTTIME_IDTFR_ID:-2022}"
TYPE="${TYPE:-json}"
P_INDEX="${P_INDEX:-1}"
P_SIZE="${P_SIZE:-100}"

# 옵션 파싱
OUTPUT_FILE=""
PRETTY=0

while getopts "k:s:d:w:t:i:z:o:ph" opt; do
  case $opt in
    k) KEY="$OPTARG" ;;
    s) STATBL_ID="$OPTARG" ;;
    d) DTACYCLE_CD="$OPTARG" ;;
    w) WRTTIME_IDTFR_ID="$OPTARG" ;;
    t) TYPE="$OPTARG" ;;
    i) P_INDEX="$OPTARG" ;;
    z) P_SIZE="$OPTARG" ;;
    o) OUTPUT_FILE="$OPTARG" ;;
    p) PRETTY=1 ;;
    h)
      echo "사용법: $0 [옵션]"
      echo ""
      echo "옵션:"
      echo "  -k KEY              인증키 (기본: f31c8dee66944d6aac6c9ae43a3b0e63)"
      echo "  -s STATBL_ID        통계표ID (기본: A_2024_00900)"
      echo "  -d DTACYCLE_CD      데이터주기 YY/MM/QQ (기본: YY)"
      echo "  -w WRTTIME_IDTFR_ID 기준시점 (기본: 2022)"
      echo "  -t TYPE             출력형식 json/xml (기본: json)"
      echo "  -i P_INDEX          페이지 (기본: 1)"
      echo "  -z P_SIZE           페이지당 건수 (기본: 100)"
      echo "  -o FILE             결과를 파일로 저장"
      echo "  -p                  JSON 예쁘게 출력 (jq 필요)"
      echo "  -h                  도움말"
      exit 0
      ;;
  esac
done

URL="${BASE_URL}?KEY=${KEY}&STATBL_ID=${STATBL_ID}&DTACYCLE_CD=${DTACYCLE_CD}&WRTTIME_IDTFR_ID=${WRTTIME_IDTFR_ID}&Type=${TYPE}&pIndex=${P_INDEX}&pSize=${P_SIZE}"

echo "호출 URL: $URL" >&2
echo "" >&2

if [ -n "$OUTPUT_FILE" ]; then
  curl -sS "$URL" -o "$OUTPUT_FILE"
  if [ $? -eq 0 ]; then
    echo "결과가 $OUTPUT_FILE 에 저장되었습니다." >&2
    if [ "$PRETTY" -eq 1 ] && [ "$TYPE" = "json" ] && command -v jq &>/dev/null; then
      jq . "$OUTPUT_FILE"
    else
      cat "$OUTPUT_FILE"
    fi
  else
    echo "오류: API 호출 실패" >&2
    exit 1
  fi
else
  RESPONSE=$(curl -sS "$URL")
  if [ $? -ne 0 ]; then
    echo "오류: API 호출 실패" >&2
    exit 1
  fi
  if [ "$PRETTY" -eq 1 ] && [ "$TYPE" = "json" ] && command -v jq &>/dev/null; then
    echo "$RESPONSE" | jq .
  else
    echo "$RESPONSE"
  fi
fi
