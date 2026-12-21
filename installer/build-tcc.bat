@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\Cheat Engine\tcclib"
del /q libtcc.obj dllmain.obj 2>nul
cl /nologo /MT /O2 /c /DNDEBUG /D_WINDOWS /D_USRDLL /D_CRT_SECURE_NO_WARNINGS /D_CRT_NONSTDC_NO_WARNINGS /D%~4 /D%~3 libtcc.c win32\tcc\tcc\dllmain.cpp
if errorlevel 1 exit /b 1
link /nologo /DLL /DEF:win32\tcc\tcc.def /OUT:"%~dp0..\Cheat Engine\bin\%~5" libtcc.obj dllmain.obj
if errorlevel 1 exit /b 1
del /q libtcc.obj dllmain.obj "%~dp0..\Cheat Engine\bin\%~n5.lib" "%~dp0..\Cheat Engine\bin\%~n5.exp" 2>nul
exit /b 0
