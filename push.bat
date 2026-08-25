@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================
echo   가챠 제비뽑기 GitHub 푸시
echo ============================================
echo.

git rev-parse --is-inside-work-tree >nul 2>&1
if errorlevel 1 (
  echo 이 폴더는 git 저장소가 아닙니다.
  pause
  exit /b 1
)

set "MSG="
set /p MSG=커밋 메시지 입력 (엔터만 누르면 자동 생성):
if "%MSG%"=="" set "MSG=Update %date% %time%"

git add .
git commit -m "%MSG%"
git push

echo.
echo ============================================
echo   완료! GitHub Pages가 1분 내 재배포됩니다.
echo   https://hrgy8992-cmd.github.io/gacha1/
echo ============================================
pause
