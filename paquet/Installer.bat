@echo off
chcp 65001 >nul
if not exist "%~dp0logos-installeur.exe" goto missing
"%~dp0logos-installeur.exe"
pause
exit /b
:missing
echo 当前是源码目录，尚未编译生成 logos-installeur.exe。
echo This is the source code, not the mod.
echo Download the release zip here, unzip it, then run Installer.bat:
echo https://github.com/robin00795/gta6-real-car-logos/releases/latest
echo.
echo Ceci est le code source, pas le mod. Telecharge le zip a cette adresse.
pause
