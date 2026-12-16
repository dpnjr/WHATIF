@echo off
chcp 65001 >nul
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 goto usepython
py -3 whatif_server.py
goto done
:usepython
python whatif_server.py
:done
if errorlevel 1 pause
