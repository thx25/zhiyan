@echo off
rem ============================================
rem  ZhiYan Launcher - open in a standalone window
rem  Double-click this file to launch the app.
rem  ============================================
set "APP=%~dp0index.html"

set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"

if exist "%EDGE%" (
  start "" "%EDGE%" --app="file:///%APP:\=/%"
) else if exist "%CHROME%" (
  start "" "%CHROME%" --app="file:///%APP:\=/%"
) else (
  start "" "%APP%"
)
