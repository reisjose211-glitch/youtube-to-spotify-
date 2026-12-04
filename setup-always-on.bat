@echo off
rem One-time setup for an always-on PC. Right-click this file > "Run as administrator".
cd /d "%~dp0"

net session >nul 2>nul
if errorlevel 1 (
    echo Please right-click this file and choose "Run as administrator".
    pause
    exit /b 1
)

echo.
echo [1/5] Python 3.12
if exist "%LOCALAPPDATA%\Programs\Python\Python312\python.exe" (
    echo Already installed.
) else (
    winget install --id Python.Python.3.12 -e --scope user --accept-package-agreements --accept-source-agreements
)

echo.
echo [2/5] Tailscale
if exist "%ProgramFiles%\Tailscale\tailscale.exe" (
    echo Already installed.
) else (
    winget install --id Tailscale.Tailscale -e --accept-package-agreements --accept-source-agreements
)

echo.
echo [3/5] Allow port 8000 through the firewall
netsh advfirewall firewall delete rule name="YouTube to MP3" >nul 2>nul
netsh advfirewall firewall add rule name="YouTube to MP3" dir=in action=allow protocol=TCP localport=8000 profile=any

echo.
echo [4/5] Never sleep while plugged in
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0

echo.
echo [5/5] Start the app automatically when you sign in to Windows
set "STARTUP=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"
> "%STARTUP%\YouTube to MP3.bat" echo @echo off
>> "%STARTUP%\YouTube to MP3.bat" echo start "YouTube to MP3" /min "%~dp0start.bat"

echo.
echo Done. Next:
echo   1. Open Tailscale from the Start menu and sign in with the SAME account as your iPhone.
echo   2. Double-click start.bat once now (the first run takes a few minutes).
echo   3. The Tailscale address of this PC (100.x.x.x) is shown in the Tailscale window.
echo      On your iPhone, open Safari at  http://THAT-ADDRESS:8000
pause
