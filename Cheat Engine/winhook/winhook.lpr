library winhook;


{$mode objfpc}{$H+}

uses
  windows, Classes, com, proc
  ;

{$R *.res}

var
  s: TServer;
  tid: dword;
  cnt: integer;

  ct: TThread;
begin
  CreateThread(nil,0,@execute2, nil,0,tid);

  CEConnection:=TCEConnection.Create();
end.

