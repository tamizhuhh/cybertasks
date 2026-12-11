
@echo off
title Password Generator
cls

echo ==================================
echo       PASSWORD GENERATOR
echo ==================================

set /p length=Enter password length: 

echo %length%| findstr /r "^[0-9][0-9]*$" >nul
if errorlevel 1 exit /b

if %length% LSS 8 exit /b

for /f "delims=" %%A in ('powershell -NoProfile -Command "$chars='ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%%^^&*()_+-=[]{}?'; -join (1..%length% | ForEach-Object { $chars[(Get-Random -Maximum $chars.Length)] })"') do set "password=%%A"

echo.
echo ==================================
echo       PASSWORD GENERATED
echo ==================================
echo Your Password: %password%
echo Password Length: %length%
echo ==================================

pause
