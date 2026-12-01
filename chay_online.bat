@echo off
chcp 65001 >nul
title NHOM 5 COFFEE - Chay online co domain tam thoi
echo ============================================
echo   NHOM 5 COFFEE - CHE DO ONLINE (DEMO)
echo   Domain se hien o dong "https://xxx.trycloudflare.com"
echo   Giu cua so nay mo khi dang dung. Tat = offline.
echo ============================================
if not exist cloudflared.exe (
  echo Dang tai cloudflared (lan dau tien, ~15MB)...
  curl -L -o cloudflared.exe https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe
)
start "NHOM5-CAFE-WEB" /min cmd /c "python web_cafe.py"
timeout /t 4 >nul
cloudflared.exe tunnel --url http://localhost:5000
pause
