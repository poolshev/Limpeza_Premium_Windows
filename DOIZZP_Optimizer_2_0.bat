@echo off
setlocal EnableExtensions EnableDelayedExpansion
chcp 65001 >nul
title DOIZZP OPTIMIZER 2.0 - LIMPEZA / REPARO / REDE
color 0D

:: ============================================================
:: DOIZZP OPTIMIZER 2.0 - LIMPEZA / REPARO / REDE
:: Autor: DOIZZP / POOLSHEV
:: Objetivo:
:: - Limpar arquivos temporarios e caches sem enviar para a Lixeira.
:: - Verificar integridade do Windows com SFC /SCANNOW.
:: - Renovar configuracoes de rede e resetar Winsock.
:: Observacao:
:: - Arquivos em uso pelo sistema serao ignorados automaticamente.
:: - Netsh Winsock Reset pode exigir reinicializacao do computador.
:: ============================================================

:: Autoelevar como Administrador
>nul 2>&1 net session
if %errorlevel% neq 0 (
    echo.
    echo [ADMIN] Solicitando permissao de administrador...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

set "LOG=%USERPROFILE%\Desktop\relatorio_doizzp_optimizer_v2_%RANDOM%.txt"
set "RESTART_REQUIRED=0"

echo ============================================================ > "%LOG%"
echo RELATORIO DOIZZP OPTIMIZER 2.0 >> "%LOG%"
echo Data/Hora: %date% %time% >> "%LOG%"
echo Usuario: %USERNAME% >> "%LOG%"
echo Modo: Limpeza + Integridade Windows + Reparo de Rede >> "%LOG%"
echo ============================================================ >> "%LOG%"
echo. >> "%LOG%"

goto :MAIN

:PrintBanner
cls
echo.
echo  ===============================================================================
echo.
echo          GENGAR MODE                                        HELLO KITTY MODE
echo.
echo             .-""""-.                                           /\_/\
echo           .'  .--.  '.                                       ( o.o )
echo          /   / .. \   \                                      (  -  )
echo         ;   ; (__) ;   ;                                     /  K  \
echo          \   \____/   /                                     (_)_(_)
echo           '.        .'
echo             '-.__.-'
echo.
echo                  DDDDD    OOOOO   IIIII  ZZZZZ  ZZZZZ  PPPPP
echo                  DD  DD  OO   OO   III      ZZ     ZZ   PP  PP
echo                  DD  DD  OO   OO   III     ZZ     ZZ    PPPPP
echo                  DD  DD  OO   OO   III    ZZ     ZZ     PP
echo                  DDDDD    OOOOO   IIIII  ZZZZZ  ZZZZZ   PP
echo.
echo                       OPTIMIZER 2.0 - CLEAN / FIX / NETWORK
echo.
echo  ===============================================================================
echo.
echo  Este script executa limpeza permanente de cache, verificacao do Windows e reparo de rede.
echo  Nada sera enviado para a Lixeira.
echo.
echo  AVISO: a etapa de rede pode desconectar temporariamente a internet.
echo  AVISO: o reset Winsock pode exigir reinicializacao apos finalizar.
echo.
echo  Relatorio: %LOG%
echo.
timeout /t 5 /nobreak >nul
goto :eof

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

:CleanChromiumSingleProfile
set "PROFILE=%~1"
set "NAME=%~2"

if not exist "%PROFILE%" goto :eof
if exist "%PROFILE%\Cache" call :CleanFolder "%PROFILE%\Cache" "%NAME% - Cache"
if exist "%PROFILE%\Code Cache" call :CleanFolder "%PROFILE%\Code Cache" "%NAME% - Code Cache"
if exist "%PROFILE%\GPUCache" call :CleanFolder "%PROFILE%\GPUCache" "%NAME% - GPUCache"
if exist "%PROFILE%\ShaderCache" call :CleanFolder "%PROFILE%\ShaderCache" "%NAME% - ShaderCache"
if exist "%PROFILE%\GrShaderCache" call :CleanFolder "%PROFILE%\GrShaderCache" "%NAME% - GrShaderCache"
if exist "%PROFILE%\Service Worker\CacheStorage" call :CleanFolder "%PROFILE%\Service Worker\CacheStorage" "%NAME% - Service Worker Cache"
goto :eof

:CleanChromiumProfiles
set "ROOT=%~1"
set "NAME=%~2"

if not exist "%ROOT%" goto :eof

echo.
echo [NAVEGADOR] %NAME%
echo [NAVEGADOR] %NAME% - %ROOT% >> "%LOG%"

:: Limpa caches diretamente no ROOT quando o navegador usa perfil unico, como Opera/Opera GX.
call :CleanChromiumSingleProfile "%ROOT%" "%NAME% - Perfil Principal"

:: Limpa caches dos perfis internos, como Default, Profile 1, Profile 2 etc.
for /d %%P in ("%ROOT%\*") do (
    call :CleanChromiumSingleProfile "%%P" "%NAME% - %%~nxP"
)

goto :eof

:SystemIntegrity
:: ------------------------------------------------------------
:: Verificacao de integridade do Windows
:: ------------------------------------------------------------
echo.
echo ============================================================
echo [SFC] Verificando integridade dos arquivos do Windows...
echo ============================================================
echo [SFC] Verificando integridade dos arquivos do Windows... >> "%LOG%"
echo [SFC] Esta etapa pode demorar. Nao feche a janela. >> "%LOG%"

echo.
echo Esta etapa pode demorar. Nao feche a janela.
echo O resultado completo sera salvo no relatorio.
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "& sfc /scannow 2>&1 | Tee-Object -FilePath '%LOG%' -Append"

echo [SFC] Verificacao finalizada. >> "%LOG%"
echo.
echo [OK] Verificacao SFC finalizada.
goto :eof

:NetworkRepair
:: ------------------------------------------------------------
:: Reparo e renovacao de rede
:: ------------------------------------------------------------
echo.
echo ============================================================
echo [REDE] Iniciando reparo e renovacao de rede...
echo ============================================================
echo [REDE] Iniciando reparo e renovacao de rede... >> "%LOG%"
echo [REDE] A conexao pode cair temporariamente durante esta etapa. >> "%LOG%"

echo.
echo [REDE] Liberando endereco IP atual...
echo [REDE] Liberando endereco IP atual... >> "%LOG%"
ipconfig /release >> "%LOG%" 2>&1

echo.
echo [REDE] Renovando endereco IP...
echo [REDE] Renovando endereco IP... >> "%LOG%"
ipconfig /renew >> "%LOG%" 2>&1

echo.
echo [REDE] Limpando cache DNS...
echo [REDE] Limpando cache DNS... >> "%LOG%"
ipconfig /flushdns >> "%LOG%" 2>&1

echo.
echo [REDE] Resetando Winsock...
echo [REDE] Resetando Winsock... >> "%LOG%"
netsh winsock reset >> "%LOG%" 2>&1
set "RESTART_REQUIRED=1"

echo.
echo [OK] Reparo de rede finalizado.
echo [OK] Reparo de rede finalizado. >> "%LOG%"
goto :eof

:MAIN
call :PrintBanner

echo [INICIO] DOIZZP Optimizer 2.0 iniciado...
echo [INICIO] DOIZZP Optimizer 2.0 iniciado... >> "%LOG%"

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
:: Cache DNS rapido durante limpeza
:: A etapa completa de rede roda novamente no final.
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
:: Verificacao de integridade do sistema
:: ------------------------------------------------------------
call :SystemIntegrity

:: ------------------------------------------------------------
:: Reparo e renovacao de rede
:: ------------------------------------------------------------
call :NetworkRepair

:: ------------------------------------------------------------
:: Finalizacao
:: ------------------------------------------------------------
echo.
echo [FINAL] Gerando resumo...
echo [FINAL] Gerando resumo... >> "%LOG%"
echo. >> "%LOG%"
echo ============================================================ >> "%LOG%"
echo FINALIZADO EM: %date% %time% >> "%LOG%"
if "%RESTART_REQUIRED%"=="1" echo REINICIALIZACAO RECOMENDADA: Sim, por causa do Winsock Reset. >> "%LOG%"
echo ============================================================ >> "%LOG%"

echo.
echo ============================================================
echo          DOIZZP OPTIMIZER 2.0 FINALIZADO COM SUCESSO
echo ============================================================
echo.
echo Relatorio salvo em:
echo %LOG%
echo.
echo Observacao:
echo - Arquivos em uso podem nao ser apagados.
echo - Alguns caches serao recriados automaticamente pelo Windows.
echo - Navegadores e jogos podem abrir um pouco mais devagar na primeira vez.
echo - A etapa SFC verifica e tenta reparar arquivos protegidos do Windows.
echo - O reset Winsock pode exigir reiniciar o PC para aplicar tudo.
echo.
if "%RESTART_REQUIRED%"=="1" (
    echo [RECOMENDADO] Reinicie o computador depois desta limpeza.
    echo.
)
pause

endlocal
exit /b
