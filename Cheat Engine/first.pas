unit first;

{$mode objfpc}{$H+}

interface

{$ifdef windows}
uses
  betterDLLSearchPath, Classes, SysUtils;
{$endif}

implementation

{$ifdef windows}
uses windows, registry, Win32Int;


procedure setDPIAware;
type
  PROCESS_DPI_AWARENESS=(PROCESS_DPI_UNAWARE=0, PROCESS_SYSTEM_DPI_AWARE=1, PROCESS_PER_MONITOR_DPI_AWARE=2);

var
  SetProcessDpiAwareness:function(value: PROCESS_DPI_AWARENESS):HRESULT; stdcall;
  SetProcessDPIAware:function: BOOL; stdcall;
  l: HModule;
begin

  l:=LoadLibrary('Shcore.dll');
  if l<>0 then
  begin
    farproc(SetProcessDpiAwareness):=GetProcAddress(l,'SetProcessDpiAwareness');

    if assigned(SetProcessDpiAwareness) then
    begin

      SetProcessDpiAwareness(PROCESS_SYSTEM_DPI_AWARE);
      exit;
    end;
  end;


  l:=LoadLibrary('user32.dll');
  if l<>0 then
  begin

    farproc(SetProcessDPIAware):=GetProcAddress(l,'SetProcessDPIAware');
    if assigned(SetProcessDPIAware) then
      SetProcessDPIAware;
  end;

  OutputDebugString('p3');
end;

var
  i: integer;

  r: TRegistry;
  hassetdpiaware: boolean;
initialization


  hassetdpiaware:=false;

  for i:=1 to Paramcount do
  begin
    if ParamStr(i)='DPIAWARE' then
    begin
      setDPIAware;
      hassetdpiaware:=true;
    end;


  end;

  if not hassetdpiaware then
  begin

    r := TRegistry.Create;
    r.RootKey := HKEY_CURRENT_USER;

    if r.OpenKey('\Software\'+{$ifdef altname}'Runtime Modifier'{$else}'Fork Engine'{$endif},false) then
    begin
      if (r.ValueExists('DPI Aware')=false) or r.ReadBool('DPI Aware') then
        setDPIAware;
    end
    else
    begin

      if r.OpenKey('\Software\'+{$ifdef altname}'Runtime Modifier'{$else}'Fork Engine'{$endif},true) then
      begin

        setDPIAware;
        r.WriteBool('DPI Aware', true);
      end;
    end;

    r.free;
    r:=nil;
  end;
{$endif}


end.

