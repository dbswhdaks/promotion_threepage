@echo off
chcp 65001 >nul
REM 부동산통계정보시스템(R-ONE) SttsApiTblData REST API 터미널 호출 (Windows CMD)

set "BASE_URL=https://www.reb.or.kr/r-one/openapi/SttsApiTblData.do"
set "KEY=f31c8dee66944d6aac6c9ae43a3b0e63"
set "STATBL_ID=A_2024_00900"
set "DTACYCLE_CD=YY"
set "WRTTIME_IDTFR_ID=2022"
set "TYPE=json"
set "P_INDEX=1"
set "P_SIZE=100"

set "URL=%BASE_URL%?KEY=%KEY%&STATBL_ID=%STATBL_ID%&DTACYCLE_CD=%DTACYCLE_CD%&WRTTIME_IDTFR_ID=%WRTTIME_IDTFR_ID%&Type=%TYPE%&pIndex=%P_INDEX%&pSize=%P_SIZE%"

echo 호출 URL: %URL%
echo.

curl -sS "%URL%"
