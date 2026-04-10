@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM Check command line parameters
if "%~1"=="" (
    echo Usage: %~nx0 ^<drive_letter^> ^<interval_seconds^>
    echo Example: %~nx0 C 60
    echo.
    echo Parameters:
    echo   drive_letter     : Target drive letter ^(A-Z^)
    echo   interval_seconds : Access interval in seconds ^(positive integer^)
    pause
    exit /b 1
)

if "%~2"=="" (
    echo Usage: %~nx0 ^<drive_letter^> ^<interval_seconds^>
    echo Example: %~nx0 C 60
    echo.
    echo Parameters:
    echo   drive_letter     : Target drive letter ^(A-Z^)
    echo   interval_seconds : Access interval in seconds ^(positive integer^)
    pause
    exit /b 1
)

REM Drive letter and interval setting from command line parameters
set DRIVE_LETTER=%~1
set INTERVAL_SECONDS=%~2

REM Check if drive exists
if not exist %DRIVE_LETTER%:\ (
    echo Error: %DRIVE_LETTER%: drive not found.
    echo Please check if the drive letter is correct and the drive is accessible.
    pause
    exit /b 1
)

echo ========================================
echo Drive Sleep Prevention Program
echo ========================================
echo Target Drive: %DRIVE_LETTER%:
echo Access Interval: %INTERVAL_SECONDS% seconds
echo.
echo Press Ctrl+C to stop the program.
echo ========================================
echo.

REM Temporary file path setting
set TEMP_FILE=%DRIVE_LETTER%:\~keepalive_temp.txt

:loop
    REM Get current time
    for /f "tokens=1-3 delims=:" %%a in ('echo %time%') do (
        set hour=%%a
        set minute=%%b
        set second=%%c
    )
    
    REM Remove leading space from hour
    set hour=!hour: =0!
    set second=!second:~0,2!
    
    echo [!hour!:!minute!:!second!] Accessing %DRIVE_LETTER%: drive...
    
    REM Keep drive active by creating and deleting temporary file
    echo keepalive > "%TEMP_FILE%" 2>nul
    if exist "%TEMP_FILE%" (
        del "%TEMP_FILE%" 2>nul
        echo [!hour!:!minute!:!second!] Access completed
    ) else (
        echo [!hour!:!minute!:!second!] Warning: Drive access failed
        REM Use directory listing as alternative for read-only drives
        dir %DRIVE_LETTER%:\ >nul 2>&1
        echo [!hour!:!minute!:!second!] Directory query completed as alternative
    )
    
    echo.
    
    REM Wait for specified interval
    timeout /t %INTERVAL_SECONDS% /nobreak >nul
    
goto loop