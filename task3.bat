
@echo off
title Windows Disk Cleaner
cls

echo ======================================
echo          WINDOWS DISK CLEANER
echo ======================================

set "HOME_DIR=%USERPROFILE%"

echo Scanning Home Folder: %HOME_DIR%
echo Searching files larger than 100MB...
echo.

powershell -NoProfile -Command "$files = Get-ChildItem -Path $env:USERPROFILE -File -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt 100MB }; if ($files.Count -eq 0) { Write-Host 'No files larger than 100MB found!'; exit }; Write-Host '========== LARGE FILES FOUND =========='; $files | ForEach-Object { Write-Host ('{0}  {1:N2} MB' -f $_.FullName, ($_.Length / 1MB)) }; Write-Host '======================================'; Write-Host ('Total files found: ' + $files.Count); $answer = Read-Host 'Do you want to delete these files? (yes/no)'; if ($answer -eq 'yes') { foreach ($file in $files) { if (Test-Path -LiteralPath $file.FullName -PathType Leaf) { $confirm = Read-Host ('Delete ' + $file.FullName + '? (yes/no)'); if ($confirm -eq 'yes') { Remove-Item -LiteralPath $file.FullName -Force; Write-Host 'Processed:' $file.FullName } else { Write-Host 'Skipped:' $file.FullName } } }; Write-Host 'Disk Cleaner operation completed!' } elseif ($answer -eq 'no') { Write-Host 'Deletion cancelled!'; Write-Host 'Your files are safe.' } else { Write-Host 'Invalid choice! Please enter yes or no.' }; Write-Host '======================================'; Write-Host 'PROGRAM EXITED'"

pause
