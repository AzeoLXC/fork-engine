unit LastDisassembleData;

{$mode delphi}

interface

uses
  Classes, SysUtils, commonTypeDefs;

type
  TDisAssemblerValueType=(dvtNone=0, dvtAddress=1, dvtValue=2);

  TDisassemblerClass=(dcX86, dcArm, dcArm64, dcThumb);


  TLastDisassembleData=record
    address: PtrUint;
    prefix: string;
    prefixsize: integer;
    opcode: string;
    parameters: string;
    description: string;
    commentsoverride: string;
    Bytes: array of byte;
    SeperatorCount: integer;
    Seperators: Array [0..5] of integer;
    modrmValueType: TDisAssemblerValueType;
    modrmValue: ptrUint;
    parameterValueType: TDisAssemblerValueType;
    parameterValue: ptrUint;


    datasize: integer;
    isfloat: boolean;
    isfloat64: boolean;
    iscloaked: boolean;

    hasSib: boolean;
    sibIndex: integer;
    sibScaler: integer;

    isjump: boolean;
    iscall: boolean;
    isret: boolean;
    isrep: boolean;
    isconditionaljump: boolean;
    willJumpAccordingToContext: boolean;

    riprelative: integer;

    Disassembler: TDisassemblerClass;


  end;

  PLastDisassembleData=^TLastDisassembleData;

implementation


end.

