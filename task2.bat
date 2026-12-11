
@echo off
title Windows User Management System

:menu
cls

echo ====================================
echo       WINDOWS USER MANAGEMENT
echo ====================================
echo 1. Create New User
echo 2. Delete User
echo 3. List All Users
echo 4. Exit
echo ====================================

set /p choice=Enter your choice: 

if "%choice%"=="1" goto create
if "%choice%"=="2" goto delete
if "%choice%"=="3" goto list
if "%choice%"=="4" goto exit

echo Invalid choice! Please select 1-4.
pause
goto menu

:create
cls
echo ===== CREATE NEW USER =====
set /p username=Enter new username:

net user "%username%" >nul 2>&1
if not errorlevel 1 (
    echo Error: User already exists!
) else (
    net user "%username%" * /add
    if not errorlevel 1 (
        echo User created successfully!
    ) else (
        echo Error: User creation failed!
    )
)
pause
goto menu

:delete
cls
echo ===== DELETE USER =====
set /p username=Enter username to delete:

net user "%username%" >nul 2>&1
if errorlevel 1 (
    echo Error: User does not exist!
) else (
    net user "%username%" /delete
    if not errorlevel 1 (
        echo User deleted successfully!
    ) else (
        echo Error: User deletion failed!
    )
)
pause
goto menu

:list
cls
echo ===== ALL SYSTEM USERS =====
net user
echo ===========================
pause
goto menu

:exit
echo Exiting User Management System...
exit

