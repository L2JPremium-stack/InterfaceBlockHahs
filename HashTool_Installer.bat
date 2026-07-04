@echo off
title L2JDEV HASH GENERATOR TOOL
color 0A

:: GARANTE EXECUÇÃO NA PASTA DO BAT
cd /d "%~dp0"

:menu
cls
echo ========================================
echo      L2JDEV HASH GENERATOR TOOL
echo ========================================
echo.
echo [1] Verificar arquivos
echo [2] Instrucoes
echo [3] Sair
echo.
set /p op=Escolha uma opcao: 

if "%op%"=="1" goto verificar
if "%op%"=="2" goto instrucoes
if "%op%"=="3" exit

goto menu

:instrucoes
cls
echo ========================================
echo INSTRUCOES
echo ========================================
echo.
echo 1. Coloque este arquivo dentro dessa PASTA
echo 2. Certifique-se que existem:
echo    - interface.u
echo    - interface.xdat
echo 3. Execute a verificacao
echo 4. Opcionalmente salve o resultado
echo.
pause
goto menu

:verificar
cls
echo ========================================
echo VERIFICACAO DE ARQUIVOS
echo ========================================
echo.

set /p usuario=Digite seu nome: 
set /p senha=Digite uma identificacao (opcional): 

echo.
set /p save=Deseja salvar o resultado em arquivo? (S/N): 

set logfile=%~dp0hash.txt

if /I "%save%"=="S" (
    echo ================================ > "%logfile%"
    echo L2JDEV HASH TOOL >> "%logfile%"
    echo ================================ >> "%logfile%"
    echo.>>"%logfile%"
    echo Usuario: %usuario% >> "%logfile%"
    echo Identificacao: %senha% >> "%logfile%"
    echo Data: %date% %time% >> "%logfile%"
    echo ------------------------------- >> "%logfile%"
)

echo.
echo ===== RESULTADO =====
echo Usuario: %usuario%
echo.

:: =========================
:: interface.u
:: =========================
if exist "interface.u" (
    echo [OK] interface.u encontrado
    if /I "%save%"=="S" echo [OK] interface.u encontrado >> "%logfile%"

    for /f "skip=1 delims=" %%a in ('certutil -hashfile "interface.u" SHA256') do (
        if not "%%a"=="" if /I not "%%a"=="CertUtil: -hashfile command completed successfully." (
            echo HASH: %%a
            if /I "%save%"=="S" echo HASH: %%a >> "%logfile%"
        )
    )
) else (
    echo [ERRO] interface.u NAO encontrado
    if /I "%save%"=="S" echo [ERRO] interface.u NAO encontrado >> "%logfile%"
)

echo.

:: =========================
:: interface.xdat
:: =========================
if exist "interface.xdat" (
    echo [OK] interface.xdat encontrado
    if /I "%save%"=="S" echo [OK] interface.xdat encontrado >> "%logfile%"

    for /f "skip=1 delims=" %%a in ('certutil -hashfile "interface.xdat" SHA256') do (
        if not "%%a"=="" if /I not "%%a"=="CertUtil: -hashfile command completed successfully." (
            echo HASH: %%a
            if /I "%save%"=="S" echo HASH: %%a >> "%logfile%"
        )
    )
) else (
    echo [ERRO] interface.xdat NAO encontrado
    if /I "%save%"=="S" echo [ERRO] interface.xdat NAO encontrado >> "%logfile%"
)

echo.

echo ========================================
echo FINALIZADO
echo ========================================

if /I "%save%"=="S" (
    echo.
    echo Resultado salvo em:
    echo %logfile%
)

echo.
pause
goto menu