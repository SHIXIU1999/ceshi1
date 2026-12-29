@echo off
chcp 65001 >nul
set "STARTUP_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
set "LNK_PATH=%STARTUP_DIR%\NetApiMonitor.lnk"
set "TARGET=%~dp0silent-launch.vbs"

if exist "%LNK_PATH%" (
    del "%LNK_PATH%"
    echo 已取消开机自启。
) else (
    powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%LNK_PATH%'); $s.TargetPath = 'wscript.exe'; $s.Arguments = '\"%TARGET%\"'; $s.WorkingDirectory = '%~dp0'; $s.WindowStyle = 7; $s.Save()"
    echo 已开启无黑窗开机自启！
)
pause
