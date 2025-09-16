@echo off
setlocal enabledelayedexpansion
echo Uruchomiono pseudo-nano
echo Wpisz tekst i zakoncz CTRL+Z + Enter
set filename=%1
if "%filename%"=="" set filename=tmp.txt
echo Edytowanie pliku: %filename%
(
  set /p line=
  echo !line!
) >> %filename%
echo Plik zapisany!
pause
