@echo off
title Pseudo Linux OS
chcp 65001 >nul
color 0A
setlocal enabledelayedexpansion

:: =======================
:: Katalogi systemu
:: =======================
set ROOT=%~dp0
for %%d in (home bin etc var tmp scripts) do (
  if not exist "%ROOT%%%d" mkdir "%ROOT%%%d"
)

:: =======================
:: Ekran powitalny + logo
:: =======================
cls
type "%ROOT%tux.txt"

echo Uruchamianie Pseudo Linux OS...

:: =======================
:: Wolniejsze ładowanie
:: =======================
set /a i=0
:loading
set /a i+=5
<nul set /p=.
ping -n 1 -w 400 127.0.0.1 >nul
if %i% lss 100 goto loading
echo.
echo Gotowe!
pause
cls

:: =======================
:: Logowanie
:: =======================
set /p user=login: 
set /p pass=haslo: 
echo Logowanie udane!
pause
cls

:: =======================
:: Terminal
:: =======================
set CURRDIR=%ROOT%home

:loop
set /p cmd=%user%@linux:%CURRDIR%$ 

:: =======================
:: HELP
:: =======================
if /i "%cmd%"=="help" (
    cls
    type "%ROOT%help.txt"
    pause
    goto loop
)

:: ===== Podstawowe komendy =====
if /i "%cmd%"=="ls" dir /b "%CURRDIR%" & goto loop
if /i "%cmd%"=="pwd" echo %CURRDIR% & goto loop
if /i "%cmd%"=="clear" cls & goto loop
if /i "%cmd%"=="whoami" echo %user% & goto loop
if /i "%cmd%"=="date" date /T & goto loop
if /i "%cmd%"=="time" time /T & goto loop
if /i "%cmd%"=="exit" exit

:: ===== cd =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="cd" (
    if exist "%CURRDIR%\%%b" set CURRDIR=%CURRDIR%\%%b
    goto loop
  )
)

:: ===== mkdir =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="mkdir" (
    mkdir "%CURRDIR%\%%b"
    goto loop
  )
)

:: ===== rm =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="rm" (
    if exist "%CURRDIR%\%%b" (
      del /q "%CURRDIR%\%%b" 2>nul
      rmdir /s /q "%CURRDIR%\%%b" 2>nul
    )
    goto loop
  )
)

:: ===== cat =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="cat" (
    if exist "%CURRDIR%\%%b" type "%CURRDIR%\%%b"
    pause
    goto loop
  )
)

:: ===== touch =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="touch" (
    type nul > "%CURRDIR%\%%b"
    goto loop
  )
)

:: ===== cp =====
for /f "tokens=1,2,*" %%a in ("%cmd%") do (
  if /i "%%a"=="cp" (
    if exist "%CURRDIR%\%%b" copy "%CURRDIR%\%%b" "%CURRDIR%\%%c" >nul
    goto loop
  )
)

:: ===== mv =====
for /f "tokens=1,2,*" %%a in ("%cmd%") do (
  if /i "%%a"=="mv" (
    if exist "%CURRDIR%\%%b" move "%CURRDIR%\%%b" "%CURRDIR%\%%c" >nul
    goto loop
  )
)

:: ===== top =====
if /i "%cmd%"=="top" (
  echo PID     CPU%%   Nazwa
  echo 1234    0.1     bash.exe
  echo 2345    1.5     notepad.exe
  pause
  goto loop
)

:: ===== ping =====
for /f "tokens=1,*" %%a in ("%cmd%") do (
  if /i "%%a"=="ping" (
    ping %%b
    pause
    goto loop
  )
)

:: ===== Pseudo-APT =====
if /i "%cmd:~0,11%"=="apt install" (
  set pkg=%cmd:~12%
  echo Instalowanie %pkg%...
  if not exist "%ROOT%bin\%pkg%.bat" (
    echo @echo off>%ROOT%bin\%pkg%.bat
    echo echo Program %pkg% uruchomiony!>>%ROOT%bin\%pkg%.bat
    echo pause>>%ROOT%bin\%pkg%.bat
    echo %pkg% pobrano!
  ) else (
    echo %pkg% juz zainstalowany
  )
  pause
  goto loop
)

if /i "%cmd:~0,10%"=="apt remove" (
  set pkg=%cmd:~11%
  if exist "%ROOT%bin\%pkg%.bat" del "%ROOT%bin\%pkg%.bat"
  echo %pkg% usuniety!
  pause
  goto loop
)

:: ===== Uruchamianie programow z bin =====
if exist "%ROOT%bin\%cmd%.bat" (
  call "%ROOT%bin\%cmd%.bat"
  goto loop
)

:: ===== Fallback =====
echo Nieznane polecenie: %cmd%
pause
goto loop
