@echo off
chcp 65001 >nul
cd /d "%~dp0"
title SoundLink - Plataforma de Musica en Vivo (PostgreSQL + JSP)

echo ============================================================
echo        SOUNDLINK - SERVIDOR WEB JSP (TOMCAT + POSTGRESQL)
echo ============================================================
echo.

set "MVN_CMD=mvn"
if exist ".maven\apache-maven-3.9.9\bin\mvn.cmd" (
    set "MVN_CMD=.maven\apache-maven-3.9.9\bin\mvn.cmd"
) else if exist "..\BancoDiario\.maven\apache-maven-3.9.9\bin\mvn.cmd" (
    set "MVN_CMD=..\BancoDiario\.maven\apache-maven-3.9.9\bin\mvn.cmd"
) else (
    where mvn >nul 2>&1
    if errorlevel 1 (
        echo [0/2] Descargando Maven portatil automaticamente...
        py -c "import os,urllib.request,zipfile; os.makedirs('.maven',exist_ok=True); urllib.request.urlretrieve('https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip','.maven/mvn.zip'); zipfile.ZipFile('.maven/mvn.zip').extractall('.maven'); os.remove('.maven/mvn.zip')"
        set "MVN_CMD=.maven\apache-maven-3.9.9\bin\mvn.cmd"
    )
)

echo [1/2] Compilando y levantando servidor en http://localhost:8080 ...
start "" cmd /c "timeout /t 6 /nobreak >nul && start http://localhost:8080"
call "%MVN_CMD%" clean tomcat7:run
pause
