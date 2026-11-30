@echo off
setlocal EnableExtensions
title Syncing Obsidian vault
set "NEEDPAUSE=0"

rem ---- go to the repo root (works wherever this file sits inside the repo)
cd /d "%~dp0"
set "ROOT="
for /f "usebackq delims=" %%i in (`git rev-parse --show-toplevel 2^>nul`) do set "ROOT=%%i"
if not defined ROOT goto :norepo
cd /d "%ROOT%"

set "HERE=%~dp0"
set "PATCHDIR=%HERE%_patches"
if not exist "%PATCHDIR%" mkdir "%PATCHDIR%"
if not exist "%PATCHDIR%\applied" mkdir "%PATCHDIR%\applied"
if not exist "%PATCHDIR%\failed" mkdir "%PATCHDIR%\failed"

rem ---- keep patch files off GitHub (they can contain private files)
if not exist ".git\info" mkdir ".git\info"
findstr /x /c:"_patches/" ".git\info\exclude" >nul 2>&1
if not errorlevel 1 goto :ex1
echo.>>".git\info\exclude"
echo _patches/>>".git\info\exclude"
:ex1
findstr /x /c:"*.patch" ".git\info\exclude" >nul 2>&1
if not errorlevel 1 goto :ex2
echo.>>".git\info\exclude"
echo *.patch>>".git\info\exclude"
:ex2

rem ---- is there a patch waiting? (next to this file, or in the _patches folder)
set "HAVE=0"
for %%F in ("%PATCHDIR%\*.patch" "%HERE%*.patch") do set "HAVE=1"
if "%HAVE%"=="0" goto :nowarn
tasklist /fi "imagename eq Obsidian.exe" 2>nul | find /i "Obsidian.exe" >nul
if errorlevel 1 goto :nowarn
echo.
echo A patch is waiting and Obsidian is open. Closing Obsidian first is safer.
choice /c YN /m "Apply the patch anyway"
if errorlevel 2 set "HAVE=0"
:nowarn

echo.
echo === Saving your changes ===
git add -A >nul 2>&1
git diff --cached --quiet
if errorlevel 1 git commit -q -m "Vault sync %date% %time%"

rem ---- apply waiting patches, one commit each
if "%HAVE%"=="0" goto :afterpatches
echo.
echo === Applying patches ===
for %%F in ("%PATCHDIR%\*.patch" "%HERE%*.patch") do call :apply "%%~fF"
:afterpatches

rem ---- keep 04 Life off GitHub
git rm -r --cached -q --ignore-unmatch "Wayne/04 Life"
findstr /x /c:"/Wayne/04 Life/" ".gitignore" >nul 2>&1
if not errorlevel 1 goto :life_ok
echo.>>".gitignore"
echo /Wayne/04 Life/>>".gitignore"
:life_ok
git add -A >nul 2>&1
git diff --cached --quiet
if errorlevel 1 git commit -q -m "Keep 04 Life off GitHub"

echo.
echo === Pulling latest from GitHub ===
git pull --rebase --autostash origin main
if errorlevel 1 goto :pullfailed

echo.
echo === Pushing to GitHub ===
git push origin main
if errorlevel 1 goto :pushfailed

echo.
echo Done! This window closes in 5 seconds...
timeout /t 5 >nul
goto :fin

:pullfailed
echo.
echo Could not pull from GitHub. Nothing was pushed.
echo Copy the message above and send it to me.
set "NEEDPAUSE=1"
goto :fin

:pushfailed
echo.
echo Could not push to GitHub. Copy the message above and send it to me.
set "NEEDPAUSE=1"
goto :fin

:norepo
echo.
echo This file is not inside a git repository, or git is not installed.
echo Put push-vault.bat in your vault folder, next to the .git folder.
set "NEEDPAUSE=1"
goto :fin

:fin
if "%NEEDPAUSE%"=="1" pause
endlocal
exit /b

rem ===================================================================
:apply
set "P=%~1"
set "NAME=%~nx1"
set "IGN="
echo.
echo  Patch: %NAME%

rem test first. Nothing changes if the test fails.
git apply --check --whitespace=nowarn "%P%" 2>"%TEMP%\patch_err.txt"
if not errorlevel 1 goto :doapply
git apply --check --ignore-whitespace --whitespace=nowarn "%P%" 2>"%TEMP%\patch_err.txt"
if errorlevel 1 goto :checkfailed
set "IGN=--ignore-whitespace"

:doapply
git apply %IGN% --whitespace=nowarn "%P%"
if errorlevel 1 goto :checkfailed
git add -A >nul 2>&1
git commit -q -m "Applied patch: %NAME%"
move /y "%P%" "%PATCHDIR%\applied\" >nul
echo  OK: %NAME% applied.
goto :eof

:checkfailed
echo.
echo  This patch does NOT fit your vault, so NOTHING was changed.
echo  Usually a file it touches was moved or edited after it was made.
echo  Details:
type "%TEMP%\patch_err.txt"
echo.
echo  Send me the details above and I will remake the patch.
move /y "%P%" "%PATCHDIR%\failed\" >nul
set "NEEDPAUSE=1"
goto :eof
