@echo off
chcp 65001 >nul
cd /d "D:\Hämtade filer\stracker-V3.5.1"

rem Launch sTracker in the same console so logs stay visible
stracker.exe --stracker_ini stracker.ini

pause
