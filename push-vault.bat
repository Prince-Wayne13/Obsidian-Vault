@echo off
title Pushing Obsidian Vault to GitHub
cd /d "%~dp0"

echo.
echo === Saving changes ===
git add -A
git commit -m "Vault sync %date% %time%"

echo.
echo === Pulling latest from GitHub ===
git pull --rebase --autostash origin main

echo.
echo === Pushing to GitHub ===
git push origin main

echo.
echo Done! Window closes in 5 seconds...
timeout /t 5 >nul
