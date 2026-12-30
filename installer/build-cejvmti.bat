@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\Cheat Engine\Java\CEJVMTI\CEJVMTI"
del /q *.obj 2>nul
cl /nologo /MT /O2 /EHsc /DWIN32 /DUNICODE /D_UNICODE /DNDEBUG /D_WINDOWS /D_USRDLL /DCEJVMTI_EXPORTS /D_JNI_IMPLEMENTATION_ /I"%JAVA_HOME%\include" /I"%JAVA_HOME%\include\win32" /I"..\..\..\Common" /LD CEJVMTI.cpp JavaEventServer.cpp JavaServer.cpp dllmain.cpp stdafx.cpp "..\..\..\Common\Pipe.cpp" /Fe:CEJVMTI.dll
if errorlevel 1 exit /b 1
set "DEST=%~dp0..\Cheat Engine\bin\autorun\dlls\%~3"
if not exist "%DEST%" mkdir "%DEST%"
if errorlevel 1 exit /b 1
copy /y CEJVMTI.dll "%DEST%\CEJVMTI.dll" >nul
if errorlevel 1 exit /b 1
exit /b 0
