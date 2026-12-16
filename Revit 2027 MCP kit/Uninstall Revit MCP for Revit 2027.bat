@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Revit MCP for Revit 2027 - uninstall
cd /d "%~dp0"
set "KIT=%~dp0"
if "%KIT:~-1%"=="\" set "KIT=%KIT:~0,-1%"

set "HOMEDIR=%LOCALAPPDATA%\RevitMCP2027"
set "ADDINS=%APPDATA%\Autodesk\Revit\Addins\2027"

echo.
echo   Revit MCP for Revit 2027 - uninstall
echo   ------------------------------------
echo   Removes the Revit MCP add-in from Revit 2027, its server folder
echo   %HOMEDIR%
echo   and the "revit" entry this kit added to the Claude app's settings.
echo   Your Revit projects are not touched.
echo.
choice /c YN /n /m "  Press Y to uninstall, or N to stop: "
if errorlevel 2 goto stopped

tasklist /fi "imagename eq Revit.exe" 2>nul | find /i "Revit.exe" >nul
if not errorlevel 1 (echo. & echo   Revit is open. Close Revit, then run this file again. & echo. & pause & exit /b 1)

if exist "%ADDINS%\mcp-servers-for-revit.addin" del /f /q "%ADDINS%\mcp-servers-for-revit.addin"
if exist "%ADDINS%\revit_mcp_plugin" rmdir /s /q "%ADDINS%\revit_mcp_plugin"
echo   Add-in removed from Revit 2027.

set "NODEV="
for /f "delims=" %%v in ('node -v 2^>nul') do set "NODEV=%%v"
if defined NODEV (node "%KIT%\files\scripts\connect-claude.cjs" remove) else (echo   Node.js was not found, so Claude's settings were left as they are. Remove the "revit" entry in Claude, Settings, Developer, Edit Config.)

if exist "%HOMEDIR%" rmdir /s /q "%HOMEDIR%"
echo   Server folder removed.
echo.
echo   DONE. Quit Claude completely - File, Exit - and open it again.
echo.
pause
exit /b 0

:stopped
echo   Nothing was changed.
pause
exit /b 0
