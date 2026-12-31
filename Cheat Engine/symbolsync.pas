unit symbolsync;

{$mode ObjFPC}{$H+}


interface

uses
  Classes, SysUtils,
  {$ifdef windows}
  jwawindows, windows,
  {$endif}
  {$ifdef darwin}
  macport,macportdefines,
  {$endif}
  XMLRead, XMLWrite, DOM, NewKernelHandler;

function SyncSymbolsNow(retrieveOnly: boolean=false):boolean;

procedure EnableSymbolSyncThread;
procedure DisableSymbolSyncThread;

implementation

uses LazFileUtils, ProcessHandlerUnit, FileUtil, Globals, mainunit2,
  symbolhandler, symbolhandlerstructs, SymbolListHandler, ProcessList,
  maps, syncobjs, forms;

type
  TSymbolSyncThread=class(TThread)
  private
    canceled: TEvent;
  protected
    procedure TerminatedSet; override;
    procedure Execute; override;
  public
    constructor Create(CreateSuspended: Boolean; const StackSize: SizeUInt=DefaultStackSize);
  end;

var
  lastsync: longint;
  symbolSyncThread: TSymbolSyncThread;

constructor TSymbolSyncThread.Create(CreateSuspended: Boolean; const StackSize: SizeUInt=DefaultStackSize);
begin
  canceled:=TEvent.Create(nil,false,false,'');
  inherited create(CreateSuspended, stacksize);
end;

procedure TSymbolSyncThread.Execute;
begin
  try
    {$ifdef THREADNAMESUPPORT}
    SetThreadDebugName(GetCurrentThreadId, 'Symbol synchronize thread');
    {$endif}
    Priority:=tpIdle;
    while not terminated do
    begin
      if symsync_Interval=0 then
        symsync_Interval:=1;

      if canceled.WaitFor(symsync_Interval*1000)=wrSignaled then break;
      if (lastsync=0) or (processid=0) then continue;

      if SyncSymbols then
      begin
        if symhandler<>nil then
          SyncSymbolsNow(false);
      end;
    end;
  except
    on e: exception do
      if assigned(application.OnException) then
        application.OnException(self, e);
  end;
end;

procedure TSymbolSyncThread.TerminatedSet;
begin
  inherited terminatedset;
  canceled.SetEvent;
end;

procedure EnableSymbolSyncThread;
begin
  DisableSymbolSyncThread;
  symbolSyncThread:=TSymbolSyncThread.create(false);
end;

procedure DisableSymbolSyncThread;
begin
  if symbolSyncThread<>nil then
    freeandnil(symbolSyncThread);
end;

function SyncSymbolsFromNode(n: TDOMNode; HasBeenUpdatedSinceLastSync: boolean): boolean;


var
  userdefinedSymbols: TUserdefinedSymbolsList;
  symbollists: TSymbolListHandlerArray;

  s,s2: TDOMNode;
  nname, nuniquename, naddress, ndonotsave, nis64bit, nsize, nmodulename: TDOMNode;
  i,j: integer;

  nsl: TDOMNode;

  symbolname, modulename: string;
  a: ptruint;
  size: integer;
  is64bit: boolean;
  news: TUserdefinedsymbol;

  address: ptruint;

  newsl: TSymbolListHandler;
  e,e2: TDOMElement;
begin
  result:=false;
  userdefinedSymbols:=[];


    for i:=0 to n.ChildNodes.Count-1 do
    begin
      s:=n.ChildNodes[i];
      if s.NodeName='symbol' then
      begin
        nname:=s.Attributes.GetNamedItem('name');
        naddress:=s.Attributes.GetNamedItem('address');
        ndonotsave:=s.Attributes.GetNamedItem('donotsave');
        nsize:=s.Attributes.GetNamedItem('size');

        if (nname=nil) or (naddress=nil) then continue;


        news.symbolname:=nname.NodeValue;
        news.addressstring:=naddress.NodeValue;

        try
          news.address:=StrToInt64(naddress.NodeValue);
        except
          continue;
        end;
        news.donotsave:=false;
        news.allocsize:=0;
        news.processid:=0;
        news.addressstring:=inttohex(news.address,1);

        if ndonotsave<>nil then
          news.donotsave:=ndonotsave.NodeValue='1';

        if nsize<>nil then
        begin
          try
            news.allocsize:=StrToInt(nsize.NodeValue);
            news.processid:=processid;
          except
          end;
        end;

        setlength(userdefinedSymbols,length(userdefinedSymbols)+1);
        userdefinedSymbols[length(userdefinedSymbols)-1]:=news;
      end
      else
      if s.NodeName='symbollist' then
      begin
        nname:=s.Attributes.GetNamedItem('name');
        nuniquename:=s.Attributes.GetNamedItem('uniquename');

        if (nname=nil) or (nuniquename=nil) then continue;

        newsl:=TSymbolListHandler.create(nname.NodeValue, nuniquename.NodeValue);

        if s is TDOMElement then
          newsl.loadFromXML(TDOMElement(s));


        setlength(symbollists,length(symbollists)+1);
        symbollists[length(symbollists)-1]:=newsl;
      end;
    end;


    if HasBeenUpdatedSinceLastSync then
      result:=symhandler.SyncSymbols(userdefinedSymbols, symbollists, symsync_DontDeleteSymbolsWhenSynchronizing, true)
    else
      result:=symhandler.SyncSymbols(userdefinedSymbols, symbollists, true, false);


  if result then
  begin


    while n.ChildNodes.Count>0 do
      n.ChildNodes[0].Free;


    for i:=0 to length(userdefinedsymbols)-1 do
    begin
      e:=TDOMElement(n.AppendChild(n.OwnerDocument.CreateElement('symbol')));


      e.AttribStrings['name']:=userdefinedsymbols[i].symbolname;
      e.AttribStrings['address']:=userdefinedsymbols[i].address.ToString;
      if userdefinedsymbols[i].doNotSave then
        e.AttribStrings['donotsave']:='1';

      if userdefinedsymbols[i].allocsize<>0 then
        e.AttribStrings['size']:=userdefinedsymbols[i].allocsize.ToString;
    end;

    for i:=0 to length(symbollists)-1 do
    begin
      e:=TDOMElement(n.AppendChild(n.OwnerDocument.CreateElement('symbollist')));
      e.AttribStrings['name']:=symbollists[i].name;
      e.AttribStrings['uniquename']:=symbollists[i].internalname;

      symbollists[i].saveToXML(e);
    end;
  end;


  for i:=0 to length(symbollists)-1 do
    symbollists[i].Free;
end;

function SyncSymbolsNow(retrieveOnly: boolean=false):boolean;
var
  symbolpath: string;
  symbolfilepath: string;

  fs: TFilestream=nil;
  trycount: integer;

  d: TXMLDocument=nil;
  n,symbolsyncnode, processnode: TDomElement;
  usedtempdir: string;

  HasBeenUpdatedSinceLastSync: boolean;


  pname: string;
  t: string;
  mi: TMapIterator;

  i: integer;
  nodelist: TDOMNodeList;
  pidattrib: TDOMNode;
  pidstring: string;

  nameattrib: TDOMNode;
  namestring: string;
  pid: qword;
  deleteEntry: boolean;

  symfileage: longint;

  updated: boolean;
  madeChanges: boolean=false;
  s: string;
  sa: TStringArray;
begin

  if (length(trim(tempdiralternative))>2) and dontusetempdir then
    usedtempdir:=trim(tempdiralternative)
  else
    usedtempdir:=GetTempDir;

  symbolpath:=usedtempdir+strCheatEngine+' Symbols'+pathdelim;
  ForceDirectory(symbolpath);

  trycount:=0;

  symbolfilepath:=symbolpath+'cesymbols.xml';
  while trycount<10 do
  begin
    try
      {$ifdef unix}
      fs:=TFileStream.Create(symbolfilepath+'.lock', fmOpenRead);
      try
        pid:=fs.ReadDWord;

        if (pid<>GetCurrentProcessId) and pidexists(pid) then raise EFilerError.create('Another process has a lock on the symbolfile. Waiting');
      finally
        fs.free;
      end;
      {$endif}

      fs:=TFileStream.Create(symbolfilepath+'.lock', fmCreate, fmShareExclusive);
      fs.WriteDword(GetCurrentProcessId);
      break;
    except

      sleep(10+random(100));
      inc(trycount);
    end;
  end;

  if trycount>=10 then
  begin
    outputdebugstring('symbolsync acquire lock failed');
    exit(false);
  end;

  HasBeenUpdatedSinceLastSync:=false;

  d:=nil;
  try
    symfileage:=FileAge(symbolfilepath);
    XMLRead.ReadXMLFile(d,symbolfilepath);
    HasBeenUpdatedSinceLastSync:=(lastsync<>0) and (symfileage<>-1) and (symfileage>lastsync);
  except
    DeleteFileUTF8(symbolfilepath);

    d:=TXMLDocument.Create;
    symbolsyncnode:=TDOMElement(d.CreateElement('symbolsync'));
    d.AppendChild(symbolsyncnode);
  end;

  if retrieveonly then
  begin
    HasBeenUpdatedSinceLastSync:=true;

    if symsync_ClearSymbolListWhenOpeningADifferentProcess then
      symhandler.DeleteAllUserdefinedSymbols;
  end;


  try


    pidlookup_init;


    updated:=false;
    symbolsyncnode:=TDomElement(d.FindNode('symbolsync'));
    if symbolsyncnode<>nil then
      nodelist:=symbolsyncnode.ChildNodes
    else
      nodelist:=nil;

    i:=0;
    if nodelist<>nil then
    begin

      while i<nodelist.Count do
      begin

        pidattrib:=nodelist[i].Attributes.GetNamedItem('pid');
        nameattrib:=nodelist[i].Attributes.GetNamedItem('name');
        if (pidattrib<>nil) and (nameattrib<>nil) then
        begin
          pidstring:=pidattrib.NodeValue;
          namestring:=nameattrib.NodeValue;
          if pidstring<>'' then
          begin
            pid:=pidstring.ToInt64;
            deleteEntry:=true;

            if namestring=getpidname(pid) then deleteEntry:=false;

            if deleteEntry then
            begin
              nodelist[i].Free;
              madeChanges:=true;
              continue;
            end
            else
            begin
              if pid=processid then
              begin
                if SyncSymbolsFromNode(nodelist[i], HasBeenUpdatedSinceLastSync) then
                  madeChanges:=true;
                updated:=true;
              end;
            end;
          end;


        end;
        inc(i);
      end;
    end;

    if not updated then
    begin

      pid:=processid;

      t:=getpidname(pid);
      if t<>'' then
      begin
        processnode:=TDOMElement(symbolsyncnode.AppendChild(d.CreateElement('process')));
        processnode.AttribStrings['pid']:=processid.ToString;
        processnode.AttribStrings['name']:=t;

        if SyncSymbolsFromNode(processnode, false) then
          madeChanges:=true;
      end;
    end;

    if (not retrieveonly) and madeChanges then
    begin
      try
        WriteXMLFile(d,symbolfilepath);
      except
        on e: exception do
        begin
          outputdebugstring('symbolsync failed write:'+e.message);
          exit;
        end;
      end;
    end;

    lastsync:=FileAge(symbolfilepath);


  finally
    fs.Size:=0;
    fs.free;

    DeleteFile(pchar(symbolfilepath+'.lock'));


    if d<>nil then
      freeandnil(d);

  end;

  if madeChanges then
    symhandler.refreshGUI;
end;

finalization
  if symbolSyncThread<>nil then
    freeandnil(symbolSyncThread);

end.

