unit Globals;


{$mode delphi}

interface

uses
  Classes, SysUtils, commonTypeDefs, syncobjs, Graphics, betterControls;


var


  mtid: TThreadID;

  overridefont: TFont;
  aprilfools: boolean;

  ScanAllTypes: TVariableTypes=[vtDword, vtSingle, vtDouble];

  buffersize: dword=512*1024;

  Skip_PAGE_NOCACHE: boolean=false;
  Skip_PAGE_WRITECOMBINE: boolean=true;
  Scan_MEM_PRIVATE: boolean=true;
  Scan_MEM_IMAGE: boolean=true;
  Scan_MEM_MAPPED: boolean=false;

  repeatDelay: integer=0;
  delayAfterDebuggerAttach: dword=0;

  scan_dirtyonly: boolean=true;
  scan_pagedonly: boolean=true;
  fetchSymbols: boolean=true;

  networkRPMCacheTimeout: single=1.0;

  systemtype: integer;
  {$if defined(CPU386) or defined(CPUX86_64)}
  old8087CW: word;
  {$endif}
  ProcessSelected: Boolean;


  TablesDir: string;
  CheatEngineDir: String;
  WindowsDir: string;

  username: string;


  nrofbits: integer;
  Bitscan: array of byte;
  tempbits: array of byte;

  bitoffsetchange: integer;


  foundaddressB: array of TBitAddress;
  foundaddressBswitch: array of TBitAddress;


  tempbytearray: array of byte;
  tempwordarray: array of word;
  tempdwordarray: array of dword;
  tempsinglearray: array of single;
  tempdoublearray: array of double;
  tempint64array: array of int64;


  previousmemory: array of byte;


  helpstr,helpstr2: string;
  bytes: array of integer;
  bytearray: array of byte;


  Memory: ^Byte;
  memory2: ^byte;


  advanced: boolean;


  savedStackSize: dword=4096;

  overridedebug: boolean;

  totalbytes: dword;
  currentbyte: dword;


  windowlist: array of thandle;
  lastforeground,lastactive: thandle;
  donthidelist: array of string;
  onlyfront: boolean;
  allwindowsareback:boolean;


  hookedin:boolean;
  keysfilemapping: THandle;


  le: dword;
  ownprocesshandle: THandle;
  stealthhook: thandle;


  iswin2kplus: boolean;
  scanpriority: TThreadPriority;

  useAPCtoInjectDLL: boolean=false;


  tempdir: pchar;
  dontusetempdir: boolean;
  tempdiralternative: string;

  VEHRealContextOnThreadCreation: boolean;
  waitafterguiupdate: boolean;


  fontmultiplication: single=1.0;
  istrainer: boolean=false;
  isExeTrainer: boolean=false;

  luagc_MinSize: dword;

  SystemSupportsWritableExecutableMemory: boolean={$ifdef windows}true{$else}false{$endif};
  SkipVirtualProtectEx: boolean;
  alwaysforceload: boolean;

  allocsAddToUnexpectedExceptionList: boolean;

  WarnOnNearbyAllocationFailure: boolean=true;
  NearbyAllocationFailureFatal: boolean=true;

  {$ifdef darwin}
  speedhack_HookMachAbsoluteTime:boolean;
  {$endif}

  {$ifdef USELAZFREETYPE}
  UseOriginalRenderingSystem: boolean;
  {$endif}

  dbvmbp_options: record
    TriggerCOW:boolean;
    TargetedProcessOnly:boolean;
    KernelmodeBreaks: boolean;
  end;
  DBVMWatchBPActive: boolean;

  forceCR3VirtualQueryEx: boolean;

  skippdb: boolean;


  systemSupportsIntelPT: boolean=false;
  useintelptfordebug: boolean;
  inteliptlogfindwhatroutines: boolean;
  maxiptconfigsize: integer;
  hideiptcapability: boolean;
  runningAsAdmin: boolean;
  askAboutRunningAsAdmin: boolean;

  SyncSymbols: boolean;
  symsync_ClearSymbolListWhenOpeningADifferentProcess: boolean;
  symsync_DontDeleteSymbolsWhenSynchronizing: boolean;
  symsync_Interval: integer;

  GDBReadProcessMemory: boolean;
  GDBWriteProcessMemory: boolean;
  GDBWriteProcessMemoryCodeOnly: boolean;

  cedebugsymbolspresent: boolean;
  threadsafetycheck: boolean;

implementation


end.

