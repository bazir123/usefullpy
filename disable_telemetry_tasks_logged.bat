@echo off
setlocal EnableDelayedExpansion
:: Logging setup
set "logfile=%~dp0telemetry_disable_log_%DATE:/=-%_%TIME::=-%.log"
echo [*] Logging to: "%logfile%"
echo Windows Telemetry Task Disabler >> "%logfile%"
echo Started: %DATE% %TIME% >> "%logfile%"
echo ---------------------------------------- >> "%logfile%"
:: Admin check
>nul 2>&1 net session || (
  echo [!] Please run this script as Administrator.
  echo [!] Admin check failed >> "%logfile%"
  pause
  exit /b
)
echo [*] Disabling telemetry-related scheduled tasks...
echo Disabling tasks... >> "%logfile%"
:: List of telemetry tasks to disable
set tasks=^
"\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" ^
"\Microsoft\Windows\Application Experience\ProgramDataUpdater" ^
"\Microsoft\Windows\Application Experience\StartupAppTask" ^
"\Microsoft\Windows\Autochk\Proxy" ^
"\Microsoft\Windows\Customer Experience Improvement Program\Consolidator" ^
"\Microsoft\Windows\Customer Experience Improvement Program\KernelCeipTask" ^
"\Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" ^
"\Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" ^
"\Microsoft\Windows\Maintenance\WinSAT" ^
"\Microsoft\Windows\Feedback\Siuf\DmClient" ^
"\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" ^
"\Microsoft\Windows\Windows Error Reporting\QueueReporting" ^
"\Microsoft\Windows\Inventory\InventoryCollector" ^
"\Microsoft\Windows\Inventory\Scheduled" ^
"\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" ^
"\Microsoft\Windows\Windows Defender\Windows Defender Cleanup" ^
"\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" ^
"\Microsoft\Windows\Windows Defender\Windows Defender Verification"
:: Loop through and disable
for %%T in (%tasks%) do (
  schtasks /Query /TN %%T >nul 2>&1
  if !errorlevel! equ 0 (
    schtasks /Change /TN %%T /Disable >> "%logfile%" 2>&1
    echo [?] Disabled: %%T
    echo Disabled: %%T >> "%logfile%"
  ) else (
    echo [ ] Skipped (not found): %%T
    echo Not found: %%T >> "%logfile%"
  )
)

echo ---------------------------------------- >> "%logfile%"
echo Completed: %DATE% %TIME% >> "%logfile%"
echo [?] All done. See log file:
echo %logfile%
pause
