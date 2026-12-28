@echo off
rem Build and flash a motor test: test.cmd, test.cmd table, test.cmd lift ... (see scripts\test.ps1)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\test.ps1" %*
if "%~1"=="" pause
