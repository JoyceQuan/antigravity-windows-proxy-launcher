@echo off
setlocal
set "APP_DIR=%LOCALAPPDATA%\Programs\antigravity"
set "APP_EXE=%APP_DIR%\Antigravity.exe"
if not exist "%APP_EXE%" (
    echo Antigravity.exe was not found at "%APP_EXE%".
    pause
    exit /b 1
)

tasklist /FI "IMAGENAME eq Antigravity.exe" /NH | findstr /I /B /C:"Antigravity.exe" >nul
if not errorlevel 1 (
    echo Quit Antigravity completely, then open this launcher again.
    pause
    exit /b 1
)

powershell.exe -NoProfile -NonInteractive -Command "$client = [System.Net.Sockets.TcpClient]::new(); try { if (-not $client.ConnectAsync('127.0.0.1', 7890).Wait(1000) -or -not $client.Connected) { exit 1 } } catch { exit 1 } finally { $client.Dispose() }"
if errorlevel 1 (
    echo Clash Verge is not accepting connections on 127.0.0.1:7890.
    echo Start Clash Verge and check its proxy port, then try again.
    pause
    exit /b 1
)

set "HTTP_PROXY=http://127.0.0.1:7890"
set "HTTPS_PROXY=http://127.0.0.1:7890"
set "NO_PROXY=localhost,127.0.0.1,::1"
start "" /D "%APP_DIR%" "%APP_EXE%"
if errorlevel 1 (
    echo Antigravity could not start.
    pause
    exit /b 1
)
exit /b 0
