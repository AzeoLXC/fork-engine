unit PointerscanWorker;


{$mode delphi}

interface

{$ifdef darwin}
uses
  macport, Classes, SysUtils, syncobjs, PointerscanStructures, ProcessHandlerUnit, pointervaluelist,
  pointeraddresslist, NewKernelHandler, zstream, zstreamext, macportdefines, SyncObjs2, math;
{$endif}

{$ifdef windows}
uses
  windows, Classes, SysUtils, syncobjs, PointerscanStructures, ProcessHandlerUnit, pointervaluelist,
  pointeraddresslist, NewKernelHandler, zstream, zstreamext;
{$endif}

type
  TPointerscanWorker = class (tthread)
  private


    pointersize: integer;
    fOnException: TNotifyEvent;

    temppathqueue: TPathQueueElement;


    procedure rscan(valuetofind:ptrUint; level: valSint);
    procedure StorePath(level: valSint; moduleid: integer; offset: ptruint);
    function DoRescan(level: valSint; moduleid: integer; offset: ptruint): boolean;
  protected
    fhasresults: boolean;
    results: tstream;
    procedure initialize; virtual; abstract;
    procedure flushresults; virtual; abstract;
    procedure flushifneeded; virtual;
  public
    pointerlisthandler: TReversePointerListHandler;
    {$ifdef windows}
    pathqueuesemaphore: THandle;
    {$else}
    pathqueuesemaphore: TSemaphore;
    {$endif}
    pathqueuelength: ^integer;
    pathqueueCS: TCriticalSection;
    pathqueue: PMainPathQueue;

    OutOfDiskSpace: ^boolean;

    mustEndWithSpecificOffset: boolean;
    mustEndWithSpecificOffsetMaxDeviation: dword;
    mustendwithoffsetlist: array of dword;

    useHeapData: boolean;
    useOnlyHeapData: boolean;

    onlyOneStaticInPath: boolean;


    valuetofind: ptrUint;
    maxlevel: integer;
    structsize: integer;

    startlevel: integer;
    alligned: boolean;
    staticonly: boolean;
    noLoop: boolean;

    LimitToMaxOffsetsPerNode: boolean;
    MaxOffsetsPerNode: integer;


    isFlushing: boolean;
    timespentwriting: qword;
    currentwritestart: qword;


    isdone: boolean;
    hasTerminated: boolean;

    stop: boolean;


    tempresults: array of dword;
    valuelist: array of ptruint;


    currentaddress: pointer;
    currentlevel: integer;
    LookingForMin: ptrUint;
    LookingForMax: ptrUint;


    haserror: boolean;
    errorstring: string;

    pathsEvaluated: qword;
    pointersfound: qword;

    NegativeOffsets: boolean;
    compressedptr: boolean;
    MaxBitCountModuleIndex: dword;
    MaxBitCountModuleOffset: dword;
    MaxBitCountLevel: dword;
    MaxBitCountOffset: dword;

    MaskModuleIndex: dword;
    MaskLevel: dword;
    MaskOffset: dword;

    compressedEntry: pbytearray;
    compressedEntrySize: integer;

    mustendwithoffsetlistlength: integer;


    instantrescan: boolean;
    instantrescanlistcount: integer;
    instantrescanlist: array of TPointerListHandler;
    instantrescanaddress: array of ptruint;

    savestate: boolean;
    overflowqueuewriter:TQueueWriterMethod;

    function HasResultsPending: boolean;

    procedure SaveStateAndTerminate;

    procedure execute; override;
    constructor create(suspended: boolean);
    destructor destroy; override;

    property OnException: TNotifyEvent read fOnException write fOnException;
  end;

  TFlushResultsEvent=function(size: integer; m: TMemoryStream): boolean of object;
  TPointerscanWorkerNetwork=class(TPointerscanWorker)
  private
    fFlushSize: integer;
    fOnFlushResults: TFlushResultsEvent;
    resultscs: TCompressionstreamWithPositionSupport;
    resultsms: TMemorystream;
    procedure setFlushSize(size: integer);
  protected
    procedure initialize; override;
    procedure flushresults; override;
    procedure flushIfNeeded; override;
  public
    destructor destroy; override;

    property OnFlushResults: TFlushResultsEvent read fOnFlushResults write fOnFlushResults;
    property FlushSize: integer read fFlushSize write setFlushSize;
  end;

  TPointerscanWorkerLocal=class(TPointerscanWorker)
  private
    ffilename: string;
    resultsfile: tfilestream;
    resultsms: TMemorystream;
  protected
    procedure initialize; override;
    procedure flushresults; override;
  public
    constructor create(suspended: boolean; filename: string);
    destructor destroy; override;

    property filename: string read ffilename;
  end;

implementation

uses {$ifdef windows}frmMemoryAllocHandlerUnit,{$endif} pointerscancontroller;


procedure TPointerscanWorkerNetwork.initialize;
begin


  resultsms:=tmemorystream.create;
  resultscs:=TCompressionstreamWithPositionSupport.create(cldefault, resultsms);

  results:=resultscs;
end;

procedure TPointerscanWorkerNetwork.setFlushSize(size: integer);
begin
  fflushsize:=max(4096, min(size, 15*1024*1024));


end;

procedure TPointerscanWorkerNetwork.flushIfNeeded;
begin

  if (resultscs.Position>fflushsize) or (resultsms.position>fflushsize) then
    flushresults;
end;

procedure TPointerscanWorkerNetwork.flushresults;
var size: integer;
begin
  if not haserror then
  begin
    currentwritestart:=gettickcount64;
    isFlushing:=true;


    size:=resultscs.Position;

    resultscs.free;
    resultsms.position:=0;

    if assigned(fOnFlushResults) then
    begin
      while fOnFlushResults(size, resultsms)=false do
      begin
        if terminated then break;
        sleep(10+random(500));
      end;
    end;

    resultsms.position:=0;
    resultscs:=TCompressionstreamWithPositionSupport.create(cldefault, resultsms);

    results:=resultscs;

    isFlushing:=false;
    inc(timespentwriting, gettickcount64-currentwritestart);

    fHasResults:=false;
  end;
end;

destructor TPointerscanWorkerNetwork.destroy;
begin
  if resultscs<>nil then
    resultscs.free;

  if resultsms<>nil then
    resultsms.free;

  inherited destroy;
end;


procedure TPointerscanWorkerLocal.initialize;
begin
  resultsms:=tmemorystream.Create;
  resultsms.SetSize(16*1024*1024);

  results:=resultsms;


  if fileexists(filename) then
  begin

    resultsfile:=tfilestream.Create(filename,fmOpenWrite or fmShareDenyNone);
    resultsfile.Seek(0, soEnd);
  end
  else
  begin

    resultsfile:= tfilestream.Create(filename,fmcreate);
    resultsfile.free;
    resultsfile:= tfilestream.Create(filename,fmOpenWrite or fmShareDenyNone);
  end;
end;

procedure TPointerscanWorkerLocal.flushresults;
begin
  if not haserror then
  begin
    currentwritestart:=gettickcount64;
    isFlushing:=true;

    resultsfile.WriteBuffer(resultsms.Memory^,resultsms.Position);
    results.Seek(0,sofrombeginning);

    isFlushing:=false;
    inc(timespentwriting, gettickcount64-currentwritestart);
  end;
end;

constructor TPointerscanWorkerLocal.create(suspended: boolean; filename: string);
begin
  self.ffilename:=filename;

  inherited create(suspended);
end;

destructor TPointerscanWorkerLocal.destroy;
begin
  if resultsfile<>nil then
    freeandnil(resultsfile);

  if resultsms<>nil then
    resultsms.free;

  inherited destroy;
end;

procedure TPointerscanWorker.SaveStateAndTerminate;
begin
  savestate:=true;
  Terminate;
end;

function TPointerscanWorker.HasResultsPending: boolean;
begin
  result:=fHasResults;
end;

constructor TPointerscanWorker.create(suspended:boolean);
begin
  isdone:=true;

  pointersize:=processhandler.pointersize;

  inherited create(suspended);
end;

destructor TPointerscanWorker.destroy;
begin
  if compressedEntry<>nil then
    FreeMemAndNil(compressedEntry);

  inherited destroy;
end;


procedure TPointerscanWorker.execute;
var
  wr: dword;
  i: integer;
begin

  self.NameThreadForDebugging('Worker thread');
  try
    try
      Initialize;

      if mustEndWithSpecificOffsetMaxDeviation=0 then
        compressedEntrySize:=MaxBitCountModuleOffset+MaxBitCountModuleIndex+MaxBitCountLevel+MaxBitCountOffset*(maxlevel-mustendwithoffsetlistlength)
      else
        compressedEntrySize:=MaxBitCountModuleOffset+MaxBitCountModuleIndex+MaxBitCountLevel+MaxBitCountOffset*maxlevel;

      compressedEntrySize:=(compressedEntrySize+7) div 8;

      getmem(compressedEntry, compressedEntrySize+4);

      MaskModuleIndex:=0;
      for i:=1 to MaxBitCountModuleIndex do
        MaskModuleIndex:=(MaskModuleIndex shl 1) or 1;

      MaskLevel:=0;
      for i:=1 to MaxBitCountLevel do
        MaskLevel:=(MaskLevel shl 1) or 1;

      MaskOffset:=0;
      for i:=1 to MaxBitCountOffset do
        MaskOffset:=(MaskOffset shl 1) or 1;


      while (not terminated) do
      begin
        {$ifdef windows}
        wr:=WaitForSingleObject(pathqueueSemaphore, 500);
        if wr=WAIT_OBJECT_0 then
        {$else}
        if pathqueueSemaphore.TryAcquire(500) then
        {$endif}
        begin
          if stop or terminated then
          begin
            {$ifdef windows}
            ReleaseSemaphore(pathqueueSemaphore, 1, nil);
            {$else}
            pathqueueSemaphore.Release;
            {$endif}
            exit;
          end;


          if outofdiskspace^ then
          begin
            {$ifdef windows}
            ReleaseSemaphore(pathqueueSemaphore, 1, nil);
            {$else}
            pathqueueSemaphore.Release;
            {$endif}

            sleep(2000);
            continue;
          end;


          pathqueueCS.Enter;
          if pathqueuelength^>0 then
          begin
            dec(pathqueuelength^);
            i:=pathqueuelength^;


            valuetofind:=pathqueue[i].valuetofind;
            startlevel:=pathqueue[i].startlevel;

            CopyMemory(@tempresults[0], @pathqueue[i].tempresults[0], maxlevel*sizeof(dword));
            if noLoop then
              CopyMemory(@valuelist[0], @pathqueue[i].valuelist[0], maxlevel*sizeof(ptruint));
          end;

          isdone:=false;
          pathqueueCS.Leave;


          try
            rscan(valuetofind,startlevel);
          finally
            isdone:=true;
          end;
        end;

        if stop or terminated then exit;
      end;

    except
      on e: exception do
      begin
        OutputDebugString('ScanWorker has error');
        haserror:=true;
        errorstring:='ReverseScanWorker:'+e.message;


        if assigned(fOnException) then
          fOnException(self);

        terminate;
      end;
    end;
  finally
    isdone:=true;
    hasTerminated:=true;

    flushresults;

    OutputDebugString('Scanworker is done');
  end;

end;


function TPointerscanWorker.DoRescan(level: valSint; moduleid: integer; offset: ptruint): boolean;
var
  i,j: integer;
  a: ptruint;

begin
  result:=false;
  for i:=0 to instantrescanlistcount-1 do
  begin
    a:=instantrescanlist[i].getAddressFromModuleIndexPlusOffset(moduleid, offset);

    for j:=level downto 0 do
    begin
      a:=instantrescanlist[i].getPointer(a);
      if a=0 then exit;
      a:=a+tempresults[j];
    end;

    if a<>instantrescanaddress[i] then exit;
  end;

  result:=true;
end;

procedure TPointerscanWorker.StorePath(level: valSint; moduleid: integer; offset: ptruint);

var
  i: integer;

  bd8, bm8: dword;

  bit: integer;
  endlevel: integer;
begin
  if instantrescan and (not DoRescan(level, moduleid, offset)) then exit;


  inc(pointersfound);


  if compressedptr then
  begin


    if (mustEndWithSpecificOffsetMaxDeviation=0) and (level<(mustendwithoffsetlistlength-1)) then exit;


    bit:=0;

    pqword(compressedEntry)^:=offset;
    bit:=bit+MaxBitCountModuleOffset;

    bd8:=bit shr 3;
    pdword(@compressedEntry[bd8])^:=moduleid;
    bit:=bit+MaxBitCountModuleIndex;


    bd8:=bit shr 3;
    bm8:=bit and $7;

    if mustEndWithSpecificOffsetMaxDeviation=0 then
      pdword(@compressedEntry[bd8])^:=pdword(@compressedEntry[bd8])^ and (not (MaskLevel shl bm8)) or ((1+(level-mustendwithoffsetlistlength)) shl bm8)
    else
      pdword(@compressedEntry[bd8])^:=pdword(@compressedEntry[bd8])^ and (not (MaskLevel shl bm8)) or ((1+(level)) shl bm8);

    bit:=bit+MaxBitCountLevel;


    if mustEndWithSpecificOffsetMaxDeviation=0 then
      endlevel:=mustendwithoffsetlistlength
    else
      endlevel:=0;

    for i:=endlevel to level do
    begin
      bd8:=bit shr 3;
      bm8:=bit and $7;

      if alligned then
        pdword(@compressedEntry[bd8])^:=pdword(@compressedEntry[bd8])^ and (not (MaskOffset shl bm8)) or ((tempresults[i] shr 2) shl bm8)
      else
        pdword(@compressedEntry[bd8])^:=pdword(@compressedEntry[bd8])^ and (not (MaskOffset shl bm8)) or ((tempresults[i]) shl bm8);

      bit:=bit+MaxBitCountOffset;
    end;

    results.WriteBuffer(compressedEntry^, compressedEntrySize);

  end
  else
  begin
    results.WriteDword(moduleid);
    results.WriteQword(offset);

    i:=level+1;
    results.WriteDword(i);
    results.WriteBuffer(tempresults[0], maxlevel*sizeof(tempresults[0]) );
  end;

  fhasresults:=true;
  flushIfNeeded;
end;

procedure TPointerscanWorker.flushifneeded;
begin

  if results.position>15*1024*1024 then
    flushresults;
end;


procedure TPointerscanWorker.rscan(valuetofind:ptrUint; level: valSint);


var p: ^byte;
    pd: ^dword absolute p;
    pq: ^qword absolute p;


    i,j: valSint;
    addedToQueue: boolean;


    ExactOffset: boolean;
    {$ifdef windows}
    mae: TMemoryAllocEvent;
    {$endif}

    ev: ptruint;
  startvalue: ptrUint;
  stopvalue: ptrUint;
  plist: PPointerlist;

  nostatic: TStaticData;
  DontGoDeeper: boolean;
  DifferentOffsetsInThisNode: integer;
  locked: boolean;

begin
  if (level>=maxlevel) or (terminated and (savestate=false)) then
    exit;


  currentlevel:=level;
  DifferentOffsetsInThisNode:=0;


  exactOffset:=mustEndWithSpecificOffset and (length(mustendwithoffsetlist)-1>=level);

  if exactOffset then
  begin
    ev:=valuetofind-mustendwithoffsetlist[level];

    startvalue:=ev-mustEndWithSpecificOffsetMaxDeviation;
    stopvalue:=ev+mustEndWithSpecificOffsetMaxDeviation;
    if stopvalue>valuetofind then
      stopvalue:=valuetofind;
  end
  else
  begin
    startvalue:=valuetofind-structsize;
    stopvalue:=valuetofind;
    if NegativeOffsets then inc(stopvalue, structsize);

    if startvalue>stopvalue then startvalue:=0;

    {$ifdef windows}
    if useheapdata then
    begin
      mae:=frmMemoryAllocHandler.FindAddress(@frmMemoryAllocHandler.HeapBaselevel, valuetofind);
      if mae<>nil then
      begin
        exactoffset:=true;
        startvalue:=mae.BaseAddress;
        stopvalue:=startvalue;
      end
      else
       if useOnlyHeapData then
         exit;
    end;
    {$endif}
  end;


  if noLoop then
  begin

    for i:=0 to level-1 do
      if valuelist[i]=valuetofind then
      begin
        exit;
      end;


    valuelist[level]:=valuetofind;
  end;


  LookingForMin:=startvalue;
  LookingForMax:=stopvalue;

  dontGoDeeper:=false;
  plist:=nil;
  while stopvalue>=startvalue do
  begin
    if plist=nil then
      plist:=pointerlisthandler.findPointerValue(startvalue, stopvalue);

    if plist<>nil then
    begin


      tempresults[level]:=valuetofind-stopvalue;


      for j:=0 to plist.pos-1 do
      begin
        {$ifdef benchmarkps}
        inc(pathsevaluated);
        {$endif}


        if (plist.list[j].staticdata=nil) then
        begin
          if (not dontGoDeeper) then
          begin


            if (level+1) < maxlevel then
            begin
              addedToQueue:=false;

              if (not terminated) and (not outofdiskspace^) then
              begin

                if (
                    (level+3<maxlevel) and
                    (
                       ((pathqueuelength^<MAXQUEUESIZE - (MAXQUEUESIZE div 3))) or
                       ((level<=2) and (pathqueuelength^<MAXQUEUESIZE - (MAXQUEUESIZE div 8))) or
                       ((level<=1) and (pathqueuelength^<MAXQUEUESIZE - (MAXQUEUESIZE div 16))) or
                       ((level=0) and (pathqueuelength^<MAXQUEUESIZE - 1))
                    )
                   )
                or
                   (pathqueuelength^=0)
                then
                begin
                  if (not Terminated) or savestate then
                  begin

                    locked:=pathqueueCS.tryEnter;
                    if not locked and (level<=2) then locked:=pathqueueCS.tryEnter;
                    if not locked and (level<=1) then
                    begin

                      sleep(0);
                      locked:=pathqueueCS.tryEnter;
                      if not locked then
                      begin

                        sleep(0);
                        locked:=pathqueueCS.tryEnter;
                      end;
                    end;

                    if not locked and (level=0) then
                    begin

                      pathqueueCS.Enter;
                      locked:=true;
                    end;


                    if locked then
                    begin
                      if pathqueuelength^<MAXQUEUESIZE-1 then
                      begin


                        CopyMemory(@pathqueue[pathqueuelength^].tempresults[0], @tempresults[0], maxlevel*sizeof(dword));
                        if noLoop then
                          CopyMemory(@pathqueue[pathqueuelength^].valuelist[0], @valuelist[0], maxlevel*sizeof(ptruint));

                        pathqueue[pathqueuelength^].startlevel:=level+1;
                        pathqueue[pathqueuelength^].valuetofind:=plist.list[j].address;

                        inc(pathqueuelength^);
                        {$ifdef windows}
                        ReleaseSemaphore(pathqueueSemaphore, 1, nil);
                        {$else}
                        pathqueueSemaphore.Release;
                        {$endif}

                        addedToQueue:=true;
                      end;
                      pathqueueCS.Leave;
                    end;
                  end
                  else
                    exit;
                end;


                if not addedToQueue then
                begin

                  rscan(plist.list[j].address,level+1);


                end;

              end
              else
              begin


                if outofdiskspace^ or savestate then
                begin

                  temppathqueue.startlevel:=level+1;
                  temppathqueue.valuetofind:=plist.list[j].address;

                  if length(temppathqueue.tempresults)<length(tempresults) then
                    setlength(temppathqueue.tempresults, length(tempresults));

                  CopyMemory(@temppathqueue.tempresults[0], @tempresults[0], maxlevel*sizeof(dword));

                  if length(temppathqueue.valuelist)<length(valuelist) then
                     setlength(temppathqueue.valuelist, length(valuelist));

                  CopyMemory(@temppathqueue.valuelist[0], @valuelist[0], maxlevel*sizeof(PtrUInt));

                  overflowqueuewriter(self, temppathqueue);
                end
                else
                  exit;


              end;

              if (not staticonly) then
              begin
                nostatic.moduleindex:=$FFFFFFFF;
                nostatic.offset:=plist.list[j].address;
                StorePath(level,-1, plist.list[j].address);
              end;

            end
            else
            begin

              if (not staticonly) then
              begin
                nostatic.moduleindex:=$FFFFFFFF;
                nostatic.offset:=plist.list[j].address;
                StorePath(level, -1, plist.list[j].address);
              end;
            end

          end;
        end
        else
        begin

          StorePath(level, plist.list[j].staticdata.moduleindex, plist.list[j].staticdata.offset);

          if onlyOneStaticInPath then DontGoDeeper:=true;
        end;
      end;


      if LimitToMaxOffsetsPerNode then
      begin
        if level>0 then
          inc(DifferentOffsetsInThisNode);

        if (DifferentOffsetsInThisNode>=maxOffsetsPerNode) then
          exit;
      end;


      plist:=plist.previous;
      if plist<>nil then
        stopvalue:=plist.pointervalue
      else
        exit;

    end else
    begin
      {$ifdef benchmarkps}
      inc(pathsevaluated);
      {$endif}
      exit;
    end;

  end;
end;

end.

