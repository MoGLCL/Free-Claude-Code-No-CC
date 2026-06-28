@echo off
setlocal EnableExtensions EnableDelayedExpansion
title FreeModel + Claude Code Setup - Step 1

cd /d "%~dp0"
goto :main

REM ============================================================
REM Fast console UI helpers. No ANSI and no PowerShell per line.
REM ============================================================
:banner
cls
echo ============================================================
echo      FreeModel + Claude Code Setup - STEP 1
echo      By MoGlitch
echo ============================================================
echo.
goto :eof

:section
echo.
echo [%~1/6] %~2
echo ------------------------------------------------------------
goto :eof

:ok
echo [OK] %~1
goto :eof

:warn
echo [WARNING] %~1
goto :eof

:missing
echo [MISSING] %~1
goto :eof

:fail
echo.
echo [ERROR] %~1
echo.
pause
exit 1

:install_line
echo [INSTALL] %~1
goto :eof

REM ============================================================
REM Start
REM ============================================================
:main
call :banner

REM ============================================================
REM Ask API Key. PowerShell is used once here so the key is hidden.
REM ============================================================
for /f "usebackq delims=" %%A in (`powershell -NoProfile -ExecutionPolicy Bypass -Command "$secure = Read-Host 'FreeModel API Key' -AsSecureString; $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure); try { [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }"`) do set "API_KEY=%%A"
set "API_KEY_TRIM=%API_KEY: =%"

if "%API_KEY_TRIM%"=="" (
    call :fail "API Key is empty."
)

REM ============================================================
REM Check winget availability now, use it later only when needed
REM ============================================================
set "HAS_WINGET=0"
where winget >nul 2>nul
if %errorlevel%==0 set "HAS_WINGET=1"

REM ============================================================
REM Check Node.js first
REM ============================================================
call :section 1 "Checking Node.js"
where node >nul 2>nul
if %errorlevel%==0 (
    for /f "tokens=*" %%v in ('node -v 2^>nul') do set "NODE_VER=%%v"
    call :ok "Node.js already installed: !NODE_VER!"
) else (
    call :missing "Node.js not found."
    if "%HAS_WINGET%"=="0" (
        echo Install "App Installer" from Microsoft Store, then run this file again.
        call :fail "winget not found."
    )

    call :install_line "Installing Node.js LTS silently using winget..."
    winget install OpenJS.NodeJS.LTS --silent --accept-package-agreements --accept-source-agreements
    if not %errorlevel%==0 (
        call :fail "Node.js install failed."
    )

    REM Refresh PATH so this same window can continue without reopening.
    set "PATH=%PATH%;%ProgramFiles%\nodejs;%AppData%\npm"

    where node >nul 2>nul
    if not %errorlevel%==0 (
        echo Node.js may be installed, but this terminal cannot detect it yet.
        echo Close this window, open it again, then run Step 1 again.
        call :fail "Node.js was not detected after install."
    )

    for /f "tokens=*" %%v in ('node -v 2^>nul') do set "NODE_VER=%%v"
    call :ok "Node.js installed: !NODE_VER!"
)

REM ============================================================
REM Check npm
REM ============================================================
call :section 2 "Checking npm"
where npm >nul 2>nul
if not %errorlevel%==0 (
    call :fail "npm not found. Reinstall Node.js LTS."
)
for /f "tokens=*" %%v in ('npm -v 2^>nul') do set "NPM_VER=%%v"
call :ok "npm found: !NPM_VER!"

REM ============================================================
REM Check Claude Code first, install only if missing
REM ============================================================
call :section 3 "Checking Claude Code"
where claude >nul 2>nul
if %errorlevel%==0 (
    for /f "tokens=*" %%v in ('claude --version 2^>nul') do set "CLAUDE_VER=%%v"
    if "!CLAUDE_VER!"=="" set "CLAUDE_VER=installed"
    call :ok "Claude Code already installed: !CLAUDE_VER!"
    echo Skipping install because Claude Code already exists.
) else (
    call :missing "Claude Code not found."
    call :install_line "Installing Claude Code..."
    call npm install -g @anthropic-ai/claude-code@latest
    if not %errorlevel%==0 (
        call :fail "Claude Code install failed."
    )

    REM npm global binaries usually live here on Windows.
    set "PATH=%PATH%;%AppData%\npm"

    where claude >nul 2>nul
    if not %errorlevel%==0 (
        call :warn "Claude Code installed but command is not detected in this terminal yet."
        echo Close this terminal and open it again after Step 1.
    ) else (
        for /f "tokens=*" %%v in ('claude --version 2^>nul') do set "CLAUDE_VER=%%v"
        call :ok "Claude Code installed: !CLAUDE_VER!"
    )
)

REM ============================================================
REM Check Git first, ask before installing silently
REM ============================================================
call :section 4 "Checking Git"
where git >nul 2>nul
if %errorlevel%==0 (
    for /f "tokens=*" %%v in ('git --version 2^>nul') do set "GIT_VER=%%v"
    call :ok "Git already installed: !GIT_VER!"
) else (
    call :missing "Git is not installed."
    choice /c YN /m "Do you want to install Git silently with recommended defaults?"
    if errorlevel 2 (
        echo Skipping Git installation.
    ) else (
        if "%HAS_WINGET%"=="0" (
            call :warn "winget not found. Cannot install Git automatically."
        ) else (
            call :install_line "Installing Git using winget..."
            winget install Git.Git --silent --accept-package-agreements --accept-source-agreements
            if not %errorlevel%==0 (
                call :fail "Git install failed."
            )

            set "PATH=%PATH%;%ProgramFiles%\Git\cmd;%ProgramFiles%\Git\bin"

            where git >nul 2>nul
            if %errorlevel%==0 (
                for /f "tokens=*" %%v in ('git --version 2^>nul') do set "GIT_VER=%%v"
                call :ok "Git installed: !GIT_VER!"
            ) else (
                call :warn "Git installed but not detected yet. Reopen terminal later."
            )
        )
    )
)

REM ============================================================
REM Create settings.json for Claude Code
REM ============================================================
call :section 5 "Creating settings.json"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$api = $env:API_KEY;" ^
  "$obj = [ordered]@{ " ^
  "  apiKeyHelper = ('echo ' + $api); " ^
  "  env = [ordered]@{ " ^
  "    ANTHROPIC_API_KEY = $api; " ^
  "    ANTHROPIC_AUTH_TOKEN = $api; " ^
  "    ANTHROPIC_BASE_URL = 'https://cc.freemodel.dev'; " ^
  "    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = '1' " ^
  "  }; " ^
  "  permissions = [ordered]@{ allow = @(); deny = @() } " ^
  "};" ^
  "$obj | ConvertTo-Json -Depth 20 | Set-Content -Encoding UTF8 -Path '.\settings.json'"

if not exist "%~dp0settings.json" (
    call :fail "Failed to create settings.json"
)

call :ok "Created: settings.json"

REM ============================================================
REM Finish
REM ============================================================
call :section 6 "Done"
echo STEP 1 DONE.
echo.
echo Next:
echo Run Step_2_Apply_Claude_Config.bat
echo.
echo Made by MoGlitch
echo.
pause
exit /b 0
