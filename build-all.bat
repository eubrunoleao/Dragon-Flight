@echo off
chcp 65001 >nul
cd /d "C:\Users\Bruno\Documents\Projeto Padrão\dragon-flight"

echo ========================================
echo  Dragon Flight - Build Completo
echo ========================================

echo.
echo [1/6] Matando processos anteriores...
taskkill /f /im "Dragon Flight.exe" >nul 2>&1
taskkill /f /im "electron.exe" >nul 2>&1
timeout /t 2 >nul

echo.
echo [2/6] Limpando build anterior...
if exist dist rmdir /s /q dist >nul 2>&1
if exist node_modules\.cache rmdir /s /q node_modules\.cache >nul 2>&1

echo.
echo [3/6] Verificando package.json...
if not exist package.json (
    echo ERRO: package.json nao encontrado!
    pause
    exit /b 1
)

echo.
echo [4/6] Instalando dependencias...
npm install
if errorlevel 1 (
    echo ERRO: Falha ao instalar dependencias
    pause
    exit /b 1
)

echo.
echo [5/6] Gerando icones...
node scripts/generate-icons.js
if errorlevel 1 (
    echo AVISO: Falha ao gerar icones (continuando...)
)

echo.
echo [6/6] Buildando para Windows...
npm run build:win
if errorlevel 1 (
    echo ERRO: Falha no build
    pause
    exit /b 1
)

echo.
echo ========================================
echo  BUILD CONCLUIDO COM SUCESSO!
echo ========================================
echo.
echo Executaveis gerados em .\dist\
echo.
dir dist\*.exe /b
echo.
echo Para testar agora:
echo   .\dist\win-unpacked\DragonFlight.exe
echo.
pause