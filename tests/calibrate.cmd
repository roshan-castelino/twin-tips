@echo off
rem Calibration: move each motor from the keyboard, see the positions, set the origins. See tests\scripts\calibrate.py.
cd /d "%~dp0.."
".venv\Scripts\python.exe" tests\scripts\calibrate.py %*
pause
