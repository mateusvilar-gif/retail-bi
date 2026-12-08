@echo off
setlocal
cd /d "%~dp0"
where git >nul 2>&1 || goto dependencias
where gh >nul 2>&1 || goto dependencias
if not exist docs\resultados.md goto pendente
if not exist docs\resultados.json goto pendente
if not exist docs\rls_reino_unido.png goto pendente
if not exist docs\rls_internacional.png goto pendente
echo Feche o Power BI antes de continuar.
choice /M "Voce conferiu os KPIs, os graficos, o RLS e revisou os arquivos para publicacao publica"
if errorlevel 2 exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0PREPARAR_PUBLICACAO.ps1"
if errorlevel 1 goto erro
gh auth status >nul 2>&1 || gh auth login
if errorlevel 1 goto erro
for /f "delims=" %%u in ('gh api user --jq .login') do set "GHUSER=%%u"
if not defined GHUSER goto erro
set /p "REPO=Nome do repositorio publico (ex: retail-bi): "
if not defined REPO goto erro
set /p "AUTHOR=Seu nome para o commit: "
if not defined AUTHOR goto erro
set /p "EMAIL=Seu email de commit GitHub (pode usar o noreply do GitHub): "
if not defined EMAIL goto erro
git config user.name "%AUTHOR%"
git config user.email "%EMAIL%"
git add -A
if errorlevel 1 goto erro
git diff --cached --quiet || git commit -m "Valida dados, dashboard e evidencias RLS no Desktop"
if errorlevel 1 goto erro
git status --short
choice /M "Criar repositorio PUBLICO no GitHub e enviar o historico"
if errorlevel 2 exit /b 1
gh repo create "%GHUSER%/%REPO%" --public --source . --remote origin --push
if errorlevel 1 goto erro
echo Envie este link no Moodle: https://github.com/%GHUSER%/%REPO%
pause
exit /b 0
:dependencias
echo Instale Git e GitHub CLI ou publique pelo GitHub Desktop seguindo LEIA_PRIMEIRO.md.
pause
exit /b 1
:pendente
echo Ainda faltam os resultados calculados e/ou as duas capturas reais de RLS.
pause
exit /b 1
:erro
echo Nao foi possivel concluir. Confira as mensagens e publique pelo GitHub Desktop se necessario.
pause
exit /b 1
