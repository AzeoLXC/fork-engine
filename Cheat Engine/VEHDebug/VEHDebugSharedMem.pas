unit VEHDebugSharedMem;


{$mode delphi}

interface

{$IFDEF windows}
uses
  windows, Classes, SysUtils;


const
  TPOLL_TCREATEREALCONTEXT=$00000001;
  VEHVERSION=4;

type TVEHDebugSharedMem=packed record
  CurrentContext: array [0..8191] of byte;


  HasDebugEvent: QWORD;
  HasHandledDebugEvent: QWORD;
  ContinueMethod: QWORD;
  ProcessID: DWORD;
  ThreadID: DWORD;
  ThreadWatchMethod: QWORD;
  ThreadWatchMethodConfig: QWORD;
  VEHVersion: DWORD;
  HeartBeat: DWORD;

  NoBreakListSize: QWORD;
  NoBreakList: array [0..63] of QWORD;

  case integer of
    1: (Exception32: EXCEPTION_RECORD32);
    2: (Exception64: EXCEPTION_RECORD64);


end;
type PVEHDebugSharedMem=^TVEHDebugSharedMem;
{$ENDIF}


implementation

end.

