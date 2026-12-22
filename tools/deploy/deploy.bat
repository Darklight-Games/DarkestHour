@echo off
setlocal enabledelayedexpansion

rem Change to the script directory.
pushd "%~dp0" >nul || (
    echo Error: Failed to change directory to script location.
    exit /b 1
)

rem Resolve the repository root two levels above this script.
for %%I in ("%~dp0..\..") do set "REPO_ROOT=%%~fI"
if not exist "%REPO_ROOT%" (
    echo Error: Repository root "%REPO_ROOT%" not found.
    popd >nul
    exit /b 1
)

echo Using container CLI: docker

rem Start the Docker daemon.
docker desktop start

rem Build the image and capture its ID.
set "IMAGE_ID="
for /f "delims=" %%I in ('docker build -q . 2^>nul') do set "IMAGE_ID=%%I"
if not defined IMAGE_ID (
    echo Error: Docker image build failed.
    popd >nul
    exit /b 1
)

rem Run deploy.py in the container, passing on this script's arguments. The Steam login is kept
rem in a named volume, so it is only entered once.
docker run --rm -it --env STEAM_USERNAME --volume dh-deploy-steam:/root/.local/share/Steam/config --volume "%REPO_ROOT%":/RedOrchestra:z %IMAGE_ID% %*
set "EXIT_CODE=%ERRORLEVEL%"

popd >nul
exit /b %EXIT_CODE%
