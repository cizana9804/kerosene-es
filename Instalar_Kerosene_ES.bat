@echo off
rem ============================================================================
rem  Kerosene - Traducción al Español (LatAm) 0.10.2-alpha
rem  Instalador automático para VODKA Launcher y LarpCity (larp).
rem  Traducción no oficial por cizana9804. Kerosene es de ACDevkit y sus
rem  colaboradores (MIT): https://github.com/ACDevkit/Kerosene
rem ============================================================================
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
title Kerosene ES (LatAm) - Instalador
cd /d "%~dp0"

set "PAYLOAD=%~dp0archivos"
set "APPVER=0.10.2-alpha"
set "SUPPORT=https://buymeacoffee.com/cizana9804"

rem Limpia las variables de la búsqueda (8 candidatos como máximo).
for %%V in (1 2 3 4 5 6 7 8) do (
  set "C%%V="
  set "V%%V="
  set "K%%V="
)
set "TRIES=0"

rem ---------------------------------------------------------------------------
rem  Comprobaciones previas
rem ---------------------------------------------------------------------------
if not exist "%PAYLOAD%\Kerosene.asi" goto nopayload
if not exist "%PAYLOAD%\Kerosene\locales\es-419.ini" goto nopayload

echo.
echo ============================================================
echo    KEROSENE %APPVER%  -  ESPAÑOL (LATINOAMÉRICA)
echo    Traducción comunitaria no oficial  -  cizana9804
echo ============================================================
echo.
echo  Este instalador copia Kerosene en español a la carpeta "mods" de
echo  tu VODKA Launcher o LarpCity. Si ya tenías Kerosene, guarda una
echo  copia de seguridad (.bak) antes de sustituirlo y conserva tus
echo  ajustes, marcadores y atuendos guardados.
echo.
echo  Requisito: tener ViceHook instalado (viene con Kerosene original).
echo.

tasklist /fi "imagename eq vodka.exe" 2>nul | find /i "vodka.exe" >nul && echo  AVISO: VODKA parece estar abierto. Ciérralo antes de continuar.
tasklist /fi "imagename eq larp.exe" 2>nul | find /i "larp.exe" >nul && echo  AVISO: larp parece estar abierto. Ciérralo antes de continuar.
echo.

rem ---------------------------------------------------------------------------
rem  Búsqueda automática
rem ---------------------------------------------------------------------------
echo  Buscando instalaciones de VODKA Launcher y LarpCity...
echo  (esto puede tardar unos segundos)
echo.

call :scan "%USERPROFILE%\Desktop" deep
call :scan "%USERPROFILE%\Escritorio" deep
call :scan "%USERPROFILE%\Downloads" deep
call :scan "%USERPROFILE%\Descargas" deep
call :scan "%USERPROFILE%\OneDrive\Desktop" deep
call :scan "%USERPROFILE%\OneDrive\Escritorio" deep
call :scan "%PUBLIC%\Desktop"
call :scan "%PUBLIC%\Escritorio"

call :check "%LOCALAPPDATA%\larp\mods"
call :check "%LOCALAPPDATA%\Larp\mods"
call :check "%LOCALAPPDATA%\LarpCity\mods"
call :check "%LOCALAPPDATA%\Vodka\mods"
call :check "%LOCALAPPDATA%\vodka\mods"
call :check "%LOCALAPPDATA%\vodka-win64\mods"
call :check "%APPDATA%\vodka\mods"

for %%D in (C D E F G H I J) do if exist "%%D:\" call :scan "%%D:\"

if not defined C1 goto nocandidates

rem ---------------------------------------------------------------------------
rem  Lista de carpetas encontradas
rem ---------------------------------------------------------------------------
echo  Carpetas compatibles encontradas:
echo.
for %%N in (1 2 3 4 5 6 7 8) do if defined C%%N call :show %%N
echo.
echo   [1-8]  Instalar en una de esas carpetas
echo   [M]    Escribir o arrastrar otra ruta (por ejemplo tu carpeta mods)
echo   [0]    Salir sin instalar
echo.

:menu
set "OPT="
set /p "OPT=Elige una opción: "
if not defined OPT (
  set /a TRIES+=1
  if !TRIES! GEQ 5 goto cancel
  echo  Escribe un número del 1 al 8, M o 0.
  goto menu
)
set "TRIES=0"
if "!OPT!"=="0" goto cancel
if /i "!OPT!"=="m" goto manual
for %%N in (1 2 3 4 5 6 7 8) do (
  if "!OPT!"=="%%N" (
    if defined C%%N (
      set "DEST=!C%%N!"
      goto confirm
    )
  )
)
echo  Opción no válida. Escribe un número del 1 al 8, M o 0.
echo.
goto menu

rem ---------------------------------------------------------------------------
rem  Ruta manual (pegar o arrastrar)
rem ---------------------------------------------------------------------------
:manual
echo.
echo  Arrastra aquí tu carpeta "mods" (o la carpeta del emulador) y pulsa Enter.
echo  También puedes pegar la ruta con Ctrl+V. Escribe 0 para volver.
echo.
set "RUTA="
set /p "RUTA=Ruta: "
if not defined RUTA goto menu
if "!RUTA!"=="0" goto menu

rem Quita comillas (arrastrar y soltar las añade) y espacios sobrantes.
set "RUTA=!RUTA:"=!"
for /f "tokens=* delims= " %%A in ("!RUTA!") do set "RUTA=%%A"
:trimtail
if not defined RUTA goto menu
if "!RUTA:~-1!"==" " (
  set "RUTA=!RUTA:~0,-1!"
  goto trimtail
)
if "!RUTA:~-1!"=="\" (
  if not "!RUTA:~1,1!"==":" (
    set "RUTA=!RUTA:~0,-1!"
    goto trimtail
  )
)

if not exist "!RUTA!\" (
  echo.
  echo  ERROR: esa carpeta no existe. Revisa la ruta e inténtalo otra vez.
  goto manual
)

rem Si eligió la carpeta del emulador y dentro hay mods, entra en mods.
if /i not "!RUTA:~-4!"=="mods" if exist "!RUTA!\mods\" set "RUTA=!RUTA!\mods"

set "DEST=!RUTA!"
set "OK="
if exist "!DEST!\ViceHook.dll" set "OK=1"
if exist "!DEST!\Kerosene.asi" set "OK=1"
if exist "!DEST!\Kerosene\" set "OK=1"
if not defined OK (
  echo.
  echo  AVISO: en esa carpeta no se ve ViceHook.dll ni Kerosene.
  echo  Asegúrate de que es la carpeta "mods" correcta.
)
goto confirm

rem ---------------------------------------------------------------------------
rem  Confirmación e instalación
rem ---------------------------------------------------------------------------
:confirm
echo.
echo  Carpeta de destino:
echo    !DEST!
echo.
if exist "!DEST!\Kerosene.asi" echo   Ya hay un Kerosene instalado: se guardará Kerosene.asi.bak
if exist "!DEST!\Kerosene\" echo   Ya hay una carpeta Kerosene: se guardará una copia Kerosene_bak_FECHA
if not exist "!DEST!\ViceHook.dll" echo   AVISO: no se encontró ViceHook.dll en esa carpeta.
echo.
set "CONF="
set /p "CONF=¿Instalar ahora? [S/N]: "
if /i not "!CONF!"=="s" goto menu

call :install "!DEST!"
if errorlevel 1 goto failed
goto ok

rem ---------------------------------------------------------------------------
rem  Fin
rem ---------------------------------------------------------------------------
:cancel
echo.
echo  Instalación cancelada. No se ha cambiado nada.
echo.
pause
exit /b 0

:nocandidates
echo.
echo  No se encontró ninguna carpeta de VODKA Launcher ni de LarpCity.
echo.
echo  Puedes escribir la ruta a mano: normalmente es
echo    ...\vodka-win64\mods      (VODKA Launcher)
echo    ...\Larp\mods             (LarpCity / larp)
echo.
goto manual

:failed
echo.
echo ============================================================
echo   LA INSTALACIÓN NO SE COMPLETÓ
echo ============================================================
echo.
echo  Comprueba que el juego y el emulador están cerrados, que tienes
echo  permisos de escritura en esa carpeta y vuelve a intentarlo.
echo.
pause
exit /b 1

:ok
echo.
echo ============================================================
echo   INSTALACIÓN COMPLETADA
echo ============================================================
echo.
echo   Carpeta: !DEST!
echo.
if exist "!DEST!\Kerosene.asi.bak" echo   Respaldo del plugin anterior: Kerosene.asi.bak
for /d %%B in ("!DEST!\Kerosene_bak_*") do echo   Respaldo de la carpeta anterior: %%~nxB
if exist "!DEST!\ViceHook.dll" goto vhok
echo.
echo   AVISO: no hay ViceHook.dll en esa carpeta. Kerosene no cargará hasta
echo   que instales ViceHook (viene con el Kerosene original).
:vhok
echo.
echo   CÓMO ACTIVAR EL ESPAÑOL
echo   1. Abre el juego y espera a que cargue Kerosene.
echo   2. Menú de Kerosene - Ajustes del menú - Idioma.
echo   3. Elige "Español (LatAm)" y recarga Kerosene.
echo      También puedes poner  language=es-419  en Kerosene\settings.ini.
echo.
echo   IMPORTANTE: no uses el update.bat del Kerosene original con esta
echo   traducción; descargaría la versión oficial y perderías el español.
echo.
echo   CRÉDITOS
echo   - Kerosene original: ACDevkit y colaboradores (MIT)
echo     https://github.com/ACDevkit/Kerosene
echo   - Traducción es-419: cizana9804
echo   - Sistema de traducciones y chino simplificado: xuanwoa
echo   - ViceHook: Ethan Aldrich  https://github.com/0x000NULL/vicehook
echo   - GTA VI NativeDB (ScriptHook VI, CC BY 4.0)
echo.
echo   Apoya la traducción: %SUPPORT%
echo ============================================================
echo.
pause
exit /b 0

rem ===========================================================================
rem  Funciones
rem ===========================================================================

rem :check <carpeta mods>  -  valida, evita duplicados y guarda hasta 8.
:check
set "P=%~1"
if not defined P exit /b
if not exist "!P!\" exit /b

rem Solo carpetas que parezcan una instalación de mods de GTA VI.
set "OK="
if exist "!P!\ViceHook.dll" set "OK=1"
if exist "!P!\Kerosene.asi" set "OK=1"
if exist "!P!\Kerosene\" set "OK=1"
if not defined OK exit /b

if /i "!P!"=="!C1!" exit /b
if /i "!P!"=="!C2!" exit /b
if /i "!P!"=="!C3!" exit /b
if /i "!P!"=="!C4!" exit /b
if /i "!P!"=="!C5!" exit /b
if /i "!P!"=="!C6!" exit /b
if /i "!P!"=="!C7!" exit /b
if /i "!P!"=="!C8!" exit /b

set "VH=no"
set "KP=no"
if exist "!P!\ViceHook.dll" set "VH=si"
if exist "!P!\Kerosene.asi" set "KP=si"
if exist "!P!\Kerosene\" set "KP=si"

if not defined C1 ( set "C1=!P!" & set "V1=!VH!" & set "K1=!KP!" & exit /b )
if not defined C2 ( set "C2=!P!" & set "V2=!VH!" & set "K2=!KP!" & exit /b )
if not defined C3 ( set "C3=!P!" & set "V3=!VH!" & set "K3=!KP!" & exit /b )
if not defined C4 ( set "C4=!P!" & set "V4=!VH!" & set "K4=!KP!" & exit /b )
if not defined C5 ( set "C5=!P!" & set "V5=!VH!" & set "K5=!KP!" & exit /b )
if not defined C6 ( set "C6=!P!" & set "V6=!VH!" & set "K6=!KP!" & exit /b )
if not defined C7 ( set "C7=!P!" & set "V7=!VH!" & set "K7=!KP!" & exit /b )
if not defined C8 ( set "C8=!P!" & set "V8=!VH!" & set "K8=!KP!" & exit /b )
exit /b

rem :show <número>
:show
set "N=%~1"
if not defined N exit /b
set "P=!C%N%!"
set "V=!V%N%!"
set "K=!K%N%!"
echo   [!N!] !P!
if /i "!V!"=="si" (
  if /i "!K!"=="si" (
    echo        ViceHook: sí  ^|  Kerosene ya instalado: sí
  ) else (
    echo        ViceHook: sí  ^|  Kerosene nuevo
  )
) else (
  echo        ViceHook: NO  ^|  Kerosene ya instalado: !K!
)
exit /b

rem :scan <raíz> [deep]
:scan
set "ROOT=%~1"
if not exist "!ROOT!\" exit /b

for %%P in (
  "!ROOT!\vodka-win64\mods"
  "!ROOT!\VODKA\vodka-win64\mods"
  "!ROOT!\Vodka\vodka-win64\mods"
  "!ROOT!\Larp\mods"
  "!ROOT!\LarpCity\mods"
  "!ROOT!\larp\mods"
  "!ROOT!\Vodka\mods"
  "!ROOT!\vodka\mods"
) do call :check "%%~P"

for /d %%A in ("!ROOT!\*") do (
  for %%P in (
    "%%~A\vodka-win64\mods"
    "%%~A\Larp\mods"
    "%%~A\LarpCity\mods"
    "%%~A\larp\mods"
    "%%~A\Vodka\mods"
    "%%~A\vodka\mods"
    "%%~A\mods"
  ) do call :check "%%~P"
)

if /i "%~2"=="deep" (
  for /f "delims=" %%D in ('dir /s /b /ad "!ROOT!\mods" 2^>nul') do call :check "%%D"
  for /f "delims=" %%D in ('dir /s /b /ad "!ROOT!\vodka-win64" 2^>nul') do call :check "%%D\mods"
)
exit /b

rem :install <carpeta mods>  -  respalda y copia. Devuelve 1 si falla.
:install
set "DEST=%~1"
if not exist "!DEST!\" (
  echo  ERROR: la carpeta de destino no existe.
  exit /b 1
)

if /i not "!DEST:~-4!"=="mods" if exist "!DEST!\mods\" set "DEST=!DEST!\mods"

set "STAMP="
for /f "delims=" %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss" 2^>nul') do set "STAMP=%%I"
if not defined STAMP set "STAMP=%RANDOM%"

echo.
echo  Instalando...

rem Respaldo de la versión anterior.
if exist "!DEST!\Kerosene.asi" (
  copy /y "!DEST!\Kerosene.asi" "!DEST!\Kerosene.asi.bak" >nul 2>&1
  if errorlevel 1 (
    echo  ERROR: no se pudo crear Kerosene.asi.bak. Cierra el juego e inténtalo otra vez.
    exit /b 1
  )
  echo   Respaldo creado: Kerosene.asi.bak
)
if exist "!DEST!\Kerosene\" (
  xcopy /e /i /q /y "!DEST!\Kerosene" "!DEST!\Kerosene_bak_!STAMP!\" >nul 2>&1
  if errorlevel 1 (
    echo  AVISO: no se pudo copiar la carpeta Kerosene anterior; se continúa igualmente.
  ) else (
    echo   Respaldo creado: Kerosene_bak_!STAMP!\
  )
)

rem Copia de los archivos nuevos (sin borrar settings.ini, state.ini, outfits.ini...).
copy /y "!PAYLOAD!\Kerosene.asi" "!DEST!\Kerosene.asi" >nul 2>&1
if errorlevel 1 (
  echo  ERROR: no se pudo copiar Kerosene.asi. Cierra el juego e inténtalo otra vez.
  exit /b 1
)

xcopy /e /i /q /y "!PAYLOAD!\Kerosene" "!DEST!\Kerosene\" >nul 2>&1
if errorlevel 1 (
  echo  ERROR: no se pudieron copiar los datos de Kerosene.
  exit /b 1
)

rem Comprobación final.
if not exist "!DEST!\Kerosene.asi" (
  echo  ERROR: Kerosene.asi no quedó en la carpeta de destino.
  exit /b 1
)
if not exist "!DEST!\Kerosene\locales\es-419.ini" (
  echo  ERROR: no quedó el archivo de idioma es-419.ini.
  exit /b 1
)
exit /b 0

:nopayload
echo.
echo  ERROR: faltan los archivos del paquete.
echo  Descomprime el ZIP completo y ejecuta este instalador desde su carpeta,
echo  sin separar el .bat de la carpeta "archivos".
echo.
pause
exit /b 1
