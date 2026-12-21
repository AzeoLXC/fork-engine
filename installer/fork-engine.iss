; Fork Engine installer (Inno Setup 7)
; CI passes AppVersion, VersionInfoVersion and SourceDir as /D defines.
; SourceDir must contain forkengine-i386.exe and forkengine-x86_64.exe
; plus the runtime files from "Cheat Engine/bin".

#ifndef AppVersion
  #define AppVersion "0.0.3"
#endif
#ifndef VersionInfoVersion
  #define VersionInfoVersion "0.0.3.0"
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
