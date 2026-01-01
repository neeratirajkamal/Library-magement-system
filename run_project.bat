@echo off
setlocal enabledelayedexpansion
echo ==========================================
echo Library Management System Launcher
echo ==========================================

if not exist "bin" mkdir bin

echo [1/2] Compiling source code...

REM Check if javac is in PATH
where javac >nul 2>nul
if %errorlevel% neq 0 (
    echo 'javac' not found in PATH. Searching known locations...
    set "JAVA_HOME="
    for /d %%i in ("C:\Program Files\Java\jdk*") do set "JAVA_HOME=%%i"
    
    if defined JAVA_HOME (
        echo Found JDK at: !JAVA_HOME!
        set "PATH=!JAVA_HOME!\bin;%PATH%"
    ) else (
        echo [ERROR] Could not find JDK installation.
        echo Please restart your terminal if you just installed Java.
        pause
        exit /b 1
    )
)

javac -d bin src/main/java/library/*.java
if %errorlevel% neq 0 (
    echo [ERROR] Compilation failed.
    pause
    exit /b %errorlevel%
)
echo Compilation successful.

echo.
echo [2/2] Starting application...
echo ------------------------------------------
java -cp bin library.Main
echo ------------------------------------------
pause
