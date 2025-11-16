@echo off
title USB Drive Cleaner - RICK Drive
echo WARNING: This will delete all data from RICK (D:) drive
echo.
set /p confirm="Type 'YES' to confirm deletion: "
if /i "%confirm%" NEQ "YES" (
    echo Operation cancelled.
    pause
    exit /b
)

echo Deleting RICK drive contents...
del /q /s D:\*.* >nul 2>&1
for /d %%i in (D:\*) do rd /s /q "%%i" >nul 2>&1

echo RICK drive has been cleaned.
pause