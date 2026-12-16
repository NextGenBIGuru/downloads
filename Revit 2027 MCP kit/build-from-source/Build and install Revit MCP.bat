@echo off
setlocal EnableExtensions DisableDelayedExpansion
title Revit MCP for Revit 2027 - build and install
cd /d "%~dp0"
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "LOG=%ROOT%\build-log.txt"
set "ZIPFILE=%ROOT%\source\mcp-servers-for-revit-main.zip"
set "BUILDDIR=%ROOT%\build"
set "REPO=%ROOT%\build\mcp-servers-for-revit-main"
set "OUT=%REPO%\plugin\bin\AddIn 2027 Release R27"
set "ADDINS=%APPDATA%\Autodesk\Revit\Addins\2027"
set "DOTNET=%ProgramFiles%\dotnet\dotnet.exe"
set "SDKVER=10.0.404"
set "SDKEXE=%USERPROFILE%\Downloads\dotnet-sdk-10.0.404-win-x64.exe"
set "SDKURL=https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.404/dotnet-sdk-10.0.404-win-x64.exe"
set "DOTNET_CLI_TELEMETRY_OPTOUT=1"
set "DOTNET_NOLOGO=1"
set "DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1"
set "MSG="
set "CLAUDE_DONE="

> "%LOG%" echo Revit MCP for Revit 2027 - build log
>>"%LOG%" echo Started %DATE% %TIME%
>>"%LOG%" echo Source: official mcp-servers-for-revit, branch main, commit 86cf705 of 5 Apr 2026

echo.
echo   Revit MCP for Revit 2027 - build and install
echo   --------------------------------------------
echo   Builds the add-in from the official source with the kit's six changes and installs it for Revit 2027.
echo   About 5 to 10 minutes. Details go to build-log.txt in this folder.
echo.

tasklist /fi "imagename eq Revit.exe" 2>nul | find /i "Revit.exe" >nul
if not errorlevel 1 (set "MSG=Revit is open. Close Revit, then run this file again." & goto fail)

rem ---------------------------------------------------------------- 1. .NET 10 SDK
echo [1/6] .NET 10 SDK
call :has_sdk
if not errorlevel 1 goto sdk_ok
if exist "%SDKEXE%" goto sdk_check
echo       Downloading the .NET SDK %SDKVER% installer from Microsoft, about 250 MB...
curl.exe -L --fail -sS -o "%SDKEXE%.part" "%SDKURL%" >>"%LOG%" 2>&1
if errorlevel 1 (set "MSG=The .NET download failed. Check the internet connection, then run this file again." & goto fail)
move /y "%SDKEXE%.part" "%SDKEXE%" >nul
:sdk_check
powershell -NoProfile -ExecutionPolicy Bypass -File "%ROOT%\scripts\check-signature.ps1" "%SDKEXE%" >>"%LOG%" 2>&1
if errorlevel 1 (set "MSG=The .NET installer is not signed by Microsoft, so it was not run." & goto fail)
echo       Installer signed by Microsoft: OK
echo       Installing. Windows will ask for permission: click Yes.
start "" /wait "%SDKEXE%" /install /passive /norestart
set "RC=%ERRORLEVEL%"
>>"%LOG%" echo .NET SDK installer exit code: %RC%
call :has_sdk
if errorlevel 1 (set "MSG=The .NET SDK did not install, code %RC%. If you clicked No, run this file again and click Yes." & goto fail)
:sdk_ok
"%DOTNET%" --list-sdks >>"%LOG%" 2>&1
echo       OK

rem ---------------------------------------------------------------- 2. Node.js
echo [2/6] Node.js
set "NODEV="
for /f "delims=" %%v in ('node -v 2^>nul') do set "NODEV=%%v"
if not defined NODEV (set "MSG=Node.js was not found. Install Node.js LTS, then run this file again." & goto fail)
>>"%LOG%" echo Node.js %NODEV%
echo       Node.js %NODEV%: OK

rem ---------------------------------------------------------------- 3. Source and the Revit 2027 changes
echo [3/6] Unpacking the official source and applying the Revit 2027 changes
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath $env:ZIPFILE -DestinationPath $env:BUILDDIR -Force" >>"%LOG%" 2>&1
if not exist "%REPO%\plugin\RevitMCPPlugin.csproj" (set "MSG=Could not unpack the source ZIP." & goto fail)
copy /y "%ROOT%\patch\RevitMCPCommandSet.csproj" "%REPO%\commandset\RevitMCPCommandSet.csproj" >>"%LOG%" || (set "MSG=Could not apply the changes." & goto fail)
copy /y "%ROOT%\patch\GeometryUtils.cs" "%REPO%\commandset\Utils\GeometryUtils.cs" >>"%LOG%" || (set "MSG=Could not apply the changes." & goto fail)
copy /y "%ROOT%\patch\ExecuteCodeEventHandler.cs" "%REPO%\commandset\Commands\ExecuteDynamicCode\ExecuteCodeEventHandler.cs" >>"%LOG%" || (set "MSG=Could not apply the changes." & goto fail)
copy /y "%ROOT%\patch\RevitMCPPlugin.csproj" "%REPO%\plugin\RevitMCPPlugin.csproj" >>"%LOG%" || (set "MSG=Could not apply the changes." & goto fail)
copy /y "%ROOT%\patch\SocketService.cs" "%REPO%\plugin\Core\SocketService.cs" >>"%LOG%" || (set "MSG=Could not apply the changes." & goto fail)
echo       OK

rem ---------------------------------------------------------------- 4. Build the add-in
echo [4/6] Building the add-in. The first build downloads packages, so give it a few minutes.
>>"%LOG%" echo ==== dotnet build plugin
"%DOTNET%" build "%REPO%\plugin\RevitMCPPlugin.csproj" -c "Release R27" -nologo >>"%LOG%" 2>&1
if errorlevel 1 (set "MSG=The add-in build failed." & goto fail)
>>"%LOG%" echo ==== dotnet build commandset
"%DOTNET%" build "%REPO%\commandset\RevitMCPCommandSet.csproj" -c "Release R27" -nologo -p:PublishAddinFiles=false >>"%LOG%" 2>&1
if errorlevel 1 (set "MSG=The command set build failed." & goto fail)
for %%F in ("mcp-servers-for-revit.addin" "revit_mcp_plugin\RevitMCPPlugin.dll" "revit_mcp_plugin\Commands\RevitMCPCommandSet\command.json" "revit_mcp_plugin\Commands\RevitMCPCommandSet\2027\RevitMCPCommandSet.dll") do if not exist "%OUT%\%%~F" (set "MSG=The build output is missing %%~F." & goto fail)
echo       OK

rem ---------------------------------------------------------------- 5. Build the MCP server
echo [5/6] Building the Revit MCP server, the part Claude talks to
pushd "%REPO%\server"
>>"%LOG%" echo ==== npm install
call npm install better-sqlite3@12.11.1 --no-audit --no-fund >>"%LOG%" 2>&1
if errorlevel 1 (popd & set "MSG=npm install failed." & goto fail)
>>"%LOG%" echo ==== npm run build
call npm run build >>"%LOG%" 2>&1
if errorlevel 1 (popd & set "MSG=The server build failed." & goto fail)
node -e "import('better-sqlite3').then(m=>{new m.default(':memory:').close();console.log('better-sqlite3 OK')}).catch(e=>{console.error(e.message);process.exit(1)})" >>"%LOG%" 2>&1
if errorlevel 1 (popd & set "MSG=The server's database module did not load." & goto fail)
popd
if not exist "%REPO%\server\build\index.js" (set "MSG=The server build output is missing." & goto fail)
echo       OK

rem ---------------------------------------------------------------- 6. Install into Revit 2027
echo [6/6] Installing into Revit 2027
tasklist /fi "imagename eq Revit.exe" 2>nul | find /i "Revit.exe" >nul
if not errorlevel 1 (set "MSG=Revit is open. Close Revit, then run this file again." & goto fail)
if not exist "%ADDINS%" mkdir "%ADDINS%"
>>"%LOG%" echo ==== copy to Revit add-ins folder
robocopy "%OUT%" "%ADDINS%" /E /R:1 /W:1 /NP >>"%LOG%" 2>&1
if errorlevel 8 (set "MSG=Copying into the Revit add-ins folder failed." & goto fail)
if not exist "%ADDINS%\revit_mcp_plugin\Commands\commandRegistry.json" copy /y "%ROOT%\patch\commandRegistry.json" "%ADDINS%\revit_mcp_plugin\Commands\commandRegistry.json" >>"%LOG%"
>>"%LOG%" echo Installed to %ADDINS%
echo       Installed: OK

rem ---------------------------------------------------------------- Connect to the Claude app
echo.
echo   Connect Revit to the Claude app?
echo   This adds one entry, "revit", to Claude's list of MCP servers. A backup of
echo   Claude's settings file is kept next to it. Its contents are not shown.
choice /c YN /n /m "  Press Y to add it, or N to skip: "
if errorlevel 2 goto skip_claude
node "%ROOT%\scripts\connect-claude.cjs" add "%REPO%\server\build\index.js" "%LOG%"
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
pause
exit /b 0

rem ---------------------------------------------------------------- helpers
:has_sdk
if not exist "%DOTNET%" exit /b 1
"%DOTNET%" --list-sdks 2>nul | findstr /b /c:"10." >nul
exit /b %errorlevel%

:fail
>>"%LOG%" echo STOPPED: %MSG%
echo.
echo   STOPPED: %MSG%
echo   Details are in build-log.txt in this folder.
echo   The kit's README, "If something goes wrong", lists the usual fixes.
echo.
pause
exit /b 1
