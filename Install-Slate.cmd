@echo off
rem Installs Slate and opens it. You can read every line: it gets Slate.zip from the address below, unpacks it with Windows' own
rem tools in a folder of its own, and runs the installer inside.
setlocal DisableDelayedExpansion
title Install Slate
set "NOW=%TIME: =0%"
set "NOW=%NOW::=%"
set "NOW=%NOW:.=%"
set "NOW=%NOW:,=%"
set "HERE=%TEMP%\Slate-%NOW%-%RANDOM%"
echo.
echo   Getting Slate...
mkdir "%HERE%" || goto trouble
cd /d "%HERE%" || goto trouble
"%SystemRoot%\System32\curl.exe" -q --silent --fail --max-redirs 0 --ssl-revoke-best-effort --proto "=https" --connect-timeout 15 --max-time 180 --output Slate.zip "https://southportlandmetroapa.github.io/slate/Slate.zip" || goto trouble
"%SystemRoot%\System32\tar.exe" -xf Slate.zip || goto trouble
call ".\Install Slate.cmd" %*
exit /b %ERRORLEVEL%

:trouble
echo.
if not exist "%LOCALAPPDATA%\Slate\Slate.cmd" goto nothing
echo   Slate couldn't be downloaded, so this opens the Slate already on this computer.
start "" /min cmd /c call "%LOCALAPPDATA%\Slate\Slate.cmd"
exit /b 0

:nothing
echo   Slate couldn't be downloaded. Check that this computer is online, then try again.
echo   If it keeps happening, tell whoever gave you Slate.
echo.
pause
exit /b 1
