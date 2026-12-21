@echo off
setlocal
call "%~1" %~2
if errorlevel 1 exit /b 1
cd /d "%~dp0..\Cheat Engine\Java\CEJVMTI\CEJVMTI"
del /q *.obj 2>nul
cl /nologo /MT /O2 /EHsc /DWIN32 /DUNICODE /D_UNICODE /DNDEBUG /D_WINDOWS /D_USRDLL /DCEJVMTI_EXPORTS /D_JNI_IMPLEMENTATION_ /I"%JAVA_HOME%\include" /I"%JAVA_HOME%\include\win32" /I"..\..\..\Common" /LD CEJVMTI.cpp JavaEventServer.cpp JavaServer.cpp dllmain.cpp stdafx.cpp "..\..\..\Common\Pipe.cpp" /Fe:CEJVMTI.dll
if errorlevel 1 exit /b 1
if "%~3"=="32" copy /y CEJVMTI.dll "%~dp0..\Cheat Engine\bin\autorun\dlls\32\CEJVMTI.dll" >nul
if "%~3"=="64" copy /y CEJVMTI.dll "%~dp0..\Cheat Engine\bin\autorun\dlls\64\CEJVMTI.dll" >nul
exit /b 0
