unit LuaRemoteExecutor;


{$mode delphi}

interface

uses
  {$ifdef windows}
  windows,
  {$endif}

  {$ifdef darwin}
  macport,
  {$endif}

  Classes, SysUtils, math;

type
  TStubdata=record
    address: ptruint;
    parameters: array of integer;
  end;


type
  TRemoteExecutorSharedMemory=record
    HasDataEventHandle: QWORD;
    HasProcessedDataEventHandle: QWORD;
    Command: QWORD;
    Address: QWORD;
    ReturnValue: QWORD;
    ParamStart: byte;

  end;

  PRemoteExecutorSharedMemory=^TRemoteExecutorSharedMemory;

  TExecBuffer=record
    parameternr: integer;
    data: ptruint;
    length: integer;
  end;

  Tvalueinfo=record
    value: qword;
    bytesize: integer;
  end;

  TExecBufferArray=array of TExecBuffer;


  TRemoteExecutor=class
  private
    targetedProcessID: dword;
    HasDataEventHandle: THandle;
    HasProcessedDataEventHandle: THandle;

    sharedMemorySize: integer;
    sharedMemory: PRemoteExecutorSharedMemory;
    sharedMemoryClientLocation: QWORD;


    memmap: THandle;
    remoteMemMapHandle: THandle;

    ExecutorThreadHandle: THandle;
    ExecutorThreadExecMemory: ptruint;

    lastBuffers: TExecBufferArray;
    procedure waitForProcessedDataEvent(timeout: dword);
    procedure growSharedMemorySize(newsize: integer; timeout: DWORD);
    function LocalToRemoteAddress(LocalAddress: ptruint): ptruint;
  public
    procedure executeStub(stubdata: TStubdata; values: array of Tvalueinfo; timeout: dword);
    function waitTillDoneAndGetResult(timeout: integer; var Buffers: TExecBufferArray): QWORD;
    constructor create;
    destructor destroy; override;
  end;

procedure InitializeLuaRemoteExecutor;

implementation

uses ProcessHandlerUnit, autoassembler, commonTypeDefs, lua, luahandler, luaclass,
  LuaObject, LuaByteTable, Clipbrd;

const
  CMD_RELOADMEM = 0;
  CMD_EXECUTE = 1;
  CMD_QUIT = 2;


procedure TRemoteExecutor.waitForProcessedDataEvent(timeout: dword);

var
  starttime: qword;
  r: dword;
begin
  {$ifdef windows}
  starttime:=gettickcount64;
  repeat
    r:=WaitForSingleObject(HasProcessedDataEventHandle, min(timeout,100));
    if (r<>WAIT_OBJECT_0) and (timeout>0) then
      CheckSynchronize;
  until (r<>WAIT_TIMEOUT) or (timeout=0) or ((timeout<>$ffffffff) and (gettickcount64>starttime+timeout));

  if r<>WAIT_OBJECT_0 then
    raise exception.Create('Timeout');
  {$else}
  raise exception.Create('Not yet implemented');
  {$endif}
end;

function TRemoteExecutor.waitTillDoneAndGetResult(timeout: integer; var Buffers: TExecBufferArray): QWORD;
begin
  waitForProcessedDataEvent(timeout);

  buffers:=lastBuffers;
  result:=sharedMemory^.ReturnValue;
end;

function TRemoteExecutor.LocalToRemoteAddress(LocalAddress: ptruint): ptruint;
begin
  result:=sharedMemoryClientLocation+(LocalAddress-ptruint(sharedMemory));
end;

procedure TRemoteExecutor.executeStub(stubdata: TStubdata; values: array of Tvalueinfo; timeout: dword);
var
  i: integer;
  r: dword;
  len: integer;

  paramsizeneeded: integer;

  sizeneeded: integer;

  currentParam: ptruint;

  dataPosition: ptruint;

  ExecBuffer: TExecBuffer;
begin
  {$ifdef windows}
  if length(stubdata.parameters)<>length(values) then
    raise exception.create('Incorrect parameter count');

  sizeneeded:=0;
  paramsizeneeded:=0;


  for i:=0 to length(stubdata.parameters)-1 do
  begin


    case stubdata.parameters[i] of
      0,1:
      begin
        inc(sizeneeded, processhandler.pointersize);
        inc(paramsizeneeded, processhandler.pointersize);
      end;

      2:
      begin
        inc(sizeneeded, 8);
        inc(paramsizeneeded,8);
      end;
      3:
      begin
        inc(sizeneeded, processhandler.pointersize+strlen(pchar(values[i].value))+32);
        inc(paramsizeneeded, processhandler.pointersize);
      end;

      4:
      begin
        inc(sizeneeded, processhandler.pointersize+StrLen(pwidechar(values[i].value))+32);
        inc(paramsizeneeded, processhandler.pointersize);
      end;

      else
      begin
        if stubdata.parameters[i]<0 then
          inc(sizeneeded, processhandler.pointersize+32+values[i].bytesize)
        else
          inc(sizeNeeded, processhandler.pointersize);

        inc(paramsizeneeded, processhandler.pointersize);
      end;
    end;
  end;

  if sizeneeded>sharedMemorySize then
    growSharedMemorySize(sizeneeded*2+1024, timeout);


  waitForProcessedDataEvent(timeout);


  sharedMemory^.Command:=CMD_EXECUTE;
  sharedMemory^.Address:=stubdata.address;
  sharedMemory^.ReturnValue:=0;
  currentParam:=ptruint(@sharedMemory^.ParamStart);
  dataPosition:=align(ptruint(@sharedMemory^.ParamStart)+paramsizeneeded,16);

  setlength(lastbuffers,0);

  for i:=0 to length(stubdata.parameters)-1 do
  begin


    case stubdata.parameters[i] of
      0,1:
      begin
        if processhandler.is64Bit then
          pqword(currentparam)^:=values[i].value
        else
          pdword(currentparam)^:=values[i].value;

        inc(currentparam, processhandler.pointersize);
      end;

      2:
      begin
        pqword(currentparam)^:=values[i].value;
        inc(currentparam, 8);
      end;

      3:
      begin
        if processhandler.is64Bit then
          pqword(currentparam)^:=LocalToRemoteAddress(DataPosition)
        else
          pdword(currentparam)^:=LocalToRemoteAddress(DataPosition);


        len:=strlen(pchar(values[i].value))+1;
        strcopy(pchar(dataPosition),pchar(values[i].value));
        dataposition:=align(DataPosition+len,16);

        inc(currentparam, processhandler.pointersize);
      end;

      4:
      begin
        if processhandler.is64Bit then
          pqword(currentparam)^:=LocalToRemoteAddress(DataPosition)
        else
          pdword(currentparam)^:=LocalToRemoteAddress(DataPosition);


        len:=strlen(pwidechar(values[i].value))+2;
        strcopy(pwidechar(dataPosition),pwidechar(values[i].value));
        dataposition:=align(DataPosition+len,16);

        inc(currentparam, processhandler.pointersize);
      end;

      else
      begin
        if stubdata.parameters[i]<0 then
        begin
          len:=values[i].bytesize;
          if processhandler.is64Bit then
            pqword(currentparam)^:=LocalToRemoteAddress(DataPosition)
          else
            pdword(currentparam)^:=LocalToRemoteAddress(DataPosition);


          if (stubdata.parameters[i] and (1 shl 29))=0 then
          begin
            Execbuffer.parameternr:=i;
            Execbuffer.length:=len;
            Execbuffer.data:=DataPosition;

            setlength(lastbuffers, length(lastBuffers)+1);
            lastbuffers[length(lastBuffers)-1]:=ExecBuffer;
          end;


          if (stubdata.parameters[i] and (1 shl 30))=0 then
            copymemory(pointer(dataPosition),pointer(values[i].value),len);

          dataposition:=align(DataPosition+len,16);

          inc(currentparam, processhandler.pointersize);
        end
        else
        begin

          if processhandler.is64Bit then
            pqword(currentparam)^:=values[i].value
          else
            pdword(currentparam)^:=values[i].value;

          inc(currentparam, processhandler.pointersize);
        end;
      end;
    end;

  end;


  ResetEvent(HasProcessedDataEventHandle);
  SetEvent(HasDataEventHandle);

  {$else}
  raise exception.create('Not yet implemented');
  {$endif}
end;

procedure TRemoteExecutor.growSharedMemorySize(newsize: integer; timeout: DWORD);
var
  newmemmap: THandle;
  newSharedMemory: pointer;

  oldSharedMemory: PRemoteExecutorSharedMemory;
  oldmemmap: THandle;
begin
  {$ifdef windows}
  if newsize>sharedMemorySize then
  begin
    oldSharedMemory:=sharedmemory;
    oldmemmap:=memmap;


    waitForProcessedDataEvent(timeout);


    newmemmap:=CreateFileMapping(INVALID_HANDLE_VALUE,nil,PAGE_READWRITE,0,newsize,nil);
    if (newmemmap=0) or (newmemmap=INVALID_HANDLE_VALUE) then raise exception.create('Remap: Failure creating remote executor filemapping');

    newsharedMemory:=MapViewOfFile(newmemmap,FILE_MAP_READ or FILE_MAP_WRITE,0,0,newsize);
    if newsharedMemory=nil then
      raise exception.create('Remap: Failure mapping memorymap into memory');

    if DuplicateHandle(GetCurrentProcess, newmemmap, processhandle, @remoteMemMapHandle, 0, false, DUPLICATE_SAME_ACCESS )=false then
      raise exception.create('Remap: Failure duplicating memmap handle');

    zeromemory(newSharedMemory, newsize);
    copymemory(newSharedMemory, sharedmemory, sharedmemorysize);


    sharedMemory^.Address:=remoteMemMapHandle;
    sharedMemory^.Command:=CMD_RELOADMEM;

    ResetEvent(HasProcessedDataEventHandle);
    setevent(HasDataEventHandle);

    waitForProcessedDataEvent(timeout);


    memmap:=newmemmap;
    sharedMemory:=newSharedMemory;
    sharedMemoryClientLocation:=sharedmemory^.ReturnValue;
    sharedmemorysize:=newsize;

    UnmapViewOfFile(oldsharedMemory);
    CloseHandle(oldmemmap);


  end;
  {$endif}
end;

constructor TRemoteExecutor.create;
var
  h: THandle;

  disableinfo: TDisableInfo;
  executorThreadID: dword;
  script: TStringlist=nil;
begin
  {$ifdef windows}
  sharedmemorysize:=5*8;
  memmap:=CreateFileMapping(INVALID_HANDLE_VALUE,nil,PAGE_READWRITE,0,sharedmemorysize,nil);
  if (memmap=0) or (memmap=INVALID_HANDLE_VALUE) then raise exception.create('Failure creating remote executor filemapping');

  sharedMemory:=MapViewOfFile(memmap,FILE_MAP_READ or FILE_MAP_WRITE,0,0,sharedmemorysize);
  if sharedmemory=nil then
    raise exception.create('Failure mapping memorymap into memory');

  zeromemory(sharedMemory, sharedmemorysize);


  HasDataEventHandle:=CreateEvent(nil,false,false,nil);
  HasProcessedDataEventHandle:=CreateEvent(nil,true,false,nil);

  if DuplicateHandle(GetCurrentProcess, HasDataEventHandle, processhandle, @(sharedmemory^.HasDataEventHandle), 0, false, DUPLICATE_SAME_ACCESS )=false then
    raise exception.create('Failure duplicating HasDataEventHandle');

  if  DuplicateHandle(GetCurrentProcess, HasProcessedDataEventHandle, processhandle, @(sharedmemory^.HasProcessedDataEventHandle), 0, false, DUPLICATE_SAME_ACCESS )=false then
    raise exception.create('Failure duplicating HasProcessedDataEventHandle');

  if  DuplicateHandle(GetCurrentProcess, MemMap, processhandle, @remoteMemMapHandle, 0, false, DUPLICATE_SAME_ACCESS )=false then
    raise exception.create('Failure duplicating HasProcessedDataEventHandle');


  disableinfo:=TDisableInfo.create;
  script:=tstringlist.create;
  try
    script.add('alloc(Executor,2048)');
    script.add('Executor:');
    if processhandler.is64Bit then
    begin
      script.add('sub rsp,18');
      script.add('mov rbp,rsp');
      script.add('mov [rbp],0');
      script.add('mov [rbp+8],rcx');

      script.add('sub rsp,30');
    end
    else
    begin
      script.add('mov ecx,[esp+4]');
      script.add('sub esp,c');
      script.add('mov ebp,esp');

      script.add('mov [ebp],0');
      script.add('mov [ebp+4],ecx');
    end;

    script.add('reinit:');
    script.add('cmp [rbp],0');
    script.add('je short getSharedMemory');


    if processhandler.is64Bit then
      script.add('mov rcx,[rbp]')
    else
      script.add('push [ebp]');

    script.add('call unmapviewoffile');

    if processhandler.is64Bit then
      script.add('mov rcx,[rbp+10]')
    else
      script.add('mov rcx,[rbp+8]');

    script.add('call CloseHandle');


    script.add('getSharedMemory:');
    if processhandler.is64Bit then
    begin
      script.add('mov rcx,[rbp+8]');
      script.add('mov rdx,6');
      script.add('mov r8,0');
      script.add('mov r9,0');
      script.add('mov [rsp+20],0');
    end
    else
    begin
      script.add('push 0');
      script.add('push 0');
      script.add('push 0');
      script.add('push 6');
      script.add('push [ebp+4]');
    end;
    script.add('call mapviewoffile');

    script.add('cmp rax,0');
    script.add('je end');


    script.add('mov [rbp],rax');
    script.add('mov [rax+20],rax');

    if processhandler.is64Bit then
      script.add('mov rcx,[rax+8]')
    else
      script.add('push [rax+8]');

    script.add('call SetEvent');
    script.add('cmp rax,0');
    script.add('je end');

    script.add('workloop:');


    if processhandler.is64Bit then
    begin
      script.add('mov rcx,[rbp+0]');
      script.add('mov rcx,[rcx]');
      script.add('mov rdx,FFFFFFFF');
    end
    else
    begin
      script.add('push ffffffff');
      script.add('mov eax,[ebp+0]');
      script.add('push [eax]');
    end;
    script.add('call WaitForSingleObject');

    script.add('cmp rax,0');
    script.add('jne end');


    script.add('mov rax,[rbp]');
    script.add('cmp [rax+10],0');
    script.add('jne notreinit');


    if processhandler.is64bit then
    begin
      script.add('mov rcx,[rbp+8]');
      script.add('mov [rbp+10],rcx');
    end
    else
    begin
      script.add('mov ecx,[ebp+4]');
      script.add('mov [ebp+8],ecx');
    end;

    script.add('mov rcx,[rax+18]');
    if processhandler.is64Bit then
      script.add('mov [rbp+8],rcx')
    else
      script.add('mov [ebp+4],ecx');

    script.add('jmp reinit');

    script.add('notreinit:');


    script.add('cmp [rax+10],1');
    script.add('jne end');


    script.add('lea rcx,[rax+28]');
    if processhandler.is64Bit=false then
      script.add('push ecx');

    script.add('call [rax+18]');


    script.add('mov rbx,[rbp]');
    script.add('mov [rbx+20],rax');

    if processhandler.is64Bit then
      script.add('mov rcx,[rbx+8]')
    else
      script.add('push [ebx+8]');

    script.add('call SetEvent');

    script.add('jmp workloop');
    script.add('end:');
    if processhandler.is64Bit then
    begin
      script.add('add rsp,48');
      script.add('ret');
    end
    else
      script.add('ret 4');


    if autoAssemble(script,false,true,false,false,disableinfo) then
    begin

      ExecutorThreadExecMemory:=disableinfo.allocs[0].address;
      ExecutorThreadHandle:=CreateRemoteThread(processhandle,nil,0,pointer(ExecutorThreadExecMemory), pointer(remoteMemMapHandle),0,executorThreadID);

      if (ExecutorThreadHandle=0) or (ExecutorThreadHandle=INVALID_HANDLE_VALUE) then
        raise exception.create('Failure creating executor thread');
    end
    else
      raise exception.create('Failure assembling remote executor');


  finally
    script.free;
    disableinfo.free;
  end;
  {$endif}
end;

destructor TRemoteExecutor.destroy;
begin
  {$ifdef windows}

  if (ExecutorThreadHandle<>0) and (ExecutorThreadHandle=INVALID_HANDLE_VALUE) then
    TerminateThread(ExecutorThreadHandle,$101);

  if (targetedProcessID=processid) then
  begin
    VirtualFreeEx(processhandle, pointer(ExecutorThreadExecMemory),0,MEM_RELEASE);

    if sharedMemory<>nil then
    begin

      if (sharedMemory^.HasProcessedDataEventHandle<>0) and (sharedMemory^.HasProcessedDataEventHandle<>INVALID_HANDLE_VALUE) then
      begin
        DuplicateHandle(processhandle, sharedMemory^.HasProcessedDataEventHandle,0,nil, 0, false, DUPLICATE_CLOSE_SOURCE);
        sharedMemory^.HasProcessedDataEventHandle:=0;
      end;

      if (sharedMemory^.HasDataEventHandle<>0) and (sharedMemory^.HasDataEventHandle<>INVALID_HANDLE_VALUE) then
      begin
        DuplicateHandle(processhandle, sharedMemory^.HasDataEventHandle,0,nil, 0, false, DUPLICATE_CLOSE_SOURCE);
        sharedMemory^.HasProcessedDataEventHandle:=0;
      end;
    end;

    if (remoteMemMapHandle<>0) and (remoteMemMapHandle<>INVALID_HANDLE_VALUE) then
      DuplicateHandle(processhandle, remoteMemMapHandle,0,nil, 0, false, DUPLICATE_CLOSE_SOURCE);

  end;

  if (HasProcessedDataEventHandle<>0) and (HasProcessedDataEventHandle<>INVALID_HANDLE_VALUE) then
    closeHandle(HasProcessedDataEventHandle);

  if (HasDataEventHandle<>0) and (HasDataEventHandle<>INVALID_HANDLE_VALUE) then
    closeHandle(HasDataEventHandle);

  if sharedMemory<>nil then
    UnmapViewOfFile(sharedMemory);

  closehandle(memmap);
  {$endif}
end;


function remoteexecutor_waitTillDoneAndGetResult(L: PLua_state): integer; cdecl;
var
  re: TRemoteExecutor;
  timeout: DWORD;
  buffers: array of TExecBuffer;

  r: qword;
  i: integer;
begin
  re:=luaclass_getClassObject(L);
  if lua_gettop(L)>0 then
    timeout:=lua_tointeger(L,1)
  else
    timeout:=INFINITE;

  setlength(buffers,0);
  try
    r:=re.waitTillDoneAndGetResult(timeout, buffers);

    lua_pushinteger(L,r);

    for i:=0 to length(buffers)-1 do
    begin
      lua_createtable(L,2,0);
      lua_pushstring(L,'Data');
      CreateByteTableFromPointer(L,pointer(buffers[i].data),buffers[i].length);
      lua_settable(L,-3);

      lua_pushstring(L,'Parameter');
      lua_pushinteger(L,buffers[i].parameternr);
      lua_settable(L,-3);
    end;

    result:=1+length(buffers);
  except
    on e:Exception do
    begin
      lua_pushnil(L);
      lua_pushstring(L,pchar(e.message));
      result:=2;
    end;
  end;

end;

function remoteexecutor_executeStub(L: PLua_state): integer; cdecl;
  function invalidStubData:integer;
  begin
    lua_pushnil(L);
    lua_pushstring(L,'Invalid stubdata');
    exit(2);
  end;

var
  re: TRemoteExecutor;
  stubdata: TStubdata;
  values: array of Tvalueinfo;
  timeout: dword;
  waittilldone: boolean;
  i,len: integer;

  intvalue: qword;
  floatvalue: single absolute intvalue;
  doublevalue: double absolute intvalue;

  widecharstrings: array of string;
  objectlist: array of pointer;
  obj: pointer;
begin
  re:=luaclass_getClassObject(L);
  result:=0;
  try
    if (lua_gettop(L)>=1) and (lua_istable(L,1)) then
    begin

      lua_pushstring(L,'StubAddress');
      lua_gettable(L,1);

      if lua_isnil(L,-1) then exit(invalidStubData);
      stubdata.address:=lua_tointeger(L,-1);

      lua_pop(L,1);

      lua_pushstring(L,'Parameters');
      lua_gettable(L,1);
      if not lua_istable(L,-1) then exit(invalidStubData);


      len:=lua_objlen(L,-1);
      setlength(stubdata.parameters, len);

      for i:=0 to len-1 do
      begin
        lua_pushinteger(L,i+1);
        lua_gettable(L,-2);
        stubdata.parameters[i]:=lua_tointeger(L,-1);
        lua_pop(L,1);
      end;
      lua_pop(L,1);

      if (lua_gettop(L)>=2) and (not lua_isnil(L,2)) then
      begin
        if lua_istable(L,2) then
        begin
          len:=lua_objlen(L,2);

          if len<>length(stubdata.parameters) then
          begin
            lua_pushnil(L);
            lua_pushstring(L,'Incorrect parameter count');
            exit(2);
          end;

          setlength(values, len);

          for i:=0 to len-1 do
          begin
            lua_pushinteger(L,i+1);
            lua_gettable(L,2);


            case stubdata.parameters[i] of
              0: values[i].value:=lua_tointeger(L,-1);
              1:
              begin
                floatvalue:=lua_tonumber(L,-1);
                values[i].value:=intvalue;
              end;

              2:
              begin
                doublevalue:=lua_tonumber(L,-1);
                values[i].value:=intvalue;
              end;

              3: values[i].value:=qword(lua.lua_tostring(L,-1));
              4:
              begin
                setlength(widecharstrings, length(widecharstrings)+1);
                widecharstrings[length(widecharstrings)-1]:=Lua_ToString(L,-1);
                values[i].value:=qword(@widecharstrings[length(widecharstrings)-1][1]);
              end;

              else
              begin
                if stubdata.parameters[i]<0 then
                begin
                  if lua_istable(L,-1) then
                  begin

                    len:=stubdata.parameters[i] and $1fffffff;

                    if len=0 then
                    begin

                      len:=lua_objlen(L,-1);
                    end;

                    getmem(obj, len);

                    readBytesFromTable(L,lua_gettop(L),obj,len);

                    values[i].value:=qword(obj);
                    values[i].bytesize:=len;

                    setlength(objectlist,length(objectlist)+1);
                    objectlist[length(objectlist)-1]:=obj;
                  end
                  else
                  begin
                    lua_pushnil(L);
                    lua_pushstring(L,pchar('Parameter '+inttostr(i+1)+' is supposed to be a table'));
                    exit(2);
                  end;
                end;
              end;

            end;

            lua_pop(L,1);
          end;
        end
        else
        begin
          lua_pushnil(L);
          lua_pushstring(L,'Invalid value field. Has to be a table');
          exit(2);
        end;
      end;

      if (lua_gettop(L)>=3) and (not lua_isnil(L,3)) then
        timeout:=lua_tointeger(L,3)
      else
        timeout:=INFINITE;

      if (lua_gettop(L)>=4) and (not lua_isnil(L,4)) then
        waittilldone:=not lua_toboolean(L,4)
      else
        waittilldone:=true;

      try
        re.executeStub(stubdata, values, timeout);
        if waittilldone then
        begin
          lua_pop(L,lua_gettop(L));
          lua_pushinteger(L, timeout);
          exit(remoteexecutor_waitTillDoneAndGetResult(L));
        end
        else
          exit(0);

      except
        on e:exception do
        begin
          lua_pushnil(L);
          lua_pushstring(L, pchar(e.Message));
          result:=2;
        end;
      end;
    end;

  finally
    for i:=0 to length(objectlist)-1 do
      freemem(objectlist[i]);
  end;
end;

function lua_createStubExecutor(L: PLua_state): integer; cdecl;
begin
  try
    luaclass_newClass(L, TRemoteExecutor.create);
    result:=1;
  except
    on e:exception do
    begin
      lua_pushnil(L);
      lua_pushstring(L, pchar(e.message));
      result:=2;
    end;
  end;

end;

procedure remoteexecutor_addMetaData(L: PLua_state; metatable: integer; userdata: integer );
begin
  object_addMetaData(L, metatable, userdata);
  luaclass_addClassFunctionToTable(L, metatable, userdata, 'executeStub', remoteexecutor_executeStub);
  luaclass_addClassFunctionToTable(L, metatable, userdata, 'waitTillDoneAndGetResult', remoteexecutor_waitTillDoneAndGetResult);

end;

procedure InitializeLuaRemoteExecutor;
begin
  {$ifdef windows}
  lua_register(LuaVM, 'createStubExecutor', lua_createStubExecutor);
  lua_register(LuaVM, 'createRemoteExecutor', lua_createStubExecutor);
  {$endif}
end;

initialization
  luaclass_register(TRemoteExecutor, remoteexecutor_addMetaData);

end.

