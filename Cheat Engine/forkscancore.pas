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

end.
