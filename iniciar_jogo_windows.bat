@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js 20 ou superior nao foi encontrado.
  pause
  exit /b 1
)
if not exist ".env" (
  copy ".env.example" ".env" >nul
  echo Foi criado .env. O responsavel pela configuracao deve inserir a credencial de IA no servidor.
  pause
  exit /b 0
)
start "Assistente IA do Jogo" /B node server.mjs
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:4173/"
echo Mantenha esta janela aberta enquanto jogar neste computador.
pause
