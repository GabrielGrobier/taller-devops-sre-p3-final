@echo off
cd /d "%~dp0"

echo Iniciando entorno de Ansible...
docker compose up -d
if errorlevel 1 exit /b %errorlevel%

echo Ingresando al contenedor...
docker compose exec ansible bash
