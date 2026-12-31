unit symbolhandlerstructs;

{$mode delphi}

interface

uses
  Classes, SysUtils, cvconst, commonTypeDefs;


type TUDSEnum=record
  address: ptrUint;
  allocsize: dword;
  addressstring: pchar;
  doNotSave: boolean;
end;

type symexception=class(Exception);

type
  TDBStructInfo=class(TObject)
    moduleid: integer;
    typeid: integer;
    length: integer;
    callbackid: integer;
  end;

  TDBElementInfo=class (TObject)
    offset: dword;
    basetype: integer;
    typeid: integer;
    tag: TSymTagEnum;
    vartype: TVariableType;
  end;


  TUserdefinedsymbol=record
    symbolname: string;
    address: ptrUint;
    addressstring: string;

    allocsize: dword;
    processid: dword;
    doNotSave: boolean;
  end;

  TUserdefinedSymbolsList=array of TUserdefinedsymbol;


type TModuleInfo=record
  modulename: string;
  modulepath: string;
  isSystemModule: boolean;
  baseaddress: ptrUint;
  basesize: dword;
  is64bitmodule: boolean;
  symbolsLoaded: boolean;
  hasStructInfo: boolean;
  databaseModuleID: dword;
  elfpart: integer;
  elffileoffset: dword;
  sections: array of record
    name: string;
    size: dword;
    address: ptruint;
    fileaddress: ptruint;
  end;
end;


implementation

end.

