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

type
  // Anchored iterators emit every hit offset in ascending order,
  // overlaps included, and never modify buf. Return false from the
  // callback to stop early. Pattern entries are -1 (wildcard) or
  // 0..255; nibble wildcards are not supported here. For a
  // case-insensitive string scan expected must already be uppercase.
  TScanHitCallback = function(offset: PtrInt): boolean of object;

procedure ForEachExactDwordHit(buf: PByte; size: PtrInt; value: cardinal;
  callback: TScanHitCallback);
procedure ForEachAOBWildcardHit(buf: PByte; size: PtrInt;
  const pattern: array of integer; callback: TScanHitCallback);
procedure ForEachAnsiStringHit(buf: PByte; size: PtrInt; expected: PChar;
  length: integer; caseSensitive: boolean; callback: TScanHitCallback);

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
  i, last: PtrInt;
  firstByte: byte;
begin
  result := 0;
  if size < 4 then exit;
  // Prefilter on the first byte: most positions die on one compare
  // instead of an unaligned cardinal load.
  firstByte := byte(value);
  last := size - 4;
  for i := 0 to last do
    if (buf[i] = firstByte) and (PCardinal(buf + i)^ = value) then
      inc(result);
end;

function ScanAOBWildcard(buf: PByte; size: PtrInt;
  const pattern: array of integer): PtrInt;
var
  i, last: PtrInt;
  j, anchor: integer;
  anchorByte: byte;
  matched: boolean;
begin
  result := 0;
  if (Length(pattern) = 0) or (size < Length(pattern)) then exit;
  // Anchor on the first fixed byte and only verify the full pattern
  // at positions where that byte occurs.
  anchor := -1;
  for j := 0 to High(pattern) do
    if pattern[j] <> -1 then
    begin
      anchor := j;
      break;
    end;
  last := size - Length(pattern);
  if anchor < 0 then
    exit(last + 1); // all wildcards: every position matches
  anchorByte := byte(pattern[anchor]);
  for i := 0 to last do
  begin
    if buf[i + anchor] <> anchorByte then
      continue;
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
    // Skip NaN bit patterns: comparing them can raise EInvalidOp
    // when FPU exceptions are unmasked, and NaN is never in range.
    if ((PCardinal(buf + i)^ and $7F800000) <> $7F800000) and
      (v >= lowValue) and (v <= highValue) then
      inc(result);
    inc(i, 4);
  end;
end;

function ScanAnsiStringCI(buf: PByte; size: PtrInt;
  expectedUpper: PChar; length: integer): PtrInt;
var
  i, last: PtrInt;
  firstUpper, firstLower: byte;
begin
  result := 0;
  if (length <= 0) or (size < length) then exit;
  // Anchor on the first character in either case with a tight byte
  // loop; the full case-insensitive verify runs only at candidates.
  // This avoids an UpCase call at every buffer position.
  firstUpper := byte(expectedUpper[0]);
  if (firstUpper >= byte('A')) and (firstUpper <= byte('Z')) then
    firstLower := firstUpper + 32
  else
    firstLower := firstUpper;
  last := size - length;
  for i := 0 to last do
    if ((buf[i] = firstUpper) or (buf[i] = firstLower)) and
      AnsiTextMatchesUpper(PChar(buf + i), expectedUpper, length) then
      inc(result);
end;

procedure ForEachExactDwordHit(buf: PByte; size: PtrInt; value: cardinal;
  callback: TScanHitCallback);
var
  i, last: PtrInt;
  firstByte: byte;
begin
  if (size < 4) or not Assigned(callback) then exit;
  firstByte := byte(value);
  last := size - 4;
  for i := 0 to last do
    if (buf[i] = firstByte) and (PCardinal(buf + i)^ = value) then
      if not callback(i) then exit;
end;

procedure ForEachAOBWildcardHit(buf: PByte; size: PtrInt;
  const pattern: array of integer; callback: TScanHitCallback);
var
  i, last: PtrInt;
  j, anchor: integer;
  anchorByte: byte;
  matched: boolean;
begin
  if (Length(pattern) = 0) or (size < Length(pattern)) or
    not Assigned(callback) then exit;
  anchor := -1;
  for j := 0 to High(pattern) do
    if pattern[j] <> -1 then
    begin
      anchor := j;
      break;
    end;
  last := size - Length(pattern);
  if anchor < 0 then
  begin
    // all wildcards: every start offset matches
    for i := 0 to last do
      if not callback(i) then exit;
    exit;
  end;
  anchorByte := byte(pattern[anchor]);
  for i := 0 to last do
  begin
    if buf[i + anchor] <> anchorByte then
      continue;
    matched := true;
    for j := 0 to High(pattern) do
      if (pattern[j] <> -1) and (buf[i + j] <> pattern[j]) then
      begin
        matched := false;
        break;
      end;
    if matched then
      if not callback(i) then exit;
  end;
end;

procedure ForEachAnsiStringHit(buf: PByte; size: PtrInt; expected: PChar;
  length: integer; caseSensitive: boolean; callback: TScanHitCallback);
var
  i, last: PtrInt;
  j: integer;
  first, alt: byte;
  matched: boolean;
begin
  if (length <= 0) or (size < length) or not Assigned(callback) then exit;
  first := byte(expected[0]);
  if (not caseSensitive) and (first >= byte('A')) and
    (first <= byte('Z')) then
    alt := first + 32
  else
    alt := first;
  last := size - length;
  for i := 0 to last do
  begin
    if (buf[i] <> first) and (buf[i] <> alt) then
      continue;
    if caseSensitive then
    begin
      matched := true;
      for j := 0 to length - 1 do
        if buf[i + j] <> byte(expected[j]) then
        begin
          matched := false;
          break;
        end;
    end
    else
      matched := AnsiTextMatchesUpper(PChar(buf + i), expected, length);
    if matched then
      if not callback(i) then exit;
  end;
end;

end.
