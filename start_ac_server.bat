@echo off
chcp 65001 >nul
cd /d "H:\SteamLibrary\steamapps\common\Assetto Corsa Dedicated Server"
start "AC Server" acServer.exe -c cfg\server_cfg.ini -e cfg\entry_list.ini
