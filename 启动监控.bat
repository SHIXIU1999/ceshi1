@echo off
chcp 65001 >nul
start "" wscript.exe "%~dp0silent-launch.vbs"
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:25776/"
