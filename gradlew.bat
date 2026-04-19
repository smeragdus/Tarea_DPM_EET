@echo off
setlocal
set DIRNAME=%~dp0
set APP_BASE_NAME=%~n0
set APP_HOME=%DIRNAME%

java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo Java is not installed or not in PATH
    exit /b 1
)

set GRADLE_HOME=
for /f "delims=" %%i in ('where gradle 2^>nul') do (
    set GRADLE_HOME=%%~dpi
    goto :found
)

:found
if defined GRADLE_HOME (
    "%GRADLE_HOME%gradle.bat" %*
) else (
    echo Gradle not found. Please install Gradle or set GRADLE_HOME
    exit /b 1
)

endlocal