@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\Cheat Engine\lua53\lua53\src"
del /q *.obj *.o 2>nul
cl /nologo /MT /O2 /c /DWIN32 /DLUA_BUILD_AS_DLL /DLUA_USER_H=\"lua_user.h\" *.c
if errorlevel 1 exit /b 1
ren lua.obj lua.o
ren luac.obj luac.o
copy /y luac.o luac.obj >nul
link /nologo /DLL /IMPLIB:lua53-%~3.lib /OUT:lua53-%~3.dll *.obj
if errorlevel 1 exit /b 1
link /nologo /OUT:lua%~3.exe lua.o lua53-%~3.lib
if errorlevel 1 exit /b 1
lib /nologo /OUT:lua53-%~3-static.lib *.obj
if errorlevel 1 exit /b 1
link /nologo /OUT:luac%~3.exe luac.o lua53-%~3-static.lib
if errorlevel 1 exit /b 1
copy /y lua53-%~3.dll "%~dp0..\Cheat Engine\bin\lua53-%~3.dll" >nul
if errorlevel 1 exit /b 1
exit /b 0
