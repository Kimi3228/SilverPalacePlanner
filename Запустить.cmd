@echo off
setlocal
title Silver Palace
if not exist "%~dp0SilverPalace.py" (
    echo Put SilverPalace.py next to this launcher.
    pause
    exit /b 1
)
python -c "import sys; sys.exit(sys.version_info < (3,10))" >nul 2>nul
if not errorlevel 1 (
    set "RUNNER=python"
    goto ready
)
py -3 -c "import sys; sys.exit(sys.version_info < (3,10))" >nul 2>nul
if not errorlevel 1 (
    set "RUNNER=py -3"
    goto ready
)
echo Please install Python 3.10 or later from python.org.
pause
exit /b 1
:ready
if /I "%~1"=="--help" (
    %RUNNER% -X utf8 "%~dp0SilverPalace.py" --help
    exit /b
)
%RUNNER% -X utf8 "%~dp0SilverPalace.py"
if errorlevel 1 pause
