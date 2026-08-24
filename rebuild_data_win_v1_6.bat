@echo off
setlocal EnableExtensions
cd /d "%~dp0"

title DeltaruneVita - Rebuild Data.win v1.6.0

where python >nul 2>&1
if errorlevel 1 (
    cls
    echo ====================================================================================
    echo  DELTARUNEVITA - REBUILD DATA.WIN v1.6.0
    echo ====================================================================================
    echo.
    echo  ERRO: Python nao foi encontrado no PATH.
    echo.
    pause
    exit /b 1
)

python "%~dp0source\rebuild_data_win_v1_6.py"
set "EXITCODE=%ERRORLEVEL%"

if not "%EXITCODE%"=="0" (
    echo.
    echo Processo terminou com erro ^(%EXITCODE%^).
    echo.
    pause
)

exit /b %EXITCODE%
