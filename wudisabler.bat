@echo off
setlocal enabledelayedexpansion
title Deep Windows Update Disabler
:: ============================================================
::  CHECK FOR ADMINISTRATOR PRIVILEGES
:: ============================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
