
@echo off
title Website Status Checker
cls

echo ======================================
echo        WEBSITE STATUS CHECKER
echo ======================================

set /p website=Enter Website URL (example: google.com): 

if "%website%"=="" (
    echo Error: Website URL cannot be empty!
    pause
    exit /b
)

echo %website% | findstr /i /b "http://" "https://" >nul
if errorlevel 1 set "website=https://%website%"

echo.
echo Checking Website: %website%
echo Please wait...
echo.

powershell -NoProfile -Command "try { $result = Invoke-WebRequest -Uri '%website%' -TimeoutSec 15 -UseBasicParsing -ErrorAction Stop; $status = [int]$result.StatusCode; $response = $result.BaseResponse.ResponseUri; Write-Host '======================================'; Write-Host 'Website Status : ONLINE'; Write-Host ('HTTP Status    : ' + $status); Write-Host ('Response Time  : ' + $result.BaseResponse.Headers['Date']); Write-Host '======================================' } catch { if ($_.Exception.Response) { $status = [int]$_.Exception.Response.StatusCode; Write-Host '======================================'; Write-Host 'Website Status : ONLINE'; Write-Host ('HTTP Status    : ' + $status); Write-Host '======================================' } else { Write-Host '======================================'; Write-Host 'Website Status : OFFLINE'; Write-Host 'Response Time  : Connection Failed'; Write-Host '======================================' } }"

pause
