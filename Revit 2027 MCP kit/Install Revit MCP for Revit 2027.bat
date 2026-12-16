@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Revit MCP for Revit 2027 - install
cd /d "%~dp0"
set "KIT=%~dp0"
if "%KIT:~-1%"=="\" set "KIT=%KIT:~0,-1%"

set "HOMEDIR=%LOCALAPPDATA%\RevitMCP2027"
set "SERVER=%LOCALAPPDATA%\RevitMCP2027\server"
set "LOG=%LOCALAPPDATA%\RevitMCP2027\install-log.txt"
set "ADDINS=%APPDATA%\Autodesk\Revit\Addins\2027"
set "MCPDIR=%APPDATA%\Autodesk\Revit\Addins\2027\revit_mcp_plugin"
set "MSG="
set "CLAUDE_DONE="

echo.
echo   Revit MCP for Revit 2027 - install
echo   ----------------------------------
echo   Installs the ready-built Revit MCP add-in for Revit 2027 and its server,
echo   then connects it to the Claude app if you say yes. About 2 to 5 minutes.
echo.

if not exist "%KIT%\files\addin\revit_mcp_plugin\RevitMCPPlugin.dll" (set "MSG=The kit's files were not found. Unzip the whole kit first - right-click the zip, Extract All - then run this file from the unzipped folder." & goto fail_nolog)
if not exist "%HOMEDIR%" mkdir "%HOMEDIR%"
> "%LOG%" echo Revit MCP for Revit 2027 kit v1.1 - install log
>>"%LOG%" echo Started %DATE% %TIME%
>>"%LOG%" echo Official source: mcp-servers-for-revit, branch main, commit 86cf705 of 5 Apr 2026, with the kit's six changes

tasklist /fi "imagename eq Revit.exe" 2>nul | find /i "Revit.exe" >nul
if not errorlevel 1 (set "MSG=Revit is open. Close Revit, then run this file again." & goto fail)

rem ---------------------------------------------------------------- 1. Node.js
echo [1/5] Node.js and the Claude app
set "NODEV="
for /f "delims=" %%v in ('node -v 2^>nul') do set "NODEV=%%v"
if not defined NODEV (set "MSG=Node.js was not found. Install the LTS version from https://nodejs.org, then run this file again." & goto fail)
node -e "process.exit(parseInt(process.versions.node,10)>=20?0:1)" >nul 2>&1
if errorlevel 1 (set "MSG=Node.js %NODEV% is too old. Install the LTS version from https://nodejs.org, version 20 or newer, then run this file again." & goto fail)
>>"%LOG%" echo Node.js %NODEV%
echo       Node.js %NODEV%: OK
node "%KIT%\files\scripts\connect-claude.cjs" check "%LOG%" >nul
if errorlevel 1 (
  echo       Note: the Claude app was not found for this Windows user. The add-in still installs.
  echo       To connect it: install Claude from https://claude.ai/download, open it once, then run this file again.
) else (
  echo       The Claude app: found
)

rem ---------------------------------------------------------------- 2. The MCP server
echo [2/5] The Revit MCP server, the part Claude talks to. It downloads its packages from npm.
if not exist "%SERVER%" mkdir "%SERVER%"
>>"%LOG%" echo ==== copy the server
robocopy "%KIT%\files\server" "%SERVER%" /E /R:1 /W:1 /NP /XD node_modules >>"%LOG%" 2>&1
if errorlevel 8 (set "MSG=Copying the server failed." & goto fail)
pushd "%SERVER%"
>>"%LOG%" echo ==== npm ci
call npm ci --omit=dev --no-audit --no-fund >>"%LOG%" 2>&1
if errorlevel 1 (popd & set "MSG=npm could not install the server's packages. Check the internet connection, then run this file again." & goto fail)
node -e "import('better-sqlite3').then(m=>{new m.default(':memory:').close();console.log('better-sqlite3 OK')}).catch(e=>{console.error(e.message);process.exit(1)})" >>"%LOG%" 2>&1
if errorlevel 1 (popd & set "MSG=The server's database module did not load." & goto fail)
popd
if not exist "%SERVER%\build\index.js" (set "MSG=The server's files are missing." & goto fail)
echo       OK

rem ---------------------------------------------------------------- 3. The add-in
echo [3/5] The add-in for Revit 2027
tasklist /fi "imagename eq Revit.exe" 2>nul | find /i "Revit.exe" >nul
if not errorlevel 1 (set "MSG=Revit is open. Close Revit, then run this file again." & goto fail)
if not exist "%ADDINS%" mkdir "%ADDINS%"
>>"%LOG%" echo ==== copy to the Revit 2027 add-ins folder
robocopy "%KIT%\files\addin" "%ADDINS%" /E /R:1 /W:1 /NP >>"%LOG%" 2>&1
if errorlevel 8 (set "MSG=Copying into the Revit add-ins folder failed." & goto fail)
if not exist "%MCPDIR%\Commands\commandRegistry.json" copy /y "%KIT%\files\commandRegistry.json" "%MCPDIR%\Commands\commandRegistry.json" >>"%LOG%"
if not exist "%MCPDIR%\Commands\commandRegistry.json" (set "MSG=Could not switch the add-in's commands on." & goto fail)
>>"%LOG%" echo Installed to %ADDINS%
echo       OK

rem ---------------------------------------------------------------- 4. Unblock
echo [4/5] Unblocking the copied files. Windows marks files that came from the internet.
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -LiteralPath $env:MCPDIR -Recurse -File | Unblock-File; Unblock-File -LiteralPath (Join-Path $env:ADDINS 'mcp-servers-for-revit.addin'); Get-ChildItem -LiteralPath $env:SERVER -Recurse -File | Unblock-File" >>"%LOG%" 2>&1
echo       OK

rem ---------------------------------------------------------------- 5. Connect to the Claude app
echo [5/5] The Claude app
echo.
echo   Connect Revit to the Claude app?
echo   This adds one entry, "revit", to Claude's list of MCP servers. A backup of
echo   Claude's settings file is kept next to it. Its contents are not shown.
choice /c YN /n /m "  Press Y to add it, or N to skip: "
if errorlevel 2 goto skip_claude
node "%KIT%\files\scripts\connect-claude.cjs" add "%SERVER%\build\index.js" "%LOG%"
if errorlevel 1 (set "MSG=Could not update Claude's settings. The add-in itself is installed." & goto fail)
set "CLAUDE_DONE=1"
goto done
:skip_claude
>>"%LOG%" echo Claude connection skipped.
echo       Skipped.

:done
>>"%LOG%" echo Finished OK %DATE% %TIME%
echo.
echo   ALL DONE. Next:
if defined CLAUDE_DONE echo    - Quit Claude completely - File, Exit - and open it again.
echo    - Start Revit 2027. When it asks about the add-in, click "Always Load".
echo    - Open a project, then Add-Ins tab, Revit MCP Switch: turn it on.
echo    - In Claude, ask: "Say hello in Revit."
echo.
echo   The log is in %LOG%
echo.
pause
exit /b 0

:fail
>>"%LOG%" echo STOPPED: %MSG%
echo.
echo   STOPPED: %MSG%
echo   Details are in %LOG%
echo   The kit's README, "If something goes wrong", lists the usual fixes.
echo.
pause
exit /b 1

:fail_nolog
echo.
echo   STOPPED: %MSG%
echo.
pause
exit /b 1
