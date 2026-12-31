unit DissectCodeThread;

{$MODE Delphi}

interface

uses
  {$ifdef darwin}
  macport,
  {$endif}
  {$ifdef windows}
  windows,
  {$endif}
  LCLIntf,sysutils,syncobjs,Classes,disassembler, NewKernelHandler, math,
  MemoryQuery, CEFuncProc, maps, LastDisassembleData, commonTypeDefs, AvgLvlTree;


type
  TAddresslist=record
    pos: integer;
    maxsize: integer;
    a: PPtrUintArray;
    isstring: boolean;
    pointsto: ptruint;
    pointstostring: boolean;
  end;
  PAddresslist=^TAddresslist;


type tjumptype=(jtCall=0, jtUnconditional=1, jtConditional=2, jtMemory=3);

type tdissectarray= array of record
                      address: ptrUint;
                      jumptype: tjumptype;
                    end;

type tjumpdata = record
                   address:ptrUint;
                   codes: integer;
                   code: array[0..7] of ptrUint;

                   nrofextracodes: integer;
                   extracodes: array of ptrUint;
                 end;

type tjumparray=array of tjumpdata;


type TStringReference=class(tobject)
  address: ptrUint;
  s: string;
  references: array of ptrUint;
  isUnicode: boolean;
end;

type TDissectReference=class(tobject)
  address: ptruint;
  addressname: string;
  references: array of record
      address: ptruint;
      addressname: string;
    end;
end;

type TOnCallListEntry=procedure(address: ptruint);

type


  TDissectCodeThread = class(TThread)
  private

    calllist: TMap;
    unconditionaljumplist: TMap;
    conditionaljumplist: TMap;
    memorylist: TMap;

    cs: TCriticalSection;

    haswork: TEvent;
    ready: TEvent;

    canceled: boolean;

    oldAddressToNewAddressTree: TAvgLvlTree;

    usedModuleList: TStringList;

    function isstring(address: ptrUint; v: pqword=nil): boolean;
    function findaddress(list: TMap; address: ptrUint):PAddresslist;
    procedure clearList(list: Tmap);


    function OldAddressToNewAddressLookup(Tree: TAvgLvlTree; Data1, Data2: pointer): integer;
    procedure saveModuleListToStream(s: TStream);
    procedure loadModuleListFromStream(s: TStream);
    function convertOldAddressToNew(address: ptruint): ptruint;
    procedure cleanModuleListRelocator;

    procedure saveListToStream(list: TMap; s: TStream);
    procedure loadListFromStream(list: TMap; s: TStream);
  public
    percentagedone: dword;
    processid: dword;

    done: boolean;
    currentaddress:ptrUint;
    memoryregion: tmemoryregions;

    totalmemory: ptrUint;
    totalread: ptrUint;

    nrofunconditionaljumps: integer;
    nrofconditionaljumps: integer;
    nrofcalls: integer;
    nrofdata: integer;
    nrofstring: integer;
    maxoffset: integer;

    function FindOffset(s: string):ptrUint;
    function CheckAddress(address: ptrUint; var aresult: tdissectarray):boolean;
    procedure addReference(FromAddress, ToAddress: ptruint; reftype: tjumptype; isstring: boolean=false);
    procedure removeReference(FromAddress, ToAddress: ptruint);

    procedure addAddress(list: TMap; address: ptrUint; referencedBy: ptruint; couldbestring: boolean=false);
    procedure removeAddress(list: TMap; address: ptruint; referencedBy: ptruint);
    procedure clear;

    procedure dowork;

    procedure waitTillDone;
    procedure cancelScan;

    procedure saveTofile(filename: string);
    procedure loadFromFile(filename: string);


    procedure getstringlist(s: tstrings);
    procedure getCallList(s: TList);


    constructor create(suspended: boolean);
  protected
    procedure Execute; override;
  end;

var dissectcode: tdissectcodethread;


implementation

uses ProcessHandlerUnit, parsers, symbolhandler, symbolhandlerstructs, {$ifdef laztrunk}AVL_Tree{$else}laz_avl_Tree{$endif};

resourcestring
  rsInvalidDissectCodeFile = 'Invalid dissect code file';
  rsTDissectCodeThreadgetCallListCalledWithANonEmptyList = 'TDissectCodeThread.getCallList called with a non empty list';


procedure TDissectCodeThread.saveModuleListToStream(s: TStream);
var
  i: integer;
begin


  s.WriteDWord(usedModuleList.Count);
  for i:=0 to usedModuleList.count-1 do
  begin
    s.WriteQWord(ptruint(usedModuleList.Objects[i]));
    s.WriteAnsiString(usedModuleList[i]);
  end;
end;


type
  TAddressToNewAddressEntry=record
    baseaddress: qword;
    size: dword;
    relocatedTo: qword;
  end;
  PAddressToNewAddressEntry=^TAddressToNewAddressEntry;


function TDissectCodeThread.OldAddressToNewAddressLookup(Tree: TAvgLvlTree; Data1, Data2: pointer): integer;
var d1,d2: PAddressToNewAddressEntry;
begin
  d1:=data1;
  d2:=data2;

  if inrangeq(d1.baseaddress,d2.baseaddress,d2.baseaddress+d2.size) or
     inrangeq(d2.baseaddress,d1.baseaddress,d1.baseaddress+d1.size) then exit(0);

  if d1.baseaddress<d2.baseaddress then exit(-1) else exit(1);
end;

procedure TDissectCodeThread.cleanModuleListRelocator;
var n: TAVLTreeNode;
  enum: TAVLTreeNodeEnumerator;
begin
  enum:=oldAddressToNewAddressTree.GetEnumerator;

  while enum.MoveNext do
  begin
    n:=enum.Current;
    if n<>nil then
      freemem(n.data);
  end;

  freeandnil(enum);
  freeandnil(oldAddressToNewAddressTree);
end;

procedure  TDissectCodeThread.loadModuleListFromStream(s: TStream);
var
  i: integer;
  list: TList;
  nr: dword;

  baseaddress: qword;
  modulename: string;

  data: PAddressToNewAddressEntry;
  mi: TModuleInfo;

begin
  oldAddressToNewAddressTree:=TAvgLvlTree.CreateObjectCompare(OldAddressToNewAddressLookup);

  nr:=s.ReadDWord;

  for i:=0 to nr-1 do
  begin
    baseaddress:=s.ReadQWord;
    modulename:=s.ReadAnsiString;

    if symhandler.getmodulebyname(modulename, mi) then
    begin
      getmem(data, sizeof(TAddressToNewAddressEntry));
      data.baseaddress:=baseaddress;
      data.size:=mi.basesize;
      data.relocatedTo:=mi.baseaddress;
      oldAddressToNewAddressTree.Add(data);
    end;
  end;
end;

function TDissectCodeThread.ConvertOldAddressToNew(address: ptruint): ptruint;
var
  searcher: TAddressToNewAddressEntry;
  n: TAvlTreeNode;
begin
  result:=address;
  if oldAddressToNewAddressTree<>nil then
  begin
    searcher.size:=4;
    searcher.baseaddress:=address;
    n:=oldAddressToNewAddressTree.Find(@searcher);
    if n<>nil then
      result:=PAddressToNewAddressEntry(n.Data)^.relocatedTo+(address-PAddressToNewAddressEntry(n.Data)^.baseaddress);
  end;
end;

procedure TDissectCodeThread.saveListToStream(list: TMap; s: TStream);
var mi: TMapIterator;
  id: ptruint;
  al: PAddresslist;
  count: dword;

  i: integer;
begin
  mi:=TMapIterator.Create(list);
  try
    count:=0;
    mi.First;
    while not mi.EOM do
    begin
      inc(count);

      mi.Next;
    end;

    s.WriteDWord(count);

    mi.First;
    while not mi.EOM do
    begin
      mi.GetID(id);
      mi.GetData(al);

      s.WriteQWord(id);
      s.WriteDWord(ifthen(al.isstring, 1, 0));
      s.WriteDWord(al.pos);


      for i:=0 to al.pos-1 do
        s.writeQword(al.a[i]);

      mi.Next;
    end;

  finally
    mi.free;
  end;
end;

procedure TDissectCodeThread.saveTofile(filename: string);
var fs: Tfilestream;
begin
  fs:=tfilestream.create(filename, fmCreate);

  try
    fs.WriteDWord($ce00dc02);
    saveModuleListToStream(fs);
    saveListToStream(calllist, fs);
    saveListToStream(unconditionaljumplist, fs);
    saveListToStream(conditionaljumplist, fs);
    saveListToStream(memorylist, fs);
  finally
    fs.free;
  end;
end;

procedure TDissectCodeThread.loadListFromStream(list: TMap; s: TStream);
var
  count: dword;
  i,j: integer;
  id: ptruint;

  pos: integer;

  al: PAddresslist;
begin
  clearList(list);

  count:=s.ReadDWord;
  for i:=0 to count-1 do
  begin
    getmem(al, sizeof(TAddresslist));

    id:=ConvertOldAddressToNew(s.ReadQword);
    al.isstring:=s.ReadDword=1;
    al.maxsize:=s.ReadDWord;
    al.pos:=al.maxsize;

    if al.isstring then
      inc(nrofstring);


    if al.pos>0 then
    begin
      getmem(al.a, al.pos*sizeof(PtrUInt));
      for j:=0 to al.pos-1 do
        al.a[j]:=ConvertOldAddressToNew(s.ReadQWord);

      list.Add(id, al);
    end;
  end;
end;

procedure TDissectCodeThread.loadFromFile(filename: string);
var
  fs: Tfilestream;
  version: dword;
begin
  fs:=tfilestream.create(filename, fmOpenRead);

  clear;
  nrofstring:=0;
  nrofconditionaljumps:=0;
  nrofunconditionaljumps:=0;
  nrofcalls:=0;


  try
    version:=fs.ReadDWord;
    if version<$ce00dc01 then
      raise exception.create(rsInvalidDissectCodeFile);

    if version>=$ce00dc02 then
      loadModuleListFromStream(fs);

    loadListFromStream(calllist, fs);
    nrofcalls:=calllist.Count;

    loadListFromStream(unconditionaljumplist, fs);
    nrofunconditionaljumps:=unconditionaljumplist.Count;

    loadListFromStream(conditionaljumplist, fs);
    nrofconditionaljumps:=conditionaljumplist.count;

    nrofstring:=0;
    loadListFromStream(memorylist, fs);
    nrofdata:=memorylist.Count;

    cleanModuleListRelocator;

    symhandler.getModuleList(usedmodulelist);
  finally
    fs.free;
  end;


end;

procedure TDissectCodeThread.cancelScan;
begin
  canceled:=true;
  waitTillDone;
  canceled:=false;
end;

procedure TDissectCodeThread.waitTillDone;
begin
  while done=false do
    ready.WaitFor(INFINITE);
end;

procedure TDissectCodeThread.dowork;
begin


  done:=false;
  haswork.SetEvent;
end;

procedure TDissectCodeThread.clearList(list: Tmap);
var mi: TMapIterator;
  al: PAddresslist;
begin
  cs.enter;
  mi:=TMapIterator.Create(list);
  mi.First;
  while not mi.EOM do
  begin
    mi.GetData(al);
    if al<>nil then
    begin
      if al.a<>nil then
        freememandnil(al.a);

      freememandnil(al);
    end;
    mi.Next;
  end;

  list.Clear;
  cs.leave;
end;

procedure TDissectCodeThread.clear;
begin
  usedModuleList.clear;
  clearList(calllist);
  clearList(unconditionaljumplist);
  clearList(conditionaljumplist);
  clearList(memorylist);

  totalmemory:=0;
  totalread:=0;

  nrofunconditionaljumps:=0;
  nrofconditionaljumps:=0;
  nrofcalls:=0;
  nrofdata:=0;
  nrofstring:=0;
  maxoffset:=0;

end;

function TDissectCodeThread.findaddress(list: TMap; address:ptrUint):PAddresslist;


begin
  cs.enter;
  try
    if list.GetData(address, result) =false then
      result:=nil;
  finally
    cs.leave;
  end;

end;

function TDissectCodeThread.CheckAddress(address: ptrUint; var aresult: tdissectarray):boolean;
var i,j: integer;
    totalsize: integer;

    unclist, condlist, clist, mlist: PAddresslist;
begin
  totalsize:=0;

  cs.Enter;
  try
    unclist:=findaddress(unconditionaljumplist, address);
    if unclist<>nil then
      inc(totalsize, unclist.pos);

    condlist:=findaddress(conditionaljumplist, address);
    if condlist<>nil then
      inc(totalsize, condlist.pos);

    clist:=findaddress(calllist, address);
    if clist<>nil then
      inc(totalsize, clist.pos);

    mlist:=findaddress(memorylist, address);
    if mlist<>nil then
      inc(totalsize, mlist.pos);

    if totalsize>0 then
    begin

      setlength(aresult,totalsize);
      j:=0;
      if condlist<>nil then
      begin
        for i:=0 to condlist.pos-1 do
        begin
          aresult[j].address:=condlist.a[i];
          aresult[j].jumptype:=jtConditional;
          inc(j);
        end;

      end;

      if unclist<>nil then
      begin
        for i:=0 to unclist.pos-1 do
        begin
          aresult[j].address:=unclist.a[i];
          aresult[j].jumptype:=jtUnconditional;
          inc(j);
        end;

      end;

      if clist<>nil then
      begin
        for i:=0 to clist.pos-1 do
        begin
          aresult[j].address:=clist.a[i];
          aresult[j].jumptype:=jtCall;
          inc(j);
        end;
      end;

      if mlist<>nil then
      begin
        for i:=0 to mlist.pos-1 do
        begin
          aresult[j].address:=mlist.a[i];
          aresult[j].jumptype:=jtMemory;
          inc(j);
        end;
      end;


      result:=true;
    end
    else result:=false;

  finally
    cs.leave;
  end;

end;


procedure addaddresstostringlist(al: PAddresslist; address: ptrUint; s: tstrings);
var o: TStringReference;
begin
  o:=TStringReference.create;
  o.address:=address;
  setlength(o.references, al.pos);
  CopyMemory(@o.references[0], al.a, al.pos*sizeof(ptrUint));

  s.AddObject(IntToHex(address,8), o);
end;


procedure TDissectCodeThread.getCallList(s: TList);
var
  mi: TMapIterator;
  al: PAddresslist;
  address: ptruint;


  t: TDissectReference;
  i: integer;
begin
  if s.Count>0 then
    raise exception.create(rsTDissectCodeThreadgetCallListCalledWithANonEmptyList);

  cs.enter;
  mi:=TMapIterator.Create(calllist);
  try
    while not mi.EOM do
    begin
      mi.GetData(al);
      mi.GetID(address);

      t:=TDissectReference.Create;
      t.address:=address;
      t.addressname:='';
      setlength(t.references, al.pos);
      for i:=0 to al.pos-1 do
      begin
        t.references[i].address:=al.a[i];
        t.references[i].addressname:='';
      end;

      s.Add(t);
      mi.next;
    end;
  finally
    cs.leave;
  end;

  mi.free;

end;

procedure TDissectCodeThread.getstringlist(s: tstrings);
var mi: TMapIterator;
    al: PAddresslist;
    address: ptruint;
begin
  s.clear;

  cs.enter;
  mi:=TMapIterator.Create(memorylist);

  mi.first;
  try
    while not mi.EOM do
    begin
      mi.GetData(al);
      if al.isstring then
      begin
        mi.GetID(address);
        addaddresstostringlist(al, address, s);
      end;
      mi.Next;
    end;

  finally
    cs.leave;
  end;

  mi.free;
end;

procedure TDissectCodeThread.addReference(FromAddress, ToAddress: ptruint; reftype: tjumptype; isstring: boolean=false);
begin
  case reftype of
    jtCall: addAddress(calllist, toaddress, fromaddress, isstring);
    jtUnconditional: addAddress(unconditionaljumplist, toaddress, fromaddress, isstring);
    jtConditional: addAddress(conditionaljumplist, toaddress, fromaddress, isstring);
    jtMemory: addAddress(memorylist, toaddress, fromaddress, isstring);
  end;
end;

procedure TDissectCodeThread.removeReference(FromAddress, ToAddress: ptruint);
begin

  removeAddress(calllist, ToAddress, FromAddress);
  removeAddress(unconditionaljumplist, ToAddress, FromAddress);
  removeAddress(conditionaljumplist, ToAddress, FromAddress);
  removeAddress(memorylist, ToAddress, FromAddress);
end;

procedure TDissectCodeThread.removeAddress(list: TMap; address: ptruint; referencedBy: ptruint);
var al: PAddresslist;
    i,j: integer;
begin
  cs.Enter;
  try
    if list.GetData(address, al) then
    begin

      for i:=0 to al.pos-1 do
      begin
        if al.a[i]=referencedBy then
        begin

          for j:=i to al.pos-2 do
            al.a[j]:=al.a[j+1];


          dec(al.pos);

          if al.pos<=0 then
            list.Delete(address);

          exit;
        end;
      end;
    end;

  finally
    cs.leave;
  end;
end;


procedure TDissectCodeThread.addAddress(list: TMap; address: ptrUint; referencedBy: ptruint; couldbestring: boolean=false);
var
  al: PAddresslist;
  v: qword;
begin

  cs.enter;
  try
    if list.GetData(address, al)=false then
    begin

      getmem(al, sizeof(TAddresslist));
      ZeroMemory(al, sizeof(TAddresslist));
      if couldbestring then
      begin
        v:=0;
        al.isstring:=isString(address, @v);

        if (al.isstring=false) and (v<>0) then
        begin
          if isAddress(v) then
          begin
            al.pointsto:=v;
            al.pointstostring:=isString(v,nil);
          end;
        end;
      end;


      al.maxsize:=2;
      getmem(al.a, 2*sizeof(pointer));

      list.Add(address, al);
    end;

    if (couldbestring) and (al.isstring=false) and (al.pointstostring) then
      addAddress(list, al.pointsto,referencedby,couldbestring);


    if al.pos>=al.maxsize then
    begin
      ReallocMem(al.a, al.maxsize*2*sizeof(pointer));
      al.maxsize:=al.maxsize*2;
    end;

    al.a[al.pos]:=referencedby;
    inc(al.pos);

    if couldbestring and al.isstring then inc(nrofstring);

  finally
    cs.leave;
  end;

end;

function TDissectCodeThread.isstring(address: ptrUint; v: pqword=nil): boolean;
var
  p: qword;
  tempbuf: array [0..7] of byte absolute p;
  x: ptruint;
  i: integer;
begin
  result:=false;
  if readprocessmemory(processhandle, pointer(address), @tempbuf[0], 8, x) then
  begin

    result:=true;
    for i:=0 to 4 do
    begin
      if not (tempbuf[i] in [32..127]) then
      begin
        result:=false;
        break;
      end;
    end;

    if result then exit;


    i:=0;
    result:=true;
    while i<8 do
    begin
      if not ((tempbuf[i] in [32..127]) and (tempbuf[i+1]=0)) then
      begin
        result:=false;
        break;
      end;
      inc(i,2);
    end;

    if v<>nil then
    begin
      if processhandler.is64Bit then
        p:=p and $ffffffff;

      v^:=p;
    end;
  end;


end;


function TDissectCodeThread.FindOffset(s: string):ptrUint;


var
  i: integer;
  first: integer;
  o: string;
begin
  result:=0;
  first:=0;
  for i:=1 to length(s) do
  begin
    if first=0 then
    begin
      if s[i] in ['0'..'9','A'..'F','a'..'f'] then
        first:=i;
    end else
    begin
      if not (s[i] in ['0'..'9','A'..'F','a'..'f']) then
      begin
        o:=copy(s, first, i-first);

        result:=StrToQWordEx('$'+o);


        if result>=$10000 then result:=0;
        if isAddress(result) then result:=0;

        first:=0;
      end;
    end;
  end;

end;


procedure TDissectCodeThread.Execute;
var
  i,j: integer;
  d: TDisassembler;
  currentAddress: ptrUint;
  oldaddress: ptrUint;
  x: string;
  s: string;
  tempaddress, tempaddress2: ptrUint;

  value: ptruint;

  a, b, o,special: string;

  br: ptruint;


begin
  usedmodulelist.clear;


  d:=TDisassembler.Create;
  try
    d.showsymbols:=false;
    d.showmodules:=false;
    d.showsections:=false;
    d.aggressivealignment:=true;

    while not terminated do
    begin

      if haswork.WaitFor(INFINITE)=wrSignaled then
      begin

        symhandler.getModuleList(usedmodulelist);

        ready.ResetEvent;

        totalmemory:=0;
        for i:=0 to length(memoryregion)-1 do
          inc(totalmemory,memoryregion[i].MemorySize);

        totalread:=0;
        for i:=0 to length(memoryregion)-1 do
        begin
          currentAddress:=memoryregion[i].BaseAddress;


          while (not canceled) and (currentaddress<memoryregion[i].BaseAddress+memoryregion[i].MemorySize) do
          begin
            oldaddress:=currentaddress;
            s:=d.disassemble(currentaddress, x);
            inc(totalread,currentaddress-oldaddress);
            percentagedone:=(totalread * 100) div totalmemory;


            splitDisassembledString(s, false, a,b,o,special);
            if hasAddress(o,tempaddress) then
            begin


              tempaddress2:=0;


              if readprocessmemory(processhandle, pointer(tempaddress), @tempaddress2, processhandler.pointersize, br) then
              begin
                if ((tempaddress2 and $ffff)=$25ff) then
                begin
                  value:=0;
                  if readprocessmemory(processhandle,pointer(tempaddress+2),@value,4,br) then
                  begin
                    if processhandler.is64bit then
                      value:=tempaddress2+6+value;

                    if readprocessmemory(processhandle,pointer(value),@value,processhandler.Pointersize,br) then
                      tempaddress:=value;
                  end;


                end
                else
                begin

                  if (d.LastDisassembleData.isjump or d.LastDisassembleData.isret) and (d.LastDisassembleData.modrmValueType=dvtAddress) then
                    tempaddress:=tempaddress2;
                end;

              end;


              case o[1] of
                'c' :
                begin
                  if (o[2]='a') and (o[3]='l') then
                  begin
                    addAddress(calllist, tempaddress, oldaddress);
                    inc(nrofcalls);
                  end;
                end;

                'j' :
                begin


                  if o[2]='m' then
                  begin

                    addAddress(unconditionaljumplist, tempaddress,oldaddress);
                    inc(nrofunconditionaljumps);
                  end
                  else
                  begin

                    addAddress(conditionaljumplist, tempaddress,oldaddress);
                    inc(nrofconditionaljumps);
                  end;
                end;

                else
                begin

                  addAddress(memorylist, tempaddress, oldaddress, true);
                  inc(nrofdata);
                end;

              end;

            end else
            begin

              j:=pos('[',o);
              if j>0 then
              begin


              end;
            end;
          end;
        end;
      end;

      done:=true;
      ready.SetEvent;
    end;


  finally

    d.free;
  end;
end;

constructor TDissectCodeThread.create(suspended: boolean);
begin
  done:=true;
  calllist:=TMap.Create(ituPtrSize, sizeof(PAddresslist) );
  unconditionaljumplist:=TMap.Create(ituPtrSize, sizeof(PAddresslist) );
  conditionaljumplist:=TMap.Create(ituPtrSize, sizeof(PAddresslist) );
  memorylist:=TMap.Create(ituPtrSize, sizeof(PAddresslist) );
  cs:=TCriticalSection.Create;

  haswork:=TEvent.Create(nil, false, false, '');
  ready:=TEvent.create(nil, false, true, '');
  usedmodulelist:=tstringlist.create;

  inherited create(suspended);

end;

end.

