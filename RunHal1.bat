@echo off
:: Batch script to call HAL.ps1 with administrator privileges

:: Check if the script is run as administrator
net session >nul 2>&1
if %errorLevel% NEQ 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: Path to the PowerShell script
set "PSScriptPath=%~dp0HAL1.ps1"

:: Execute the PowerShell script
powershell -NoProfile -ExecutionPolicy Bypass -File "%PSScriptPath%"

pause
