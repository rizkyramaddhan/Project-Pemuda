@echo off
setlocal enabledelayedexpansion

:: Ambil waktu dan versi
for /f "tokens=1-4 delims=/ " %%a in ('date /t') do set DATE=%%a-%%b-%%c
set VERSION=%1
if "%VERSION%"=="" set VERSION=manual-build

:: Commit dan tag otomatis
git add .
git commit -m "Auto build backup %VERSION% on %DATE%"
git tag -a %VERSION% -m "Automated backup build %VERSION%"
git push origin main --tags

echo Backup otomatis berhasil dibuat di GitHub.
pause
