@echo off
title Gerar executavel e instalador - Bauru's Tour
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0gerar-instalador.ps1"
echo.
pause
