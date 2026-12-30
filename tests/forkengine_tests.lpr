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
    procedure AnchoredStringScanEdgeCases;
    procedure AnchoredAOBScanEdgeCases;
    procedure AnchoredExactScanEdgeCases;
    procedure AnchoredIteratorMatchesLegacyString;
    procedure AnchoredIteratorMatchesLegacyAOB;
    procedure AnchoredIteratorMatchesLegacyExactDword;
    procedure AnchoredIteratorStopsEarly;
  end;

  TTableCoreTests = class(TTestCase)
  published
    procedure ValidTableDocumentAccepted;
    procedure InvalidTableDocumentRejected;
    procedure TableRoundTripPreservesEntries;
  end;

  TOffsetArray = array of PtrInt;

  THitCollector = class
    offsets: TOffsetArray;
    stopAfter: integer; //0 = never stop
    function Hit(offset: PtrInt): boolean;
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
  AssertTrue(ScanExactDword(@buf[0], SizeOf(buf), $12345678) = 1);
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf),
    [$48, $8B, $05, -1, -1, -1, -1, $48, $85, $C0]) = 1);
  AssertTrue(ScanFloatRange(@buf[0], SizeOf(buf), 123.0, 124.0) = 1);
  AssertTrue(ScanAnsiStringCI(@buf[0], SizeOf(buf), 'FORK', 4) = 1);
  AssertTrue(ScanExactDword(@buf[0], 3, $12345678) = 0);
end;

procedure TScanCoreTests.AnchoredStringScanEdgeCases;
var
  buf: string;
begin
  // Overlapping hits and mixed case, hit ending exactly at buffer end.
  buf := 'aAaA';
  AssertTrue(ScanAnsiStringCI(PByte(PChar(buf)), length(buf), 'AA', 2) = 3);
  buf := 'xxFoRk';
  AssertTrue(ScanAnsiStringCI(PByte(PChar(buf)), length(buf), 'FORK', 4) = 1);
  AssertEquals('xxFoRk', buf); // buffer never mutated
  // First character not a letter: anchor must stay exact, NUL is no space.
  buf := ' a b';
  AssertTrue(ScanAnsiStringCI(PByte(PChar(buf)), length(buf), ' A', 2) = 1);
  // Pattern longer than buffer and empty pattern find nothing.
  AssertTrue(ScanAnsiStringCI(PByte(PChar(buf)), length(buf), 'TOOLONGPATTERN', 14) = 0);
  AssertTrue(ScanAnsiStringCI(PByte(PChar(buf)), length(buf), '', 0) = 0);
end;

procedure TScanCoreTests.AnchoredAOBScanEdgeCases;
var
  buf: array[0..7] of byte;
begin
  buf[0] := $48; buf[1] := $48; buf[2] := $48; buf[3] := $8B;
  buf[4] := $00; buf[5] := $48; buf[6] := $8B; buf[7] := $05;
  // Overlapping anchor candidates, only true matches count.
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf), [$48, $8B]) = 2);
  // Wildcard first: anchor is the second byte, hit at buffer end.
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf), [-1, $05]) = 1);
  // Wildcard last and all-wildcard patterns.
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf), [$48, -1]) = 4);
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf), [-1, -1]) = 7);
  AssertTrue(ScanAOBWildcard(@buf[0], SizeOf(buf), []) = 0);
end;

procedure TScanCoreTests.AnchoredExactScanEdgeCases;
var
  buf: array[0..11] of byte;
begin
  FillChar(buf, SizeOf(buf), $78);
  // First-byte prefilter candidates everywhere, full value only at end.
  PCardinal(@buf[8])^ := $12345678;
  AssertTrue(ScanExactDword(@buf[0], SizeOf(buf), $12345678) = 1);
  AssertTrue(ScanExactDword(@buf[0], SizeOf(buf), $78787878) = 6);
end;

function THitCollector.Hit(offset: PtrInt): boolean;
begin
  SetLength(offsets, Length(offsets) + 1);
  offsets[High(offsets)] := offset;
  result := (stopAfter <= 0) or (Length(offsets) < stopAfter);
end;

procedure AppendOffset(var offsets: TOffsetArray; offset: PtrInt);
begin
  SetLength(offsets, Length(offsets) + 1);
  offsets[High(offsets)] := offset;
end;

function SameOffsets(const a, b: TOffsetArray): boolean;
var
  i: integer;
begin
  result := Length(a) = Length(b);
  if not result then exit;
  for i := 0 to High(a) do
    if a[i] <> b[i] then
      exit(false);
end;

function OffsetsOf(const values: array of PtrInt): TOffsetArray;
var
  i: integer;
begin
  SetLength(result, Length(values));
  for i := 0 to High(values) do
    result[i] := values[i];
end;

// Legacy per-position predicates, mirroring memscan check routines.
function LegacyStringHits(const buf, pattern: string;
  caseSensitive: boolean): TOffsetArray;
var
  i, j: integer;
  matched: boolean;
begin
  result := nil;
  for i := 0 to length(buf) - length(pattern) do
  begin
    matched := true;
    for j := 1 to length(pattern) do
      if caseSensitive then
      begin
        if pattern[j] <> buf[i + j] then matched := false;
      end
      else if pattern[j] <> UpCase(buf[i + j]) then
        matched := false;
    if matched then
      AppendOffset(result, i);
  end;
end;

function AnchoredStringHits(const buf, pattern: string;
  caseSensitive: boolean): TOffsetArray;
var
  collector: THitCollector;
begin
  collector := THitCollector.Create;
  try
    ForEachAnsiStringHit(PByte(PChar(buf)), length(buf), PChar(pattern),
      length(pattern), caseSensitive, collector.Hit);
    result := collector.offsets;
  finally
    collector.Free;
  end;
end;

function LegacyAOBHits(buf: PByte; size: integer;
  const pattern: array of integer): TOffsetArray;
var
  i, j: integer;
  matched: boolean;
begin
  result := nil;
  for i := 0 to size - Length(pattern) do
  begin
    matched := true;
    for j := 0 to High(pattern) do
      if (pattern[j] <> -1) and (buf[i + j] <> pattern[j]) then
        matched := false;
    if matched then
      AppendOffset(result, i);
  end;
end;

function AnchoredAOBHits(buf: PByte; size: integer;
  const pattern: array of integer): TOffsetArray;
var
  collector: THitCollector;
begin
  collector := THitCollector.Create;
  try
    ForEachAOBWildcardHit(buf, size, pattern, collector.Hit);
    result := collector.offsets;
  finally
    collector.Free;
  end;
end;

function LegacyExactHits(buf: PByte; size: integer;
  value: cardinal): TOffsetArray;
var
  i: integer;
begin
  result := nil;
  for i := 0 to size - 4 do
    if PCardinal(buf + i)^ = value then
      AppendOffset(result, i);
end;

function AnchoredExactHits(buf: PByte; size: integer;
  value: cardinal): TOffsetArray;
var
  collector: THitCollector;
begin
  collector := THitCollector.Create;
  try
    ForEachExactDwordHit(buf, size, value, collector.Hit);
    result := collector.offsets;
  finally
    collector.Free;
  end;
end;

procedure TScanCoreTests.AnchoredIteratorMatchesLegacyString;
var
  buf: string;
begin
  // Overlap and mixed case; expected is uppercase for insensitive.
  buf := 'aAaA';
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'AA', false),
    LegacyStringHits(buf, 'AA', false)));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'AA', false),
    OffsetsOf([0, 1, 2])));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'Aa', true),
    LegacyStringHits(buf, 'Aa', true)));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'Aa', true),
    OffsetsOf([1])));
  AssertTrue(SameOffsets(AnchoredStringHits('aaaa', 'aa', true),
    OffsetsOf([0, 1, 2])));
  // Hit ending exactly at the buffer end, buffer never mutated.
  buf := 'xxFoRk';
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'FORK', false),
    LegacyStringHits(buf, 'FORK', false)));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'FORK', false),
    OffsetsOf([2])));
  AssertEquals('xxFoRk', buf);
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'FoRk', true),
    OffsetsOf([2])));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'FORK', true),
    OffsetsOf([])));
  // First character not a letter: anchor stays exact in both cases.
  AssertTrue(SameOffsets(AnchoredStringHits(' a b', ' A', false),
    LegacyStringHits(' a b', ' A', false)));
  AssertTrue(SameOffsets(AnchoredStringHits('1a1A', '1A', false),
    OffsetsOf([0, 2])));
  // Pattern longer than the buffer finds nothing. An empty pattern
  // also emits nothing here; memscan keeps its legacy loop for it.
  AssertTrue(SameOffsets(AnchoredStringHits(buf, 'TOOLONGPATTERN', false),
    OffsetsOf([])));
  AssertTrue(SameOffsets(AnchoredStringHits(buf, '', false),
    OffsetsOf([])));
end;

procedure TScanCoreTests.AnchoredIteratorMatchesLegacyAOB;
var
  buf, before: array[0..7] of byte;
begin
  buf[0] := $48; buf[1] := $48; buf[2] := $48; buf[3] := $8B;
  buf[4] := $00; buf[5] := $48; buf[6] := $8B; buf[7] := $05;
  before := buf;
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [$48, $8B]),
    LegacyAOBHits(@buf[0], SizeOf(buf), [$48, $8B])));
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [$48, $8B]),
    OffsetsOf([2, 5])));
  // Overlapping hits.
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [$48, $48]),
    OffsetsOf([0, 1])));
  // Wildcard first, hit ending at the buffer end.
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [-1, $05]),
    LegacyAOBHits(@buf[0], SizeOf(buf), [-1, $05])));
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [-1, $05]),
    OffsetsOf([6])));
  // Wildcard last, wildcard at both ends, and all wildcards.
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [$48, -1]),
    OffsetsOf([0, 1, 2, 5])));
  AssertTrue(SameOffsets(
    AnchoredAOBHits(@buf[0], SizeOf(buf), [-1, $48, -1]),
    LegacyAOBHits(@buf[0], SizeOf(buf), [-1, $48, -1])));
  AssertTrue(SameOffsets(
    AnchoredAOBHits(@buf[0], SizeOf(buf), [-1, $48, -1]),
    OffsetsOf([0, 1, 4])));
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), [-1, -1]),
    OffsetsOf([0, 1, 2, 3, 4, 5, 6])));
  // Pattern longer than the buffer and empty pattern find nothing.
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], 3, [$48, $48, $48, $8B]),
    OffsetsOf([])));
  AssertTrue(SameOffsets(AnchoredAOBHits(@buf[0], SizeOf(buf), []),
    OffsetsOf([])));
  AssertTrue(CompareMem(@buf[0], @before[0], SizeOf(buf)));
end;

procedure TScanCoreTests.AnchoredIteratorMatchesLegacyExactDword;
var
  buf, before: array[0..11] of byte;
begin
  FillChar(buf, SizeOf(buf), $78);
  PCardinal(@buf[8])^ := $12345678;
  before := buf;
  // Only hit ends exactly at the buffer end.
  AssertTrue(SameOffsets(
    AnchoredExactHits(@buf[0], SizeOf(buf), $12345678),
    LegacyExactHits(@buf[0], SizeOf(buf), $12345678)));
  AssertTrue(SameOffsets(
    AnchoredExactHits(@buf[0], SizeOf(buf), $12345678), OffsetsOf([8])));
  // Overlapping hits where the first byte matches everywhere.
  AssertTrue(SameOffsets(
    AnchoredExactHits(@buf[0], SizeOf(buf), $78787878),
    LegacyExactHits(@buf[0], SizeOf(buf), $78787878)));
  AssertTrue(SameOffsets(
    AnchoredExactHits(@buf[0], SizeOf(buf), $78787878),
    OffsetsOf([0, 1, 2, 3, 4, 5])));
  AssertTrue(SameOffsets(AnchoredExactHits(@buf[0], 3, $12345678),
    OffsetsOf([])));
  AssertTrue(CompareMem(@buf[0], @before[0], SizeOf(buf)));
end;

procedure TScanCoreTests.AnchoredIteratorStopsEarly;
var
  buf: array[0..11] of byte;
  collector: THitCollector;
begin
  FillChar(buf, SizeOf(buf), $78);
  collector := THitCollector.Create;
  try
    collector.stopAfter := 1;
    ForEachExactDwordHit(@buf[0], SizeOf(buf), $78787878, collector.Hit);
    AssertTrue(SameOffsets(collector.offsets, OffsetsOf([0])));
    collector.offsets := nil;
    collector.stopAfter := 2;
    ForEachAnsiStringHit(PByte(PChar('aAaA')), 4, 'AA', 2, false,
      collector.Hit);
    AssertTrue(SameOffsets(collector.offsets, OffsetsOf([0, 1])));
  finally
    collector.Free;
  end;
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
