@echo off
set url=%1
set out=%2
if "%out%"=="" set out=file.txt
powershell -Command "Invoke-WebRequest -Uri '%url%' -OutFile '%~dp0\%out%'"
echo Plik pobrany jako %out%
pause
