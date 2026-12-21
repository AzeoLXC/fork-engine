@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\third_party\sqlite"
del /q *.obj 2>nul
cl /nologo /MT /O2 /DSQLITE_THREADSAFE=1 /LD sqlite3.c /Fe:sqlite3.dll
if errorlevel 1 exit /b 1
if "%~3"=="32" copy /y sqlite3.dll "%~dp0..\Cheat Engine\bin\win32\sqlite3.dll" >nul
if "%~3"=="64" copy /y sqlite3.dll "%~dp0..\Cheat Engine\bin\win64\sqlite3.dll" >nul
cd /d "%~dp0..\third_party\luafilesystem\src"
del /q *.obj 2>nul
cl /nologo /MT /O2 /DWIN32 /I"%~dp0..\..\Cheat Engine\lua53\lua53\src" /LD lfs.c /Fe:lfs.dll /link /DEF:lfs.def "%~dp0..\..\Cheat Engine\lua53\lua53\src\lua53-%~3.lib"
if errorlevel 1 exit /b 1
if "%~3"=="32" copy /y lfs.dll "%~dp0..\Cheat Engine\bin\clibs32\lfs.dll" >nul
if "%~3"=="64" copy /y lfs.dll "%~dp0..\Cheat Engine\bin\clibs64\lfs.dll" >nul
exit /b 0
