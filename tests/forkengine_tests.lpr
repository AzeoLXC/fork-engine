program forkengine_tests;

{$MODE Delphi}

// FPCUnit suite for the GUI-free core units (forkscancore, forktablecore).
// Build and run via CI, or locally with:
//   fpc -Mdelphi -Cr -Co -gh -Fu"../Cheat Engine" forkengine_tests.lpr
//   ./forkengine_tests --all --format=plain

uses
  Classes, SysUtils, DOM, XMLRead, XMLWrite,
  fpcunit, testregistry, consoletestrunner,
  forkscancore, forktablecore;

type
  TScanCoreTests = class(TTestCase)
  published
    procedure SignedByteRangeIncludesNegatives;
    procedure SignedByteRangeExcludesPositives;
    procedure UnsignedByteRangeUsesFullRange;
    procedure SignedWordRangeIncludesNegatives;
    procedure SignedWordRangeRejectsLowByteOnlyMatch;
    procedure UnsignedWordRangeUsesFullRange;
    procedure AnsiCaseInsensitiveMatchDoesNotMutate;
    procedure AnsiCaseInsensitiveMismatch;
    procedure WideCaseInsensitiveMatchDoesNotMutate;
    procedure BufferScansFindPlantedHits;
  end;

  TTableCoreTests = class(TTestCase)
  published
    procedure ValidTableDocumentAccepted;
    procedure InvalidTableDocumentRejected;
    procedure TableRoundTripPreservesEntries;
  end;

procedure TScanCoreTests.SignedByteRangeIncludesNegatives;
begin
  // -10..-1 as raw bytes is $F6..$FF.
  AssertTrue(ByteInRange($FB, $F6, $FF, true));
  AssertTrue(ByteInRange($F6, $F6, $FF, true));
  AssertTrue(ByteInRange($FF, $F6, $FF, true));
end;

procedure TScanCoreTests.SignedByteRangeExcludesPositives;
begin
  AssertFalse(ByteInRange(5, $F6, $FF, true));
  AssertFalse(ByteInRange(0, $F6, $FF, true));
  // -5..5 crosses zero; both sides must match, 100 must not.
  AssertTrue(ByteInRange($FB, $FB, 5, true));
  AssertTrue(ByteInRange(5, $FB, 5, true));
  AssertFalse(ByteInRange(100, $FB, 5, true));
end;

procedure TScanCoreTests.UnsignedByteRangeUsesFullRange;
begin
  AssertTrue(ByteInRange(200, 100, 255, false));
  AssertFalse(ByteInRange(50, 100, 255, false));
end;

procedure TScanCoreTests.SignedWordRangeIncludesNegatives;
begin
  // -1000..-1 as raw words is $FC18..$FFFF.
  AssertTrue(WordInRange($FC18, $FC18, $FFFF, true));
  AssertTrue(WordInRange($FFFF, $FC18, $FFFF, true));
  AssertFalse(WordInRange(1000, $FC18, $FFFF, true));
end;

procedure TScanCoreTests.SignedWordRangeRejectsLowByteOnlyMatch;
begin
  // Regression: the group word scan once compared only the low byte as
  // ShortInt, so $01FB (507) matched a -10..-1 range via its low byte.
  AssertFalse(WordInRange($01FB, $FFF6, $FFFF, true));
  AssertTrue(WordInRange($FFFB, $FFF6, $FFFF, true));
end;

procedure TScanCoreTests.UnsignedWordRangeUsesFullRange;
begin
  AssertTrue(WordInRange(60000, 50000, 65535, false));
  AssertFalse(WordInRange(40000, 50000, 65535, false));
end;

procedure TScanCoreTests.AnsiCaseInsensitiveMatchDoesNotMutate;
var
  buf: string;
begin
  buf := 'FoRk EnGiNe';
  AssertTrue(AnsiTextMatchesUpper(PChar(buf), 'FORK ENGINE', length(buf)));
  AssertEquals('FoRk EnGiNe', buf);
end;

procedure TScanCoreTests.AnsiCaseInsensitiveMismatch;
var
  buf: string;
begin
  buf := 'Fork Enginx';
  AssertFalse(AnsiTextMatchesUpper(PChar(buf), 'FORK ENGINE', length(buf)));
  AssertEquals('Fork Enginx', buf);
end;

procedure TScanCoreTests.WideCaseInsensitiveMatchDoesNotMutate;
var
  buf: WideString;
  expected: WideString;
begin
  buf := 'FoRk';
  expected := 'FORK';
  AssertTrue(WideTextMatchesUpper(PWideChar(buf), PWideChar(expected),
    length(buf)));
  AssertEquals('FoRk', string(buf));
end;

procedure TScanCoreTests.BufferScansFindPlantedHits;
var
  buf: array[0..63] of byte;
  f: single;
begin
  FillChar(buf, SizeOf(buf), 0);
  PCardinal(@buf[4])^ := $12345678;
  buf[16] := $48; buf[17] := $8B; buf[18] := $05;
  buf[23] := $48; buf[24] := $85; buf[25] := $C0;
  Move('FoRk', buf[32], 4);
  f := 123.5;
  PSingle(@buf[40])^ := f;
  AssertEquals(1, ScanExactDword(@buf[0], SizeOf(buf), $12345678));
  AssertEquals(1, ScanAOBWildcard(@buf[0], SizeOf(buf),
    [$48, $8B, $05, -1, -1, -1, -1, $48, $85, $C0]));
  AssertEquals(1, ScanFloatRange(@buf[0], SizeOf(buf), 123.0, 124.0));
  AssertEquals(1, ScanAnsiStringCI(@buf[0], SizeOf(buf), 'FORK', 4));
  AssertEquals(0, ScanExactDword(@buf[0], 3, $12345678));
end;

const
  SampleTable =
    '<?xml version="1.0" encoding="utf-8"?>' +
    '<CheatTable CheatEngineTableVersion="45">' +
    '<CheatEntries><CheatEntry><ID>0</ID>' +
    '<Description>"Money"</Description>' +
    '<VariableType>4 Bytes</VariableType>' +
    '<Address>12345678</Address>' +
    '</CheatEntry></CheatEntries>' +
    '<UserdefinedSymbols/></CheatTable>';

function ParseTable(const xml: string): TXMLDocument;
var
  stream: TStringStream;
begin
  stream := TStringStream.Create(xml);
  try
    ReadXMLFile(result, stream);
  finally
    stream.Free;
  end;
end;

procedure TTableCoreTests.ValidTableDocumentAccepted;
var
  doc: TXMLDocument;
begin
  doc := ParseTable(SampleTable);
  try
    AssertTrue(IsValidCheatTableDocument(doc));
    AssertEquals('45', CheatTableVersion(doc));
  finally
    doc.Free;
  end;
end;

procedure TTableCoreTests.InvalidTableDocumentRejected;
var
  doc: TXMLDocument;
begin
  doc := ParseTable('<NotATable><CheatEntries/></NotATable>');
  try
    AssertFalse(IsValidCheatTableDocument(doc));
    AssertEquals('', CheatTableVersion(doc));
  finally
    doc.Free;
  end;
  AssertFalse(IsValidCheatTableDocument(nil));
end;

procedure TTableCoreTests.TableRoundTripPreservesEntries;
var
  doc, reparsed: TXMLDocument;
  stream: TStringStream;
  entries, entry, description: TDOMNode;
begin
  doc := ParseTable(SampleTable);
  stream := TStringStream.Create('');
  try
    WriteXMLFile(doc, stream);
    reparsed := ParseTable(stream.DataString);
    try
      AssertTrue(IsValidCheatTableDocument(reparsed));
      AssertEquals('45', CheatTableVersion(reparsed));
      entries := FindCheatTableNode(reparsed).FindNode('CheatEntries');
      AssertNotNull(entries);
      entry := entries.FindNode('CheatEntry');
      AssertNotNull(entry);
      description := entry.FindNode('Description');
      AssertNotNull(description);
      AssertEquals('"Money"', description.TextContent);
    finally
      reparsed.Free;
    end;
  finally
    stream.Free;
    doc.Free;
  end;
end;

var
  runner: TTestRunner;
begin
  RegisterTest(TScanCoreTests);
  RegisterTest(TTableCoreTests);
  runner := TTestRunner.Create(nil);
  try
    runner.Initialize;
    runner.Title := 'Fork Engine core tests';
    runner.Run;
  finally
    runner.Free;
  end;
end.
