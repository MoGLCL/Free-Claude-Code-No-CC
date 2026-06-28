@echo off
setlocal EnableExtensions EnableDelayedExpansion
title FreeModel + Claude Code Setup - Step 2

cd /d "%~dp0"

set "CONFIG_SOURCE=%~dp0settings.json"
set "CLAUDE_DIR=%USERPROFILE%\.claude"
set "CONFIG_TARGET=%CLAUDE_DIR%\settings.json"

goto :main

REM ============================================================
REM Fast console UI helpers. No ANSI and no PowerShell per line.
REM ============================================================
:banner
cls
echo ============================================================
echo      FreeModel + Claude Code Setup - STEP 2
echo      Apply settings.json to Claude Code
echo      By MoGlitch
echo ============================================================
echo.
goto :eof

:section
echo.
echo [%~1/5] %~2
echo ------------------------------------------------------------
goto :eof

:ok
echo [OK] %~1
goto :eof

:warn
echo [WARNING] %~1
goto :eof

:launch_claude
echo.
echo Opening Claude Code in a new window...
start "Claude Code" "%ComSpec%" /k "call claude"
if not %errorlevel%==0 (
    call :warn "Could not open Claude Code automatically."
    echo You can open a new terminal and run: claude
) else (
    call :ok "Claude Code opened in a separate window."
)
goto :eof

:fail
echo.
echo [ERROR] %~1
echo.
pause
exit 1

REM ============================================================
REM Start
REM ============================================================
:main
call :banner

if not exist "%CONFIG_SOURCE%" (
    echo Run Step_1_Install_Claude_FreeModel.bat first.
    call :fail "settings.json not found next to this BAT file."
)

REM ============================================================
REM Check Claude command before applying config
REM ============================================================
call :section 1 "Checking Claude command"
where claude >nul 2>nul
if not %errorlevel%==0 (
    echo Close this terminal and open it again, or run Step 1 again.
    call :fail "Claude command not found."
)

call :ok "Claude found."
call claude --version
if not %errorlevel%==0 (
    call :warn "Claude was found, but version check failed. Continuing anyway."
)

REM ============================================================
REM Prepare Claude config folder
REM ============================================================
call :section 2 "Preparing Claude config folder"
if not exist "%CLAUDE_DIR%" (
    mkdir "%CLAUDE_DIR%"
    if not %errorlevel%==0 (
        call :fail "Could not create Claude config folder."
    )
    call :ok "Created Claude config folder."
) else (
    call :ok "Claude config folder already exists."
)
echo %CLAUDE_DIR%

REM ============================================================
REM Back up old settings.json if it exists
REM ============================================================
call :section 3 "Backing up old settings.json"
if exist "%CONFIG_TARGET%" (
    for /f "tokens=1-4 delims=/ " %%a in ("%date%") do set "D=%%d-%%b-%%c"
    for /f "tokens=1-3 delims=:." %%a in ("%time%") do set "T=%%a-%%b-%%c"
    set "T=!T: =0!"
    copy "%CONFIG_TARGET%" "%CLAUDE_DIR%\settings.backup.!D!_!T!.json" >nul
    if not %errorlevel%==0 (
        call :fail "Backup failed."
    )
    call :ok "Backup created."
) else (
    echo No old settings.json found.
)

REM ============================================================
REM Apply FreeModel settings.json
REM ============================================================
call :section 4 "Applying FreeModel settings.json"
copy /Y "%CONFIG_SOURCE%" "%CONFIG_TARGET%" >nul
if not %errorlevel%==0 (
    call :fail "Failed to copy settings.json"
)

call :ok "settings.json copied to:"
echo %CONFIG_TARGET%

REM ============================================================
REM Verify config file exists
REM ============================================================
call :section 5 "Testing config file exists"
if exist "%CONFIG_TARGET%" (
    call :ok "Claude settings.json is ready."
) else (
    call :fail "settings.json was not found after copy."
)

REM ============================================================
REM Open Claude Code in a separate window
REM ============================================================
call :launch_claude

echo.
echo ============================================================
echo DONE.
echo.
echo Claude Code was opened in a new window.
echo You can close that Claude window without closing this setup file.
echo.
echo Made by MoGlitch
echo ============================================================
echo.
pause
exit /b 0
