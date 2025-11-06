@echo off
cls
title Gestor de Arquivos

:: Caminhos das pastas
set BASE=C:\GestorArquivos
set DOCS=%BASE%\Documentos
set LOGS=%BASE%\Logs
set BACKUPS=%BASE%\Backups
set LOGFILE=%LOGS%\atividade.log

:: Menu principal
:menu
cls
echo ============================
echo       GESTOR DE ARQUIVOS
echo ============================
echo [1] Criar pastas
echo [2] Criar arquivos
echo [3] Fazer backup
echo [4] Gerar relatorio final
echo [0] Sair
echo ============================
set /p opcao=Escolha uma opcao: 

if "%opcao%"=="1" goto criar_pastas
if "%opcao%"=="2" goto criar_arquivos
if "%opcao%"=="3" goto backup
if "%opcao%"=="4" goto relatorio
if "%opcao%"=="0" exit
goto menu

:: ==============================
:criar_pastas
cls
echo Criando pastas...
if not exist "%BASE%" mkdir "%BASE%"
if not exist "%DOCS%" mkdir "%DOCS%"
if not exist "%LOGS%" mkdir "%LOGS%"
if not exist "%BACKUPS%" mkdir "%BACKUPS%"
echo %date% %time% - Pastas criadas >> "%LOGFILE%"
echo Pastas criadas com sucesso!
pause
goto menu

:: ==============================
:criar_arquivos
cls
echo Criando arquivos...

echo Relatorio do sistema > "%DOCS%\relatorio.txt"
echo nome,idade,cidade > "%DOCS%\dados.csv"
echo [Configuracoes] > "%DOCS%\config.ini"

echo %date% %time% - Arquivos criados >> "%LOGFILE%"
echo Arquivos criados com sucesso!
pause
goto menu

:: ==============================
:backup
cls
echo Fazendo backup...
xcopy "%DOCS%\*" "%BACKUPS%\" /Y >nul
echo %date% %time% - Backup realizado >> "%LOGFILE%"
echo %date% %time% > "%BACKUPS%\backup_completo.bak"
echo Backup concluido!
pause
goto menu

:: ==============================
:relatorio
cls
echo Gerando relatorio final...

echo RELATORIO DE EXECUCAO > "%BASE%\resumo_execucao.txt"
echo ---------------------- >> "%BASE%\resumo_execucao.txt"
echo Total de pastas criadas: 4 >> "%BASE%\resumo_execucao.txt"
echo Total de arquivos criados: 3 >> "%BASE%\resumo_execucao.txt"
echo Data/Hora do backup: %date% %time% >> "%BASE%\resumo_execucao.txt"

echo %date% %time% - Relatorio gerado >> "%LOGFILE%"
echo Relatorio criado com sucesso!
pause
goto menu
