program scan_benchmark;

{$MODE Delphi}

// Native scan benchmark. Measures the GUI-free buffer scans in
// forkscancore, the same core unit memscan uses for its predicates,
// over a deterministic in-memory buffer. No process is attached and
// no Python or other runtime is needed: run the .exe as-is.
//
//   scan_benchmark.exe [--size-mib 256] [--repeat 3]
//
// Build (from the repository root, Windows x64):
//   fpc -Mdelphi -O3 -Fu"Cheat Engine" tools\benchmark\scan_benchmark.lpr

uses
  SysUtils, forkscancore
  {$ifdef windows}, Windows{$endif};

const
  ExactValue = $12345678;
  AOBPattern: array[0..9] of integer =
    ($48, $8B, $05, -1, -1, -1, -1, $48, $85, $C0);
  AOBPlanted: array[0..9] of byte =
    ($48, $8B, $05, $11, $22, $33, $44, $48, $85, $C0);
  BenchText = 'FoRk EnGiNe BeNcHmArK';
  BenchTextUpper = 'FORK ENGINE BENCHMARK';

var
  Buffer: PByte;
  BufferSize: PtrInt;
  SizeMiB: integer = 256;
  RepeatCount: integer = 3;

function NowSeconds: double;
{$ifdef windows}
var
  freq, count: int64;
begin
  QueryPerformanceFrequency(freq);
  QueryPerformanceCounter(count);
  result := count / freq;
end;
{$else}
begin
  result := GetTickCount64 / 1000;
end;
{$endif}

procedure BuildBuffer;
var
  state: cardinal;
  i, offset, step: PtrInt;
  f: single;
begin
  BufferSize := PtrInt(SizeMiB) * 1024 * 1024;
  GetMem(Buffer, BufferSize);
  // Deterministic xorshift32 fill so every run scans identical data.
  state := $20261224;
  for i := 0 to BufferSize - 1 do
  begin
    state := state xor (state shl 13);
    state := state xor (state shr 17);
    state := state xor (state shl 5);
    Buffer[i] := byte(state shr 24);
  end;
  // Plant known hits spread across the buffer.
  step := BufferSize div 1024;
  if step < 128 then step := 128;
  offset := 0;
  while offset + 64 < BufferSize do
  begin
    PCardinal(Buffer + offset)^ := ExactValue;
    Move(AOBPlanted[0], Buffer[offset + 16], Length(AOBPlanted));
    Move(BenchText[1], Buffer[offset + 32], Length(BenchText));
    f := 123.5;
    PSingle(Buffer + offset + 56)^ := f;
    inc(offset, step);
  end;
end;

procedure RunScenario(const name: string; hits: PtrInt; best: double);
begin
  WriteLn(Format('%-26s %8.3f s  %9.1f MiB/s  hits=%d',
    [name, best, SizeMiB / best, hits]));
end;

procedure BenchAll;
var
  r: integer;
  start, elapsed, bestExact, bestAOB, bestFloat, bestString: double;
  hitsExact, hitsAOB, hitsFloat, hitsString: PtrInt;
begin
  bestExact := 1E30; bestAOB := 1E30; bestFloat := 1E30; bestString := 1E30;
  hitsExact := 0; hitsAOB := 0; hitsFloat := 0; hitsString := 0;
  for r := 1 to RepeatCount do
  begin
    start := NowSeconds;
    hitsExact := ScanExactDword(Buffer, BufferSize, ExactValue);
    elapsed := NowSeconds - start;
    if elapsed < bestExact then bestExact := elapsed;

    start := NowSeconds;
    hitsAOB := ScanAOBWildcard(Buffer, BufferSize, AOBPattern);
    elapsed := NowSeconds - start;
    if elapsed < bestAOB then bestAOB := elapsed;

    start := NowSeconds;
    hitsFloat := ScanFloatRange(Buffer, BufferSize, 123.0, 124.0);
    elapsed := NowSeconds - start;
    if elapsed < bestFloat then bestFloat := elapsed;

    start := NowSeconds;
    hitsString := ScanAnsiStringCI(Buffer, BufferSize,
      BenchTextUpper, Length(BenchTextUpper));
    elapsed := NowSeconds - start;
    if elapsed < bestString then bestString := elapsed;
  end;
  RunScenario('exact dword', hitsExact, bestExact);
  RunScenario('aob wildcard', hitsAOB, bestAOB);
  RunScenario('float range', hitsFloat, bestFloat);
  RunScenario('string case-insensitive', hitsString, bestString);
end;

procedure ParseArgs;
var
  i: integer;
begin
  i := 1;
  while i <= ParamCount do
  begin
    if (ParamStr(i) = '--size-mib') and (i < ParamCount) then
    begin
      inc(i);
      SizeMiB := StrToIntDef(ParamStr(i), SizeMiB);
    end
    else if (ParamStr(i) = '--repeat') and (i < ParamCount) then
    begin
      inc(i);
      RepeatCount := StrToIntDef(ParamStr(i), RepeatCount);
    end;
    inc(i);
  end;
  if SizeMiB < 1 then SizeMiB := 1;
  if RepeatCount < 1 then RepeatCount := 1;
end;

begin
  ParseArgs;
  WriteLn('Fork Engine native scan benchmark');
  {$ifdef CPUX86_64}
  WriteLn('Build: Windows x64, buffer ', SizeMiB, ' MiB, ',
    RepeatCount, ' run(s) per scenario, best time wins');
  {$else}
  WriteLn('Build: ', {$ifdef CPU386}'x86'{$else}'unknown arch'{$endif},
    ', buffer ', SizeMiB, ' MiB, ', RepeatCount,
    ' run(s) per scenario, best time wins');
  {$endif}
  {$ifdef windows}
  WriteLn('OS: Windows ', Win32MajorVersion, '.', Win32MinorVersion,
    ' build ', Win32BuildNumber);
  if SysUtils.GetEnvironmentVariable('PROCESSOR_IDENTIFIER') <> '' then
    WriteLn('CPU: ', SysUtils.GetEnvironmentVariable('PROCESSOR_IDENTIFIER'));
  {$endif}
  BuildBuffer;
  try
    BenchAll;
  finally
    FreeMem(Buffer);
  end;
  WriteLn('Compare only runs on the same PC with the same arguments.');
end.
