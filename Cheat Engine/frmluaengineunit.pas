unit frmLuaEngineUnit;

{$mode delphi}

interface

uses
  {$ifdef darwin}
  macport, LCLIntf, LCLProc, Unix, registry, xmlreg,
  {$endif}
  {$ifdef windows}
  windows,
  {$endif}
  Classes, SysUtils, FileUtil, LResources, Forms, Controls, Graphics,
  Dialogs, StdCtrls, Menus, ExtCtrls, SynMemo, SynCompletion, SynEdit, lua,
  lauxlib, lualib, LuaSyntax, luahandler, CEFuncProc, sqldb, strutils,
  InterfaceBase, ComCtrls, SynGutterBase, SynEditMarks, PopupNotifier, ActnList,
  SynEditHighlighter, AvgLvlTree, math, LazFileUtils, Types, LCLType,
  pluginexports, SynEditKeyCmds, betterControls;

type


  TfrmLuaEngine = class(TForm)
    btnExecute: TButton;
    FindDialog1: TFindDialog;
    GroupBox1: TGroupBox;
    leImageList: TImageList;
    miDebug: TMenuItem;
    miFind: TMenuItem;
    miRedo: TMenuItem;
    MenuItem15: TMenuItem;
    N1: TMenuItem;
    miAutoComplete: TMenuItem;
    miSaveCurrentScriptAs: TMenuItem;
    miShowScriptInOutput: TMenuItem;
    miResizeOutput: TMenuItem;
    miSetBreakpoint: TMenuItem;
    miRun: TMenuItem;
    miSingleStep: TMenuItem;
    scLuaCompleter: TSynCompletion;
    ToolButton1: TToolButton;
    tbStopDebug: TToolButton;
    tShowHint: TIdleTimer;
    ilLuaDebug: TImageList;
    ilSyneditDebug: TImageList;
    MainMenu1: TMainMenu;
    miUndo: TMenuItem;
    MenuItem11: TMenuItem;
    MenuItem4: TMenuItem;
    MenuItem5: TMenuItem;
    miFindReplace: TMenuItem;
    miView: TMenuItem;
    cbShowOnPrint: TMenuItem;
    miCut: TMenuItem;
    miCopy: TMenuItem;
    miPaste: TMenuItem;
    mOutput: TMemo;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    MenuItem3: TMenuItem;
    mScript: TSynEdit;
    OpenDialog1: TOpenDialog;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    pmEditor: TPopupMenu;
    dlgReplace: TReplaceDialog;
    SaveDialog1: TSaveDialog;
    Splitter1: TSplitter;
    tbDebug: TToolBar;
    tbRun: TToolButton;
    tbSingleStep: TToolButton;
    procedure btnExecuteClick(Sender: TObject);
    procedure cbShowOnPrintClick(Sender: TObject);
    procedure dlgReplaceFind(Sender: TObject);
    procedure dlgReplaceReplace(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure miUndoClick(Sender: TObject);
    procedure MenuItem11Click(Sender: TObject);
    procedure miFindClick(Sender: TObject);
    procedure miRedoClick(Sender: TObject);
    procedure MenuItem15Click(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure MenuItem5Click(Sender: TObject);
    procedure miFindReplaceClick(Sender: TObject);
    procedure miCutClick(Sender: TObject);
    procedure miCopyClick(Sender: TObject);
    procedure miPasteClick(Sender: TObject);
    procedure miResizeOutputClick(Sender: TObject);
    procedure miSaveCurrentScriptAsClick(Sender: TObject);
    procedure miSetBreakpointClick(Sender: TObject);
    procedure miShowScriptInOutputClick(Sender: TObject);
    procedure mScriptChange(Sender: TObject);
    procedure mScriptGutterClick(Sender: TObject; X, Y, Line: integer;
      mark: TSynEditMark);
    procedure mScriptKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState
      );
    procedure mScriptKeyPress(Sender: TObject; var Key: char);
    procedure mScriptMouseEnter(Sender: TObject);
    procedure mScriptMouseLeave(Sender: TObject);
    procedure mScriptMouseLink(Sender: TObject; X, Y: Integer;
      var AllowMouseLink: Boolean);
    procedure mScriptMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure mScriptShowHint(Sender: TObject; HintInfo: PHintInfo);
    procedure Panel2Resize(Sender: TObject);
    procedure scLuaCompleterCodeCompletion(var Value: string;
      SourceValue: string; var SourceStart, SourceEnd: TPoint;
      KeyChar: TUTF8Char; Shift: TShiftState);
    procedure scLuaCompleterExecute(Sender: TObject);
    procedure scLuaCompleterKeyCompletePrefix(Sender: TObject);
    procedure scLuaCompleterPositionChanged(Sender: TObject);
    procedure scLuaCompleterSearchPosition(var APosition: integer);
    procedure SQLConnector1AfterConnect(Sender: TObject);
    procedure tbRunClick(Sender: TObject);
    procedure tbSingleStepClick(Sender: TObject);
    procedure tbStopDebugClick(Sender: TObject);
    procedure tShowHintTimer(Sender: TObject);
  private

    CompleterInvokedByDot: boolean;
    loadedFormPosition: boolean;
    hintwindow:THintWindow;
    continuemethod: integer;
    AutoCompleteStartLine: string;
    adjustedsize: boolean;
    procedure ContinueAutoComplete;
    procedure ContinueAutoComplete2(Sender: TObject);
  public

    synhighlighter: TSynLuaSyn;
    procedure reloadHighlighterSettings;
  end;

procedure ReloadAllLuaEngineHighlighters;

var
  frmLuaEngine: TfrmLuaEngine;

implementation


uses LuaClass, SynPluginMultiCaret, SynEditTypes, globals, DPIHelper, frmSyntaxHighlighterEditor,
  frmautoinjectunit, mainunit2, TypInfo;

resourcestring
  rsError = 'Script Error';
  rsLEErrorInLine = 'Error in line ';
  rsLEUndefinedError = 'Undefined error';
  rsLEOnlyOneScriptCanBeDebuggedAtATimeEtc = 'Only one script can be debugged at a time. Continue executing this script without the debugger?';
  rsLEUserClickedStop = 'User clicked stop';
  rsLuaEngine = 'Lua Engine';

var
  LuaDebugForm: TfrmLuaEngine;
  LuaDebugSingleStepping: boolean;
  LuaDebugInfo: Plua_Debug;
  LuaDebugVariables: TStringToStringTree;
  LuaDebugSource: pointer;

procedure ReloadAllLuaEngineHighlighters;
var
  i: integer;
  f: TCustomForm;
  lef: TfrmLuaEngine absolute f;
begin
  for i:=0 to screen.FormCount-1 do
  begin
    f:=screen.Forms[i];
    if f is TfrmLuaEngine then
      lef.reloadHighlighterSettings;
  end;

end;

procedure TfrmLuaEngine.Panel2Resize(Sender: TObject);
begin
  btnexecute.Height:=panel2.clientheight-(2*btnexecute.top);
end;

procedure TfrmLuaEngine.ContinueAutoComplete;
var p,p2: tpoint;
begin

  p:=mscript.RowColumnToPixels(point(mscript.CaretX,mscript.CaretY+1));
  p2:=mscript.ClientToScreen(point(0,0));
  scLuaCompleter.Execute('.',p2+p);
end;

procedure TfrmLuaEngine.ContinueAutoComplete2(sender: TObject);
begin
  ContinueAutoComplete;
  ttimer(sender).enabled:=false;
  ttimer(sender).free;
end;

procedure TfrmLuaEngine.scLuaCompleterCodeCompletion(var Value: string;
  SourceValue: string; var SourceStart, SourceEnd: TPoint; KeyChar: TUTF8Char;
  Shift: TShiftState);
var t: TTimer;
begin
  if keychar='.' then
  begin
    value:=value+'.';


    t:=TTimer.Create(self);
    t.interval:=1;
    t.OnTimer:=ContinueAutoComplete2;
    t.enabled:=true;
  end
  else
  if keychar='(' then
  begin

    SourceEnd.x:=SourceStart.x+length(value);
    value:=value+'(';


  end
  else
  if keychar='=' then
  begin
    SourceEnd.x:=SourceStart.x+length(value);
    value:=value+'=';
  end;


end;

function ParseStringForPath(s: string; var extra: string): string;
var
  identchars: TSynIdentChars;
  identchars2: TSynIdentChars;
  i: integer;
  start,stop: integer;

  r: string;
begin
  identchars:=['.','a'..'z','A'..'Z','0'..'9','_','[',']'];

  extra:='';
  if s='' then exit('');

  r:='';
  for i:=length(s) downto 1 do
    if s[i] in identchars then
      r:=s[i]+r
    else
      break;

  i:=RPos('.',r);
  if i=0 then
  begin
    extra:=r;
    exit('_G');
  end;

  extra:=copy(r,i+1);
  exit(copy(r,1,i-1));

end;

procedure TfrmLuaEngine.scLuaCompleterExecute(Sender: TObject);
var
  s,s2,extra: string;
  w: tpoint;
  i,j,si: integer;
  start: integer;

  identchars: TSynIdentChars;
  identchars2: TSynIdentChars;

  properties: Tstringlist;
  methods: Tstringlist;

  temp: TStringlist;
  L: Plua_State;

  o: TObject;
  c: TComponent absolute o;

  f: boolean;

  pp: pproplist;
begin

  scLuaCompleter.ItemList.Clear;

  L:=luavm;


  s:=mscript.LineText;
  if CompleterInvokedByDot then
  begin
    Insert('.',s,mscript.CaretX);
    s:=copy(s,1,mscript.CaretX);
  end
  else
    s:=copy(s,1,mscript.CaretX-1);

  CompleterInvokedByDot:=false;


  s:=ParseStringForPath(s,extra);


  try
    if luaL_loadstring(L,pchar('return '+s))=0 then
    begin
      try
        if lua.lua_pcall(L, 0,1,0)=0 then
        begin


          properties:=tstringlist.create;
          properties.CaseSensitive:=false;


          methods:=tstringlist.create;
          methods.CaseSensitive:=false;

          case lua_type(L, -1) of


            LUA_TUSERDATA:
            begin
              o:=lua_ToCEUserData(L, -1);

              if lua_getmetatable(L,-1)<>0 then
              begin
                i:=lua_gettop(L);
                lua_pushnil(L);
                while lua_next(L,i)<>0 do
                begin
                  s:=Lua_ToString(L,-2);

                  if (s<>'') and (s[1]<>'_') then
                  begin
                    if lua_type(L, -1)=LUA_TFUNCTION then
                    begin
                      j:=methods.IndexOf(s);
                      if j<>-1 then
                      begin

                        if s[1] in ['a'..'z'] then
                          methods[j]:=s;
                        end
                        else
                          methods.add(s);
                    end
                    else
                    begin
                      j:=properties.IndexOf(s);
                      if j<>-1 then
                      begin

                        if s[1] in ['A'..'Z'] then
                          properties[j]:=s;
                      end
                      else
                        properties.add(s);

                    end;

                  end;

                  lua_pop(L,1);
                end;
              end;


              lua_pop(L,1);

              if o is tcomponent then
                for i:=0 to c.ComponentCount-1 do
                begin
                  if c.Components[i].Name<>'' then
                    properties.Add(c.Components[i].Name);
                end;

              pp:=nil;
              i:=GetPropList(c, pp);
              if i>0 then
                for j:=0 to i-1 do
                  properties.Add(pp^[j].Name);

              if pp<>nil then
                freememandnil(pp);

            end;

            LUA_TTABLE:
            begin
              i:=lua_gettop(L);
              lua_pushnil(L);

              properties.Duplicates:=dupIgnore;
              properties.Sorted:=true;

              while lua_next(L,i)<>0 do
              begin
                if lua_type(L,-2)=LUA_TSTRING then
                begin
                  s:=Lua_ToString(L,-2);
                  if length(s)>1 then
                  begin
                    if lua_isfunction(L,-1) then
                    begin
                      if lua_iscfunction(L,-1) then
                      begin
                        s2:=s;
                        s2[1]:=lowercase(s2[1]);
                        if s2[1]<>s[1] then
                        begin

                          lua_pushstring(L,s2);
                          lua_gettable(L,i);
                          if lua_isnil(L,-1)=false then
                            s[1]:=lowercase(s[1]);

                          lua_pop(L,1);
                        end;
                      end;
                    end;

                    properties.Add(s);
                  end;
                end;

                lua_pop(L,1);
              end;
            end;

            else
            begin
              outputdebugstring(pchar('unknown lua type: '+inttostr(lua_type(L, -1))));
            end;

          end;

          methods.Sort;
          properties.Sort;

          scLuaCompleter.ItemList.Assign(properties);
          scLuaCompleter.ItemList.AddStrings(methods);


          methods.free;
          properties.free;

          lua_pop(L,1);
        end
      finally;
        i:=lua_gettop(L);
        lua_pop(L,i);
      end;
    end;

    scLuaCompleter.CurrentString:=extra;
  except


  end;
end;

procedure TfrmLuaEngine.scLuaCompleterKeyCompletePrefix(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.scLuaCompleterPositionChanged(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.scLuaCompleterSearchPosition(var APosition: integer);
var
  s,s2: string;
  i,p: integer;
  start: integer;
begin


  s:=uppercase(scLuaCompleter.CurrentString);

  if scLuaCompleter.ItemList.count=0 then
    exit;


  if s='' then exit;

  if s[1]='.' then
    s:=uppercase(copy(s,2,length(s)))
  else
    s:=uppercase(s);


  for i:=0 to scLuaCompleter.ItemList.count-1 do
  begin
    s2:=uppercase(scLuaCompleter.ItemList[i]);

    p:=pos(s,s2);
    if p=1 then
    begin
      scLuaCompleter.Position:=i-1;

      APosition:=i;
      exit;
    end;
  end;

  aposition:=-1;
end;

procedure TfrmLuaEngine.SQLConnector1AfterConnect(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.tbRunClick(Sender: TObject);
begin
  if tbdebug.visible and tbrun.enabled and tbrun.visible then
  begin
    continuemethod:=1;
    tbDebug.enabled:=false;
    tbRun.enabled:=false;
    tbSingleStep.enabled:=false;
    tbStopDebug.enabled:=false;
  end
  else
  begin
    if btnExecute.enabled then
      btnExecute.click;
  end;
end;

procedure TfrmLuaEngine.tbSingleStepClick(Sender: TObject);
begin
  if tbdebug.visible and tbSingleStep.Enabled and tbSingleStep.Visible then
  begin
    continuemethod:=2;
    tbDebug.enabled:=false;
    tbRun.enabled:=false;
    tbSingleStep.enabled:=false;
    tbStopDebug.enabled:=false;
  end;
end;

procedure TfrmLuaEngine.tbStopDebugClick(Sender: TObject);
begin
  if tbdebug.visible and tbStopDebug.Enabled and tbStopDebug.Visible then
  begin
    continuemethod:=3;
    tbDebug.enabled:=false;
    tbRun.enabled:=false;
    tbSingleStep.enabled:=false;
    tbStopDebug.enabled:=false;
  end;
end;


function findToken(s: string; var start: integer):string;
var i: integer;
begin
  result:='';
  for i:=start to length(s) do
  begin

    if (i<length(s)) and (s[i] in ['a'..'z','A'..'Z','0'..'9','_']) then
      continue
    else
    begin
      if i=length(s) then
        result:=copy(s, start, i-start+1)
      else
        result:=copy(s, start, i-start);

      start:=i;
      break;
    end;
  end;
end;

function getObject(s: string): boolean;
var
  index: integer;
  token: string;
  nextArray: boolean;

  name: pchar;

  i: integer;
begin
  result:=false;


  index:=1;
  nextArray:=false;
  token:=findToken(s, index);

  i:=1;
  repeat
    name:=lua_getlocal(Luavm, LuaDebugInfo, i);
    if name<>nil then
    begin
      if (name=token) then
      begin
        if lua_isnil(Luavm,-1) then
        begin
          lua_pop(LuaVM,1);
          inc(i);
          continue;
        end;

        result:=true;
        break;
      end
      else
      begin
        lua_pop(LuaVM, 1);
        inc(i);
      end;
    end;
  until name=nil;


  if result=false then
  begin

    lua_getglobal(luavm, pchar(token));
    if lua_isnil(LuaVM,-1) then
      lua_pop(luavm, 1)
    else
      result:=true;
  end;

  if not result then exit;


  while index<length(s) do
  begin
    if s[index]='[' then
    begin

      lua_pop(luavm,1);
      result:=false;
      exit;
    end;

    if s[index]='.' then
      inc(index);

    token:=findToken(s,index);


    i:=lua_gettop(Luavm);
    lua_pushstring(luavm, token);
    lua_gettable(luavm, i);

    if lua_isnil(Luavm,-1) then
    begin
      result:=false;
      lua_pop(luavm,2);
      exit;
    end;


    lua_remove(luavm, i);


  end;
end;

procedure TfrmLuaEngine.tShowHintTimer(Sender: TObject);
var r: trect;
  description: string;
  p,p2,p3: tpoint;
  token: string;
  attr: TSynHighlighterAttributes;
  o: TObject;

  stop, start: integer;
  i: integer;
  line: string;
  s: string;
  found: boolean;
  foundcount: integer;


begin
  if (LuaDebugForm=self) and (GetForegroundWindow=handle) then
  begin

    p:=mouse.cursorpos;

    p2:=mScript.ScreenToClient(p);
    if p2.x<mscript.Gutter.Width then exit;

    p3:=mscript.PixelsToLogicalPos(p2);

    mscript.GetHighlighterAttriAtRowCol(p3, token, attr);

    if (attr=synhighlighter.IdentifierAttri) or (attr=synhighlighter.KeyAttri) then
    begin

      line:=mscript.lines[p3.y-1];
      mscript.GetWordBoundsAtRowCol(p3, start, stop);


      for i:=p3.x downto 1 do
      begin
        if i=1 then
        begin
          if line[1] in ['a'..'z','A'..'Z','0'..'9','_','[',']','''','"','.'] then
            start:=1
          else
            start:=2;

          break;
        end;

        if line[i] in ['a'..'z','A'..'Z','0'..'9','_','[',']','''','"','.'] then
          continue
        else
        begin
          start:=i+1;
          break;
        end;
      end;


      while (stop>start) do
        if line[stop-1] in ['a'..'z','A'..'Z','0'..'9','_','[',']','''','"','.'] then
          break
        else
          dec(stop);

      token:=copy(line,start, stop-start);
      if getObject(token) then
      begin
        description:=LuaValueToDescription(LuaVM, -1);
        lua_pop(Luavm,1);
      end
      else
        description:='nil';


      if description=' ' then
      begin

        exit;
      end;

      if hintwindow=nil then
        hintwindow:=THintWindow.Create(self);

      description:=token+' = '+description;

      r:=hintwindow.CalcHintRect(mscript.width, description, nil);


      r.Top:=r.top+p.y;
      r.Left:=r.left+p.x;
      r.Right:=r.right+p.x;
      r.Bottom:=r.Bottom+p.y;

      hintwindow.ActivateHint(r, description);
    end;
  end;


end;

function onerror(L: PLua_State): integer; cdecl;
var ld: lua_Debug;
  frm: TfrmLuaEngine;
  r: integer;
  t: integer;
begin


  result:=1;


end;

function hasLuaBreakpoint(linenumber: integer): boolean;
begin

  result:=LuaDebugSingleStepping or (LuaDebugForm.mScript.Marks.Line[linenumber]<>nil);
end;

procedure LineHook_Handler(L: Plua_State; ar: Plua_Debug);
var i,j: integer;
  s,s2: integer;
  mark: TSynEditMark;

  name: pchar;
  value: string;

  stack: integer;
begin
  LuaDebugForm.continuemethod:=0;

  if MainThreadID<>GetCurrentThreadId then
  begin

    exit;
  end;


  try
    if lua_getinfo(L,'nSl', ar)<>0 then
    begin
      if LuaDebugSource=nil then
        LuaDebugSource:=ar.source;

      if (ar.source=LuaDebugSource) and (hasLuaBreakpoint(ar.currentline)) then
      begin


        LuaDebugForm.show;
        LuaDebugForm.SetFocus;


        if LuaDebugForm.mScript.Marks.Line[ar.currentline]<>nil then
        begin

          if LuaDebugForm.mScript.Marks.Line[ar.currentline][0].ImageIndex = 0 then
            LuaDebugForm.mScript.Marks.Line[ar.currentline][0].ImageIndex:=2;
        end
        else
        begin
          mark:=TSynEditMark.Create(LuaDebugForm.mscript);
          mark.line:=ar.currentline;
          mark.ImageList:=LuaDebugForm.ilSyneditDebug;
          mark.ImageIndex:=1;
          mark.Visible:=true;
          LuaDebugForm.mscript.Marks.Add(mark);
        end;


        LuaDebugForm.show;

        LuaDebugForm.tbDebug.Visible:=true;
        LuaDebugForm.tbDebug.enabled:=true;
        LuaDebugForm.tbRun.enabled:=true;
        LuaDebugForm.tbSingleStep.enabled:=true;
        LuaDebugForm.tbStopDebug.enabled:=true;
        LuaDebugForm.mScript.ReadOnly:=true;


        LuaDebugForm.mScript.CaretY:=ar.currentline;
        LuaDebugForm.mScript.EnsureCursorPosVisible;

        LuaDebugForm.continuemethod:=0;

        LuaDebugInfo:=ar;
        LuaDebugVariables:=TStringToStringTree.Create(true);

        i:=1;

        repeat
          name:=lua_getlocal(L, ar, i);
          if name<>nil then
          begin
            if copy(name,1,1)<>'(' then
            begin
              value:=LuaValueToDescription(L, -1)+' (local)';
              LuaDebugVariables.Add(name, value);
            end;

            lua_pop(L, 1);
            inc(i);

          end;

        until name=nil;


        while LuaDebugForm.continuemethod=0 do
        begin
          try
            application.ProcessMessages;
          except
            if Application.CaptureExceptions then
              Application.HandleException(LuaDebugForm)
            else
              raise;
          end;


          if application.Terminated or (LuaDebugForm.Visible=false) then break;
          application.Idle(true);
        end;

        if application.Terminated then
        begin
          {$ifdef windows}
          ExitProcess(UINT(-1));
          {$endif}
          {$ifdef darwin}
          KillThread(GetCurrentThreadId);
          {$endif}
        end;

        LuaDebugForm.mScript.ReadOnly:=false;


        if LuaDebugForm.mScript.Marks.Line[ar.currentline]<>nil then
        begin
          if LuaDebugForm.mScript.Marks.Line[ar.currentline][0].ImageIndex = 2 then
            LuaDebugForm.mScript.Marks.Line[ar.currentline][0].ImageIndex:=0
          else
            LuaDebugForm.mScript.Marks.Line[ar.currentline][0].Free;


        end;

        LuaDebugSingleStepping:=false;


      end;


    end;
  except
    on e:exception do
      outputdebugstring(pchar('LineHook_Handler exception:'+e.message));
  end;

end;

procedure LineHook(L: Plua_State; ar: Plua_Debug); cdecl;
begin
  LineHook_Handler(L, ar);

  case LuaDebugForm.continuemethod of
    1: ;
    2: LuaDebugSingleStepping:=true;
    3:
    begin

      lua_pushstring(L, rsLEUserClickedStop);
      lua_error(L);
    end;
  end;
end;

procedure TfrmLuaEngine.btnExecuteClick(Sender: TObject);
var pc: pchar;
  i,j,ln: integer;

  oldprintoutput: Tstrings;
  c: tobject;

  err: integer;

  oldstack: integer;
  dodebug: boolean;

  templist: tstringlist;
  pad: string;
begin
  i:=lua_gettop(Luavm);
  if i>0 then
  begin
    OutputDebugString('luastack is not correct');
    lua_settop(Luavm,0);
  end;

  dodebug:=false;

  for i:=0 to mScript.Marks.Count-1 do
    if mscript.Marks[i].ImageIndex=0 then
    begin
      dodebug:=true;
      break;
    end;


  if dodebug then
  begin

    if LuaDebugForm=nil then
    begin
      for i:=0 to mScript.Marks.Count-1 do
        if mscript.Marks[i].ImageIndex=0 then
        begin

          dodebug:=true;

          LuaDebugForm:=self;
          LuaDebugSingleStepping:=false;

          LuaDebugSource:=nil;

          LuaDebugForm.btnExecute.enabled:=false;

          mscript.OnMouseEnter:=mScriptMouseEnter;
          mscript.OnMouseLeave:=mScriptMouseLeave;

          if LuaDebugVariables<>nil then
            LuaDebugVariables.Clear;

          break;
        end;

    end
    else
    begin
      dodebug:=false;
      if MessageDlg(rsLEOnlyOneScriptCanBeDebuggedAtATimeEtc, mtConfirmation, [mbyes, mbno], 0)<>mryes then exit;
    end;
  end;

  oldstack:=lua_gettop(luavm);

  oldprintoutput:=lua_oldprintoutput;
  try
    if miShowScriptInOutput.checked then
      mOutput.lines.add(mscript.text);


    lua_setPrintOutput(mOutput.lines);

    i:=0;


    if dodebug then
      lua_sethook(luavm, linehook, LUA_MASKLINE, 0);

    if lua_dostring(Luavm, pchar(mScript.text))=0 then
    begin


      j:=lua_gettop(luavm);
      if j>oldstack then
      begin
        for i:=oldstack+1 to j do
        begin
          templist:=tstringlist.Create;
          templist.text:=LuaValueToDescription(luavm, i);

          for ln:=0 to templist.count-1 do
          begin
            if ln=0 then
              mOutput.lines.add(inttostr(i)+':'+templist[ln])
            else
            begin
              if ln=1 then pad:=padleft('',length(inttostr(i)+':'));

              mOutput.lines.add(pad+templist[ln]);
            end;
          end;

          templist.free;

        end;


      end;
    end
    else
    begin
      i:=lua_gettop(luavm);
      if i>oldstack then
      begin


        pc:=lua_tolstring(luavm, -1,nil);
        if pc<>nil then
        begin
          mOutput.lines.AddText(rsError+':'+pc)  ;
          mOutput.VertScrollBar.Position:=mOutput.VertScrollBar.Range;
        end
        else
          moutput.lines.add(rsError+':'+'nil');
      end else moutput.lines.add(rsError);

    end;
  finally

    if dodebug then
    begin
      LuaDebugForm.btnExecute.enabled:=true;
      lua_sethook(luavm, linehook, 0, 0);
      LuaDebugForm:=nil;

      mscript.OnMouseEnter:=nil;
      mscript.OnMouseLeave:=nil;

      if hintwindow<>nil then
        hintwindow.hide;


    end;

    lua_settop(luavm, oldstack);

    lua_setPrintOutput(oldprintoutput);
  end;

  mScript.SetFocus;
end;


procedure TfrmLuaEngine.cbShowOnPrintClick(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.dlgReplaceFind(Sender: TObject);
var so: TSynSearchOptions;
begin
  so:=[];
  if not (frDown in dlgReplace.Options) then
    so:=so+[ssoBackwards];

  if (frEntireScope in dlgReplace.Options) then
    so:=so+[ssoEntireScope];

  if (frMatchCase in dlgReplace.Options) then
    so:=so+[ssoMatchCase];

  if (frPromptOnReplace in dlgReplace.Options) then
    so:=so+[ssoPrompt];

  if (frFindNext in dlgReplace.Options) then
    so:=so+[ssoFindContinue];

  if (frWholeWord in dlgReplace.Options) then
    so:=so+[ssoWholeWord];


  mscript.SearchReplace(TFindDialog(sender).FindText,'',so);
end;

procedure TfrmLuaEngine.dlgReplaceReplace(Sender: TObject);
var so: TSynSearchOptions;
begin
  so:=[];
  if not (frDown in dlgReplace.Options) then
    so:=so+[ssoBackwards];

  if (frEntireScope in dlgReplace.Options) then
    so:=so+[ssoEntireScope];

  if (frMatchCase in dlgReplace.Options) then
    so:=so+[ssoMatchCase];

  if (frPromptOnReplace in dlgReplace.Options) then
    so:=so+[ssoPrompt];

  if (frReplace in dlgReplace.Options) then
    so:=so+[ssoReplace];

  if (frReplaceAll in dlgReplace.Options) then
    so:=so+[ssoReplaceAll];

  if (frFindNext in dlgReplace.Options) then
    so:=so+[ssoFindContinue];

  if (frWholeWord in dlgReplace.Options) then
    so:=so+[ssoWholeWord];

  if mscript.SelAvail then
    so:=so+[ssoSelectedOnly];


  mscript.SearchReplace(dlgReplace.FindText,dlgReplace.ReplaceText,so);
end;

procedure TfrmLuaEngine.FormCreate(Sender: TObject);
var
  x: array of integer;
  fq: TFontQuality;
  i: integer;
  multicaret: TSynPluginMultiCaret;
begin

  synhighlighter:=TSynLuaSyn.Create(self);
  reloadHighlighterSettings;

  mscript.Highlighter:=synhighlighter;

  multicaret:=TSynPluginMultiCaret.Create(mscript);
  multicaret.EnableWithColumnSelection:=true;
  multicaret.DefaultMode:=mcmMoveAllCarets;
  multicaret.DefaultColumnSelectMode:=mcmCancelOnCaretMove;


  mscript.Color:=colorset.TextBackground;
  mscript.Font.color:=colorset.FontColor;
  mscript.Gutter.Color:=clBtnFace;
  mscript.Gutter.LineNumberPart.MarkupInfo.Background:=clBtnFace;
  mscript.Gutter.SeparatorPart.MarkupInfo.Background:=clBtnFace;

  mscript.LineHighlightColor.Background:=ColorToRGB(mscript.Color) xor $212121;


  fq:=mscript.Font.Quality;
  if not (fq in [fqCleartypeNatural, fqDefault]) then
    mscript.Font.quality:=fqDefault;


  setlength(x,1);
  if LoadFormPosition(self, x) then
  begin
    loadedFormPosition:=true;
    panel1.height:=x[0];
    if length(x)>1 then
    begin
      miResizeOutput.checked:=x[1]=1;
      miResizeOutput.OnClick(miResizeOutput);

      if length(x)>2 then
        miShowScriptInOutput.checked:=x[2]=1;

      if length(x)>3 then
        miAutoComplete.checked:=x[3]=1;
    end;
  end;

  {$ifdef darwin}
  miCut.ShortCut:=TextToShortCut('Meta+X');
  miCopy.ShortCut:=TextToShortCut('Meta+C');
  miPaste.ShortCut:=TextToShortCut('Meta+V');
  miUndo.ShortCut:=TextToShortCut('Meta+Z');
  miRedo.ShortCut:=TextToShortCut('Shift+Meta+X');
  miFind.ShortCut:=TextToShortCut('Meta+F');

  i:=mScript.Keystrokes.FindCommand(ecSelectAll);
  if i<>-1 then mScript.Keystrokes[i].ShortCut:=TextToShortCut('Meta+A');

  i:=mScript.Keystrokes.FindCommand(ecLineStart);
  if i<>-1 then mScript.Keystrokes[i].ShortCut:=TextToShortCut('Meta+Left');

  i:=mScript.Keystrokes.FindCommand(ecLineEnd);
  if i<>-1 then mScript.Keystrokes[i].ShortCut:=TextToShortCut('Meta+Right');

  i:=mScript.Keystrokes.FindCommand(ecEditorTop);
  if i<>-1 then mScript.Keystrokes[i].ShortCut:=TextToShortCut('Meta+Up');

  i:=mScript.Keystrokes.FindCommand(ecEditorBottom);
  if i<>-1 then mScript.Keystrokes[i].ShortCut:=TextToShortCut('Meta+Down');


  MenuItem3.ShortCutKey2:=TextToShortCut('Meta+S');

  MenuItem11.ShortCut:=TextToShortCut('Meta+N');
  MenuItem2.ShortCut:=TextToShortCut('Meta+O');
  MenuItem3.ShortCut:=TextToShortCut('Meta+S');
  miSaveCurrentScriptAs.ShortCut:=TextToShortCut('Meta+Alt+S');


   {$endif}
end;

procedure TfrmLuaEngine.FormDestroy(Sender: TObject);
var x: array of integer;
begin
  setlength(x,4);
  x[0]:=panel1.height;
  x[1]:=integer(ifthen(miResizeOutput.checked, 1,0));
  x[2]:=integer(ifthen(miShowScriptInOutput.checked, 1,0));
  x[3]:=integer(ifthen(miAutoComplete.checked, 1,0));

  SaveFormPosition(self, x);
end;

procedure TfrmLuaEngine.FormShow(Sender: TObject);
var i, off: integer;
begin
  if overridefont<>nil then
    mScript.font.size:=overridefont.size
  else
    mScript.font.size:=10;

  i:=GetFontData(font.reference.handle).Height;
  if i<mScript.Font.Height then
    mScript.Font.Height:=i;

  if adjustedSize=false then
  begin
    dpihelper.AdjustToolbar(tbDebug);
    AdjustImageList(ilSyneditDebug);
    adjustedSize:=true;
  end;

  if loadedFormPosition=false then
  begin
    i:=mscript.CharWidth*40+mscript.Gutter.Width+panel3.width;
    if mscript.width<i then clientwidth:=clientwidth+(i-mscript.width);

    i:=mscript.LineHeight*6;
    off:=(i-mscript.height);
    if mscript.height<i then panel1.height:=panel1.height+off;

    clientheight:=clientheight+off;

    i:=canvas.TextHeight('XXX')*10;
    if moutput.height<i then
      clientheight:=clientheight+(i-moutput.height);
  end;

end;


procedure TfrmLuaEngine.miUndoClick(Sender: TObject);
begin
  mscript.Undo;
end;

procedure TfrmLuaEngine.MenuItem11Click(Sender: TObject);
var f: TfrmLuaEngine;
begin
  f:=TfrmLuaEngine.create(application);
  f.miView.visible:=false;

  f.show;
end;

procedure TfrmLuaEngine.miFindClick(Sender: TObject);
begin
  finddialog1.Execute;
end;

procedure TfrmLuaEngine.miRedoClick(Sender: TObject);
begin
  mscript.redo;
end;

procedure TfrmLuaEngine.reloadHighlighterSettings;
begin
  synhighlighter.LoadFromRegistry(HKEY_CURRENT_USER, '\Software\'+strCheatEngine+'\Lua Highlighter'+darkmodestring);
end;

procedure TfrmLuaEngine.MenuItem15Click(Sender: TObject);
var
  frmHighlighterEditor: TfrmHighlighterEditor;
begin
  frmHighlighterEditor:=TfrmHighlighterEditor.create(self);
  synhighlighter.LoadFromRegistry(HKEY_CURRENT_USER, '\Software\'+strCheatEngine+'\Lua Highlighter'+darkmodestring);
  frmHighlighterEditor.highlighter:=synhighlighter;
  if frmHighlighterEditor.showmodal=mrok then
  begin
    synhighlighter.SaveToRegistry(HKEY_CURRENT_USER, '\Software\'+strCheatEngine+'\Lua Highlighter'+darkmodestring);
    ReloadAllAutoInjectHighlighters;
    ReloadAllLuaEngineHighlighters;
  end;

  frmHighlighterEditor.free;
end;

procedure TfrmLuaEngine.MenuItem2Click(Sender: TObject);
begin
  if OpenDialog1.Execute then
    mscript.Lines.LoadFromFile(opendialog1.filename{$if FPC_FULLVERSION>=030200}, true{$endif});

end;

procedure TfrmLuaEngine.MenuItem3Click(Sender: TObject);
begin
  if savedialog1.FileName='' then
    miSaveCurrentScriptAs.Click
  else
    mscript.lines.SaveToFile(savedialog1.filename);
end;

procedure TfrmLuaEngine.MenuItem5Click(Sender: TObject);
begin
  moutput.Clear;
end;

procedure TfrmLuaEngine.miFindReplaceClick(Sender: TObject);
begin
  dlgReplace.Execute;
end;

procedure TfrmLuaEngine.miCutClick(Sender: TObject);
begin
  mscript.CutToClipboard;
end;

procedure TfrmLuaEngine.miCopyClick(Sender: TObject);
begin
  mscript.CopyToClipboard;
end;

procedure TfrmLuaEngine.miPasteClick(Sender: TObject);
begin
  mscript.PasteFromClipboard;
end;

procedure TfrmLuaEngine.miResizeOutputClick(Sender: TObject);
begin
  if groupbox1.align=alClient then
    groupbox1.align:=alNone;

  if panel1.align=alClient then
    panel1.align:=alNone;


  if not miResizeOutput.checked then
  begin
    groupbox1.align:=alTop;
    panel1.align:=alClient;
    splitter1.Align:=alTop;

  end
  else
  begin
    panel1.align:=alBottom;
    groupbox1.align:=alClient;

    splitter1.Align:=alBottom;
  end;
end;

procedure TfrmLuaEngine.miSaveCurrentScriptAsClick(Sender: TObject);
begin
  if savedialog1.Execute then
  begin
    mscript.lines.SaveToFile(savedialog1.filename);
    Caption:=rsLuaEngine+' '+ExtractFileNameOnly(savedialog1.filename);
  end;
end;

procedure TfrmLuaEngine.miSetBreakpointClick(Sender: TObject);
begin
  mScriptGutterClick(mScript, 0,0, mscript.CaretY, nil);
end;

procedure TfrmLuaEngine.miShowScriptInOutputClick(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.mScriptChange(Sender: TObject);
begin

end;

procedure TfrmLuaEngine.mScriptGutterClick(Sender: TObject; X, Y,
  Line: integer; mark: TSynEditMark);
var
  ml: TSynEditMarkLine;
  i: integer;
  hasbp:boolean;
begin
  hasbp:=false;
  ml:=mscript.Marks.Line[line];

  if ml<>nil then
  begin
    for i:=0 to ml.Count-1 do
    begin
      if ml[i].ImageIndex in [0,2] then
        hasbp:=true;
    end;

    if hasbp then
    begin

      i:=0;
      while i<ml.count do
      begin
        if ml[i].imageindex in [0,2] then
        begin
          ml[i].Free;
          ml:=mscript.Marks.Line[line];
          if ml=nil then exit;
        end
        else
          inc(i);
      end;
    end;
  end;

  if not hasbp then
  begin

    mark:=TSynEditMark.Create(mscript);
    mark.line:=line;
    mark.ImageList:=ilSyneditDebug;
    mark.ImageIndex:=0;
    mark.Visible:=true;
    mscript.Marks.Add(mark);
  end;
end;

procedure TfrmLuaEngine.mScriptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (ssCtrl in shift) and (key=vk_return) then
  begin
    btnExecute.click;
    mScript.ClearAll;
  end;


end;

procedure TfrmLuaEngine.mScriptKeyPress(Sender: TObject; var Key: char);
var p,p2: tpoint;
begin
  if miAutocomplete.checked then
  begin
    if key='.' then
    begin
      {$ifdef windows}


      {$endif}
      p:=mscript.RowColumnToPixels(point(mscript.CaretX,mscript.CaretY+1));
      p2:=mscript.ClientToScreen(point(0,0));


      scLuaCompleter.Editor:=mscript;


      CompleterInvokedByDot:=true;

      try
        scLuaCompleter.Execute('.',p2+p);

        if (scLuaCompleter.TheForm<>nil) and scLuaCompleter.TheForm.CanFocus then
          scLuaCompleter.TheForm.SetFocus;

      except
      end;

    end;
  end;
end;

procedure TfrmLuaEngine.mScriptMouseEnter(Sender: TObject);
begin
  tShowHint.enabled:=false;
  tShowHint.AutoEnabled:=true;
end;

procedure TfrmLuaEngine.mScriptMouseLeave(Sender: TObject);
begin
  tShowHint.AutoEnabled:=false;
  tShowHint.enabled:=false;
end;

procedure TfrmLuaEngine.mScriptMouseLink(Sender: TObject; X, Y: Integer;
  var AllowMouseLink: Boolean);
begin
  AllowMouseLink:=false;
end;

procedure TfrmLuaEngine.mScriptMouseMove(Sender: TObject; Shift: TShiftState;
  X, Y: Integer);
begin
  if hintwindow<>nil then
    hintwindow.hide;
end;

procedure TfrmLuaEngine.mScriptShowHint(Sender: TObject; HintInfo: PHintInfo);
begin
  asm
  nop

  end;
end;


initialization
  {$I frmluaengineunit.lrs}

end.

