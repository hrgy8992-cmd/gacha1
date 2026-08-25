@echo off
cd /d "%~dp0"

echo ============================================
echo   제비뽑기 서버 시작
echo ============================================
echo.
echo 아래 IPv4 주소를 확인해서, 휴대폰 브라우저에
echo   http://그IP주소:8000/
echo 로 접속하세요. (휴대폰이 이 PC와 같은 Wi-Fi에 연결되어 있어야 합니다)
echo.

ipconfig | findstr /R /C:"IPv4"

echo.
echo 서버를 끄려면 이 창을 닫거나 Ctrl+C를 누르세요.
echo ============================================
echo.

python -m http.server 8000

pause
