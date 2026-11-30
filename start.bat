@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8080
set URL=http://127.0.0.1:%PORT%/

where py >nul 2>nul
if %errorlevel%==0 goto use_py
where python >nul 2>nul
if %errorlevel%==0 goto use_python
where npx >nul 2>nul
if %errorlevel%==0 goto use_npx

echo Python or Node.js not found - opening index.html directly.
start "" "%~dp0index.html"
goto :eof

:use_py
echo Demo: %URL%   (close this window to stop the server)
start "" cmd /c "timeout /t 2 /nobreak >nul & start %URL%"
py serve.py %PORT%
goto :eof

:use_python
echo Demo: %URL%   (close this window to stop the server)
start "" cmd /c "timeout /t 2 /nobreak >nul & start %URL%"
python serve.py %PORT%
goto :eof

:use_npx
echo Demo: %URL%   (close this window to stop the server)
start "" cmd /c "timeout /t 3 /nobreak >nul & start %URL%"
npx --yes serve -l %PORT% .
goto :eof
