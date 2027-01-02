
#ifndef AppVersion
  #define AppVersion "0.1.0"
#endif
#ifndef VersionInfoVersion
  #define VersionInfoVersion "0.1.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\Cheat Engine\bin"
#endif

#define AppName "Fork Engine"
#define AppPublisher "AzeoLXC"
#define AppURL "https://github.com/AzeoLXC/fork-engine"

[Setup]
AppId={{A3D99F88-E68E-4652-BDE3-1F6ED4699031}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}/issues
AppUpdatesURL={#AppURL}/releases
AppComments=Fork Engine is a community fork of Cheat Engine by Dark Byte.
VersionInfoVersion={#VersionInfoVersion}
VersionInfoCompany={#AppPublisher}
VersionInfoDescription={#AppName} Setup
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog commandline
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes
RestartApplications=no
SetupIconFile=..\Cheat Engine\cheatengine.ico
UninstallDisplayIcon={app}\forkengine-x86_64.exe
UninstallDisplayName={#AppName} {#AppVersion}
Compression=lzma2/ultra64
SolidCompression=yes
WizardStyle=modern
OutputDir=Output
OutputBaseFilename=Fork-Engine-Setup

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[InstallDelete]
Type: files; Name: "{app}\forkengine-i386.exe"
Type: files; Name: "{app}\forkengine-x86_64.exe"
Type: files; Name: "{app}\forkengine-x86_64-SSE4-AVX2.exe"
Type: files; Name: "{app}\Fork Engine.exe"
Type: files; Name: "{app}\tutorial-i386.exe"
Type: files; Name: "{app}\tutorial-x86_64.exe"
Type: files; Name: "{app}\gtutorial-i386.exe"
Type: files; Name: "{app}\gtutorial-x86_64.exe"
Type: files; Name: "{app}\cheatengine-i386.exe"
Type: files; Name: "{app}\cheatengine-x86_64.exe"
Type: files; Name: "{app}\cheatengine-x86_64-SSE4-AVX2.exe"
Type: files; Name: "{app}\Cheat Engine.exe"
Type: files; Name: "{app}\vehdebug-i386.dll"
Type: files; Name: "{app}\vehdebug-x86_64.dll"
Type: files; Name: "{app}\speedhack-i386.dll"
Type: files; Name: "{app}\speedhack-x86_64.dll"
Type: files; Name: "{app}\lua53-32.dll"
Type: files; Name: "{app}\lua53-64.dll"
Type: files; Name: "{app}\libipt-32.dll"
Type: files; Name: "{app}\libipt-64.dll"
Type: files; Name: "{app}\libmikmod32.dll"
Type: files; Name: "{app}\libmikmod64.dll"
Type: files; Name: "{app}\tcc32-32.dll"
Type: files; Name: "{app}\tcc64-32.dll"
Type: files; Name: "{app}\tcc64-64.dll"
Type: files; Name: "{app}\tcc64-32-linux.dll"
Type: files; Name: "{app}\tcc64-64-linux.dll"
Type: files; Name: "{app}\ced3d9hook.dll"
Type: files; Name: "{app}\ced3d9hook64.dll"
Type: files; Name: "{app}\CED3D10Hook.dll"
Type: files; Name: "{app}\CED3D10Hook64.dll"
Type: files; Name: "{app}\CED3D11Hook.dll"
Type: files; Name: "{app}\CED3D11Hook64.dll"
Type: files; Name: "{app}\d3dhook.dll"
Type: files; Name: "{app}\d3dhook64.dll"
Type: files; Name: "{app}\dbk32.sys"
Type: files; Name: "{app}\dbk64.sys"
Type: files; Name: "{app}\standalonephase1.dat"
Type: files; Name: "{app}\tiny.dat"
Type: files; Name: "{app}\standalonephase2.dat"
Type: files; Name: "{app}\buildsigs.bat"
Type: files; Name: "{app}\celua.txt"
Type: files; Name: "{app}\class.lua"
Type: files; Name: "{app}\classwrapper.lua"
Type: files; Name: "{app}\commonmodulelist.txt"
Type: files; Name: "{app}\defines.lua"
Type: files; Name: "{app}\donottrace.txt"
Type: files; Name: "{app}\main.lua"
Type: files; Name: "{app}\overlay.fx"
Type: files; Name: "{app}\packfiles.bat"
Type: filesandordirs; Name: "{app}\clibs32"
Type: filesandordirs; Name: "{app}\clibs64"
Type: filesandordirs; Name: "{app}\win32"
Type: filesandordirs; Name: "{app}\win64"
Type: filesandordirs; Name: "{app}\lua_extra"
Type: filesandordirs; Name: "{app}\languages"
Type: filesandordirs; Name: "{app}\include"
Type: filesandordirs; Name: "{app}\badassets"
Type: filesandordirs; Name: "{app}\autorun\dlls"
Type: filesandordirs; Name: "{app}\autorun\ceshare"
Type: filesandordirs; Name: "{app}\autorun\andtools"
Type: filesandordirs; Name: "{app}\autorun\forms"
Type: filesandordirs; Name: "{app}\autorun\images"
Type: filesandordirs; Name: "{app}\autorun\java"
Type: filesandordirs; Name: "{app}\autorun\xml"
Type: files; Name: "{app}\autorun\ceshare.lua"
Type: files; Name: "{app}\autorun\AddToNewGroup.LUA"
Type: files; Name: "{app}\autorun\DotNetInject.lua"
Type: files; Name: "{app}\autorun\DotNetInterface.lua"
Type: files; Name: "{app}\autorun\JavaInfo.lua"
Type: files; Name: "{app}\autorun\JavaSearch.lua"
Type: files; Name: "{app}\autorun\Lua files in this folder get executed automatically.txt"
Type: files; Name: "{app}\autorun\MethodInvokeDialog.lua"
Type: files; Name: "{app}\autorun\SpeedhackV3.lua"
Type: files; Name: "{app}\autorun\affinity.lua"
Type: files; Name: "{app}\autorun\andtools.lua"
Type: files; Name: "{app}\autorun\autosave.LUA"
Type: files; Name: "{app}\autorun\babyce.lua"
Type: files; Name: "{app}\autorun\bigendian.lua"
Type: files; Name: "{app}\autorun\celib.lua"
Type: files; Name: "{app}\autorun\ceshare.lua.disabled"
Type: files; Name: "{app}\autorun\copytoclipboardastext.lua"
Type: files; Name: "{app}\autorun\cpuid.lua"
Type: files; Name: "{app}\autorun\dotnetinfo.lua"
Type: files; Name: "{app}\autorun\dotnetinfoCreateInstanceDialog.lua"
Type: files; Name: "{app}\autorun\dotnetpatch.lua"
Type: files; Name: "{app}\autorun\dotnetsearch.lua"
Type: files; Name: "{app}\autorun\emurpm.frm"
Type: files; Name: "{app}\autorun\emurpm.lua"
Type: files; Name: "{app}\autorun\java.lua"
Type: files; Name: "{app}\autorun\javaClassEditor.lua"
Type: files; Name: "{app}\autorun\javaclass.lua"
Type: files; Name: "{app}\autorun\luahook.lua"
Type: files; Name: "{app}\autorun\luasymbols.lua"
Type: files; Name: "{app}\autorun\modulelistscan.lua"
Type: files; Name: "{app}\autorun\monoscript.lua"
Type: files; Name: "{app}\autorun\patchscan.lua"
Type: files; Name: "{app}\autorun\pseudocode.lua"
Type: files; Name: "{app}\autorun\pseudocodediagram.lua"
Type: files; Name: "{app}\autorun\rtit_parser.lua"
Type: files; Name: "{app}\autorun\savesession.lua"
Type: files; Name: "{app}\autorun\splitscanintonewtab.lua"
Type: files; Name: "{app}\autorun\threadsafegui.lua"
Type: files; Name: "{app}\autorun\ultimap2.lua"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Excludes: "*.dbg"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName} (x64)"; Filename: "{app}\forkengine-x86_64.exe"; Check: IsWin64
Name: "{group}\{#AppName} (x86)"; Filename: "{app}\forkengine-i386.exe"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName} (x64)"; Filename: "{app}\forkengine-x86_64.exe"; Tasks: desktopicon; Check: IsWin64
Name: "{autodesktop}\{#AppName} (x86)"; Filename: "{app}\forkengine-i386.exe"; Tasks: desktopicon; Check: IsWin32Only

[Run]
Filename: "{app}\forkengine-x86_64.exe"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent; Check: IsWin64
Filename: "{app}\forkengine-i386.exe"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent; Check: IsWin32Only

[Code]
function IsWin32Only: Boolean;
begin
  Result := not IsWin64;
end;
