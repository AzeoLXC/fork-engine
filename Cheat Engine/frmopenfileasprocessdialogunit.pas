unit frmOpenFileAsProcessDialogUnit;

{$mode delphi}

interface

uses
  Classes, SysUtils, FileUtil, Forms, Controls, Graphics, Dialogs, StdCtrls,
  ExtCtrls, betterControls;

type


  TfrmOpenFileAsProcessDialog = class(TForm)
    mbOK: TButton;
    mkCancel: TButton;
    edtBaseAddress: TEdit;
    Label1: TLabel;
    Panel1: TPanel;
    rb32: TRadioButton;
    rb64: TRadioButton;
    procedure mbOKClick(Sender: TObject);
  private

  public

    startaddress: ptruint;
  end;

var
  frmOpenFileAsProcessDialog: TfrmOpenFileAsProcessDialog;

implementation

{$R *.lfm}


procedure TfrmOpenFileAsProcessDialog.mbOKClick(Sender: TObject);
begin
  startaddress:=StrToInt64('$'+edtBaseAddress.text);
  modalresult:=mrok;
end;

end.

