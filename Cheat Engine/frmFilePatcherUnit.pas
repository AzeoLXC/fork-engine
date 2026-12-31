unit frmFilePatcherUnit;


{$mode delphi}

interface

uses
  Classes, SysUtils, FileUtil, Forms, Controls, Graphics, Dialogs, StdCtrls, EditBtn, PEInfoFunctions, PEInfounit, betterControls;

type


  TfrmFilePatcher = class(TForm)
    Button1: TButton;
    edtBaseAddress: TEdit;
    filename: TFileNameEdit;
    lblFilename: TLabel;
    lblBaseAddress: TLabel;
    lbModules: TListBox;
    rbAuto: TRadioButton;
    rbManual: TRadioButton;
    procedure AutoOrManual(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private

    fmodule: string;
    procedure setModule(m: string);
  public

    property module: string read fmodule write setModule;
  end;

var
  frmFilePatcher: TfrmFilePatcher;

implementation

{$R *.lfm}

resourcestring
  rsFilePatcher = 'File Patcher: ';

procedure TfrmFilePatcher.setModule;
begin
  fmodule:=m;
  caption:=rsFilePatcher+m;
end;

procedure TfrmFilePatcher.AutoOrManual(Sender: TObject);
begin
  lblFilename.enabled:=rbManual.checked;
  filename.enabled:=rbManual.checked;
  lblBaseAddress.enabled:=rbManual.checked;
  edtBaseAddress.enabled:=rbManual.checked;
  lbModules.enabled:=rbAuto.checked;
end;

procedure TfrmFilePatcher.Button1Click(Sender: TObject);
begin


end;


end.

