@echo off
setlocal
call "%~1" x86
if errorlevel 1 exit /b 1
cd /d "%~dp0..\Cheat Engine\sfx\level1\standalonelevel1\standalonelevel1"
del /q *.obj 2>nul
cl /nologo /MT /O2 /DWIN32 /DNDEBUG /D_WINDOWS /D_MBCS standalonelevel1.cpp stdafx.cpp /link /SUBSYSTEM:WINDOWS shlwapi.lib advapi32.lib user32.lib /OUT:"%~dp0..\Cheat Engine\bin\standalonephase1.dat"
if errorlevel 1 exit /b 1
del /q *.obj 2>nul
cl /nologo /MT /O2 /DWIN32 /DNDEBUG /D_WINDOWS /D_MBCS /DTINY standalonelevel1.cpp stdafx.cpp /link /SUBSYSTEM:WINDOWS shlwapi.lib version.lib shell32.lib advapi32.lib user32.lib /OUT:"%~dp0..\Cheat Engine\bin\tiny.dat"
if errorlevel 1 exit /b 1
exit /b 0
