unit debugeventhandler;


{$MODE Delphi}

interface

uses

  {$ifdef windows}
  jwawindows, Windows, win32proc,
  {$endif}
  Classes, SysUtils, syncobjs, GuiSafeCriticalSection,
  disassembler, CEFuncProc, newkernelhandler,debuggertypedefinitions, frmTracerUnit,
  DebuggerInterfaceAPIWrapper, lua, lauxlib, lualib,
  tracerIgnore, BreakpointTypeDef, LCLProc, contexthandler {$ifdef darwin}
  ,macport, macportdefines
  {$endif}  ;

type
  TContextFields=(cfAll,cfDebug, cfRegisters, cfFloat);

  TDebugThreadHandler=class;
  THandleBreakEvent=function(sender: TDebugThreadHandler; bp: PBreakpoint): boolean of object;

  TDebugEventHandler = class;

  TDebugThreadHandler = class
  private
    debuggerthread: TObject;
    debuggerCS: TGuiSafeCriticalSection;

    onAttachEvent: TEvent;
    onContinueEvent: TEvent;
    realcontextpointer: pointer;
    threadlist: TList;
    breakpointList: TList;
    continueOption: TContinueOption;
    continueHandled: boolean;

    setInt3Back: boolean;
    Int3setbackAddress: ptrUint;
    Int3SetBackBP: PBreakpoint;


    expectedUndefinedBreakpoint: ptruint;
    setInt1Back: boolean;
    Int1SetBackBP: PBreakpoint;

    singlestepping: boolean;

    isBranchMapping: boolean;
    branchMappingDisabled: qword;


    isTracing: boolean;
    tracecount: integer;
    traceWindow: TfrmTracer;
    traceQuitCondition: string;
    traceStepOver: boolean;
    traceStepOverRep: boolean;
    traceLastInstructionWasRep: boolean;
    traceNoSystem: boolean;
    traceStayInsideModule: boolean;
    traceStartmodulebase: ptruint;
    traceStartmodulesize: dword;


    unhandledException: boolean;
    unhandledExceptionCode: dword;

    WaitingToContinue: boolean;

    DebugEventString: string;
    secondcreateprocessdebugevent: boolean;

    temporaryDisabledExceptionBreakpoints: Tlist;
    breakAddress: ptruint;


    currentBP: PBreakpoint;
    dbvm_currentCR3: qword;

    fOnHandleBreakAsync: THandleBreakEvent;

    lastContext: PContext;


    hasiptlog: boolean;
    lastiptlog: pointer;
    lastiptlogsize: integer;

    function CheckIfConditionIsMet(bp: PBreakpoint; script: string=''): boolean;
    function InNoBreakList: boolean;

    function HandleAccessViolationDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function HandleExceptionDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function CreateThreadDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function CreateProcessDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function ExitThreadDebugEvent(debugevent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function ExitProcessDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function LoadDLLDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function UnloadDLLDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function OutputDebugStringEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function RipEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    function HandleUnknownEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;

    function DispatchBreakpoint(address: uint_ptr; debugreg: integer; var dwContinueStatus: dword): boolean;
    function singleStep(var dwContinueStatus: dword): boolean;

    procedure ModifyRegisters(bp: PBreakpoint);
    procedure TraceWindowAddRecord;
    procedure removeAllTracerStepOverBreakpoints;
    procedure handleTrace;
    procedure mapBranch;
    procedure HandleBreak(bp: PBreakpoint; var dwContinueStatus: dword);
    procedure ContinueFromBreakpoint(bp: PBreakpoint; continueoption: TContinueOption; isTracerStepOver: boolean=false);
    function EnableOriginalBreakpointAfterThisBreakpointForThisThread(bp: Pbreakpoint; OriginalBreakpoint: PBreakpoint): boolean;

    procedure foundCodeDialog_AddRecord;
    procedure frmchangedaddresses_AddRecord;


    procedure visualizeBreak;
    procedure AddDebugEventString;

    function changedcontext: boolean;

  public
    isHandled: boolean;
    needstocleanup: boolean;
    ProcessId: dword;
    ThreadId:  dword;
    handle: THandle;

    DebugRegistersUsedByCE: byte;
    context: PContext;
    contexthandler: TContextInfo;
    context_dr6: PContextElement_register;
    {$ifdef windows}
    _contextsize: integer;
    {$endif}

    fissuspended: boolean;

    procedure UpdateMemoryBrowserContext;
    procedure StartBranchMap;
    procedure StopBranchMap;
    procedure TracerQuit;
    procedure suspend;
    procedure resume;
    procedure fillContext;
    procedure setContext(fields: TContextFields=cfall);
    procedure breakThread;
    procedure clearDebugRegisters;
    procedure continueDebugging(continueOption: TContinueOption; handled: boolean=true);

    {$IFDEF WINDOWS}
    function getLastIPTLog(out log: pointer; out size: integer): boolean;
    {$ENDIF}


    constructor Create(debuggerthread: TObject; attachEvent: Tevent; continueEvent: Tevent; breakpointlist: TList; threadlist: Tlist; debuggerCS: TGuiSafeCriticalSection);
    destructor destroy; override;

    property isSingleStepping: boolean read singlestepping;
    property isWaitingToContinue: boolean read WaitingToContinue;
    property isUnhandledException: boolean read unhandledException;
    property lastUnhandledExceptionCode: dword read unhandledExceptionCode;
    property OnHandleBreakAsync: THandleBreakEvent read fOnHandleBreakAsync write fOnHandleBreakAsync;
    property issuspended: boolean read fissuspended;
  end;

  TDebugEventHandler = class
  private
    debuggerthread: TObject;
    debuggerCS: TGuiSafeCriticalSection;
    fOnAttachEvent: TEvent;
    fOnContinueEvent: TEvent;
    breakpointlist: TList;
    threadlist: TList;

    currentdebugEvent: TDEBUGEVENT;
    procedure updatethreadlist;
    procedure UpdateDebugEventWindow;
  public
    function HandleDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
    constructor Create(debuggerthread: TObject; OnAttachEvent: TEvent; OnContinueEvent: Tevent; breakpointlist: TList; threadlist: Tlist; debuggercs: TGuiSafeCriticalSection);
  end;

implementation

uses foundcodeunit, DebugHelper, MemoryBrowserFormUnit, frmThreadlistunit,
     WindowsDebugger, VEHDebugger, KernelDebuggerInterface, NetworkDebuggerInterface,
     frmDebugEventsUnit, formdebugstringsunit, symbolhandler,
     networkInterface, networkInterfaceApi, ProcessHandlerUnit, globals,
     UnexpectedExceptionsHelper, frmcodefilterunit, frmBranchMapperUnit, LuaHandler,
     LazLogger, Dialogs, vmxfunctions, DebuggerInterface, DBVMDebuggerInterface,
     formChangedAddresses, iptnative, commonTypeDefs, GDBServerDebuggerInterface;

resourcestring
  rsDebugHandleAccessViolationDebugEventNow = 'Debug HandleAccessViolationDebugEvent now';
  rsSpecialCase = 'Special case';

procedure TDebugThreadHandler.frmchangedaddresses_AddRecord;
var
  address: ptruint;
  haserror: boolean;
  e: TaddressEntry;

  s: string;

  f: Tfrmchangedaddresses;
begin
  TDebuggerthread(debuggerthread).execlocation:=44;
  {$ifdef darwin}
  outputdebugstring('frmchangedaddresses_AddRecord: Evaluating '+f.equation);
  {$endif}

  f:=currentbp^.frmchangedaddresses;
  address:=symhandler.getAddressFromName(f.equation, false, haserror, context);

  if not haserror then
  begin
    e:=nil;
    {$ifdef cpu64}
    if not processhandler.is64Bit then
      address:=address and $ffffffff;
    {$endif}


    f.addresslistCS.Enter;
    try
      if f.addresslist.GetData(address, e) then
      begin
        inc(e.count);
        e.changed:=true;
        exit;
      end;


      s:=inttohex(address,8);
      if (f.foundcodedialog=nil) or (f.foundCount<8) then
      begin
        e:=TAddressEntry.create(f);
        e.context:=context;
        e.address:=address;
        e.count:=1;
        e.changed:=true;
        e.savestack;
        f.addresslist.Add(address,e);
      end;


    finally
      f.addresslistCS.Leave;
    end;

    if e<>nil then
    begin


      {$IFDEF WINDOWS}
      if systemSupportsIntelPT and useintelptfordebug and inteliptlogfindwhatroutines then
        hasiptlog:=TDebuggerthread(debuggerthread).getLastIPT(lastiptlog, lastiptlogsize);


      if hasiptlog then
      begin
        e.ipt.log:=getmem(lastiptlogsize);
        e.ipt.size:=lastiptlogsize;
        CopyMemory(e.ipt.log, lastiptlog, lastiptlogsize);
      end
      else
        e.ipt.log:=nil;
      {$ENDIF}
      f.newRecord:=e;

      TThread.Synchronize(TThread.CurrentThread, f.AddRecord);
    end;
  end;
end;

procedure TDebugThreadHandler.foundCodeDialog_AddRecord;
var
  address, address2: ptruint;
  desc: string;
  d: TDisassembler;
  hasAddress: boolean;

  cr: FoundcodeUnit.Tcoderecord;
begin
  if (((currentbp.breakpointMethod=bpmException) and not currentbp.markedfordeletion) or currentBP.active) and (currentbp.FoundcodeDialog<>nil) then
  begin
    address:=contexthandler.InstructionPointerRegister^.getValue(context);
    if CurrentDebuggerInterface.watchpointsTriggerAfterExecution then
    begin
      if currentBP.breakpointMethod in [bpmDebugRegister, bpmException, bpmGDB] then
      begin
        address2:=address;
        d:=TDisassembler.Create;
        d.disassemble(address2,desc);
        if processhandler.SystemArchitecture=archX86 then
        begin
          if copy(d.LastDisassembleData.opcode,1,3)<>'REP' then
            address:=previousopcode(address,d);
        end
        else
          address:=previousopcode(address,d);

        freeandnil(d);
      end;
    end;


    currentBP^.FoundcodeDialog.seenAddressListCS.Enter;

    hasAddress:=currentBP^.FoundcodeDialog.seenAddressList.GetData(address, cr);
    if hasAddress then
      cr.hitcount:=cr.hitcount+1;

    currentBP^.FoundcodeDialog.seenAddressListCS.Leave;


    if hasAddress=false then
    begin
      {$IFDEF WINDOWS}
      if systemSupportsIntelPT and useintelptfordebug and inteliptlogfindwhatroutines then
        hasiptlog:=TDebuggerthread(debuggerthread).getLastIPT(lastiptlog, lastiptlogsize);
      {$ENDIF}


      currentBP^.FoundcodeDialog.addRecord_Address:=address;
      if hasiptlog then
      begin
        currentBP^.FoundcodeDialog.iptlog:=lastiptlog;
        currentBP^.FoundcodeDialog.iptlogsize:=lastiptlogsize;
      end
      else
        currentBP^.FoundcodeDialog.iptlog:=nil;

      TDebuggerthread(debuggerthread).Synchronize(TThread.CurrentThread,currentBP^.FoundcodeDialog.AddRecord);
    end;
  end;
end;

procedure TDebugThreadHandler.AddDebugEventString;
begin
  TDebuggerthread(debuggerthread).execlocation:=42;

  if formdebugstrings<>nil then
  begin
    formdebugstrings.ListBox1.Items.add(DebugEventString);
    if formdebugstrings.ListBox1.count>10000 then
      formdebugstrings.ListBox1.Items.Delete(0);
  end;
end;

procedure TDebugThreadHandler.UpdateMemoryBrowserContext;
begin
  if MemoryBrowser.Context<>nil then
    freememandnil(memorybrowser.context);

  MemoryBrowser.Context:=contexthandler.getCopy(context);
end;

procedure TDebugThreadHandler.VisualizeBreak;
begin
  WaitingToContinue:=true;


  onContinueEvent.ResetEvent;

  TDebuggerthread(debuggerthread).execlocation:=41;
  UpdateMemoryBrowserContext;

  TDebuggerthread(debuggerthread).execlocation:=411;


  try
    if (currentbp<>nil) and (assigned(currentbp.OnBreakpoint)) then
      WaitingToContinue:=currentbp.OnBreakpoint(currentbp, context)
    else
      WaitingToContinue:=not lua_onBreakpoint(Self.ThreadId, context);

  except
    on e:exception do
    begin
      DebugLn('Exception '+e.Message);

      showmessage('Debugger error while handling lua callbacks:'+e.Message);
      DumpExceptionBackTrace;
    end;
  end;

  TDebuggerthread(debuggerthread).execlocation:=412;

  if WaitingToContinue and (TDebuggerthread(debuggerthread).CurrentThread<>nil) then
  begin
    if currentdebuggerinterface is TDBVMDebugInterface then
      memorybrowser.cr3:=dbvm_currentCR3;


    TDebuggerthread(debuggerthread).execlocation:=413;
    MemoryBrowser.UpdateDebugContext(self.Handle, self.ThreadId, true, TDebuggerthread(debuggerthread));
  end;
  TDebuggerthread(debuggerthread).execlocation:=414;

end;

function TDebugThreadHandler.changedcontext: boolean;
begin
  result:=contexthandler.isDifferent(lastcontext, context);
end;

procedure TDebugThreadHandler.fillContext;
var
  i: integer;
  c: pointer;

  pb: PByteArray;
begin

  if (handle<>0) or ((currentdebuggerinterface.controlsTheThreadList=false) and ishandled) then
  begin
    if (handle<>0) and (not ishandled) and (not fissuspended) then
    begin
      exit;
    end;

    debuggercs.enter;
    try

      if CurrentDebuggerInterface is TGDBServerDebuggerInterface then
      begin
        CurrentDebuggerInterface.GetThreadContext(handle, PContext(context), isHandled);
        exit;
      end;

      if processhandler.SystemArchitecture=archArm then
      begin

        if processhandler.is64Bit then
        begin
          {$ifdef darwin}
          if processhandler.isNetwork=false then
            contexthandler.setcontextflags(context, $ffffffff);

          {$endif}
          DebuggerInterfaceAPIWrapper.GetThreadContextArm64(handle, PARM64CONTEXT(context)^, ishandled)
        end
        else
          DebuggerInterfaceAPIWrapper.GetThreadContextArm(handle, PARMCONTEXT(context)^, ishandled);
      end
      else
      begin
        contexthandler.setcontextflags(context, CONTEXT_ALL or CONTEXT_EXTENDED_REGISTERS);

        if not DebuggerInterfaceAPIWrapper.getthreadcontext(handle, context^,  isHandled) then
        begin
          i := getlasterror;
          outputdebugstring(PChar('getthreadcontext error:' + IntToStr(getlasterror)));
        end;


      end;

      if (CurrentDebuggerInterface is TNetworkDebuggerInterface) then
      begin
        if lastcontext<>nil then
          FreeMemAndNil(lastcontext);

        lastContext:=contexthandler.getCopy(context);
      end;


    finally
      debuggercs.leave;
    end;

  end
  else
    outputdebugstring('fillContext: handle=0');


end;

procedure TDebugThreadHandler.setContext(fields: TContextFields=cfAll);
var
  i: integer;
begin
  if (handle<>0) and (not ishandled) and (not fissuspended) then
  begin
    exit;
  end;

  if processhandler.SystemArchitecture=archArm then
  begin
    outputdebugstring('TDebugThreadHandler.setThreadContext() for ARM');
    if (handle<>0) or ((currentdebuggerinterface.controlsTheThreadList=false) and ishandled) then
    begin
      debuggercs.enter;
      if processhandler.is64Bit then
      begin
        {$ifdef darwin}
        PARM64CONTEXT(context)^.ContextFlags:=0;

        if fields in [cfAll, cfDebug] then
          PARM64CONTEXT(context)^.ContextFlags:=PARM64CONTEXT(context)^.ContextFlags or 1;
        {$endif}


        if not DebuggerInterfaceAPIWrapper.SetThreadContextArm64(self.handle, PARM64CONTEXT(context)^, isHandled) then
        begin
          outputdebugstring('setthreadcontextarm64 failed');
        end;

      end
      else
      begin
        if not DebuggerInterfaceAPIWrapper.SetThreadContextArm(self.handle, PARMCONTEXT(context)^, isHandled) then
        begin

          outputdebugstring('setthreadcontextarm failed');
        end;
      end;
      debuggercs.leave;
    end;
  end
  else
  begin


    if (handle<>0) or ((currentdebuggerinterface.controlsTheThreadList=false) and ishandled) then
    begin
      debuggercs.enter;
      try


        {$ifdef windows}
        fields:=cfall;


        {$endif};


        case fields of
          cfAll: contexthandler.setcontextflags(context, CONTEXT_ALL or CONTEXT_EXTENDED_REGISTERS);
          cfDebug: contexthandler.setcontextflags(context, CONTEXT_DEBUG_REGISTERS);
          cfFloat: contexthandler.setcontextflags(context, CONTEXT_FLOATING_POINT or CONTEXT_EXTENDED_REGISTERS);
          cfRegisters: contexthandler.setcontextflags(context, CONTEXT_INTEGER or CONTEXT_CONTROL or CONTEXT_SEGMENTS);
        end;


        if CurrentDebuggerInterface is TGDBServerDebuggerInterface then
          TGDBServerDebuggerInterface(CurrentDebuggerInterface).SetThreadContext(self.handle, pointer(context),ishandled)
        else
        begin
          if not DebuggerInterfaceAPIWrapper.setthreadcontext(self.handle, PCONTEXT(context)^, isHandled) then
          begin
            i := getlasterror;
            outputdebugstring(PChar('setthreadcontext error:' + IntToStr(getlasterror)));
          end;
        end;
      finally
        debuggercs.leave;
      end;

    end else outputdebugstring('fillContext: handle=0');
  end;
end;

procedure TDebugThreadHandler.suspend;
begin
  if handle<>0 then
  begin
    suspendthread(handle);
    fissuspended:=true;
  end;


end;

procedure TDebugThreadHandler.resume;
begin
  if handle<>0 then
  begin
    resumethread(handle);
    fissuspended:=false;
  end;
end;

procedure TDebugThreadHandler.breakThread;
begin
  if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
  begin
    debuggercs.enter;
    suspend;

    fillContext;
    context^.eflags:=eflags_setTF(context^.eflags,1);
    SingleStepping:=true;

    setContext;
    resume;
    debuggercs.leave;
  end
  else
    raise exception.create('The current debuggerinterface does not support int1 based breakpoints');
end;

procedure TDebugThreadHandler.clearDebugRegisters;
begin
  OutputDebugString('clearDebugRegisters');
  if CurrentDebuggerInterface.usesDebugRegisters then
  begin
    debuggerCS.enter;
    suspend;
    fillContext;
    context^.dr0:=0;
    context^.dr1:=0;
    context^.dr2:=0;
    context^.dr3:=0;
    context^.dr6:=0;
    context^.dr7:=0;
    SingleStepping:=true;

    setContext(cfDebug);
    resume;
    debuggercs.leave;
  end;
end;

function booltoint(b: boolean):integer; inline;
begin
  if b then result:=1 else result:=0;
end;

procedure TDebugThreadHandler.ModifyRegisters(bp: PBreakpoint);
var
  fplist: PRegisterModificationFloatList;
  i,j: integer;
  b: byte;
  n: pointer;

  po, pm, pv: PQWordArray;
  pbo: PQWordArray absolute po;
  pbm: PQWordArray absolute pm;
  pbv: PQWordArray absolute pv;
  contextsize: integer;
  last: integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=36;


  if bp^.breakpointAction=bo_ChangeRegisterEx then
  begin
    contextsize:=contexthandler.ContextSize;
    i:=0;

    po:=PQWordArray(context);
    pm:=bp^.changeregEx.mask;
    pv:=bp^.changeregEx.context;
    for i:=0 to (contextsize div 8)-1 do
      po[i]:=(po[i] and (not pm[i])) or pv[i];

    last:=((contextsize div 8)-1)*8;
    if last<contextsize then
    begin
      for i:=last to contextsize-1 do
        pbo[i]:=(pbo[i] and (not pbm[i])) or pbv[i];
    end;
  end
  else
  begin

    if bp.changereg.change_af then context^.EFlags:=eflags_setAF(context^.Eflags, booltoint(bp.changereg.new_af));
    if bp.changereg.change_cf then context^.EFlags:=eflags_setCF(context^.Eflags, booltoint(bp.changereg.new_cf));
    if bp.changereg.change_of then context^.EFlags:=eflags_setOF(context^.Eflags, booltoint(bp.changereg.new_of));
    if bp.changereg.change_pf then context^.EFlags:=eflags_setPF(context^.Eflags, booltoint(bp.changereg.new_pf));
    if bp.changereg.change_sf then context^.EFlags:=eflags_setSF(context^.Eflags, booltoint(bp.changereg.new_sf));
    if bp.changereg.change_zf then context^.EFlags:=eflags_setZF(context^.Eflags, booltoint(bp.changereg.new_zf));

    if bp.changereg.change_eax then context^.{$ifdef cpu64}rax{$else}eax{$endif}:=bp.changereg.new_eax;
    if bp.changereg.change_ebx then context^.{$ifdef cpu64}rbx{$else}ebx{$endif}:=bp.changereg.new_ebx;
    if bp.changereg.change_ecx then context^.{$ifdef cpu64}rcx{$else}ecx{$endif}:=bp.changereg.new_ecx;
    if bp.changereg.change_edx then context^.{$ifdef cpu64}rdx{$else}edx{$endif}:=bp.changereg.new_edx;
    if bp.changereg.change_esi then context^.{$ifdef cpu64}rsi{$else}esi{$endif}:=bp.changereg.new_esi;
    if bp.changereg.change_edi then context^.{$ifdef cpu64}rdi{$else}edi{$endif}:=bp.changereg.new_edi;
    if bp.changereg.change_esp then context^.{$ifdef cpu64}rsp{$else}esp{$endif}:=bp.changereg.new_esp;
    if bp.changereg.change_ebp then context^.{$ifdef cpu64}rbp{$else}ebp{$endif}:=bp.changereg.new_ebp;
    if bp.changereg.change_eip then context^.{$ifdef cpu64}rip{$else}eip{$endif}:=bp.changereg.new_eip;

    {$ifdef cpu64}
    if bp.changereg.change_r8 then context^.r8:=bp.changereg.new_r8;
    if bp.changereg.change_r9 then context^.r9:=bp.changereg.new_r9;
    if bp.changereg.change_r10 then context^.r10:=bp.changereg.new_r10;
    if bp.changereg.change_r11 then context^.r11:=bp.changereg.new_r11;
    if bp.changereg.change_r12 then context^.r12:=bp.changereg.new_r12;
    if bp.changereg.change_r13 then context^.r13:=bp.changereg.new_r13;
    if bp.changereg.change_r14 then context^.r14:=bp.changereg.new_r14;
    if bp.changereg.change_r15 then context^.r15:=bp.changereg.new_r15;
    {$endif}

    if bp.changereg.change_FP<>0 then
    begin
      b:=bp.changereg.change_FP;
      for i:=0 to 7 do
      begin
        if b and (1 shl i)>0 then
        begin
          n:=pointer(ptruint(@bp.changereg.new_FP0)+8*i);
          {$ifdef cpu64}
          copymemory(@context^.FltSave.FloatRegisters[i], n,10);
          {$else}
          copymemory(@context^.ext.FloatRegisters[i], n,10);
          copymemory(@context^.FloatSave.RegisterArea[10*i], n,10);
          {$endif}
        end;
      end;
    end;

    if bp.changereg.change_XMM<>0 then
    begin
      for i:=0 to {$ifdef cpu64}15{$else}7{$endif} do
      begin

        b:=(bp.changereg.change_XMM shr (i*4)) and $f;

        if b>0 then
        begin
          for j:=0 to 3 do
          begin
            if b and (1 shl j)>0 then
            begin

              {$ifdef cpu64}
              PXMMFIELDS(@context^.FltSave.XmmRegisters[i])^[j]:=PXMMFIELDS(ptruint(@bp.changereg.new_XMM0)+16*i)^[j];
              {$else}
              PXMMFIELDS(@context^.ext.XMMRegisters[j])^[j]:=bp.changereg.new_XMM0[j];
              {$endif}
            end;
          end;
        end;
      end;
    end;
  end;
end;

procedure TDebugThreadHandler.continueDebugging(continueOption: TContinueOption; handled: boolean=true);
begin
  if WaitingToContinue then
  begin
    self.continueOption:=continueOption;
    self.ContinueHandled:=handled;
    onContinueEvent.SetEvent;
  end;

end;

{$IFDEF WINDOWS}
function TDebugThreadHandler.getLastIPTLog(out log: pointer; out size: integer): boolean;
begin
  result:=false;
  if hasiptlog=false then
    hasiptlog:=TDebuggerthread(debuggerthread).getLastIPT(lastiptlog, lastiptlogsize);

  if hasiptlog then
  begin
    getmem(log, lastiptlogsize);
    size:=lastiptlogsize;
    copymemory(log, lastiptlog,lastiptlogsize);
    result:=true;
  end;
end;
{$ENDIF}

function TDebugThreadHandler.EnableOriginalBreakpointAfterThisBreakpointForThisThread(bp: Pbreakpoint; OriginalBreakpoint: PBreakpoint): boolean;
begin
  result:=true;
  TDebuggerthread(debuggerthread).execlocation:=40;
  debuggercs.enter;
  if bp.active then
  begin
    dec(OriginalBreakpoint.referencecount);
    result:=TdebuggerThread(debuggerthread).SetBreakpoint(Originalbreakpoint, self);
  end;
  debuggercs.leave;
end;

procedure TDebugThreadHandler.ContinueFromBreakpoint(bp: PBreakpoint; continueoption: TContinueOption; isTracerStepOver: boolean=false);


var oldprotect: dword;
  bw: PtrUInt;
  d: TDisassembler=nil;
  nexteip: ptruint;
  t: string;

  b: PBreakpoint=nil;

  pc: ptruint;
  c: TCEConnection;
  vpe: boolean;

begin
  TDebuggerthread(debuggerthread).execlocation:=39;
  debuggercs.enter;

  if (processhandler.SystemArchitecture=archX86) and CurrentDebuggerInterface.usesDebugRegisters then
    context^.EFlags:=eflags_setTF(context^.EFlags,0);

  {$ifdef darwin}
  if (processhandler.SystemArchitecture=archArm) and processhandler.is64Bit and (setInt1Back=false) then
    parm64context(context)^.debugstate.mdscr_el1:=0;
  {$endif}

  try
    if (bp<>nil) then
    begin


      if (bp.breakpointMethod=bpmInt3) then
      begin

        vpe:=(SkipVirtualProtectEx=false) and VirtualProtectEx(Processhandle, pointer(bp.address), 1, PAGE_EXECUTE_READWRITE, oldprotect);
        WriteProcessMemory(processhandle, pointer(bp.address), @bp.originalbyte, 1, bw);
        if vpe then
          VirtualProtectEx(Processhandle, pointer(bp.address), 1, oldprotect, oldprotect);

        if (not bp.markedfordeletion) and (not bp.OneTimeOnly) then
        begin
          context^.EFlags:=eflags_setTF(context^.EFlags,1);
          setInt3Back:=true;
          Int3setbackAddress:=bp.address;
          Int3setBackbp:=bp;

        end;
      end
      else
      begin

        if (CurrentDebuggerInterface is TNetworkDebuggerInterface) and (processhandler.SystemArchitecture=archarm) then
        begin


          if bp.active then
            TdebuggerThread(debuggerthread).UnsetBreakpoint(bp, nil, ThreadId);

          if bp.markedfordeletion=false then
          begin
            setInt1Back:=true;
            Int1SetBackBP:=bp;
            TNetworkDebuggerInterface(CurrentDebuggerInterface).SingleStepNextContinue:=true;
          end;
        end;

{$ifdef cpu32}

        if (WindowsVersion=wvXP) then
        begin
          if not (CurrentDebuggerInterface is TKernelDebugInterface) then
          begin

            if (bp.breakpointTrigger=bptExecute) and (not bp.markedfordeletion) then
            begin
              context^.Dr6:=0;
              setContext;
              TdebuggerThread(debuggerthread).UnsetBreakpoint(bp);

              setInt1Back:=true;
              context^.EFlags:=eflags_setTF(context^.EFlags,1);
              Int1SetBackBP:=bp;
            end;
          end;
        end;
{$endif}
      end;

      if (not singlestepping) and ((bp.ThreadID<>0) and (bp.threadid<>self.ThreadId)) then
      begin

        if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
          context^.EFlags:=eflags_setRF(context^.EFlags,1);

        exit;
      end;
    end;


    case continueoption of
      co_run, co_runtill:
      begin

        singlestepping:=false;


        if (bp=nil) or (bp.breakpointMethod=bpmDebugRegister) then
        begin

          if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
            context^.EFlags:=eflags_setRF(context^.EFlags,1);
        end
        else
        begin
          OutputDebugString('co_run without breakpoint. (this is ok)');
        end;

      end;


      co_stepinto, co_stepover:
      begin

        if (CurrentDebuggerInterface is TNetworkDebuggerInterface) and (not (dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities)) then
          TNetworkDebuggerInterface(CurrentDebuggerInterface).SingleStepNextContinue:=true;

        singlestepping:=true;

        if ProcessHandler.SystemArchitecture=archX86 then
        begin
          if (bp=nil) or (bp.breakpointMethod=bpmDebugRegister) then
            if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
              context^.EFlags:=eflags_setRF(context^.EFlags,1);
        end;

        if continueoption=co_stepinto then
        begin
          {$ifdef darwin}
          if (processhandler.SystemArchitecture=archArm) and processhandler.is64Bit then
          begin
            parm64context(context)^.debugstate.mdscr_el1:=1;
            setContext;
          end
          else
          {$endif}
          if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
            context^.EFlags:=eflags_setTF(context^.EFlags,1)
        end
        else
        begin


          d:=TDisassembler.Create;

          nexteip:=contexthandler.InstructionPointerRegister^.getValue(context);
          d.disassemble(nexteip, t);
          if d.LastDisassembleData.iscall or d.LastDisassembleData.isrep then
          begin

            if CurrentDebuggerInterface.usesDebugRegisters then
              setContext;

            b:=TDebuggerthread(debuggerthread).SetOnExecuteBreakpoint(nexteip , false, ThreadId);
            if b<>nil then
            begin
              b.OneTimeOnly:=true;
              b.isTracerStepOver:=isTracerStepOver;
            end;

            if (CurrentDebuggerInterface is TDBVMDebugInterface) or (CurrentDebuggerInterface is TGDBServerDebuggerInterface) then
              singlestepping:=false;

            if (CurrentDebuggerInterface is TNetworkDebuggerInterface) and (ProcessHandler.SystemArchitecture=archX86) then
              singlestepping:=false;

          end
          else
          begin
            {$ifdef darwin}
            if (processhandler.SystemArchitecture=archArm) and processhandler.is64Bit then
              parm64context(context)^.debugstate.mdscr_el1:=1
            else
            {$endif}
            if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
              context^.EFlags:=eflags_setTF(context^.EFlags,1);
          end;

          freeandnil(d);

        end;
      end;


    end;
  finally
    {$ifdef cpu32}
    if not (CurrentDebuggerInterface is TKernelDebugInterface) then
    begin
      if setInt1Back then
      begin
        eflags_setTF(context^.Eflags,1);
        eflags_setRF(context^.Eflags,0);
      end;
    end;
    {$endif}

    if (bp<>nil) and (not bp.active) then
    begin

      if bp.breakpointMethod=bpmDebugRegister then
      begin
        if processhandler.SystemArchitecture=archX86 then
        begin
          context^.Dr6:=0;
          setContext(cfDebug);
          TdebuggerThread(debuggerthread).UnsetBreakpoint(bp, context, threadid);
        end;
      end;
    end;

    debuggercs.leave;
  end;
end;

procedure TDebugThreadHandler.mapBranch;
var hasid: boolean;
  b: byte=0;
begin
  if isBranchMapping and (frmBranchMapper<>nil) then
  begin
    frmBranchMapper.mapmrew.beginread;
    hasid:=frmBranchMapper.map.hasID(context^.{$ifdef cpu64}rip{$else}eip{$endif});
    frmBranchMapper.mapmrew.endread;

    if branchMappingDisabled=0 then
      context^.EFlags:=eflags_setTF(context^.EFlags,1);


    if hasid then exit;

    frmBranchMapper.mapmrew.beginwrite;
    if frmBranchMapper.map.hasID(context^.{$ifdef cpu64}rip{$else}eip{$endif})=false then
      frmBranchMapper.map.Add(context^.{$ifdef cpu64}rip{$else}eip{$endif},b);

    frmBranchMapper.mapmrew.endwrite;
  end;
end;

procedure TDebugThreadHandler.StartBranchMap;
begin
  if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
  begin
    suspend;
    fillContext;
    context^.Dr7:=context^.Dr7 or $300;
    context^.EFlags:=context^.EFlags or EFLAGS_TF;
    setContext;
    isBranchMapping:=true;
    branchMappingDisabled:=0;
    resume;
  end
  else
    raise exception.create('StartBranchMap can not function with this debugger interface');

end;

procedure TDebugThreadHandler.StopBranchMap;
begin
  if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
  begin
    suspend;
    fillContext;
    context^.Dr7:=context^.Dr7 and (not $300);
    context^.EFlags:=context^.EFlags and (not EFLAGS_TF);
    setContext;
    branchMappingDisabled:=getTickCount64;
    resume;
  end;
end;

procedure TDebugThreadHandler.TracerQuit;
begin
  tracewindow:=nil;

  if isTracing then
  begin
    fillContext;
    if dbcCanUseInt1BasedBreakpoints in CurrentDebuggerInterface.DebuggerCapabilities then
      context^.EFlags:=eflags_setTF(context^.EFlags,0);
  end;

  TDebuggerthread(debuggerthread).execlocation:=45;
end;

procedure TDebugThreadHandler.TraceWindowAddRecord;
begin
  if traceWindow<>nil then
  begin
    tracewindow.addRecord;
    traceLastInstructionWasRep:=tracewindow.LastDisassembleData.isrep;
  end;
end;

procedure TDebugThreadHandler.removeAllTracerStepOverBreakpoints;
var
  i: integer;
  bpp: PBreakpoint;
begin
  OutputDebugString('Deleting all tracer stepover breakpoints');
  for i := 0 to breakpointlist.Count - 1 do
  begin
    bpp:=breakpointlist[i];
    if bpp^.isTracerStepOver then
       TdebuggerThread(debuggerthread).RemoveBreakpoint(bpp);
  end;
end;

procedure TDebugThreadHandler.handleTrace;
var
  b: PBreakpoint;
  r: ptruint;
  x: PtrUInt;

  ignored: boolean;
begin
  if tracewindow=nil then
  begin
    OutputDebugString('Tracewindow closed. Stopping tracer');
    isTracing:=false;

    ContinueFromBreakpoint(nil, co_run);
    exit;
  end;

  ignored:=false;

  TDebuggerthread(debuggerthread).execlocation:=37;


  if IgnoredModuleListHandler<>nil then
    ignored:=IgnoredModuleListHandler.InIgnoredModuleRange(contexthandler.InstructionPointerRegister^.getValue(context));

  if (not ignored) and traceNoSystem and symhandler.inSystemModule(contexthandler.InstructionPointerRegister^.getValue(context)) then
    ignored:=true;

  if (not ignored) and traceStayInsideModule and (not InRangeQ(contexthandler.InstructionPointerRegister^.getValue(context), traceStartmodulebase, traceStartmodulebase+traceStartmodulesize)) then
    ignored:=true;


  TDebuggerthread(debuggerthread).execlocation:=371;
  if (tracewindow<>nil) and (not ignored) then
  begin
    TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), TraceWindowAddRecord);
    TDebuggerthread(debuggerthread).guiupdate:=true;
  end;

  TDebuggerthread(debuggerthread).execlocation:=372;

  dec(tracecount);
  if tracecount>0 then
  begin
    if traceQuitCondition<>'' then
    begin
      if CheckIfConditionIsMet(nil, 'return '+traceQuitCondition) then
      begin
        TDebuggerthread(debuggerthread).execlocation:=373;

        if tracewindow<>nil then
          TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), tracewindow.Finish);

        OutputDebugString('CheckIfConditionIsMet=true. Stopping tracer');
        ContinueFromBreakpoint(nil, co_run);
        isTracing:=false;

        exit;
      end;
    end;

    TDebuggerthread(debuggerthread).execlocation:=374;

    if ignored then
    begin
      TDebuggerthread(debuggerthread).execlocation:=375;
      x:=0;
      r:=0;
      ReadProcessMemory(processhandle, pointer(contexthandler.StackPointerRegister^.getValue(context)), @r, processhandler.pointersize, x);
      if x=processhandler.pointersize then
      begin
        tracewindow.returnfromignore:=true;
        try
          b:=TDebuggerthread(debuggerthread).SetOnExecuteBreakpoint(r , false, ThreadId);
          b.OneTimeOnly:=true;
          TDebuggerthread(debuggerthread).execlocation:=376;
        except
          OutputDebugString('Trace step out set breakpoint error');
          isTracing:=false;
          TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), tracewindow.Finish);
        end;
      end
      else
      begin

        OutputDebugString('Trace read stack error');
        isTracing:=false;
        TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), tracewindow.Finish);
      end;

      ContinueFromBreakpoint(nil, co_run);
    end
    else
    begin
      TDebuggerthread(debuggerthread).execlocation:=377;
      if tracestepover or (tracestepoverrep and traceLastInstructionWasRep) then
        ContinueFromBreakpoint(nil, co_stepover, true)
      else
        ContinueFromBreakpoint(nil, co_stepinto);
    end;
  end
  else
  begin
    TDebuggerthread(debuggerthread).execlocation:=378;
    outputdebugstring('tracecount=0 stopping tracer');
    if tracewindow<>nil then
    begin
      TDebuggerthread(debuggerthread).execlocation:=379;
      TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), tracewindow.Finish);
    end;

    TDebuggerthread(debuggerthread).execlocation:=380;

    ContinueFromBreakpoint(nil, co_run);
    isTracing:=false;
  end;
end;

procedure TDebugThreadHandler.HandleBreak(bp: PBreakpoint; var dwContinueStatus: dword);
var handledByOnHandleBreakAsync: boolean;
begin

  TDebuggerthread(debuggerthread).execlocation:=38;

  handledByOnHandleBreakAsync:=false;
  if assigned(fOnHandleBreakAsync) then
    handledByOnHandleBreakAsync:=fOnHandleBreakAsync(self, bp);


  if handledByOnHandleBreakAsync=false then
  begin
    TDebuggerthread(debuggerthread).synchronize(TDebuggerthread(debuggerthread), VisualizeBreak);

    if WaitingToContinue then
    begin

      onContinueEvent.WaitFor(infinite);

    end;
  end;

  if continueHandled then
    dwContinueStatus:=DBG_CONTINUE
  else
    dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;

  WaitingToContinue:=false;
  continueFromBreakpoint(bp, continueOption);
end;

function TDebugThreadHandler.singleStep(var dwContinueStatus: dword): boolean;
var
  {$if defined(cpu32) or defined(darwin)}
  hasSetInt1Back: boolean;
  {$endif}
  hasSetInt3Back: boolean;
  oldprotect: dword;
  bw: PtrUInt;
  vpe: boolean;

  connection: TCEConnection;
begin
  TDebuggerthread(debuggerthread).execlocation:=35;
  OutputDebugString('Handling as a single step event');
  result:=true;
  {$if defined(cpu32) or defined(darwin)}
  hasSetInt1Back:=false;
  {$endif}

  if (setint1back) then
  begin
    connection:=getConnection;
    if (connection<>nil) {$ifdef darwin}or ((processhandler.SystemArchitecture=archArm) and (processhandler.is64Bit)) {$endif}then
    begin
      TdebuggerThread(debuggerthread).setBreakpoint(Int1SetBackBP, self);
      setint1back:=false;
      {$ifdef darwin}
      hasSetInt1Back:=true;
      {$endif}
    end;
  end;


  {$if defined(cpu32) or defined(darwin)}

  {$ifdef windows}
  if not (CurrentDebuggerInterface is TKernelDebugInterface) then
  {$endif}
  begin

    if setint1back {$ifdef darwin}and (processhandler.SystemArchitecture=archArm){$endif} then
    begin

      TdebuggerThread(debuggerthread).SetBreakpoint(Int1SetBackBP, self);
      setInt1Back:=false;
      hasSetInt1Back:=true;
      dwContinueStatus:=DBG_CONTINUE;
    end;
  end;
  {$endif}


  if setInt3Back then
  begin
    if Int3setBackbp.markedfordeletion=false then
    begin
      vpe:=(SkipVirtualProtectEx=false) and VirtualProtectEx(Processhandle, pointer(Int3setbackAddress), 1, PAGE_EXECUTE_READWRITE, oldprotect);
      WriteProcessMemory(processhandle, pointer(Int3setbackAddress), @int3byte, 1, bw);
      if vpe then
        VirtualProtectEx(Processhandle, pointer(Int3setbackAddress), 1, oldprotect, oldprotect);
    end;

    setInt3Back:=false;
    hasSetInt3Back:=true;
    dwContinueStatus:=DBG_CONTINUE;
  end else hasSetInt3Back:=false;

  if isBranchMapping then
  begin
    MapBranch;
  end
  else
  if isTracing then
  begin
    outputdebugstring('Tracing is true so handle as a trace event');
    handleTrace;
    if isTracing=false then
    begin
      outputdebugstring('Tracing has ended');
      removeAllTracerStepOverBreakpoints;
    end;
  end
  else
  if singlestepping then
  begin
    handlebreak(nil, dwContinueStatus);
  end
  else
  begin


    {$ifdef windows}
    if (CurrentDebuggerInterface is TKernelDebugInterface) then
    begin

      if TKernelDebugInterface(CurrentDebuggerInterface).EventCausedByDBVM then
      begin
        handlebreak(nil, dwContinueStatus);
        exit;
      end;
    end;
    {$endif}

    if (not (hasSetInt3Back {$if defined(cpu32) or defined(darwin)} or hasSetInt1Back{$endif})) then
    begin
      OutputDebugString('Not handled');
      dwContinuestatus:=DBG_EXCEPTION_NOT_HANDLED;
    end;
  end;
end;

function TDebugThreadHandler.InNoBreakList: boolean;
begin
  result:=CurrentDebuggerInterface.InNoBreakList(threadid);
end;

function TDebugThreadHandler.CheckIfConditionIsMet(bp: PBreakpoint; script: string=''): boolean;
var
  i:integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=14;


  result:=true;
  if (script<>'') or (bp<>nil) then
  begin
    if (script<>'') or (bp.conditonalbreakpoint.script<>nil) then
    begin
      if script='' then
      begin
        script:=bp.conditonalbreakpoint.script;
        if bp.conditonalbreakpoint.easymode then script:='return ('+script+')';
      end;

      result:=CheckIfConditionIsMetContext(self.ThreadId, context, script);
    end;
  end;
end;

function TDebugThreadHandler.DispatchBreakpoint(address: uint_ptr; debugreg: integer; var dwContinueStatus: dword): boolean;
var
  found:  boolean;
  i:      integer;

  c: PContext;

  bpp,bpp2: PBreakpoint;

  active: boolean;
  oldprotect: dword;
  bw: PtrUInt;

  connection: TCEConnection;
  vpe: boolean;
  match: boolean;
  bpa: qword;
begin
  TDebuggerthread(debuggerthread).execlocation:=26;
  outputdebugstring(format('DispatchBreakpoint(%x)',[address]));
  found := False;


  active:=false;
  bpp2:=nil;
  bpp:=nil;


  if (debugreg<0) and (frmCodeFilter<>nil) and frmCodeFilter.handleBreakpoint(address) then
  begin
    dwContinueStatus:=DBG_CONTINUE;
    exit(true);
  end;


  debuggercs.enter;

  for i := 0 to breakpointlist.Count - 1 do
  begin
    bpp:=PBreakpoint(breakpointlist.Items[i]);

    if processhandler.SystemArchitecture=archX86 then
      match:=InRangeX(address, bpp^.address, bpp^.address+bpp^.size-1)
    else
    begin
      if bpp^.breakpointTrigger=bptExecute then
      begin
        bpa:=bpp^.address and $fffffffffffffffe;
        match:=InRangeX(address, bpa, bpa+bpp^.size-1)
      end
      else
        match:=InRangeX(address, bpp^.address, bpp^.address+bpp^.size-1);
    end;

    if match then
    begin
      {$ifdef darwin}
      if bpp^.active then
        OutputDebugString('Checking breakpoint '+i.ToString+'Address='+bpp^.address.ToHexString(16)+' Active=true')
      else
        OutputDebugString('Checking breakpoint '+i.ToString+'Address='+bpp^.address.ToHexString(16)+' Active=false');
      {$endif}
      if (CurrentDebuggerInterface.canReportExactDebugRegisterTrigger) and (debugreg in [0..4]) and (bpp.breakpointMethod=bpmDebugRegister) and (bpp.debugRegister<>debugreg) then
        continue;


      found:=true;
      bpp2:=bpp;
      active:=bpp^.active;

      if active and bpp^.OneTimeOnly then
        TdebuggerThread(debuggerthread).RemoveBreakpoint(bpp);

      if ((bpp.breakpointMethod=bpmException) and (not bpp.markedfordeletion)) or active then
        break;


    end;
  end;

  debuggercs.leave;


  TDebuggerthread(debuggerthread).execlocation:=27;


  if found then
  begin
    if bpp^.owner<>nil then
      currentbp:=bpp^.owner
    else
      currentbp:=bpp;

    bpp:=bpp2;
    outputdebugstring('Handling breakpoint');


    if setInt3Back then
    begin
      vpe:=(SkipVirtualProtectEx=false) and VirtualProtectEx(Processhandle, pointer(Int3setbackAddress), 1, PAGE_EXECUTE_READWRITE, oldprotect);
      WriteProcessMemory(processhandle, pointer(Int3setbackAddress), @int3byte, 1, bw);
      if vpe then
        VirtualProtectEx(Processhandle, pointer(Int3setbackAddress), 1, oldprotect, oldprotect);

      setInt3Back:=false;
    end;


    if isTracing then
    begin
      outputdebugstring('isTracing');
      handleTrace;
      if istracing=false then
      begin
        outputdebugstring('trace has ended');
        removeAllTracerStepOverBreakpoints;
      end;

      dwContinueStatus:=DBG_CONTINUE;
      Result:=true;
      exit;
    end;


    if currentBP.isTracerStepOver then
    begin
      outputdebugstring('dangling stepover BP detected');
      TdebuggerThread(debuggerthread).RemoveBreakpoint(bpp);

      dwContinueStatus:=DBG_CONTINUE;
      Result:=true;
      exit;
    end;


    if (InNoBreakList) or ((bpp^.OneTimeOnly=false) and (((bpp^.breakpointMethod<>bpmException) and (not active)) or (not CheckIfConditionIsMet(bpp) or (bpp.markedfordeletion) ))) then
    begin
      TDebuggerthread(debuggerthread).execlocation:=28;
      OutputDebugString('bp was disabled or Condition was not met');
      debuggercs.enter;

      if bpp.markedfordeletion then
      begin
        bpp.deletecountdown:=10;
        bpp.active:=false;
      end;

      if bpp.active=false then
      begin
        TdebuggerThread(debuggerthread).UnsetBreakpoint(bpp, context);
        setcontext(cfDebug);
      end;

      needstocleanup:=true;

      continueFromBreakpoint(bpp, co_run);
      dwContinueStatus:=DBG_CONTINUE;
      Result:=true;

      debuggercs.leave;
      exit;
    end;

    {$ifdef darwin}
    if (processhandler.SystemArchitecture=archArm) and (processhandler.is64Bit) then
    begin
      if bpp^.breakpointTrigger=bptExecute then
        parm64context(context)^.debugstate.bcr[bpp^.debugRegister].bits.enabled:=0
      else
        parm64context(context)^.debugstate.wcr[bpp^.debugRegister].bits.enabled:=0;


      parm64context(context)^.debugstate.mdscr_el1:=parm64context(context)^.debugstate.mdscr_el1 or 1;
      setcontext(cfDebug);
      setInt1Back:=true;
      Int1SetBackBP:=bpp;


    end;
    {$endif}


    case bpp.breakpointAction of
      bo_Break:
      begin
        TDebuggerthread(debuggerthread).execlocation:=29;

        debuggercs.enter;
        for i:=0 to breakpointlist.count-1 do
        begin
          bpp2:=PBreakpoint(breakpointlist.Items[i]);
          if (((bpp2.breakpointMethod=bpmException) and not bpp2.markedfordeletion) or bpp2.active) and (bpp2.StepOverBp) and (bpp2.markedfordeletion=false) then
            TdebuggerThread(debuggerthread).RemoveBreakpoint(bpp2);
        end;

        debuggercs.leave;

        HandleBreak(bpp, dwContinueStatus);
      end;

      bo_BreakAndTrace:
      begin
        TDebuggerthread(debuggerthread).execlocation:=30;


        if not isTracing then
        begin
          debuggercs.enter;

          if bpp.active then
          begin
            isTracing:=true;
            tracecount:=bpp.TraceCount;
            traceWindow:=bpp.frmTracer;
            traceStepOver:=bpp.tracestepOver;
            traceStepOverRep:=bpp.traceStepOverRep;
            traceNoSystem:=bpp.traceNoSystem;
            traceStayInsideModule:=bpp.traceStayInsideModule;
            traceStartmodulebase:=bpp.traceStartmodulebase;
            traceStartmodulesize:=bpp.traceStartmodulesize;

            if bpp.traceendcondition<>nil then
              traceQuitCondition:=bpp.traceendcondition
            else
              traceQuitCondition:='';
          end;

          debuggercs.leave;
        end;

        TdebuggerThread(debuggerthread).RemoveBreakpoint(bpp);

        if istracing then
          handleTrace;
      end;


      bo_ChangeRegister,bo_ChangeRegisterEx:
      begin
        TDebuggerthread(debuggerthread).execlocation:=31;


        ModifyRegisters(bpp);

        if CurrentDebuggerInterface is TDBVMDebugInterface then
          setContext;


        continueFromBreakpoint(bpp, co_run);
      end;

      bo_FindCode:
      begin
        TDebuggerthread(debuggerthread).execlocation:=32;


        if ((bpp.breakpointMethod=bpmException) and (not bpp.markedfordeletion)) or bpp.active then
        begin

          foundCodeDialog_AddRecord;
          if CurrentDebuggerInterface is TNetworkDebuggerInterface then
            continueFromBreakpoint(bpp, co_run);
        end;


      end;

      bo_FindWhatCodeAccesses:
      begin
        TDebuggerthread(debuggerthread).execlocation:=33;
        frmchangedaddresses_AddRecord;


        continueFromBreakpoint(bpp, co_run);
      end;


    end;

    dwContinueStatus:=DBG_CONTINUE;
  end else
  begin
    OutputDebugString('Not a specified breakpoint');
    TDebuggerthread(debuggerthread).execlocation:=34;
    if (setint1back) and (address<>0) then
    begin
      connection:=getConnection;
      if (connection<>nil) {$ifdef darwin}or ((processhandler.SystemArchitecture=archArm) and (processhandler.is64Bit)) {$endif}then
      begin
        TdebuggerThread(debuggerthread).setBreakpoint(Int1SetBackBP, self);

        setint1back:=false;

        dwContinueStatus:=DBG_CONTINUE;
        result:=true;
        exit;
      end;
    end;


    OutputDebugString('Unexpected breakpoint');
    {$ifdef windows}
    if not (CurrentDebuggerInterface is TKernelDebugInterface) then
    {$endif}
    begin

      dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;

      if TDebuggerthread(debuggerthread).InitialBreakpointTriggered=false then
      begin

        {$ifdef windows}
        if (CurrentDebuggerInterface is TVEHDebugInterface) then
        begin

          if (contexthandler.InstructionPointerRegister^.getValue(context)=$ffffffce) then
          begin
            dwContinueStatus:=DBG_CONTINUE;
            TDebuggerthread(debuggerthread).InitialBreakpointTriggered:=true;

            result:=false;
            onAttachEvent.SetEvent;
            exit;
          end;
        end
        else
        {$endif}
        begin
          dwContinueStatus:=DBG_CONTINUE;
          TDebuggerthread(debuggerthread).InitialBreakpointTriggered:=true;

          result:=false;
          onAttachEvent.SetEvent;
          exit;
        end;

      end;


    end
    {$ifdef windows}
    else dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;
    {$endif}
  end;


  Result := True;
end;

function TDebugThreadHandler.HandleAccessViolationDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var address: ptruint;

  bp: PBreakpoint;
  i: integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=15;


  result:=true;
  dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;

  if debugevent.Exception.ExceptionRecord.NumberParameters>=2 then
  begin

    address:=debugevent.Exception.ExceptionRecord.ExceptionInformation[1];


    if temporaryDisabledExceptionBreakpoints<>nil then
    begin

      {$ifdef DEBUG}
      Messagebox(0,rsDebugHandleAccessViolationDebugEventNow,rsSpecialCase,0);
      {$endif}
      for i:=0 to temporaryDisabledExceptionBreakpoints.Count-1 do
      begin

        bp:=PBreakpoint(temporaryDisabledExceptionBreakpoints[i]);
        if not bp^.markedfordeletion then
          TdebuggerThread(debuggerthread).setBreakpoint(bp);

        dec(bp^.referencecount);
      end;

      freeandnil(temporaryDisabledExceptionBreakpoints);
      exit;
    end
    else
      temporaryDisabledExceptionBreakpoints:=Tlist.create;


    debuggercs.enter;
    for i:=0 to breakpointlist.count-1 do
    begin
      bp:=breakpointList[i];
      if (bp.breakpointMethod=bpmException) then
      begin

        if inrangex(address, GetPageBase(bp.address), GetPageBase(bp.address+bp.size)+$fff) or
           inrangex(address+$1000, GetPageBase(bp.address), GetPageBase(bp.address+bp.size)+$fff)
        then
        begin
          TdebuggerThread(debuggerthread).UnsetBreakpoint(bp);
          inc(bp.referencecount);
          temporaryDisabledExceptionBreakpoints.Add(bp);
        end;
      end;
    end;

    debuggercs.leave;


    if temporaryDisabledExceptionBreakpoints.count=0 then
    begin

      freeandnil(temporaryDisabledExceptionBreakpoints);
      exit;
    end;


    breakAddress:=address;


    context^.EFlags:=eflags_setTF(context^.EFlags,1);
    setContext;


    {$ifdef darwin}
    task_suspend(processhandle);
    {$endif}
    {$ifdef windows}
    NtSuspendProcess(processhandle);
    {$endif}

    ResumeThread(self.Handle);


    dwContinueStatus:=DBG_CONTINUE;

  end
  else
    dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;
end;


function TDebugThreadHandler.HandleExceptionDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var
  exceptionAddress: ptrUint;
  i: integer;
  bp: PBreakpoint;
  found: boolean;
begin
  TDebuggerthread(debuggerthread).execlocation:=16;
  unhandledException:=false;
  bp:=nil;

  OutputDebugString(inttohex(ThreadId,1)+'('+inttohex(contexthandler.InstructionPointerRegister^.getvalue(context),8)+')'+':HandleExceptionDebugEvent:'+inttohex(debugEvent.Exception.ExceptionRecord.ExceptionCode,8));
  exceptionAddress := ptrUint(debugEvent.Exception.ExceptionRecord.ExceptionAddress);


  case debugEvent.Exception.ExceptionRecord.ExceptionCode of
    EXCEPTION_GDB_BREAKPOINT:
    begin
      outputdebugstring('EXCEPTION_GDB_BREAKPOINT');

      if debugEvent.Exception.ExceptionRecord.ExceptionFlags=dword(-1) then
        result:= singleStep(dwContinueStatus)
      else
      begin
        found:=false;
        debuggercs.enter;
        for i:=0 to breakpointList.count - 1 do
        begin
          bp:=PBreakpoint(breakpointlist.Items[i]);
          if bp^.active and
             (bp^.breakpointMethod=bpmGDB) and
             (bp^.debuggerinterfacewatchid=debugEvent.Exception.ExceptionRecord.ExceptionFlags)
          then
          begin
            found:=true;
            break;
          end;
        end;
        debuggercs.leave;

        if found then
        begin
          DispatchBreakpoint(bp^.address, -2, dwContinueStatus);

        end
        else
        begin
          dwContinueStatus:=DBG_CONTINUE;
          exit(true);
        end;
      end;

      if singlestepping then
        dwContinueStatus:=DBG_CONTINUE_SINGLESTEP
      else
        dwContinueStatus:=DBG_CONTINUE;

      setContext;
    end;

    EXCEPTION_DBVM_BREAKPOINT:
    begin
      outputdebugstring('EXCEPTION_DBVM_BREAKPOINT');


      if (debugevent.Exception.ExceptionRecord.NumberParameters>=6) and (debugevent.Exception.ExceptionRecord.ExceptionInformation[5]=1) then
        dbvm_currentCR3:=debugevent.Exception.ExceptionRecord.ExceptionInformation[1] and MAXPHYADDRMASKPB
      else
        dbvm_currentCR3:=0;


      if debugEvent.Exception.ExceptionRecord.ExceptionFlags=dword(-1) then
        result:= singleStep(dwContinueStatus)
      else
      begin
        found:=false;
        debuggercs.enter;
        for i := 0 to breakpointlist.Count - 1 do
        begin
          bp:=PBreakpoint(breakpointlist.Items[i]);
          if bp^.active and
             (bp^.breakpointMethod=bpmDBVMNative) and
             (bp^.debuggerinterfacewatchid=debugEvent.Exception.ExceptionRecord.ExceptionFlags)
          then
          begin
            found:=true;
            break;
          end;
        end;
        debuggerCS.leave;

        if found then
          Result := DispatchBreakpoint(bp^.address, -2, dwContinueStatus)
        else
          Result := DispatchBreakpoint(context^.{$ifdef cpu64}Rip{$else}eip{$endif}, -2, dwContinueStatus);
      end;

      if singlestepping then
        dwContinueStatus:=DBG_CONTINUE_SINGLESTEP
      else
        dwContinueStatus:=DBG_CONTINUE;

      setcontext;
    end;

    EXCEPTION_BREAKPOINT, STATUS_WX86_BREAKPOINT:
    begin
      if processhandler.SystemArchitecture=archX86 then
      begin
        OutputDebugString('EXCEPTION_BREAKPOINT:'+inttohex(context^.{$ifdef cpu64}rip{$else}eip{$endif},8));


        if TDebuggerThread(debuggerthread).NeedsToSetEntryPointBreakpoint then
        begin
          OutputDebugString('Calling SetEntryPointBreakpoint');
          TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), TDebuggerthread(debuggerthread).SetEntryPointBreakpoint);
          OutputDebugString('After synchronize for SetEntryPointBreakpoint');
        end;


        dec(context^.{$ifdef cpu64}rip{$else}eip{$endif});
        setContext;


        Result := DispatchBreakpoint(context^.{$ifdef cpu64}Rip{$else}eip{$endif}, -1, dwContinueStatus);

        if dwContinueStatus=DBG_CONTINUE then
        begin
          if result=false then
          begin

            inc(context^.{$ifdef cpu64}rip{$else}eip{$endif});
            result:=true;
          end;
          context^.dr6:=0;
          setContext;


        end
        else
        begin


          inc(context^.{$ifdef cpu64}rip{$else}eip{$endif});
          setContext;
        end;
      end
      else
      begin

        Result := DispatchBreakpoint(exceptionAddress, -1, dwContinueStatus);
      end;
    end;

    EXCEPTION_SINGLE_STEP, STATUS_WX86_SINGLE_STEP:
    begin
      if processhandler.SystemArchitecture=archArm then
      begin
        OutputDebugString('EXCEPTION_SINGLE_STEP. Exception address = '+inttohex(exceptionaddress,8));


      end
      else
      begin
        OutputDebugString('EXCEPTION_SINGLE_STEP. Dr6='+inttohex(context^.dr6,8)+' Dr7='+inttohex(context^.dr7,8)+' RIP='+inttohex(context^.{$ifdef cpu32}eip{$else}rip{$endif},8));

        if context^.dr6=0 then
        asm
        nop
        end;
      end;

      if temporaryDisabledExceptionBreakpoints<>nil then
      begin


        context^.EFlags:=eflags_setTF(context^.EFlags,0);
        setContext;

        if singlestepping then
          result:=SingleStep(dwContinueStatus)
        else
          result:=DispatchBreakpoint(breakAddress, -1, dwContinueStatus);


        for i:=0 to temporaryDisabledExceptionBreakpoints.Count-1 do
        begin

          bp:=PBreakpoint(temporaryDisabledExceptionBreakpoints[i]);
          if not bp^.markedfordeletion then
            TdebuggerThread(debuggerthread).setBreakpoint(bp);

          dec(bp^.referencecount);
        end;

        context^.EFlags:=eflags_setRF(context^.EFlags,0);
        setContext;

        SuspendThread(handle);

        {$ifdef darwin}
        task_resume(processhandle);
        {$endif}
        {$ifdef windows}
        NtResumeProcess(processhandle);
        {$endif}
        dwContinueStatus:=DBG_CONTINUE;
        freeandnil(temporaryDisabledExceptionBreakpoints);
        exit;
      end;


      if (CurrentDebuggerInterface is TNetworkDebuggerInterface) then
      begin

        if (singlestepping or (uint_ptr(debugEvent.Exception.ExceptionRecord.ExceptionAddress)=1)) then
          Result := SingleStep(dwContinueStatus)
        else
          DispatchBreakpoint(uint_ptr(debugEvent.Exception.ExceptionRecord.ExceptionAddress), -1, dwContinueStatus);


        if changedcontext then
          setContext;
      end
      else
      begin


        if processhandler.SystemArchitecture=archArm then
        begin
          if exceptionAddress=QWORD(-1) then
            Result := SingleStep(dwContinueStatus)
          else
            Result := DispatchBreakpoint(exceptionAddress, -1, dwContinueStatus) ;
        end
        else
        begin


          if (context^.Dr6 and 1) = 1 then
          begin
            log('caused by DR0: Context.DR0='+inttohex(context^.DR0,8));
            Result := DispatchBreakpoint(context^.dr0, 0, dwContinueStatus)
          end
          else
          if ((context^.Dr6 shr 1) and 1) = 1 then
          begin
            log('caused by DR1: Context.DR1='+inttohex(context^.DR1,8));
            Result := DispatchBreakpoint(context.dr1, 1, dwContinueStatus)
          end
          else
          if ((context^.Dr6 shr 2) and 1) = 1 then
          begin
            log('caused by DR2: Context.DR2='+inttohex(context^.DR2,8));
            Result := DispatchBreakpoint(context.dr2, 2, dwContinueStatus)
          end
          else
          if ((context^.Dr6 shr 3) and 1) = 1 then
          begin
            log('caused by DR3: Context.DR3='+inttohex(context^.DR3,8));
            Result := DispatchBreakpoint(context.dr3, 3, dwContinueStatus)
          end
          else
          begin
            log('Not caused by a debugreg');
            Result := SingleStep(dwContinueStatus);
          end;

          if dwContinueStatus=DBG_CONTINUE then
          begin
            context^.dr6:=0;
            setContext;
          end;
        end;
      end;
    end;

    EXCEPTION_ACCESS_VIOLATION:
    begin

      result:=HandleAccessViolationDebugEvent(debugEvent, dwContinueStatus);

    end

    else
      dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;
  end;


  if dwContinueStatus=DBG_EXCEPTION_NOT_HANDLED then
  begin
    if (UnexpectedExceptionAction = ueaBreak) or ((UnexpectedExceptionAction = ueaBreakIfInRegion) and (IsInUnexpectedExceptionRegion(context^.{$ifdef cpu64}Rip{$else}Eip{$endif}))) then
    begin
      if IsIgnoredExceptionCode(debugEvent.Exception.ExceptionRecord.ExceptionCode)=false then
      begin
        unhandledException:=true;

        unhandledExceptionCode:=debugEvent.Exception.ExceptionRecord.ExceptionCode;
        handleBreak(nil, dwContinueStatus);
        unhandledException:=false;
      end;
    end;

  end;

  result:=true;
end;

function TDebugThreadHandler.CreateThreadDebugEvent(debugevent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var i: integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=17;
  OutputDebugString(format('CreateThreadDebugEvent processid=0x%x threadid=0x%x',[debugevent.dwProcessId, debugevent.dwThreadId]));
  processid := debugevent.dwProcessId;
  threadid  := debugevent.dwThreadId;

  if handle=0 then
  begin
    OutputDebugString('old Handle is 0');
    if currentdebuggerinterface is TNetworkDebuggerInterface then
      handle  := debugevent.CreateThread.hThread
    else
    if currentdebuggerinterface is TGDBServerDebuggerInterface then
      handle  := debugevent.dwThreadId
    else
    begin
      if currentdebuggerinterface.controlsTheThreadList then
        handle  := OpenThread(THREAD_ALL_ACCESS, false, threadid )
      else
        handle := 0;
    end;

    OutputDebugString('old Handle is now '+handle.ToHexString);
  end;

  Result    := true;


  dwContinueStatus:=DBG_CONTINUE;
end;

function TDebugThreadHandler.CreateProcessDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var
  i: integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=18;
  OutputDebugString('CreateProcessDebugEvent');

  if not secondcreateprocessdebugevent then
  begin

    handle    := debugevent.CreateProcessInfo.hThread;

    processid := debugevent.dwProcessId;
    threadid  := debugevent.dwThreadId;


    if ProcessHandler.processid<>debugevent.dwProcessId then
    begin
      ProcessHandler.ProcessHandle := debugEvent.CreateProcessInfo.hProcess;
      ProcessHandler.processid     := debugEvent.dwProcessId;

      Open_Process;
      symhandler.reinitialize(true);
    end;


    if {$ifdef windows} (CurrentDebuggerInterface is TKernelDebugInterface) or {$endif}
       (CurrentDebuggerInterface is TNetworkDebuggerInterface) then
      onAttachEvent.SetEvent;

    {$ifdef windows}
    if (CurrentDebuggerInterface is TWindowsDebuggerInterface) and (debugEvent.CreateProcessInfo.hFile<>0) then
      closeHandle(debugEvent.CreateProcessInfo.hFile);
    {$endif}


    secondcreateprocessdebugevent:=true;
  end;
  Result := true;
  dwContinueStatus:=DBG_CONTINUE;
end;

function TDebugThreadHandler.ExitThreadDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var
  i: integer;
begin
  TDebuggerthread(debuggerthread).execlocation:=19;
  Outputdebugstring(format('ExitThreadDebugEvent %x',[debugevent.dwThreadId]));
  TDebuggerThread(debuggerthread).CurrentThread:=nil;
  Result := true;
  dwContinueStatus:=DBG_CONTINUE;
end;

function TDebugThreadHandler.ExitProcessDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
begin
  TDebuggerthread(debuggerthread).execlocation:=20;
  outputdebugstring('ExitProcessDebugEvent');
  dwContinueStatus:=DBG_CONTINUE;
  Result := False;
end;

function TDebugThreadHandler.LoadDLLDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var m: string;
    mw: widestring;
    x: pchar;
    xw: pwidechar absolute x;
    br: PtrUInt;

    p: pointer;
begin
  TDebuggerthread(debuggerthread).execlocation:=21;
  outputdebugstring('LoadDLLDebugEvent');

  getmem(x,512);
  br:=0;

  m:='';
  p:=nil;
  readprocessmemory(processhandle, debugEvent.LoadDll.lpImageName, @p, processhandler.pointersize, br);
  if br>0 then
  begin
    br:=0;
    readprocessmemory(processhandle, p, x, 512, br);
    if br>0 then
    begin
      x[511]:=#0;
      x[510]:=#0;

      if debugEvent.LoadDll.fUnicode<>0 then
      begin
        mw:=xw;
        m:=mw;
      end
      else
        m:=x;

      if LUA_functioncall('debugger_onModuleLoad',[m, ptruint(debugevent.LoadDll.lpBaseOfDll)])=1 then
      begin

        HandleBreak(nil, dwContinueStatus);

      end;

    end;
  end;


  if (debugEvent.LoadDll.hFile<>0) and (debugEvent.LoadDll.hFile<>INVALID_HANDLE_VALUE) then
    closehandle(debugEvent.LoadDll.hFile);

  Result := true;
  dwContinueStatus:=DBG_CONTINUE;
end;

function TDebugThreadHandler.UnloadDLLDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
begin
  TDebuggerthread(debuggerthread).execlocation:=22;
  outputdebugstring('UnloadDLLDebugEvent');
  Result := true;
  dwContinueStatus:=DBG_CONTINUE;
end;

function TDebugThreadHandler.OutputDebugStringEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var s: pchar;
    ws: pwidechar;
    x: PtrUInt;
begin
  TDebuggerthread(debuggerthread).execlocation:=23;
  outputdebugstring('OutputDebugStringEvent');

  if FormDebugStrings<>nil then
  begin
    if debugEvent.DebugString.fUnicode>0 then
    begin
      ws:=getmem(debugEvent.DebugString.nDebugStringLength*2+2);
      try
        ReadProcessMemory(processhandle, debugEvent.DebugString.lpDebugStringData, ws, debugEvent.DebugString.nDebugStringLength*2,x);
        ws[debugEvent.DebugString.nDebugStringLength]:=#0;
        ws[x div 2]:=#0;

        DebugEventString:=ws;

        TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), AddDebugEventString);
      finally
        freememandnil(ws);
      end;
    end
    else
    begin
      s:=getmem(debugEvent.DebugString.nDebugStringLength+2);
      try
        ReadProcessMemory(processhandle, debugEvent.DebugString.lpDebugStringData, s, debugEvent.DebugString.nDebugStringLength,x);
        s[debugEvent.DebugString.nDebugStringLength]:=#0;
        s[x]:=#0;

        DebugEventString:=s;

        TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), AddDebugEventString);
      finally
        freememandnil(s);
      end;
    end;


  end;

  Result := true;
  dwContinueStatus:=DBG_EXCEPTION_NOT_HANDLED;
end;

function TDebugThreadHandler.RipEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
begin
  TDebuggerthread(debuggerthread).execlocation:=24;
  outputdebugstring('RipEvent');
  Result := true;
  dwContinueStatus:=DBG_CONTINUE;

end;

function TDebugThreadHandler.HandleUnknownEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
begin
  TDebuggerthread(debuggerthread).execlocation:=25;
  OutputDebugString('Unknown event');
  Result := true;
  dwContinueStatus:=DBG_CONTINUE;
end;

destructor TDebugThreadHandler.destroy;
begin
  freememandnil(realcontextpointer);


  if lastiptlog<>nil then
    freememandnil(lastiptlog);

  inherited destroy;
end;


constructor TDebugThreadHandler.Create(debuggerthread: TObject; attachEvent: Tevent; continueEvent: TEvent; breakpointlist: TList; threadlist: Tlist; debuggerCS: TGuiSafeCriticalSection);
var
  InitializeContext: function(buffer: pointer; contextflags: DWORD; outputcontext: pointer; var length: word): BOOL; stdcall;
  k: HModule;

  contextsize: word;
  e: integer;
  es: string;
begin

  contexthandler:=getBestContextHandler;
  contextsize:=contexthandler.ContextSize+4096;

  getmem(realcontextpointer,ContextSize);
  zeromemory(realcontextpointer,ContextSize);


  {$ifdef windows}
  if processhandler.SystemArchitecture=archX86 then
  begin
    k:=GetModuleHandle('kernel32.dll');
    InitializeContext:=getprocaddress(k, 'InitializeContext');
    if assigned(initializeContext) then
    begin
      contextsize:=sizeof(TCONTEXT)+4096;
      if InitializeContext(realcontextpointer, CONTEXT_ALL or CONTEXT_EXTENDED_REGISTERS {$ifdef cpu64}or CONTEXT_XSTATE{$endif}, @context, contextsize)=false then
      begin
        if getlasterror=ERROR_INSUFFICIENT_BUFFER then
        begin
          freememandnil(realcontextpointer);
          getmem(realcontextpointer, contextsize+1024);
          contextsize:=contextsize+1024;
          InitializeContext(realcontextpointer, CONTEXT_ALL or CONTEXT_EXTENDED_REGISTERS {$ifdef cpu64}or CONTEXT_XSTATE{$endif}, @context, contextsize);
        end
        else
        begin
          e:=GetLastError;
          es:=GetLastErrorText(e);
          OutputDebugString(es);
        end;
      end;
    end;

    _contextsize:=contextsize;
  end;
  {$endif}


  context:=Align(realcontextpointer, 16);
  contexthandler.setcontextflags(context, CONTEXT_ALL or CONTEXT_EXTENDED_REGISTERS);

  context_dr6:=contexthandler.getRegister('dr6');


  self.debuggerthread := debuggerthread;
  onAttachEvent := attachEvent;
  onContinueEvent := continueEvent;
  self.breakpointList:=breakpointlist;
  self.threadlist:=threadlist;
  self.debuggerCS:=debuggerCS;
end;


function TDebugEventHandler.HandleDebugEvent(debugEvent: TDEBUGEVENT; var dwContinueStatus: dword): boolean;
var
  currentThread: TDebugThreadHandler;

  newthread: boolean;
  i: integer;
  ActiveBPList: TList;


begin


  debuggercs.enter;
  try
    TDebuggerthread(debuggerthread).execlocation:=10;

    currentThread := nil;


    for i := 0 to ThreadList.Count - 1 do
    begin
      if TDebugThreadHandler(ThreadList.Items[i]).threadid = debugEvent.dwThreadId then
      begin
        currentThread := ThreadList.Items[i];
        break;
      end;
    end;

    if debugEvent.dwDebugEventCode=EXIT_THREAD_DEBUG_EVENT then
    begin


      if currentThread<>nil then
      begin
        Result := currentThread.ExitThreadDebugEvent(debugEvent, dwContinueStatus);
        ThreadList.Remove(currentThread);
        currentThread.Free;
        currentthread:=nil;
      end;
      if frmthreadlist<>nil then
        TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), updatethreadlist);

      exit(true);
    end;


    if currentThread = nil then
    begin

      newthread:=true;
      currentThread := TDebugThreadHandler.Create(debuggerthread, fonattachEvent, fOnContinueEvent, breakpointlist, threadlist, debuggerCS);
      currentThread.processid := debugevent.dwProcessId;
      currentThread.threadid := debugevent.dwThreadId;
      currentThread.CreateThreadDebugEvent(debugevent,dwContinueStatus);

      ThreadList.Add(currentThread);
    end
    else
      newthread:=false;

    currentthread.hasiptlog:=false;
    currentthread.isHandled:=CurrentDebuggerInterface.IsInjectedEvent=false;
    currentThread.currentBP:=nil;


    currentthread.FillContext;
    TDebuggerthread(debuggerthread).currentThread:=currentThread;


    if currentthread.context_dr6<>nil then
    begin
      outputdebugstring(format('DE - %x: %.8x',  [currentThread.ThreadId, currentthread.context_dr6^.getValue(currentThread.context)]))
    end
    else
      outputdebugstring(format('DE - %x',  [currentThread.ThreadId]));
  finally
    debuggercs.leave;
  end;


  currentdebugEvent:=debugEvent;

  if newthread and (frmthreadlist<>nil) then
    TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), updatethreadlist);

  if frmDebugEvents<>nil then
    TDebuggerthread(debuggerthread).Synchronize(TDebuggerthread(debuggerthread), UpdateDebugEventWindow);


  TDebuggerthread(debuggerthread).execlocation:=11;

  case debugEvent.dwDebugEventCode of
    EXCEPTION_DEBUG_EVENT:      Result := currentThread.HandleExceptionDebugEvent(debugevent, dwContinueStatus);
    CREATE_THREAD_DEBUG_EVENT:  Result := currentThread.CreateThreadDebugEvent(debugEvent, dwContinueStatus);
    CREATE_PROCESS_DEBUG_EVENT: Result := currentThread.CreateProcessDebugEvent(debugEvent, dwContinueStatus);

    EXIT_PROCESS_DEBUG_EVENT:   Result := currentThread.ExitProcessDebugEvent(debugEvent, dwContinueStatus);
    LOAD_DLL_DEBUG_EVENT:       Result := currentThread.LoadDLLDebugEvent(debugEvent, dwContinueStatus);
    UNLOAD_DLL_DEBUG_EVENT:     Result := currentThread.UnloadDLLDebugEvent(debugEvent, dwContinueStatus);
    OUTPUT_DEBUG_STRING_EVENT:  Result := currentThread.OutputDebugStringEvent(debugEvent, dwContinueStatus);
    RIP_EVENT:                  Result := currentThread.RipEvent(debugEvent, dwContinueStatus);
    else
                                Result := currentThread.HandleUnknownEvent(debugEvent, dwContinueStatus);
  end;


  TDebuggerthread(debuggerthread).execlocation:=12;


  if (currentthread<>nil) and CurrentDebuggerInterface.usesDebugRegisters then
  begin
    debuggercs.enter;
    try


      currentthread.fillContext;

      if (not TDebuggerthread(debuggerthread).usesGlobalDebug) and (processhandler.SystemArchitecture=archX86) and ((dwContinueStatus=DBG_CONTINUE) or (currentThread.context^.Dr6=0) or (word(currentThread.context^.dr6)=$0ff0)) then
      begin

        if (processhandler.SystemArchitecture=archX86) and (currentthread.context_dr6<>nil) then
          currentthread.context_dr6^.setValue(currentthread.context,0);


        ActiveBPList:=TList.create;
        for i:=0 to breakpointlist.count-1 do
        begin
          if PBreakpoint(breakpointlist[i])^.active and
             (PBreakpoint(breakpointlist[i])^.breakpointMethod=bpmDebugRegister) and
             ((PBreakpoint(breakpointlist[i])^.ThreadID=0) or (PBreakpoint(breakpointlist[i])^.ThreadID=currentthread.ThreadId)) and
             (not (currentthread.setInt1Back and (currentthread.Int1SetBackBP=PBreakpoint(breakpointlist[i]))))
          then
            ActiveBPList.add(breakpointlist[i]);

        end;


        if BPOverride then
        begin
          if processhandler.SystemArchitecture=archX86 then
          begin

            currentthread.context^.dr0:=0;
            currentthread.context^.dr1:=0;
            currentthread.context^.dr2:=0;
            currentthread.context^.dr3:=0;
            currentthread.context^.dr7:=$400;

            currentThread.setContext(cfDebug);
          end;
        end
        else
        begin

          for i:=0 to ActiveBPList.count-1 do
            TDebuggerthread(debuggerthread).UnsetBreakpoint(ActiveBPList[i], currentthread.context);

          currentthread.setContext(cfDebug);
        end;

        for i:=0 to ActiveBPList.count-1 do
          TDebuggerthread(debuggerthread).SetBreakpoint(ActiveBPList[i], currentthread);

        ActiveBPList.free;


        currentthread.needstocleanup:=false;
        TDebuggerthread(debuggerthread).cleanupDeletedBreakpoints(false);
      end;

      currentthread.isHandled:=false;

    finally
      debuggercs.leave;
    end;
  end;

  TDebuggerthread(debuggerthread).execlocation:=13;


  OutputDebugString('Returned from HandleDebugEvent');

end;

procedure TDebugEventHandler.updatethreadlist;

begin

  if frmthreadlist<>nil then
    frmThreadlist.FillThreadlist;
end;

procedure TDebugEventHandler.UpdateDebugEventWindow;

var eventtext: string;

  eventdata: PDebugEventData;
begin
  if frmDebugEvents<>nil then
  begin
    eventtext:=inttohex(currentdebugevent.dwDebugEventCode,1);
    case currentdebugevent.dwDebugEventCode of
      CREATE_PROCESS_DEBUG_EVENT: eventtext:='CREATE_PROCESS_DEBUG_EVENT';
      CREATE_THREAD_DEBUG_EVENT: eventtext:='CREATE_THREAD_DEBUG_EVENT';
      EXCEPTION_DEBUG_EVENT: eventtext:='EXCEPTION_DEBUG_EVENT('+inttostr(currentdebugevent.Exception.dwFirstChance)+')';
      EXIT_PROCESS_DEBUG_EVENT: eventtext:='EXIT_PROCESS_DEBUG_EVENT';
      EXIT_THREAD_DEBUG_EVENT: eventtext:='EXIT_THREAD_DEBUG_EVENT';
      LOAD_DLL_DEBUG_EVENT: eventtext:='LOAD_DLL_DEBUG_EVENT';
      OUTPUT_DEBUG_STRING_EVENT: eventtext:='OUTPUT_DEBUG_STRING_EVENT';
      RIP_EVENT: eventtext:='RIP_EVENT';
      UNLOAD_DLL_DEBUG_EVENT: eventtext:='UNLOAD_DLL_DEBUG_EVENT';
      else
        eventtext:='Unknown event '+inttostr(currentdebugevent.dwDebugEventCode);
    end;

    eventtext:=format('pid:%x tid:%x - %s (eip:%x)',[currentdebugEvent.dwProcessId, currentdebugevent.dwThreadId, eventtext, TDebuggerthread(debuggerthread).currentThread.context^.{$ifdef cpu64}Rip{$else}eip{$endif}]);

    getmem(eventdata, sizeof(TDebugEventData));
    eventdata.context:=TDebuggerthread(debuggerthread).currentThread.context^;
    frmDebugEvents.lbDebugEvents.Items.AddObject(eventtext, tobject(eventdata));

    frmDebugEvents.lbDebugEvents.TopIndex:=frmDebugEvents.lbDebugEvents.items.count-1
  end;


end;

constructor TDebugEventHandler.Create(debuggerthread: TObject; OnAttachEvent: TEvent; OnContinueEvent: TEvent; breakpointlist: TList; threadlist: Tlist; debuggerCS: TGuiSafeCriticalSection);
begin
  self.debuggerthread := debuggerthread;
  fOnAttachEvent      := OnAttachEvent;
  fOnContinueEvent    := OnContinueEvent;
  self.breakpointlist := breakpointlist;
  self.threadlist     := threadlist;
  self.debuggerCS     := debuggercs;
  inherited Create;
end;


end.

