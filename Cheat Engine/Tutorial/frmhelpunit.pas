unit frmHelpUnit;

{$mode objfpc}{$H+}

interface

uses
  {$ifdef windows}windows, {$endif}LCLIntf, LCLType, Classes, SysUtils, LResources, Forms, Controls, Graphics, Dialogs, ExtCtrls;

type


  TfrmHelp = class(TForm)
    Image1: TImage;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Image1Click(Sender: TObject);
  private
    attachedform: TCustomForm;
    ftutorialtag: string;
    procedure fixsize;
    procedure attachedformboundschange(Sender: TObject);
  public
    procedure Attach(f: TCustomForm; tutorialtag: string);
  end;

var
  frmHelp: TfrmHelp;

implementation


procedure TfrmHelp.attachedformboundschange(Sender: TObject);
var bw: integer;
begin
  bw:=GetSystemMetrics(SM_CXEDGE);

  left:=attachedform.left+attachedform.Width+bw*2;
  top:=attachedform.top;
end;

procedure TfrmHelp.fixsize;
begin
  clientwidth:=ScaleX(64,96);
  clientheight:=ScaleY(64,96);
end;

procedure TfrmHelp.Attach(f: TCustomForm; tutorialtag: string);
begin
  attachedform:=f;
  ftutorialtag:=tutorialtag;
  f.OnChangeBounds:=@attachedformboundschange;
  attachedformboundschange(self);

  show;
end;

procedure TfrmHelp.FormCreate(Sender: TObject);
var
  key: dword;
begin

  {$ifdef windows}
  if SetWindowLong(handle, GWL_EXSTYLE, GetWindowLong(handle, GWL_EXSTYLE) or WS_EX_LAYERED)=0 then
    exit;

  key:=clLime;
  SetLayeredWindowAttributes(handle, clLime,0, LWA_COLORKEY);


  fixsize;
  {$endif}

end;

procedure TfrmHelp.FormShow(Sender: TObject);
begin

  fixsize;
end;

procedure TfrmHelp.Image1Click(Sender: TObject);
begin
  {$ifdef windows}
  ShellExecute(0, PChar('open'), PChar('https://github.com/AzeoLXC/fork-engine/wiki/Tutorials'),PChar(''), PChar(''), SW_SHOW);
  {$else}
  OpenURL('https://github.com/AzeoLXC/fork-engine/wiki/Tutorials');
  {$endif}
end;

initialization
  {$I frmHelpUnit.lrs}

end.

