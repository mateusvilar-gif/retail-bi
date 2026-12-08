@echo off
setlocal
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0baixar_dados.ps1"
if errorlevel 1 goto erro
py -3 --version >nul 2>&1
if errorlevel 1 goto python
py -3 -m pip install -r "%~dp0requirements.txt"
if errorlevel 1 goto python
py -3 "%~dp0calcular_resultados.py"
if errorlevel 1 goto python
start "" "%~dp0pbip\Retail.pbip"
echo Dados, resultados e slides preparados. Valide o Power BI conforme LEIA_PRIMEIRO.md.
pause
exit /b 0
:python
echo Base pronta. Instale Python 3 e execute este arquivo novamente para atualizar os slides.
echo Voce ja pode abrir o Power BI para validar o relatorio.
start "" "%~dp0pbip\Retail.pbip"
pause
exit /b 2
:erro
echo Falha no download. Siga as orientacoes acima e execute novamente.
pause
exit /b 1
