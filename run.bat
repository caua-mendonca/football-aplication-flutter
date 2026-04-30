@echo off
REM Script para rodar o projeto Football Movies App
REM Este script automatiza o processo de execução

echo ======================================
echo FOOTBALL MOVIES APP - Startup Script
echo ======================================
echo.

REM Adicionar Flutter ao PATH
set PATH=%USERPROFILE%\development\flutter\bin;%PATH%

REM Ir para o diretório do projeto
cd /d "%USERPROFILE%\Documents\Fluter-Aplication"

echo.
echo [1/5] Verificando dispositivos disponíveis...
flutter devices
echo.

echo.
echo [2/5] Limpando build anterior...
flutter clean
echo.

echo.
echo [3/5] Obtendo dependências...
flutter pub get
echo.

echo.
echo [4/5] Compilando o projeto...
echo Escolha um dispositivo:
echo   - windows  = Desktop Windows
echo   - android  = Emulador/Device Android
echo.

REM Se tiver argumento, usar esse dispositivo
if "%1"=="" (
    set DEVICE=windows
    echo Usando dispositivo padrão: windows
) else (
    set DEVICE=%1
)

echo.
echo [5/5] Rodando o aplicativo no dispositivo: %DEVICE%
echo.
flutter run -d %DEVICE%

echo.
echo ======================================
echo Aplicativo finalizado
echo ======================================
pause
