unit ceguicomponents;


{$warn 3057 off}

{$mode delphi}

interface

uses
  zstream, Classes, SysUtils, Controls, forms,ComCtrls, StdCtrls, ExtCtrls, Buttons, lcltype,
  dialogs, JvDesignSurface, DOM, typinfo, LResources, JvDesignImp, JvDesignUtils,
  graphics, math, xmlread,xmlwrite, WSStdCtrls, custombase85, PropEdits,
  ComponentEditors, CEListviewItemEditor, TreeViewPropEdit, menus, MenuIntf, LCLProc,
  Calendar, CECustomButton, laz.VirtualTrees, synedit, betterControls;

type TCEPageControl=class(TPageControl);
type
  TCETreeview=class(TTreeview)
  public
{$ifdef cpu32}
    destructor destroy; override;
{$endif}
  end;

type TCESplitter=class(TSplitter);


type TCETimer=class(Ttimer);

type TCESaveDialog=class(TSaveDialog);
type TCEOpenDialog=class(TOpendialog);

type TCEListView=class(TListView);


type TCEProgressBar=class(TProgressBar);


type TCETrackBar=class(TTrackBar);


type TCEListBox=class(TListBox);


type TCEComboBox=class(TComboBox);


type TCEGroupBox=class(TGroupBox);


type TCERadioGroup=class(TRadioGroup);


type TCECheckBox=class(TCheckBox);


type TCEToggleBox=class(TToggleBox);


type TCEEdit=class(TEdit)
  private
    fTextHintFontColor: TColor;
    fTextHintFontStyle: TFontStyle;
  public
    property AutoSelected;
  published


    property SelStart;
    property SelLength;
    property SelText;

    property TextHint;
    property TextHintFontColor: Tcolor read fTextHintFontColor write fTextHintFontColor;
    property TextHintFontStyle: TFontStyle read fTextHintFontStyle write fTextHintFontStyle;
  end;

type TCEForm=class(TForm)
  private
    saving: boolean;
    fVisible: boolean;
    saveddesign: TMemorystream;
    fDoNotSaveInTable: boolean;

    procedure OnWriteMethod(Writer: TWriter; Instance: TPersistent; PropInfo: PPropInfo; const MethodValue, DefMethodValue: TMethod; var Handled: boolean);
    procedure WriteComponentAsBinaryToStreamWithMethods(Astream: TStream);
    procedure setActive(state: boolean);
    function getActive: boolean;

    procedure SetMethodProperty(Reader: TReader; Instance: TPersistent; PropInfo: PPropInfo; const TheMethodName: string; var Handled: boolean);
  protected
    procedure paint; override;
  public
    designsurface: TJvDesignSurface;
    procedure ResyncWithLua(Base: TComponent); overload;
    procedure ResyncWithLua; overload;
    procedure SaveToStream(s: tstream);
    procedure SaveToFile(filename: string);
    procedure SaveToFileLFM(filename: string);
    procedure LoadFromStream(s: TStream);
    procedure LoadFromFile(filename: string);
    procedure LoadFromFileLFM(filename: string);
    procedure SaveToXML(Node: TDOMNode; dontdeactivate:boolean=false);
    procedure LoadFromXML(Node: TDOMNode);
    procedure RestoreToDesignState;
    procedure SaveCurrentStateasDesign;
    function getVisible:boolean;
    procedure setVisible(state: boolean);
    destructor destroy; override;

    property  active: boolean read getActive write setActive;
  published
    property Align;
    property AllowDropFiles;
    property AlphaBlend default False;
    property AlphaBlendValue default 255;
    property Anchors;
    property AutoScroll;
    property AutoSize;
    property BiDiMode;
    property BorderIcons;
    property BorderStyle;
    property BorderWidth;
    property Caption;
    property ChildSizing;
    property ClientHeight;
    property ClientWidth;
    property Color;
    property Constraints;
    property DefaultMonitor;
    property DockSite;
    property DragKind;
    property DragMode;

    property Font;
    property FormStyle;

    property Icon;
    property KeyPreview;
    property Menu;
    property OnActivate;
    property OnChangeBounds;
    property OnClick;
    property OnClose;
    property OnCloseQuery;
    property OnContextPopup;
    property OnCreate;
    property OnDblClick;
    property OnDeactivate;
    property OnDestroy;


    property OnDropFiles;


    property OnHide;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseEnter;
    property OnMouseLeave;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnPaint;
    property OnResize;

    property OnShow;


    property OnWindowStateChange;
    property ParentBiDiMode;
    property ParentFont;
    property PixelsPerInch;
    property PopupMenu;
    property PopupMode;

    property Position;


    property ShowInTaskBar;


    property Visible read getVisible write setVisible;
    property WindowState;

    property DoNotSaveInTable: boolean read fDoNotSaveInTable write fDoNotSaveInTable default False;
end;

type TCEMemo=class(TMemo)
  published


    property SelStart;
    property SelLength;
    property SelText;
  end;


type TCEImage=class(TImage);


type TCEPanel=class(TPanel);


type TCELabel=class(TLabel);


type TCEButton=class(TButton);


implementation

uses luahandler,luacaller, formdesignerunit, CheckLst, colorbox, SynCompletion;

resourcestring
  rsInvalidFormData = 'Invalid formdata';

{$ifdef cpu32}

destructor TCETreeview.destroy;
var i: integer;
begin
  for i:=0 to items.count-1 do
  begin
    if items[i].data<>nil then
      freemem(items[i].data);
  end;

  inherited destroy;
end;
{$endif}


procedure ModifiedCheck(AComponent: TComponent);
var f: TCEForm;
begin
  if AComponent is TControl then
  begin
    f:=TCEForm(GetParentForm(TControl(AComponent)));
    if (f is TCEForm) and (f.active) then
      f.designsurface.Change;

  end;

end;

procedure TCEForm.setActive(state: boolean);
var oldstate: boolean;
begin
  if formdesigner=nil then exit;

  if state then
  begin

    if active=false then
      RestoreToDesignState;

    OwnerFormDesignerModifiedProc:=ModifiedCheck;


    if designsurface=nil then
    begin

      designsurface:=TJvDesignSurface.Create(nil);

      designsurface.Container:=self;
      designsurface.ControllerClass:=TJvDesignController;;

      designsurface.MessengerClass:= TJvDesignWinControlHookMessenger;

      designsurface.SelectorClass:=TJvDesignSelector;

      designsurface.OnGetAddClass:=formdesigner.DesignerGetAddClass;
      designsurface.OnSelectionChange:=formdesigner.DesignerSelectionChange;
      designsurface.OnChange:=formdesigner.surfaceOnChange;


      designsurface.name:='Surface';

    end;

    designsurface.Active:=true;
  end
  else
  begin

    if designsurface<>nil then
    begin
      if designsurface.active then
        SaveCurrentStateasDesign;

      designsurface.active:=false;
    end;
  end;


end;

function TCEForm.getActive: boolean;
begin
  result:=false;
  if designsurface<>nil then
    result:=designsurface.active;
end;

procedure TCEForm.OnWriteMethod(Writer: TWriter; Instance: TPersistent; PropInfo: PPropInfo; const MethodValue, DefMethodValue: TMethod; var Handled: boolean);
begin
  if (MethodValue.data<>nil) and (tobject(MethodValue.data) is TLuaCaller)  then
  begin
    writer.Driver.BeginProperty(propinfo.Name);
    writer.Driver.WriteMethodName(TLuaCaller(MethodValue.data).luaroutine);
    writer.Driver.EndProperty;
  end;
  handled:=true;
end;

procedure TCEForm.WriteComponentAsBinaryToStreamWithMethods(AStream: TStream);
var
  Writer: TWriter;
  DestroyDriver: Boolean;
  g: tguid;
  s: string;
  i: integer;
begin
  if name='' then
  begin

    CreateGUID(g);

    s:=GUIDToString(g);
    for i:=1 to length(s) do
      if s[i] in ['{','}','-'] then
        s[i]:='_';

    name:='NoName_'+s;
  end;

  DestroyDriver:=false;
  Writer:=nil;
  try
    Writer:=CreateLRSWriter(AStream,DestroyDriver);
    Writer.OnWriteMethodProperty:=OnWriteMethod;
    Writer.WriteDescendent(self,nil);
  finally
    if DestroyDriver then
      Writer.Driver.Free;
    Writer.Free;
  end;
end;

procedure TCEForm.SetMethodProperty(Reader: TReader; Instance: TPersistent; PropInfo: PPropInfo; const TheMethodName: string; var Handled: boolean);
var t: TLuaCaller;
  m: TMethod;
begin
  t:=TLuaCaller.create;
  t.luaroutine:=TheMethodName;
  t.owner:=Instance;

  m:=luacaller_getFunctionHeaderAndMethodForType(propinfo.PropType, t, '',nil);
  SetMethodProp(instance, propinfo, m);

  handled:=true;
end;


procedure TCEForm.RestoreToDesignState;
var wasactive: boolean;
  reader: TReader;
  DestroyDriver: boolean;

  i: integer;
begin
  wasactive:=active;
  active:=false;

  if designsurface<>nil then
    freeandnil(designsurface);


  if savedDesign<>nil then
  begin
    name:='';
    while ComponentCount>0 do
      Components[0].Free;

    while ControlCount>0 do
      Controls[0].Free;

    savedDesign.position:=0;

    DestroyDriver:=false;
    reader:=CreateLRSReader(savedDesign,DestroyDriver);

    reader.OnSetMethodProperty:=SetMethodProperty;

    reader.ReadRootComponent(self);

    if DestroyDriver then
      reader.Driver.free;

  end;

  active:=wasactive;
  ResyncWithLua;
end;

procedure TCEForm.SaveCurrentStateasDesign;

begin
  if saveddesign=nil then
    savedDesign:=Tmemorystream.create;

  savedDesign.size:=0;
  saving:=true;
  try
    WriteComponentAsBinaryToStreamWithMethods(savedDesign);
  finally
    saving:=false;
  end;


  savedDesign.position:=0;

  ResyncWithLua;
end;

procedure TCEForm.SaveToXML(Node: TDOMNode; dontdeactivate: boolean=false);
var doc: TXMLDocument;
  outputastext: pchar;
  g: TGuid;
  wasactive: boolean;

  m: TMemorystream;
  c: Tcompressionstream;

  size: dword;

  a: TDOMAttr;
  formnode: TDOMNode;
begin
  wasactive:=active;

  if dontdeactivate then
  begin
    SaveCurrentStateasDesign;
  end
  else
  begin
    if active then active:=false;
  end;

  if saveddesign=nil then
    SaveCurrentStateasDesign;

  if saveddesign=nil then
    exit;


  outputastext:=nil;
  try


    m:=tmemorystream.create;
    c:=Tcompressionstream.create(clmax, m, true);
    size:=saveddesign.size;
    c.write(size, sizeof(size));
    c.write(saveddesign.Memory^, size);
    c.free;


    doc:=TXMLDocument(node.OwnerDocument);


    getmem(outputastext, (m.size div 4) * 5 + 5 );
    BinToBase85(pchar(m.Memory), outputastext, m.Size);


    m.free;


    formnode:=Node.AppendChild(doc.CreateElement(name));
    formnode.TextContent:=outputastext;


    a:=doc.CreateAttribute('Encoding');
    a.TextContent:='Ascii85';
    formnode.Attributes.SetNamedItem(a);

    a:=doc.CreateAttribute('Class');
    a.TextContent:=ClassName;
    formnode.Attributes.SetNamedItem(a);


  finally
    if outputastext<>nil then
      FreeMemAndNil(outputastext);
  end;


end;

procedure TCEForm.LoadFromXML(Node: TDOMNode);
var s: string;
  b: pchar;
  m: TMemorystream;
  dc: Tdecompressionstream;
  size: integer;
  read: integer;

  realsize: dword;
  wasActive: boolean;

  useascii85: boolean;
  a: TDOMNode;
begin
  wasActive:=active;
  active:=false;


  if saveddesign=nil then
    saveddesign:=TMemorystream.create;

  saveddesign.Clear;

  s:=node.TextContent;


  useascii85:=false;

  if node.HasAttributes then
  begin
    a:=node.Attributes.GetNamedItem('Encoding');
    useascii85:=(a<>nil) and (a.TextContent='Ascii85');
  end;


  b:=nil;
  try
    if useascii85 then
    begin
      size:=(length(s) div 5)*4+(length(s) mod 5);
      getmem(b, size);
      size:=Base85ToBin(pchar(s), b);
    end
    else
    begin
      size:=length(s) div 2;
      getmem(b, size);
      HexToBin(pchar(s), b, size);
    end;


    m:=tmemorystream.create;
    m.WriteBuffer(b^, size);
    m.position:=0;
    dc:=Tdecompressionstream.create(m, true);

    dc.read(realsize,sizeof(realsize));

    FreeMemAndNil(b);
    getmem(b, realsize);

    read:=dc.read(b^, realsize);
    saveddesign.WriteBuffer(b^, read);
  finally
    if b<>nil then
      FreeMemAndNil(b);
  end;


  RestoreToDesignState;

  active:=wasActive;
end;


procedure TCEForm.SaveToStream(s: tstream);
var
  xmldoc: TXMLDocument;
  formnode: TDOMNode;
begin
  xmldoc:=TXMLDocument.Create;

  formnode:=xmldoc.appendchild(xmldoc.createElement('FormData'));

  SaveCurrentStateasDesign;
  SaveToXML(formnode,true);

  WriteXML(xmldoc, s);
end;


procedure TCEForm.SaveToFile(filename: string);
var
  fs: TFilestream;
begin
  fs:=TFileStream.Create(filename, fmCreate);
  try
    SaveToStream(fs);
  finally
    fs.free;
  end;
end;

procedure TCEForm.SaveToFileLFM(filename: string);
var
  ms: Tmemorystream;
begin
  SaveCurrentStateasDesign;
  ms:=TMemoryStream.Create;
  LRSObjectBinaryToText(savedDesign, ms);
  ms.SaveToFile(filename);
  ms.Destroy;
end;

procedure TCEForm.LoadFromStream(s: TStream);
var
  formnode: TDOMNode;
  xmldoc: TXMLDocument;
begin
  xmldoc:=nil;
  ReadXMLFile(xmldoc, s);

  if xmldoc<>nil then
  begin
    formnode:=xmldoc.FindNode('FormData');

    if formnode.ChildNodes.Count>0 then
    begin
      LoadFromXML(formnode.ChildNodes.item[0]);
      ResyncWithLua;
    end
    else
      raise exception.create(rsInvalidFormData);
  end;

  if ShouldAppsUseDarkMode() then
    if color=clDefault then
    begin
      color:=clWindow;
      font.color:=clWindowtext;
    end;
end;

procedure TCEForm.LoadFromFile(filename: string);
var
  fs: TFileStream;
begin
  fs:=TFileStream.Create(filename, fmOpenRead);
  try
    LoadFromStream(fs);
  finally
    fs.free;
  end;
end;

procedure TCEForm.LoadFromFileLFM(filename: string);
var
  ms: Tmemorystream;
  wasActive: boolean;
begin
  wasActive:=active;
  active:=false;

  ms:=TMemoryStream.Create;
  ms.LoadFromFile(filename);
  saveddesign.Size:=0;
  LRSObjectTextToBinary(ms,saveddesign);
  ms.Destroy;

  active:=wasActive;

  if ShouldAppsUseDarkMode() then
    if color=clDefault then
    begin
      color:=clWindow;
      font.color:=clWindowtext;
    end;
end;

procedure TCEForm.paint;
begin
  inherited paint;

  if active then
  begin
    if color<>clDefault then
      DesignPaintGrid(Canvas, ClientRect, ColorToRGB(color), InvertColor(ColorToRGB(color)), scalex(8,96))
    else
      DesignPaintGrid(Canvas, ClientRect, clBtnFace,clWindowtext, scalex(8,96));
  end;
end;

procedure TCEForm.ResyncWithLua(base: TComponent);
var i: integer;
begin
  for i:=0 to base.ComponentCount-1 do
    ResyncWithLua(base.Components[i]);

  if base=self then
    Lua_RegisterObject(base.Name, base)
   else
    Lua_RegisterObject(name+'_'+base.Name, base)


end;

procedure TCEForm.ResyncWithLua;
begin
  ResyncWithLua(self);

end;

function TCEForm.getVisible:boolean;
begin
  if active or saving then
    result:=fVisible
  else
    result:=Inherited visible;

end;

procedure TCEForm.setVisible(state: boolean);
begin
  fVisible:=state;
  if active=false then
  begin
    Inherited visible:=state;
  end;
end;

destructor TCEForm.destroy;
var i: integer;
begin
  self.Menu:=nil;

  if designsurface<>nil then
  begin
    designsurface.active:=false;
    freeandnil(designsurface);
  end;

  self.BeginFormUpdate;
  i:=0;
  while i<ComponentCount do
    components[i].Free;

  i:=0;
  while i<ControlCount do
    Controls[i].Free;


  self.EndFormUpdate;

  inherited destroy;
end;


initialization
  RegisterClass(TCEButton);
  RegisterClass(TCELabel);
  RegisterClass(TCEPanel);
  RegisterClass(TCEImage);
  RegisterClass(TCEMemo);
  RegisterClass(TCEEdit);
  {$ifdef windows}
  RegisterClass(TCEToggleBox);
  {$endif}

  RegisterClass(TCEComboBox);
  RegisterClass(TCEListBox);

  RegisterClass(TCECheckBox);
  RegisterClass(TCEGroupBox);
  RegisterClass(TCERadioGroup);
  RegisterClass(TCETimer);
  RegisterClass(TCESaveDialog);
  RegisterClass(TCEOpenDialog);
  RegisterClass(TCEProgressBar);
  RegisterClass(TCETrackbar);
  RegisterClass(TCEListView);
  RegisterClass(TCESplitter);
  RegisterClass(TPaintBox);
  RegisterClass(TCETreeview);

  RegisterClass(TCEPageControl);
  RegisterClass(TTabSheet);
  RegisterClass(TMainMenu);
  RegisterClass(TPopupMenu);
  RegisterClass(TMenuItem);
  RegisterClass(TCalendar);
  RegisterClass(TFindDialog);
  RegisterClass(TSelectDirectoryDialog);
  RegisterClass(TScrollBox);

  RegisterClass(TRadioButton);

  RegisterClass(tceform);


  RegisterClass(TButton);
  RegisterClass(TLabel);
  RegisterClass(TPanel);
  RegisterClass(TImage);
  RegisterClass(TMemo);
  RegisterClass(TEdit);
  RegisterClass(TToggleBox);

  RegisterClass(TComboBox);
  RegisterClass(TListBox);


  RegisterClass(TCheckBox);
  RegisterClass(TGroupBox);
  RegisterClass(TRadioGroup);
  RegisterClass(TTimer);
  RegisterClass(TSaveDialog);
  RegisterClass(TOpenDialog);
  RegisterClass(TProgressBar);
  RegisterClass(TTrackbar);
  RegisterClass(TListView);
  RegisterClass(TSplitter);
  RegisterClass(TTreeview);

  RegisterClass(TPageControl);
  RegisterClass(TTrayIcon);
  registerclass(TStatusBar);
  registerclass(TCheckListBox);
  registerclass(TColorDialog);
  registerclass(TColorBox);

  registerclass(TFontDialog);
  registerclass(TBitBtn);
  registerclass(TSpeedButton);
  registerclass(TStaticText);
  registerclass(TShape);
  registerclass(TBevel);
  registerclass(TNotebook);
  registerclass(TLabeledEdit);
  registerclass(TControlBar);
  registerclass(TFlowPanel);
  registerclass(TApplicationProperties);
  registerclass(TColorListBox);
  registerclass(TLazVirtualStringTree);
  registerclass(TSynEdit);
  registerclass(TSynCompletion);
  registerclass(TSynAutoComplete);


  RegisterPropertyEditor(ClassTypeInfo(TListItems), TCEListView, 'Items', TCEListViewItemsPropertyEditor);


  RegisterPropertyEditor(TypeInfo(TStartDragEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TStartDockEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TUnDockEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TDockDropEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TDockOverEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TDragDropEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TDragOverEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TEndDragEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVExpandedEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVAdvancedCustomDrawEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVAdvancedCustomDrawItemEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVChangedEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVChangingEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVCompareEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVCreateNodeClassEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVCustomCreateNodeEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVEditedEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVEditingEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTVEditingEndEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TControlShowHintEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TUTF8KeyPressEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTabChangingEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TTabGetImageEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TGetSiteInfoEvent), nil, '', THiddenPropertyEditor);
  RegisterPropertyEditor(TypeInfo(TGetDockCaptionEvent), nil, '', THiddenPropertyEditor);


end.

