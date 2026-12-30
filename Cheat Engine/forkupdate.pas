unit forkupdate;

{$mode delphi}

interface

procedure CheckForUpdatesOnStartup;
procedure CheckForUpdatesManual;
function UpdateCheckEnabled: boolean;
procedure SetUpdateCheckEnabled(enabled: boolean);

implementation

uses
  Classes, SysUtils, Forms, Controls, StdCtrls, ComCtrls, Dialogs, Registry,
  fpjson, jsonparser, LuaInternet, MainUnit2
  {$ifdef windows}, Windows, ShellAPI{$endif};

const
  LatestReleaseURL = 'https://api.github.com/repos/AzeoLXC/fork-engine/releases/latest';
  ReleasePageURL = 'https://github.com/AzeoLXC/fork-engine/releases/latest';

type
  TReleaseInfo = record
    Version: string;
    Notes: string;
    InstallerURL: string;
    InstallerName: string;
    ChecksumsURL: string;
  end;

  TUpdateCheckStatus = (ucsUpdateAvailable, ucsLatest, ucsOffline,
    ucsRateLimited, ucsBadResponse, ucsNoInstaller);

  TUpdateThread = class(TThread)
  private
    FManual: boolean;
    FInfo: TReleaseInfo;
    FStatus: TUpdateCheckStatus;
    procedure ShowResult;
  protected
    procedure Execute; override;
  public
    constructor Create(manual: boolean);
  end;

  { Downloads and verifies the installer off the UI thread so the
    progress dialog stays alive. Stage: 0 downloading, 1 verifying
    SHA-256, 2 starting the installer. Error: 0 none, 1 download
    failed, 2 checksum mismatch, 3 checksum could not be verified. }
  TDownloadThread = class(TThread)
  private
    FInfo: TReleaseInfo;
  public
    Stage: integer;
    Error: integer;
    InstallerPath: string;
    constructor Create(const info: TReleaseInfo);
  protected
    procedure Execute; override;
  end;

function RegistryKey: string;
begin
  result := '\Software\' + strCheatEngine;
end;

function ReadRegString(const name, defaultvalue: string): string;
var
  reg: TRegistry;
begin
  result := defaultvalue;
  reg := TRegistry.Create;
  try
    reg.RootKey := HKEY_CURRENT_USER;
    if reg.OpenKey(RegistryKey, false) and reg.ValueExists(name) then
      result := reg.ReadString(name);
  finally
    reg.Free;
  end;
end;

procedure WriteRegString(const name, value: string);
var
  reg: TRegistry;
begin
  reg := TRegistry.Create;
  try
    reg.RootKey := HKEY_CURRENT_USER;
    if reg.OpenKey(RegistryKey, true) then
      reg.WriteString(name, value);
  finally
    reg.Free;
  end;
end;

function ParseVersion(const s: string; out major, minor, patch: integer): boolean;
var
  parts: TStringArray;
  v: string;
begin
  result := false;
  major := 0; minor := 0; patch := 0;
  v := Trim(s);
  if (v <> '') and ((v[1] = 'v') or (v[1] = 'V')) then
    Delete(v, 1, 1);
  parts := v.Split(['.']);
  if Length(parts) < 1 then exit;
  major := StrToIntDef(parts[0], -1);
  if Length(parts) > 1 then minor := StrToIntDef(parts[1], -1);
  if Length(parts) > 2 then patch := StrToIntDef(parts[2], -1);
  result := (major >= 0) and (minor >= 0) and (patch >= 0);
end;

function IsNewerVersion(const candidate, current: string): boolean;
var
  a1, a2, a3, b1, b2, b3: integer;
begin
  result := false;
  if not ParseVersion(candidate, a1, a2, a3) then exit;
  if not ParseVersion(current, b1, b2, b3) then exit;
  if a1 <> b1 then exit(a1 > b1);
  if a2 <> b2 then exit(a2 > b2);
  result := a3 > b3;
end;

{ SHA-256, needed to verify the downloaded installer against SHA256SUMS.txt }
function SHA256Hex(stream: TStream): string;
const
  K: array[0..63] of cardinal = (
    $428a2f98, $71374491, $b5c0fbcf, $e9b5dba5, $3956c25b, $59f111f1, $923f82a4, $ab1c5ed5,
    $d807aa98, $12835b01, $243185be, $550c7dc3, $72be5d74, $80deb1fe, $9bdc06a7, $c19bf174,
    $e49b69c1, $efbe4786, $0fc19dc6, $240ca1cc, $2de92c6f, $4a7484aa, $5cb0a9dc, $76f988da,
    $983e5152, $a831c66d, $b00327c8, $bf597fc7, $c6e00bf3, $d5a79147, $06ca6351, $14292967,
    $27b70a85, $2e1b2138, $4d2c6dfc, $53380d13, $650a7354, $766a0abb, $81c2c92e, $92722c85,
    $a2bfe8a1, $a81a664b, $c24b8b70, $c76c51a3, $d192e819, $d6990624, $f40e3585, $106aa070,
    $19a4c116, $1e376c08, $2748774c, $34b0bcb5, $391c0cb3, $4ed8aa4a, $5b9cca4f, $682e6ff3,
    $748f82ee, $78a5636f, $84c87814, $8cc70208, $90befffa, $a4506ceb, $bef9a3f7, $c67178f2);
var
  h: array[0..7] of cardinal;
  w: array[0..63] of cardinal;
  data: TMemoryStream;
  bitlen: int64;
  i, t: integer;
  s0, s1, ch, maj, temp1, temp2: cardinal;
  a, b, c, d, e, f, g, hh: cardinal;

  function ROR(x: cardinal; n: integer): cardinal;
  begin
    result := (x shr n) or (x shl (32 - n));
  end;

begin
  h[0] := $6a09e667; h[1] := $bb67ae85; h[2] := $3c6ef372; h[3] := $a54ff53a;
  h[4] := $510e527f; h[5] := $9b05688c; h[6] := $1f83d9ab; h[7] := $5be0cd19;
  data := TMemoryStream.Create;
  try
    stream.Position := 0;
    data.CopyFrom(stream, stream.Size);
    bitlen := data.Size * 8;
    data.Position := data.Size;
    data.WriteByte($80);
    while (data.Size mod 64) <> 56 do
      data.WriteByte(0);
    for i := 7 downto 0 do
      data.WriteByte(byte(bitlen shr (i * 8)));
    data.Position := 0;
    while data.Position < data.Size do
    begin
      for t := 0 to 15 do
        w[t] := (cardinal(data.ReadByte) shl 24) or (cardinal(data.ReadByte) shl 16) or
          (cardinal(data.ReadByte) shl 8) or cardinal(data.ReadByte);
      for t := 16 to 63 do
      begin
        s0 := ROR(w[t - 15], 7) xor ROR(w[t - 15], 18) xor (w[t - 15] shr 3);
        s1 := ROR(w[t - 2], 17) xor ROR(w[t - 2], 19) xor (w[t - 2] shr 10);
        w[t] := w[t - 16] + s0 + w[t - 7] + s1;
      end;
      a := h[0]; b := h[1]; c := h[2]; d := h[3];
      e := h[4]; f := h[5]; g := h[6]; hh := h[7];
      for t := 0 to 63 do
      begin
        s1 := ROR(e, 6) xor ROR(e, 11) xor ROR(e, 25);
        ch := (e and f) xor ((not e) and g);
        temp1 := hh + s1 + ch + K[t] + w[t];
        s0 := ROR(a, 2) xor ROR(a, 13) xor ROR(a, 22);
        maj := (a and b) xor (a and c) xor (b and c);
        temp2 := s0 + maj;
        hh := g; g := f; f := e; e := d + temp1;
        d := c; c := b; b := a; a := temp1 + temp2;
      end;
      h[0] := h[0] + a; h[1] := h[1] + b; h[2] := h[2] + c; h[3] := h[3] + d;
      h[4] := h[4] + e; h[5] := h[5] + f; h[6] := h[6] + g; h[7] := h[7] + hh;
    end;
  finally
    data.Free;
  end;
  result := '';
  for i := 0 to 7 do
    result := result + LowerCase(IntToHex(h[i], 8));
end;

function DownloadToStream(const url: string; stream: TStream): boolean;
var
  internet: TWinInternet;
begin
  internet := TWinInternet.Create('ForkEngineUpdate');
  try
    result := internet.getURL(url, stream);
  finally
    internet.Free;
  end;
end;

function FetchLatestRelease(out info: TReleaseInfo): TUpdateCheckStatus;
var
  stream: TStringStream;
  json: TJSONData;
  obj, asset: TJSONObject;
  assets: TJSONArray;
  i: integer;
  name: string;
begin
  result := ucsBadResponse;
  info.Version := ''; info.Notes := '';
  info.InstallerURL := ''; info.InstallerName := ''; info.ChecksumsURL := '';
  stream := TStringStream.Create('');
  try
    if not DownloadToStream(LatestReleaseURL, stream) then
      exit(ucsOffline);
    try
      json := GetJSON(stream.DataString);
    except
      exit(ucsBadResponse);
    end;
    try
      if not (json is TJSONObject) then exit;
      obj := TJSONObject(json);
      if Pos('rate limit', LowerCase(obj.Get('message', ''))) > 0 then
        exit(ucsRateLimited);
      info.Version := obj.Get('tag_name', '');
      info.Notes := obj.Get('body', '');
      assets := obj.Find('assets') as TJSONArray;
      if assets <> nil then
        for i := 0 to assets.Count - 1 do
        begin
          asset := assets.Objects[i];
          name := asset.Get('name', '');
          if LowerCase(name) = 'sha256sums.txt' then
            info.ChecksumsURL := asset.Get('browser_download_url', '')
          else if LowerCase(ExtractFileExt(name)) = '.exe' then
          begin
            info.InstallerURL := asset.Get('browser_download_url', '');
            info.InstallerName := name;
          end;
        end;
      if info.Version = '' then
        result := ucsBadResponse
      else if info.InstallerURL = '' then
        result := ucsNoInstaller
      else
        result := ucsUpdateAvailable;
    finally
      json.Free;
    end;
  finally
    stream.Free;
  end;
end;

function ExpectedChecksum(const info: TReleaseInfo): string;
var
  stream: TStringStream;
  lines: TStringList;
  i, p: integer;
begin
  result := '';
  if info.ChecksumsURL = '' then exit;
  stream := TStringStream.Create('');
  lines := TStringList.Create;
  try
    if not DownloadToStream(info.ChecksumsURL, stream) then exit;
    lines.Text := stream.DataString;
    for i := 0 to lines.Count - 1 do
      if Pos(info.InstallerName, lines[i]) > 0 then
      begin
        p := Pos(' ', lines[i]);
        if p > 1 then
          result := LowerCase(Copy(lines[i], 1, p - 1));
        exit;
      end;
  finally
    lines.Free;
    stream.Free;
  end;
end;

constructor TDownloadThread.Create(const info: TReleaseInfo);
begin
  inherited Create(true);
  FInfo := info;
  Stage := 0;
  Error := 0;
  InstallerPath := '';
end;

procedure TDownloadThread.Execute;
var
  stream: TMemoryStream;
  expected, actual: string;
  fs: TFileStream;
begin
  stream := TMemoryStream.Create;
  try
    try
      if not DownloadToStream(FInfo.InstallerURL, stream) then
      begin
        Error := 1;
        exit;
      end;
      Stage := 1;
      expected := ExpectedChecksum(FInfo);
      actual := SHA256Hex(stream);
      if expected = '' then
      begin
        Error := 3;
        exit;
      end;
      if expected <> actual then
      begin
        Error := 2;
        exit;
      end;
      InstallerPath := IncludeTrailingPathDelimiter(GetTempDir) +
        FInfo.InstallerName;
      fs := TFileStream.Create(InstallerPath, fmCreate);
      try
        stream.Position := 0;
        fs.CopyFrom(stream, stream.Size);
      finally
        fs.Free;
      end;
      Stage := 2;
    except
      if Stage = 0 then
        Error := 1
      else
        Error := 3;
    end;
  finally
    stream.Free;
  end;
end;

procedure DownloadAndRunInstaller(const info: TReleaseInfo);
var
  form: TForm;
  lblStage, lblFile: TLabel;
  bar: TProgressBar;
  thread: TDownloadThread;
  shownStage: integer;
  path: string;
  error: integer;
begin
  form := TForm.Create(nil);
  thread := TDownloadThread.Create(info);
  try
    form.Caption := 'Fork Engine update';
    form.Width := 440;
    form.Height := 150;
    form.Position := poScreenCenter;
    form.BorderStyle := bsDialog;
    form.BorderIcons := [];
    form.FormStyle := fsStayOnTop;
    lblStage := TLabel.Create(form);
    lblStage.Parent := form;
    lblStage.Left := 16; lblStage.Top := 16;
    lblStage.Caption := 'Downloading Fork Engine ' + info.Version + '...';
    lblFile := TLabel.Create(form);
    lblFile.Parent := form;
    lblFile.Left := 16; lblFile.Top := 40;
    lblFile.Caption := info.InstallerName;
    bar := TProgressBar.Create(form);
    bar.Parent := form;
    bar.Left := 16; bar.Top := 70;
    bar.Width := form.Width - 32;
    bar.Height := 20;
    { getURL reports no byte progress, so the bar stays indeterminate
      instead of showing a made-up percentage. }
    bar.Style := pbstMarquee;
    form.Show;
    thread.Start;
    shownStage := 0;
    while not thread.Finished do
    begin
      if thread.Stage <> shownStage then
      begin
        shownStage := thread.Stage;
        case shownStage of
          1: lblStage.Caption := 'Verifying SHA-256 checksum...';
          2: lblStage.Caption := 'Starting the installer...';
        end;
      end;
      Application.ProcessMessages;
      Sleep(50);
    end;
    thread.WaitFor;
    error := thread.Error;
    path := thread.InstallerPath;
  finally
    thread.Free;
    form.Free;
  end;
  case error of
    1: begin
         MessageDlg('Fork Engine update', 'Downloading the update failed. ' +
           'You can download it manually from the Releases page.',
           mtError, [mbOK], 0);
         exit;
       end;
    2: begin
         MessageDlg('Fork Engine update',
           'The downloaded installer did not match ' +
           'the published SHA-256 checksum, so it was discarded. ' +
           'Please download it manually from the Releases page.',
           mtError, [mbOK], 0);
         exit;
       end;
    3: begin
         MessageDlg('Fork Engine update',
           'The published SHA-256 checksum could not be downloaded, ' +
           'so the installer was not verified and was discarded. ' +
           'Please download it manually from the Releases page.',
           mtError, [mbOK], 0);
         exit;
       end;
  end;
  {$ifdef windows}
  ShellExecute(0, 'open', PChar(path), nil, nil, SW_SHOW);
  {$endif}
  Application.Terminate;
end;

procedure ShowUpdateDialog(const info: TReleaseInfo);
var
  form: TForm;
  memo: TMemo;
  btnUpdate, btnLater, btnSkip: TButton;
  lbl: TLabel;
begin
  form := TForm.Create(nil);
  try
    form.Caption := 'Fork Engine update available';
    form.Width := 560;
    form.Height := 420;
    form.Position := poScreenCenter;
    form.BorderStyle := bsDialog;
    lbl := TLabel.Create(form);
    lbl.Parent := form;
    lbl.Left := 16; lbl.Top := 14;
    lbl.Caption := 'Fork Engine ' + info.Version + ' is available. ' +
      'You are running ' + strVersionPart + '.';
    memo := TMemo.Create(form);
    memo.Parent := form;
    memo.Left := 16; memo.Top := 44;
    memo.Width := form.Width - 32;
    memo.Height := 300;
    memo.ReadOnly := true;
    memo.ScrollBars := ssAutoVertical;
    memo.Text := info.Notes;
    btnUpdate := TButton.Create(form);
    btnUpdate.Parent := form;
    btnUpdate.Caption := 'Update Now';
    btnUpdate.ModalResult := mrYes;
    btnUpdate.Left := 16; btnUpdate.Top := 360; btnUpdate.Width := 120;
    btnLater := TButton.Create(form);
    btnLater.Parent := form;
    btnLater.Caption := 'Remind Me Later';
    btnLater.ModalResult := mrCancel;
    btnLater.Left := 148; btnLater.Top := 360; btnLater.Width := 140;
    btnSkip := TButton.Create(form);
    btnSkip.Parent := form;
    btnSkip.Caption := 'Skip This Version';
    btnSkip.ModalResult := mrNo;
    btnSkip.Left := 300; btnSkip.Top := 360; btnSkip.Width := 140;
    case form.ShowModal of
      mrYes: DownloadAndRunInstaller(info);
      mrNo: WriteRegString('UpdateSkippedVersion', info.Version);
    end;
  finally
    form.Free;
  end;
end;

constructor TUpdateThread.Create(manual: boolean);
begin
  inherited Create(true);
  FManual := manual;
  FreeOnTerminate := true;
end;

procedure TUpdateThread.ShowResult;
begin
  case FStatus of
    ucsUpdateAvailable: ShowUpdateDialog(FInfo);
    ucsLatest:
      if FManual then
        MessageDlg('Fork Engine update',
          'You are running the latest version (' + strVersionPart + ').',
          mtInformation, [mbOK], 0);
  else
    // A failed check must never claim the current version is latest.
    // Startup checks stay silent; manual checks say what happened.
    if FManual then
      case FStatus of
        ucsOffline:
          MessageDlg('Fork Engine update',
            'Could not reach GitHub to check for updates. ' +
            'Check your internet connection and try again.',
            mtError, [mbOK], 0);
        ucsRateLimited:
          MessageDlg('Fork Engine update',
            'GitHub rate limited the update check. ' +
            'Please try again in a while.',
            mtError, [mbOK], 0);
        ucsNoInstaller:
          MessageDlg('Fork Engine update',
            'The latest release has no installer attached yet. ' +
            'Please check the Releases page manually.',
            mtError, [mbOK], 0);
      else
        MessageDlg('Fork Engine update',
          'GitHub returned an unexpected response, so the update ' +
          'check could not be completed.',
          mtError, [mbOK], 0);
      end;
  end;
end;

procedure TUpdateThread.Execute;
begin
  try
    FStatus := FetchLatestRelease(FInfo);
    if (FStatus = ucsUpdateAvailable) and
      not IsNewerVersion(FInfo.Version, strVersionPart) then
      FStatus := ucsLatest;
    if (FStatus = ucsUpdateAvailable) and (not FManual) and
      (ReadRegString('UpdateSkippedVersion', '') = FInfo.Version) then
      FStatus := ucsLatest;
  except
    FStatus := ucsBadResponse;
  end;
  Synchronize(ShowResult);
end;

procedure StartCheck(manual: boolean);
begin
  TUpdateThread.Create(manual).Start;
end;

procedure CheckForUpdatesOnStartup;
var
  last: double;
begin
  if ReadRegString('UpdateCheckEnabled', '1') = '0' then exit;
  last := StrToFloatDef(ReadRegString('UpdateLastCheck', '0'), 0);
  if Now - last < 1/24 then exit; // at most once an hour
  WriteRegString('UpdateLastCheck', FloatToStr(Now));
  StartCheck(false);
end;

procedure CheckForUpdatesManual;
begin
  StartCheck(true);
end;

function UpdateCheckEnabled: boolean;
begin
  result := ReadRegString('UpdateCheckEnabled', '1') <> '0';
end;

procedure SetUpdateCheckEnabled(enabled: boolean);
begin
  if enabled then
    WriteRegString('UpdateCheckEnabled', '1')
  else
    WriteRegString('UpdateCheckEnabled', '0');
end;

end.
