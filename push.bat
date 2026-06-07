@echo off
:: Definição de codificação UTF-8 para exibir acentos corretamente
chcp 65001 > nul
title Enviar Projeto para o GitHub - The Clinical Atelier
cls

echo ====================================================================
echo               ENVIAR PROJETO PARA O GITHUB
echo ====================================================================
echo.

:: 1. Verificar se o Git está instalado
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [ERRO] O Git não está instalado ou não foi encontrado no seu sistema.
    echo.
    echo Acesse https://git-scm.com/ para fazer o download e instalação.
    echo Depois de instalar, abra um novo terminal e tente novamente.
    echo.
    pause
    exit /b
)

:: 2. Inicializar repositório se necessário
if not exist .git (
    echo [INFO] Inicializando repositório Git local...
    git init
    echo.
) else (
    echo [INFO] Repositório Git local já existe.
    echo.
)

:: 3. Adicionar arquivos ao Git
echo [INFO] Adicionando arquivos...
git add .
echo.

:: 4. Fazer o commit
set /p commit_msg="Digite a mensagem do commit [Padrão: feat: setup inicial]: "
if "%commit_msg%"=="" set commit_msg=feat: setup inicial
echo.
git commit -m "%commit_msg%"
echo.

:: 5. Renomear branch principal para main
git branch -M main

:: 6. Configurar repositório remoto
git remote get-url origin >nul 2>nul
if %errorlevel% neq 0 (
    echo Para onde devemos enviar o projeto?
    echo Crie um repositório vazio no seu GitHub e cole a URL HTTPS dele abaixo.
    echo Exemplo: https://github.com/seu-usuario/seu-repositorio.git
    echo.
    set /p repo_url="Digite a URL do repositório: "
    if "%repo_url%"=="" (
        echo.
        echo [ERRO] Nenhuma URL informada. Operação cancelada.
        echo.
        pause
        exit /b
    )
    git remote add origin %repo_url%
    echo [INFO] Repositório remoto configurado com sucesso!
    echo.
) else (
    echo [INFO] Repositório remoto (origin) já configurado.
    echo.
)

:: 7. Fazer o envio
echo [INFO] Enviando arquivos para a branch 'main' no GitHub...
echo.
git push -u origin main

if %errorlevel% equ 0 (
    echo.
    echo ====================================================================
    echo        SUCESSO! O seu projeto foi enviado para o GitHub!
    echo ====================================================================
) else (
    echo.
    echo [AVISO] Houve um problema ao enviar. 
    echo Verifique se você já criou o repositório no GitHub e se tem permissão para acessá-lo.
    echo.
)
echo.
pause
