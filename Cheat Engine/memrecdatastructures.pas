unit memrecDataStructures;

{$mode delphi}

interface

uses
  Classes, SysUtils, autoassembler;

type
  TMemrecStringData=record
    unicode: boolean;
    codepage: boolean;
    length: integer;
    ZeroTerminate: boolean;
  end;

  TMemRecBitData=record
    Bit     : Byte;
    bitlength: integer;
    showasbinary: boolean;
  end;

  TMemRecByteData=record
    bytelength: integer;
  end;

  TMemRecAutoAssemblerData=record
    script: tstringlist;
    disableinfo: TDisableInfo;
    lastExecutionFailed: boolean;
    lastExecutionFailedReason: string;
  end;

  TMemRecExtraData=record
    case integer of
      1: (stringData: TMemrecStringData);
      2: (bitData: TMemRecBitData);
      3: (byteData: TMemRecByteData);
  end;

implementation

end.

