@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo   Publicando o site TEC3IT no Firebase
echo ============================================
where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo O Node.js nao esta instalado. Baixe em https://nodejs.org ^(versao LTS^), instale e rode este arquivo de novo.
  pause
  exit /b
)
echo.
echo [1/2] Verificando login no Google/Firebase (na primeira vez abre o navegador)...
call npx -y firebase-tools@latest login
echo.
echo [2/2] Enviando o site...
call npx -y firebase-tools@latest deploy --only hosting --project tec3it-9693a
echo.
echo Pronto! Site no ar em https://tec3it-9693a.web.app
pause
