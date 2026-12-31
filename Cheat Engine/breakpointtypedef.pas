unit BreakpointTypeDef;

{$mode delphi}

interface

uses

  Classes, SysUtils, {$ifdef windows}windows,{$endif} FoundCodeUnit, formchangedaddresses, frmTracerUnit,
  commonTypeDefs, debuggertypedefinitions;

type

  PBreakpoint = ^TBreakPoint;

  TBreakpointEvent=function(bp: pointer; OnBreakpointContext: pointer):boolean of object;

  TBreakpoint = record


    active: boolean;

    markedfordeletion: boolean;
    deletetickcount: dword;
    deletecountdown: integer;
    referencecount: integer;


    owner: PBreakpoint;

    address: ptruint;
    size: integer;
    originalbyte: byte;

    originalaccessrights: TAccessRights;

    breakpointMethod: TBreakpointMethod;
    breakpointAction: TBreakOption;
    breakpointTrigger: TBreakpointTrigger;
    debugRegister: integer;

    debuggerinterfacewatchid: integer;


    FoundcodeDialog: TFoundcodedialog;

    frmchangedaddresses: Tfrmchangedaddresses;
    frmTracer: TfrmTracer;
    tracecount: integer;
    traceendcondition: pchar;
    tracestepOver: boolean;
    traceStepOverRep: boolean;
    traceNoSystem: boolean;
    traceStayInsideModule: boolean;
    traceStartmodulebase: ptruint;
    traceStartmodulesize: dword;

    isTracerStepOver: boolean;


    ThreadID: DWORD;


    OneTimeOnly: boolean;
    StepOverBp: boolean;

    changereg: tregistermodificationBP;
    changeregEx: TRegisterModificationBPEx;

    conditonalbreakpoint: record
      script: pchar;
      easymode: boolean;
    end;

    OnBreakpoint: TBreakpointEvent;
    OnBreakpointContext: pointer;
  end;


  TBreakpointSplit = record
    address: ptruint;
    size: integer;
  end;
  TBreakpointSplitArray = array of TBreakpointSplit;

implementation

end.

