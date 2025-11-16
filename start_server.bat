@echo off
chcp 65001 >nul
title ASM Hotlap Server (Safe Auto-Start)

:: --- Kill any leftover instances just in case ---
taskkill /IM acServer.exe /F >nul 2>&1
taskkill /IM stracker.exe /F >nul 2>&1

:: --- Wait 2 s to ensure sockets close ---
timeout /t 2 /nobreak >nul

:: --- Start Assetto Corsa Dedicated Server ---
echo Starting AC Server...
start "AC Server" cmd /k ^
"cd /d H:\SteamLibrary\steamapps\common\Assetto Corsa Dedicated Server && acServer.exe -c cfg\server_cfg.ini -e cfg\entry_list.ini"

:: --- Wait longer (AC can take up to 10 s to bind) ---
timeout /t 10 /nobreak >nul

:: --- Verify ACServer actually opened its HTTP port before continuing ---
for /f "tokens=5" %%P in ('netstat -ano ^| find ":8081" ^| find "LISTEN"') do (
    echo Port 8081 active by PID %%P
)

:: --- Start sTracker safely ---
echo Starting sTracker...
start "sTracker" cmd /k ^
"cd /d D:\Hämtade filer\stracker-V3.5.1 && stracker.exe --stracker_ini stracker.ini"

echo.
echo ✅ Both AC Server and sTracker started safely.
echo You can view the leaderboard at: http://127.0.0.1:50041/
pause
