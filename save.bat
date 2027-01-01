@echo off
setlocal
cd /d "%~dp0"
git status --short
set "msg="
set /p "msg=Commit message (leave empty to cancel): "
if not defined msg exit /b
git add .
git commit -m "%msg%"
git push