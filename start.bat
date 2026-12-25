@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
  py -3 server.py --open %*
  goto :done
)
where python >nul 2>nul
if %errorlevel%==0 (
  python server.py --open %*
  goto :done
)
where python3 >nul 2>nul
if %errorlevel%==0 (
  python3 server.py --open %*
  goto :done
)

echo Python 3 was not found on PATH.
echo You can still open hex-path-composer.html directly in Chrome or Edge.
pause
exit /b 1

:done
if not %errorlevel%==0 pause
