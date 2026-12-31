unit MemoryStreamReader;


{$mode delphi}

interface

uses
  Classes, SysUtils;

type
  TMemoryStreamReader=class(TCustomMemoryStream)
  private
  protected
  public
    constructor create(ms: TCustomMemoryStream);
  end;

implementation


constructor TMemoryStreamReader.create(ms: TCustomMemoryStream);
begin
  inherited create;
  SetPointer(ms.Memory, ms.size);
end;

end.

