unit frmWatchListAddEntryUnit;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, Forms, Controls, Graphics, Dialogs, StdCtrls,
  ExtCtrls, betterControls;

type


  TfrmWatchListAddEntry = class(TForm)
    btnOK: TButton;
    btnCancel: TButton;
    edtExpression: TEdit;
    Panel1: TPanel;
    rgType: TRadioGroup;
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmWatchListAddEntry: TfrmWatchListAddEntry;

implementation

{$R *.lfm}


procedure TfrmWatchListAddEntry.FormShow(Sender: TObject);
begin
  edtExpression.SetFocus;
end;

end.

