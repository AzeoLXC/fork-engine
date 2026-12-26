unit forkscancore;

{$MODE Delphi}

// GUI-free scan predicates shared by memscan and the FPCUnit test suite.
// Keep this unit free of LCL and application units so tests can build
// it with plain fpc on any platform.

interface

function ByteInRange(value, lowValue, highValue: byte;
  signedRange: boolean): boolean; inline;
function WordInRange(value, lowValue, highValue: word;
  signedRange: boolean): boolean; inline;

// expectedUpper must already be uppercase; buf is never modified.
function AnsiTextMatchesUpper(buf, expectedUpper: PChar;
  length: integer): boolean;
function WideTextMatchesUpper(buf, expectedUpper: PWideChar;
  length: integer): boolean;

// Whole-buffer scans with the same per-position semantics memscan uses:
// exact/AOB/string test every byte offset, float range tests aligned
// 4-byte positions. pattern entries are byte values, -1 is a wildcard,
// matching TScanner.ArrayOfBytesExact. These are the loops the native
// benchmark measures and the first place scan optimizations land.
function ScanExactDword(buf: PByte; size: PtrInt; value: cardinal): PtrInt;
function ScanAOBWildcard(buf: PByte; size: PtrInt;
  const pattern: array of integer): PtrInt;
function ScanFloatRange(buf: PByte; size: PtrInt;
  lowValue, highValue: single): PtrInt;
function ScanAnsiStringCI(buf: PByte; size: PtrInt;
  expectedUpper: PChar; length: integer): PtrInt;

implementation

function ByteInRange(value, lowValue, highValue: byte;
  signedRange: boolean): boolean;
begin
  if signedRange then
    result := (ShortInt(value) >= ShortInt(lowValue)) and
      (ShortInt(value) <= ShortInt(highValue))
  else
    result := (value >= lowValue) and (value <= highValue);
end;

function WordInRange(value, lowValue, highValue: word;
  signedRange: boolean): boolean;
begin
  if signedRange then
    result := (SmallInt(value) >= SmallInt(lowValue)) and
      (SmallInt(value) <= SmallInt(highValue))
  else
    result := (value >= lowValue) and (value <= highValue);
end;

function AnsiTextMatchesUpper(buf, expectedUpper: PChar;
  length: integer): boolean;
var
  i: integer;
begin
  result := false;
  for i := 0 to length - 1 do
    if expectedUpper[i] <> UpCase(buf[i]) then
      exit;
  result := true;
end;

function WideTextMatchesUpper(buf, expectedUpper: PWideChar;
  length: integer): boolean;

// Whole-buffer scans with the same per-position semantics memscan uses:
// exact/AOB/string test every byte offset, float range tests aligned
// 4-byte positions. pattern entries are byte values, -1 is a wildcard,
// matching TScanner.ArrayOfBytesExact. These are the loops the native
// benchmark measures and the first place scan optimizations land.
function ScanExactDword(buf: PByte; size: PtrInt; value: cardinal): PtrInt;
function ScanAOBWildcard(buf: PByte; size: PtrInt;
  const pattern: array of integer): PtrInt;
function ScanFloatRange(buf: PByte; size: PtrInt;
  lowValue, highValue: single): PtrInt;
function ScanAnsiStringCI(buf: PByte; size: PtrInt;
  expectedUpper: PChar; length: integer): PtrInt;
var
  i: integer;
begin
  result := false;
  for i := 0 to length - 1 do
    if expectedUpper[i] <> system.UpCase(buf[i]) then
      exit;
  result := true;
end;

function ScanExactDword(buf: PByte; size: PtrInt; value: cardinal): PtrInt;
var
  i: PtrInt;
begin
  result := 0;
  if size < 4 then exit;
  for i := 0 to size - 4 do
    if PCardinal(buf + i)^ = value then
      inc(result);
end;

function ScanAOBWildcard(buf: PByte; size: PtrInt;
  const pattern: array of integer): PtrInt;
var
  i: PtrInt;
  j: integer;
  matched: boolean;
begin
  result := 0;
  if (Length(pattern) = 0) or (size < Length(pattern)) then exit;
  for i := 0 to size - Length(pattern) do
  begin
    matched := true;
    for j := 0 to High(pattern) do
      if (pattern[j] <> -1) and (buf[i + j] <> pattern[j]) then
      begin
        matched := false;
        break;
      end;
    if matched then
      inc(result);
  end;
end;

function ScanFloatRange(buf: PByte; size: PtrInt;
  lowValue, highValue: single): PtrInt;
var
  i: PtrInt;
  v: single;
begin
  result := 0;
  if size < 4 then exit;
  i := 0;
  while i <= size - 4 do
  begin
    v := PSingle(buf + i)^;
    if (v >= lowValue) and (v <= highValue) then
      inc(result);
    inc(i, 4);
  end;
end;

function ScanAnsiStringCI(buf: PByte; size: PtrInt;
  expectedUpper: PChar; length: integer): PtrInt;
var
  i: PtrInt;
begin
  result := 0;
  if (length <= 0) or (size < length) then exit;
  for i := 0 to size - length do
    if AnsiTextMatchesUpper(PChar(buf + i), expectedUpper, length) then
      inc(result);
end;

end.
