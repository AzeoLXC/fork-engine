unit exceptionhandler;

{$mode delphi}

interface

uses
  jwawindows,
  windows, Classes, SysUtils;

var
  exceptrsp,exceptrbp, tryBegin, tryExcept: ptrUint;

implementation

type TAddVectoredExceptionHandler=function(FirstHandler: ULONG; VectoredHandler: PVECTORED_EXCEPTION_HANDLER): PVOID; stdcall;
type TRemoveVectoredExceptionHandler=function(VectoredHandlerHandle: PVOID): ULONG; stdcall;
type TStackWalk64=function(MachineType: DWORD; hProcess: HANDLE; hThread: HANDLE; var StackFrame: STACKFRAME64; ContextRecord: PVOID; ReadMemoryRoutine: PREAD_PROCESS_MEMORY_ROUTINE64; FunctionTableAccessRoutine: PFUNCTION_TABLE_ACCESS_ROUTINE64; GetModuleBaseRoutine: PGET_MODULE_BASE_ROUTINE64; TranslateAddress: PTRANSLATE_ADDRESS_ROUTINE64): BOOL; stdcall;
type TSymFunctionTableAccess64=function(hProcess: HANDLE; AddrBase: Int64): PVOID; stdcall;
type TSymGetModuleBase64=function(hProcess: HANDLE; qwAddr: Int64): Int64; stdcall;
type TSymInitialize=function(hProcess: HANDLE; UserSearchPath: PSTR; fInvadeProcess: BOOL): BOOL; stdcall;


var k,d: THandle;
    veh: PVOID;
    AddVectoredExceptionHandler:    TAddVectoredExceptionHandler;
    RemoveVectoredExceptionHandler: TRemoveVectoredExceptionHandler;
    StackWalk64: TStackWalk64;
    SymFunctionTableAccess64: TSymFunctionTableAccess64;
    SymGetModuleBase64:TSymGetModuleBase64;
    SymInitialize:TSymInitialize;

function MyVectoredHandler(ExceptionInfo: PEXCEPTION_POINTERS): DWORD; stdcall;
var sf: STACKFRAME64;
    tempcontext: CONTEXT;
begin


end;


initialization


finalization


end.

