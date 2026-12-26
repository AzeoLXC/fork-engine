program scan_benchmark;

{$MODE Delphi}

// Native scan benchmark. Measures the GUI-free buffer scans in
// forkscancore, the same core unit memscan uses for its predicates,
// over a deterministic in-memory buffer. No process is attached and
// no Python or other runtime is needed: run the .exe as-is.
//
//   scan_benchmark.exe [--size-mib 256] [--repeat 3] [--no-pause]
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
  NoPause: boolean = false;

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

type
  TScenarioResult = record
    Name: string;
    Hits: PtrInt;
    Best: double;
  end;

var
  Results: array[0..3] of TScenarioResult;
  ResultCount: integer = 0;

procedure Announce(const name: string);
begin
  Write('  Running ', name, ' ... ');
  Flush(Output);
end;

procedure ReportScenario(const name: string; hits: PtrInt; best: double);
begin
  Results[ResultCount].Name := name;
  Results[ResultCount].Hits := hits;
  Results[ResultCount].Best := best;
  inc(ResultCount);
  WriteLn('done');
  Flush(Output);
end;

procedure PrintResults;
var
  fs: TFormatSettings;
  i: integer;
begin
  fs := DefaultFormatSettings;
  fs.DecimalSeparator := '.';
  fs.ThousandSeparator := ',';
  WriteLn;
  WriteLn('RESULTS');
  WriteLn;
  WriteLn(Format('  %-26s %10s %14s %10s',
    ['SCENARIO', 'TIME (s)', 'THROUGHPUT', 'HITS'], fs));
  for i := 0 to ResultCount - 1 do
    WriteLn(Format('  %-26s %10.3f %9.1f MiB/s %10d',
      [Results[i].Name, Results[i].Best,
       SizeMiB / Results[i].Best, Results[i].Hits], fs));
  WriteLn;
  WriteLn('Note: Compare results only on the same PC with identical arguments.');
  Flush(Output);
end;

procedure BenchAll;
var
  r: integer;
  start, elapsed, best: double;
  hits: PtrInt;
begin
  Announce('exact dword');
  best := 1E30; hits := 0;
  for r := 1 to RepeatCount do
  begin
    start := NowSeconds;
    hits := ScanExactDword(Buffer, BufferSize, ExactValue);
    elapsed := NowSeconds - start;
    if elapsed < best then best := elapsed;
  end;
  ReportScenario('exact dword', hits, best);

  Announce('aob wildcard');
  best := 1E30; hits := 0;
  for r := 1 to RepeatCount do
  begin
    start := NowSeconds;
    hits := ScanAOBWildcard(Buffer, BufferSize, AOBPattern);
    elapsed := NowSeconds - start;
    if elapsed < best then best := elapsed;
  end;
  ReportScenario('aob wildcard', hits, best);

  Announce('float range');
  best := 1E30; hits := 0;
  for r := 1 to RepeatCount do
  begin
    start := NowSeconds;
    hits := ScanFloatRange(Buffer, BufferSize, 123.0, 124.0);
    elapsed := NowSeconds - start;
    if elapsed < best then best := elapsed;
  end;
  ReportScenario('float range', hits, best);

  Announce('string case-insensitive');
  best := 1E30; hits := 0;
  for r := 1 to RepeatCount do
  begin
    start := NowSeconds;
    hits := ScanAnsiStringCI(Buffer, BufferSize,
      BenchTextUpper, Length(BenchTextUpper));
    elapsed := NowSeconds - start;
    if elapsed < best then best := elapsed;
  end;
  ReportScenario('string case-insensitive', hits, best);
end;

procedure PauseBeforeClose;
begin
  if NoPause then exit;
  WriteLn;
  Write('Press Enter to close...');
  Flush(Output);
  ReadLn;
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
    end
    else if ParamStr(i) = '--no-pause' then
      NoPause := true;
    inc(i);
  end;
  if SizeMiB < 1 then SizeMiB := 1;
  if RepeatCount < 1 then RepeatCount := 1;
end;

begin
  ParseArgs;
  try
    WriteLn('FORK ENGINE NATIVE SCAN BENCHMARK');
    WriteLn;
    {$ifdef CPUX86_64}
    WriteLn('  Build     Windows x64, ', SizeMiB, ' MiB buffer, ',
      RepeatCount, ' runs (best time wins)');
    {$else}
    WriteLn('  Build     ', {$ifdef CPU386}'x86'{$else}'unknown arch'{$endif},
      ', ', SizeMiB, ' MiB buffer, ', RepeatCount,
      ' runs (best time wins)');
    {$endif}
    {$ifdef windows}
    WriteLn('  OS        Windows ', Win32MajorVersion, '.', Win32MinorVersion,
      ' build ', Win32BuildNumber);
    if SysUtils.GetEnvironmentVariable('PROCESSOR_IDENTIFIER') <> '' then
      WriteLn('  CPU       ', SysUtils.GetEnvironmentVariable('PROCESSOR_IDENTIFIER'));
    {$endif}
    WriteLn;
    WriteLn('STATUS');
    WriteLn;
    Write('  Allocating ', SizeMiB, ' MiB test buffer ... ');
    Flush(Output);
    BuildBuffer;
    WriteLn('done');
    Flush(Output);
    try
      BenchAll;
    finally
      FreeMem(Buffer);
    end;
    PrintResults;
  except
    on E: Exception do
    begin
      WriteLn;
      WriteLn('Benchmark failed: ', E.ClassName, ': ', E.Message);
      Flush(Output);
      PauseBeforeClose;
      Halt(1);
    end;
  end;
  PauseBeforeClose;
end.
