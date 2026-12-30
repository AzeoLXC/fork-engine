@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\third_party\sqlite"
del /q *.obj 2>nul
cl /nologo /MT /O2 /DSQLITE_THREADSAFE=1 /LD sqlite3.c /Fe:sqlite3.dll
if errorlevel 1 exit /b 1
if "%~3"=="32" set "WINDIR=win32"
if "%~3"=="64" set "WINDIR=win64"
if not exist "%~dp0..\Cheat Engine\bin\%WINDIR%" mkdir "%~dp0..\Cheat Engine\bin\%WINDIR%"
if errorlevel 1 exit /b 1
copy /y sqlite3.dll "%~dp0..\Cheat Engine\bin\%WINDIR%\sqlite3.dll" >nul
if errorlevel 1 exit /b 1
cd /d "%~dp0..\third_party\luafilesystem\src"
del /q *.obj 2>nul
cl /nologo /MT /O2 /DWIN32 /I"%~dp0..\Cheat Engine\lua53\lua53\src" /LD lfs.c /Fe:lfs.dll /link /DEF:lfs.def "%~dp0..\Cheat Engine\lua53\lua53\src\lua53-%~3.lib"
if errorlevel 1 exit /b 1
if not exist "%~dp0..\Cheat Engine\bin\clibs%~3" mkdir "%~dp0..\Cheat Engine\bin\clibs%~3"
if errorlevel 1 exit /b 1
copy /y lfs.dll "%~dp0..\Cheat Engine\bin\clibs%~3\lfs.dll" >nul
if errorlevel 1 exit /b 1
cd /d "%~dp0..\third_party\libipt"
del /q *.obj 2>nul
cl /nologo /MT /O2 /LD /DFEATURE_THREADS /DPT_VERSION_MAJOR=1 /DPT_VERSION_MINOR=5 /DPT_VERSION_BUILD=0 /DPT_VERSION_EXT=\"FE\" "/Dpt_export=__declspec(dllexport)" /Dinline=__inline /D_CRT_SECURE_NO_WARNINGS /Iinclude /Iinclude\windows /Iinternal\include /Iinternal\include\windows src\*.c src\windows\*.c /Fe:libipt-%~3.dll
if errorlevel 1 exit /b 1
copy /y libipt-%~3.dll "%~dp0..\Cheat Engine\bin\libipt-%~3.dll" >nul
if errorlevel 1 exit /b 1
cd /d "%~dp0..\third_party\libmikmod"
del /q *.obj 2>nul
cl /nologo /MT /O2 /LD /DWIN32 /DNDEBUG /D_CONSOLE /D_CRT_SECURE_NO_WARNINGS /DMIKMOD_BUILD /DDLL_EXPORT /DDRV_DS /DDRV_WIN /DDRV_WAV /DDRV_RAW /DHAVE_LIMITS_H /DHAVE_FCNTL_H /Iinclude drivers\*.c loaders\*.c mmio\*.c playercode\*.c /Fe:libmikmod%~3.dll /link dsound.lib winmm.lib user32.lib
if errorlevel 1 exit /b 1
copy /y libmikmod%~3.dll "%~dp0..\Cheat Engine\bin\libmikmod%~3.dll" >nul
if errorlevel 1 exit /b 1
exit /b 0
