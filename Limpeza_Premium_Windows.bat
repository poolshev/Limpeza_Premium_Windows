@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
title LIMPEZA PREMIUM WINDOWS - CACHE/TEMP
color 0C

:: ============================================================
:: LIMPEZA PREMIUM WINDOWS - CACHE/TEMP
:: Autor: DOIZZP
:: Objetivo: limpar arquivos temporarios e caches SEM enviar para a Lixeira.
:: Observacao: arquivos em uso pelo sistema serao ignorados automaticamente.
:: ============================================================

:: Autoelevar como Administrador
>nul 2>&1 net session
if %errorlevel% neq 0 (
    echo.
    echo [ADMIN] Solicitando permissao de administrador...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "LOG=%USERPROFILE%\Desktop\relatorio_limpeza_windows_%RANDOM%.txt"

echo ============================================================ > "%LOG%"
echo RELATORIO DE LIMPEZA WINDOWS >> "%LOG%"
echo Data/Hora: %date% %time% >> "%LOG%"
echo Usuario: %USERNAME% >> "%LOG%"
echo ============================================================ >> "%LOG%"
echo. >> "%LOG%"

cls
echo ============================================================
echo        LIMPEZA PREMIUM WINDOWS - UM CLIQUE
echo ============================================================
echo.
echo Este script remove caches e arquivos temporarios de forma permanente.
echo Nada sera enviado para a Lixeira.
echo.
echo Um relatorio sera salvo na Area de Trabalho.
echo.

timeout /t 3 /nobreak >nul

:: ------------------------------------------------------------
:: Funcoes
:: ------------------------------------------------------------
goto :MAIN

:CleanFolder
set "TARGET=%~1"
set "NAME=%~2"

if "%TARGET%"=="" goto :eof

echo.
echo [LIMPANDO] %NAME%
echo [LIMPANDO] %NAME% - %TARGET% >> "%LOG%"

if not exist "%TARGET%" (
    echo [IGNORADO] Caminho nao encontrado.
    echo [IGNORADO] Caminho nao encontrado: %TARGET% >> "%LOG%"
    goto :eof
)

for /d %%D in ("%TARGET%\*") do (
    rd /s /q "%%D" 2>> "%LOG%"
)

for %%F in ("%TARGET%\*") do (
    del /f /q /a "%%F" 2>> "%LOG%"
)

echo [OK] %NAME%
echo [OK] %NAME% >> "%LOG%"
goto :eof

:DeletePattern
set "PATTERN=%~1"
set "NAME=%~2"

if "%PATTERN%"=="" goto :eof

echo.
echo [LIMPANDO] %NAME%
echo [LIMPANDO] %NAME% - %PATTERN% >> "%LOG%"

del /f /s /q /a "%PATTERN%" 2>> "%LOG%"

echo [OK] %NAME%
echo [OK] %NAME% >> "%LOG%"
goto :eof

:CleanChromiumProfiles
set "ROOT=%~1"
set "NAME=%~2"

if not exist "%ROOT%" goto :eof

echo.
echo [NAVEGADOR] %NAME%
echo [NAVEGADOR] %NAME% - %ROOT% >> "%LOG%"

for /d %%P in ("%ROOT%\*") do (
    if exist "%%P\Cache" call :CleanFolder "%%P\Cache" "%NAME% - Cache - %%~nxP"
    if exist "%%P\Code Cache" call :CleanFolder "%%P\Code Cache" "%NAME% - Code Cache - %%~nxP"
    if exist "%%P\GPUCache" call :CleanFolder "%%P\GPUCache" "%NAME% - GPUCache - %%~nxP"
    if exist "%%P\ShaderCache" call :CleanFolder "%%P\ShaderCache" "%NAME% - ShaderCache - %%~nxP"
    if exist "%%P\GrShaderCache" call :CleanFolder "%%P\GrShaderCache" "%NAME% - GrShaderCache - %%~nxP"
    if exist "%%P\Service Worker\CacheStorage" call :CleanFolder "%%P\Service Worker\CacheStorage" "%NAME% - Service Worker Cache - %%~nxP"
)

goto :eof

:MAIN
echo [INICIO] Limpando caches principais...
echo [INICIO] Limpando caches principais... >> "%LOG%"

:: ------------------------------------------------------------
:: Temporarios principais
:: ------------------------------------------------------------
call :CleanFolder "%TEMP%" "Temp do usuario - %%TEMP%%"
call :CleanFolder "%TMP%" "TMP do usuario - %%TMP%%"
call :CleanFolder "%LOCALAPPDATA%\Temp" "Temp LocalAppData"
call :CleanFolder "C:\Windows\Temp" "Windows Temp"

:: ------------------------------------------------------------
:: Recentes / atalhos / historico local do Explorer
:: ------------------------------------------------------------
call :CleanFolder "%APPDATA%\Microsoft\Windows\Recent" "Arquivos Recentes"
call :CleanFolder "%APPDATA%\Microsoft\Windows\Recent\AutomaticDestinations" "Recentes AutomaticDestinations"
call :CleanFolder "%APPDATA%\Microsoft\Windows\Recent\CustomDestinations" "Recentes CustomDestinations"

:: ------------------------------------------------------------
:: Prefetch
:: Observacao: limpar Prefetch pode fazer alguns programas abrirem um pouco
:: mais lento na primeira execucao apos a limpeza, mas ele se recria sozinho.
:: ------------------------------------------------------------
call :CleanFolder "C:\Windows\Prefetch" "Windows Prefetch"

:: ------------------------------------------------------------
:: Caches do Windows / Explorer
:: ------------------------------------------------------------
call :CleanFolder "%LOCALAPPDATA%\Microsoft\Windows\Caches" "Caches do Windows"
call :CleanFolder "%LOCALAPPDATA%\Microsoft\Windows\INetCache" "INetCache"
call :CleanFolder "%LOCALAPPDATA%\Microsoft\Windows\WebCache" "WebCache"
call :CleanFolder "%LOCALAPPDATA%\Microsoft\Windows\Explorer" "Cache geral do Explorer"

:: IconCache/ThumbCache podem estar em uso. Reinicia o Explorer apenas para liberar.
echo.
echo [EXPLORER] Reiniciando Explorer para limpar thumbcache/iconcache...
echo [EXPLORER] Reiniciando Explorer para limpar thumbcache/iconcache... >> "%LOG%"
taskkill /f /im explorer.exe >nul 2>> "%LOG%"
timeout /t 2 /nobreak >nul
call :DeletePattern "%LOCALAPPDATA%\Microsoft\Windows\Explorer\thumbcache_*.db" "ThumbCache"
call :DeletePattern "%LOCALAPPDATA%\Microsoft\Windows\Explorer\iconcache_*.db" "IconCache"
start explorer.exe >nul 2>> "%LOG%"

:: ------------------------------------------------------------
:: Cache DNS
:: ------------------------------------------------------------
echo.
echo [DNS] Limpando cache DNS...
echo [DNS] Limpando cache DNS... >> "%LOG%"
ipconfig /flushdns >> "%LOG%" 2>&1

:: ------------------------------------------------------------
:: Windows Update cache
:: ------------------------------------------------------------
echo.
echo [WINDOWS UPDATE] Limpando cache de atualizacoes...
echo [WINDOWS UPDATE] Limpando cache de atualizacoes... >> "%LOG%"

net stop wuauserv >nul 2>> "%LOG%"
net stop bits >nul 2>> "%LOG%"
net stop dosvc >nul 2>> "%LOG%"

call :CleanFolder "C:\Windows\SoftwareDistribution\Download" "Windows Update Download Cache"
call :CleanFolder "C:\Windows\SoftwareDistribution\DeliveryOptimization" "Delivery Optimization antigo"
call :CleanFolder "C:\ProgramData\Microsoft\Windows\DeliveryOptimization\Cache" "Delivery Optimization Cache"
call :CleanFolder "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache" "Delivery Optimization NetworkService"

net start bits >nul 2>> "%LOG%"
net start wuauserv >nul 2>> "%LOG%"
net start dosvc >nul 2>> "%LOG%"

:: ------------------------------------------------------------
:: DirectX / GPU Shader Cache
:: ------------------------------------------------------------
call :CleanFolder "%LOCALAPPDATA%\D3DSCache" "DirectX Shader Cache"
call :CleanFolder "%LOCALAPPDATA%\NVIDIA\DXCache" "NVIDIA DXCache"
call :CleanFolder "%LOCALAPPDATA%\NVIDIA\GLCache" "NVIDIA GLCache"
call :CleanFolder "%APPDATA%\NVIDIA\ComputeCache" "NVIDIA ComputeCache"
call :CleanFolder "C:\ProgramData\NVIDIA Corporation\NV_Cache" "NVIDIA NV_Cache"
call :CleanFolder "%LOCALAPPDATA%\AMD\DxCache" "AMD DxCache"
call :CleanFolder "%LOCALAPPDATA%\AMD\GLCache" "AMD GLCache"
call :CleanFolder "%LOCALAPPDATA%\AMD\VkCache" "AMD VkCache"

:: ------------------------------------------------------------
:: Navegadores Chromium - NAO apaga senhas, historico ou cookies.
:: Limpa apenas cache tecnico dos perfis.
:: ------------------------------------------------------------
call :CleanChromiumProfiles "%LOCALAPPDATA%\Google\Chrome\User Data" "Google Chrome"
call :CleanChromiumProfiles "%LOCALAPPDATA%\Microsoft\Edge\User Data" "Microsoft Edge"
call :CleanChromiumProfiles "%LOCALAPPDATA%\BraveSoftware\Brave-Browser\User Data" "Brave"
call :CleanChromiumProfiles "%APPDATA%\Opera Software\Opera Stable" "Opera"
call :CleanChromiumProfiles "%APPDATA%\Opera Software\Opera GX Stable" "Opera GX"

:: ------------------------------------------------------------
:: Firefox - cache offline/temporario por perfil.
:: NAO apaga senhas, favoritos ou historico.
:: ------------------------------------------------------------
if exist "%LOCALAPPDATA%\Mozilla\Firefox\Profiles" (
    for /d %%P in ("%LOCALAPPDATA%\Mozilla\Firefox\Profiles\*") do (
        if exist "%%P\cache2" call :CleanFolder "%%P\cache2" "Firefox Cache - %%~nxP"
        if exist "%%P\startupCache" call :CleanFolder "%%P\startupCache" "Firefox StartupCache - %%~nxP"
        if exist "%%P\thumbnails" call :CleanFolder "%%P\thumbnails" "Firefox Thumbnails - %%~nxP"
    )
)

:: ------------------------------------------------------------
:: Apps comuns que acumulam cache
:: ------------------------------------------------------------
call :CleanFolder "%APPDATA%\discord\Cache" "Discord Cache"
call :CleanFolder "%APPDATA%\discord\Code Cache" "Discord Code Cache"
call :CleanFolder "%APPDATA%\discord\GPUCache" "Discord GPUCache"

call :CleanFolder "%APPDATA%\discordcanary\Cache" "Discord Canary Cache"
call :CleanFolder "%APPDATA%\discordcanary\Code Cache" "Discord Canary Code Cache"
call :CleanFolder "%APPDATA%\discordcanary\GPUCache" "Discord Canary GPUCache"

call :CleanFolder "%APPDATA%\discordptb\Cache" "Discord PTB Cache"
call :CleanFolder "%APPDATA%\discordptb\Code Cache" "Discord PTB Code Cache"
call :CleanFolder "%APPDATA%\discordptb\GPUCache" "Discord PTB GPUCache"

call :CleanFolder "%LOCALAPPDATA%\Steam\htmlcache" "Steam HTML Cache"
call :CleanFolder "%APPDATA%\Code\Cache" "VS Code Cache"
call :CleanFolder "%APPDATA%\Code\Code Cache" "VS Code Code Cache"
call :CleanFolder "%APPDATA%\Code\GPUCache" "VS Code GPUCache"

:: ------------------------------------------------------------
:: FiveM - cache local. Nao remove GTA, nao remove scripts do servidor.
:: Pode fazer alguns servidores baixarem cache novamente no primeiro login.
:: ------------------------------------------------------------
call :CleanFolder "%LOCALAPPDATA%\FiveM\FiveM.app\data\cache" "FiveM Cache"
call :CleanFolder "%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache" "FiveM Server Cache"
call :CleanFolder "%LOCALAPPDATA%\FiveM\FiveM.app\data\server-cache-priv" "FiveM Server Private Cache"
call :CleanFolder "%LOCALAPPDATA%\FiveM\FiveM.app\data\nui-storage" "FiveM NUI Storage Cache"
call :CleanFolder "%LOCALAPPDATA%\FiveM\FiveM.app\data\game-storage" "FiveM Game Storage Cache"

:: ------------------------------------------------------------
:: Limpeza de disco nativa do Windows via DISM - componentes antigos
:: Seguro, mas pode demorar dependendo do PC.
:: ------------------------------------------------------------
echo.
echo [DISM] Limpando componentes antigos do Windows...
echo [DISM] Limpando componentes antigos do Windows... >> "%LOG%"
Dism.exe /Online /Cleanup-Image /StartComponentCleanup /Quiet >> "%LOG%" 2>&1

:: ------------------------------------------------------------
:: Finalizacao
:: ------------------------------------------------------------
echo.
echo [FINAL] Gerando resumo...
echo [FINAL] Gerando resumo... >> "%LOG%"
echo. >> "%LOG%"
echo ============================================================ >> "%LOG%"
echo FINALIZADO EM: %date% %time% >> "%LOG%"
echo ============================================================ >> "%LOG%"

echo.
echo ============================================================
echo             LIMPEZA FINALIZADA COM SUCESSO
echo ============================================================
echo.
echo Relatorio salvo em:
echo %LOG%
echo.
echo Observacao:
echo - Arquivos em uso podem nao ser apagados.
echo - Alguns caches serao recriados automaticamente pelo Windows.
echo - Navegadores e jogos podem abrir um pouco mais devagar na primeira vez.
echo.
pause

endlocal
exit /b
