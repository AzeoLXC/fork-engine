@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
set "D3DX=%~4"
if "%~3"=="32" set "LIBARCH=x86"
if "%~3"=="64" set "LIBARCH=x64"
if "%~3"=="32" set "SUFFIX="
if "%~3"=="64" set "SUFFIX=64"
set "ROOT=%~dp0..\Cheat Engine\Direct x mess"
set "BIN=%~dp0..\Cheat Engine\bin"
set "CFLAGS=/nologo /MT /O2 /EHsc /DWIN32 /DNDEBUG /D_WINDOWS /D_USRDLL /DUNICODE /D_UNICODE /I%D3DX%\build\native\include"
set "LFLAGS=/LIBPATH:%D3DX%\build\native\release\lib\%LIBARCH%"

cd /d "%ROOT%\CED3D9Hook"
del /q *.obj 2>nul
cl %CFLAGS% /DCED3D9HOOK_EXPORTS /LD CED3D9Hook.cpp dllmain.cpp stdafx.cpp /Fe:"%BIN%\ced3d9hook%SUFFIX%.dll" /link %LFLAGS% /DEF:CED3D9Hook.def d3dx9.lib user32.lib
if errorlevel 1 exit /b 1

cd /d "%ROOT%\CED3D10Hook"
del /q *.obj 2>nul
cl %CFLAGS% /DCED3D10HOOK_EXPORTS /LD CED3D10Hook.cpp dllmain.cpp stdafx.cpp /Fe:"%BIN%\CED3D10Hook%SUFFIX%.dll" /link %LFLAGS% /DEF:CED3D10Hook.def d3dx10.lib user32.lib
if errorlevel 1 exit /b 1

cd /d "%ROOT%\CED3D11Hook"
del /q *.obj 2>nul
cl %CFLAGS% /DCED3D11HOOK_EXPORTS /LD CED3D11Hook.cpp dllmain.cpp stdafx.cpp /Fe:"%BIN%\CED3D11Hook%SUFFIX%.dll" /link %LFLAGS% /DEF:CED3D11Hook.def d3dx11.lib user32.lib
if errorlevel 1 exit /b 1

cd /d "%ROOT%\DXHookBase"
del /q *.obj 2>nul
cl %CFLAGS% /DDXHOOKBASE_EXPORTS /LD DXHookBase.cpp dllmain.cpp stdafx.cpp /Fe:"%BIN%\d3dhook%SUFFIX%.dll" /link %LFLAGS% user32.lib
if errorlevel 1 exit /b 1

exit /b 0
