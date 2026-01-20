@echo off
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

reg delete HKEY_CLASSES_ROOT\cmd /f
powershell -Command "& {Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.MessageBox]::Show('CN has bin unactived, good bye', 'CN', 'OK', [System.Windows.Forms.MessageBoxIcon]::Information);}"
