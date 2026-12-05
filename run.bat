@echo off
taskkill /f /im iisexpress.exe >nul 2>&1
set "IIS=%ProgramFiles%\IIS Express\iisexpress.exe"
if not exist "%IIS%" (
  echo Chua cai IIS Express. Hay cai IIS Express 10 roi chay lai.
  pause
  exit /b 1
)
set "SITE=%~dp0"
set "SITE=%SITE:~0,-1%"
start "" http://localhost:8080/Default.aspx
"%IIS%" /path:"%SITE%" /port:8080
pause
