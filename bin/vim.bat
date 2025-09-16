@echo off
echo Uruchomiono pseudo-vim
set filename=%1
if "%filename%"=="" set filename=tmp.txt
type nul > %filename%
echo Edytujesz: %filename%
echo Wpisz tekst i zakoncz CTRL+Z + Enter
set /p line=
echo %line% >> %filename%
echo Zapisano!
pause
