@echo off
setlocal
title McSecurity - GUI
cd /d "%~dp0"

set "PY="
py -3 --version >nul 2>nul
if not errorlevel 1 set "PY=py -3"
if not defined PY (
    python --version >nul 2>nul
    if not errorlevel 1 set "PY=python"
)
if not defined PY goto nopython

%PY% -c "import cryptography" >nul 2>nul
if errorlevel 1 (
    echo Installing required package cryptography...
    %PY% -m pip install -r requirements.txt
    if errorlevel 1 goto failed
)

echo Starting McSecurity window...
%PY% -m password_manager.password_manager_ui
if errorlevel 1 goto failed
exit /b 0

:nopython
echo.
echo ERROR: Python 3 was not found on this computer.
echo Install it from https://www.python.org/downloads/ and tick "Add python.exe to PATH".
echo.
pause
exit /b 1

:failed
echo.
echo ERROR: McSecurity did not start. Read the message above.
echo Try: py -3 -m pip install -r requirements.txt
echo.
pause
exit /b 1
