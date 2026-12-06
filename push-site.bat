@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Uploading rowadact.github.io to GitHub...
git add -A
git commit -m "update %date% %time%"
git push -u origin main
echo.
if errorlevel 1 (echo FAILED - send a screenshot of this window) else (echo DONE - the site updates in 1-2 minutes)
pause
