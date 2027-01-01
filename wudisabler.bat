@echo off
setlocal enabledelayedexpansion
title Deep Windows Update Disabler
:: ============================================================
::  CHECK FOR ADMINISTRATOR PRIVILEGES
:: ============================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] This script must be run as Administrator.
    echo Please right-click the file and select "Run as administrator".
    pause
    exit /b
)
echo ============================================================
echo  Starting Deep Disable of Windows Update Components...
echo  This will stop and disable key update and "medic" services.
echo ============================================================
echo.
:: ============================================================
::  1. STOP AND DISABLE CORE UPDATE AND MEDIC SERVICES
:: ============================================================
:: List of services to target
set "SERVICES=wuauserv WaaSMedicSvc UsoSvc uhssvc"
for %%S in (%SERVICES%) do (
    echo Processing service: %%S
    sc stop "%%S" >nul 2>&1
    sc config "%%S" start= disabled >nul 2>&1
    if !errorlevel! equ 0 (
