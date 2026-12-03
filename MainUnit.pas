unit MainUnit;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, System.IniFiles, System.Hash,
  Vcl.Controls, Vcl.Forms, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls, Vcl.Dialogs, Vcl.Edge;

type
  TMainForm = class(TForm)
    ToolBarPanel: TPanel;
    BackButton: TButton;
    ForwardButton: TButton;
    RefreshButton: TButton;
    NewTabButton: TButton;
    QuickHideButton: TButton;
    AddressEdit: TEdit;
    GoButton: TButton;
    Tabs: TPageControl;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormResize(Sender: TObject);
    procedure BackButtonClick(Sender: TObject);
    procedure ForwardButtonClick(Sender: TObject);
    procedure RefreshButtonClick(Sender: TObject);
    procedure GoButtonClick(Sender: TObject);
    procedure NewTabButtonClick(Sender: TObject);
    procedure QuickHideButtonClick(Sender: TObject);
    procedure AddressEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TabsChange(Sender: TObject);
  private
    FLocked, FRestoring: Boolean;
    FIniName: string;
    function PasswordHash: string;
    function CheckOrCreatePassword: Boolean;
    function AskForPassword: Boolean;
    procedure LockBrowser;
    procedure UnlockBrowser;
    procedure AddTab(const AUrl: string);
    function ActiveBrowser: TEdgeBrowser;
    function NormalizeUrl(const Value: string): string;
    procedure LoadStartupTabs;
    procedure SaveOpenTabs;
  end;

var MainForm: TMainForm;

implementation

uses PasswordUnit;

{$R *.dfm}

function TMainForm.PasswordHash: string;
begin Result := THashSHA2.GetHashString(PasswordForm.PasswordEdit.Text); end;

function TMainForm.CheckOrCreatePassword: Boolean;
var Ini: TIniFile; Stored: string;
begin
  Result := False;
  Ini := TIniFile.Create(FIniName);
  try
    Stored := Ini.ReadString('Security', 'PasswordHash', '');
    if Stored = '' then begin
      PasswordForm.ConfigureForNewPassword;
      if PasswordForm.ShowModal <> mrOk then Exit;
      if PasswordForm.PasswordEdit.Text = '' then begin
        MessageDlg('Parola boş bırakılamaz.', mtWarning, [mbOK], 0); Exit;
      end;
      Ini.WriteString('Security', 'PasswordHash', PasswordHash);
      Result := True;
    end else begin
      PasswordForm.ConfigureForUnlock;
      if PasswordForm.ShowModal <> mrOk then Exit;
      Result := SameText(Stored, PasswordHash);
      if not Result then MessageDlg('Parola doğru değil.', mtError, [mbOK], 0);
    end;
  finally Ini.Free; end;
end;

function TMainForm.AskForPassword: Boolean;
begin Result := CheckOrCreatePassword; end;

procedure TMainForm.LockBrowser;
begin
  if FLocked then Exit;
  FLocked := True;
  Tabs.Visible := False;
  ToolBarPanel.Enabled := False;
end;

procedure TMainForm.UnlockBrowser;
begin
  FLocked := False;
  ToolBarPanel.Enabled := True;
  Tabs.Visible := True;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  FIniName := ChangeFileExt(ParamStr(0), '.ini');
  Tabs.Align := alClient;
  LockBrowser;
  if not AskForPassword then begin Application.Terminate; Exit; end;
  UnlockBrowser;
  LoadStartupTabs;
end;

procedure TMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin SaveOpenTabs; end;

procedure TMainForm.FormResize(Sender: TObject);
begin
  if WindowState = wsMinimized then begin LockBrowser; Exit; end;
  if FLocked and (WindowState <> wsMinimized) and not FRestoring then begin
    FRestoring := True;
    try
      if AskForPassword then UnlockBrowser else WindowState := wsMinimized;
    finally FRestoring := False; end;
  end;
end;

procedure TMainForm.AddTab(const AUrl: string);
var Sheet: TTabSheet; Browser: TEdgeBrowser;
begin
  Sheet := TTabSheet.Create(Tabs);
  Sheet.PageControl := Tabs;
  Sheet.Caption := 'Yeni Sekme';
  Browser := TEdgeBrowser.Create(Sheet);
  Browser.Parent := Sheet;
  Browser.Align := alClient;
  Browser.Navigate(NormalizeUrl(AUrl));
  Tabs.ActivePage := Sheet;
end;

function TMainForm.NormalizeUrl(const Value: string): string;
begin
  Result := Trim(Value);
  if Result = '' then Result := 'https://www.google.com/'
  else if Pos('://', Result) = 0 then Result := 'https://' + Result;
end;

function TMainForm.ActiveBrowser: TEdgeBrowser;
begin
  Result := nil;
  if Assigned(Tabs.ActivePage) and (Tabs.ActivePage.ControlCount > 0) and
    (Tabs.ActivePage.Controls[0] is TEdgeBrowser) then
    Result := TEdgeBrowser(Tabs.ActivePage.Controls[0]);
end;

procedure TMainForm.LoadStartupTabs;
var Ini: TIniFile; Count, I: Integer; Url: string;
begin
  Ini := TIniFile.Create(FIniName);
  try
    Count := Ini.ReadInteger('StartupTabs', 'Count', 0);
    for I := 0 to Count - 1 do begin
      Url := Ini.ReadString('StartupTabs', 'Url' + I.ToString, '');
      if Url <> '' then AddTab(Url);
    end;
  finally Ini.Free; end;
  if Tabs.PageCount = 0 then AddTab('https://www.google.com/');
end;

procedure TMainForm.SaveOpenTabs;
var Ini: TIniFile; I: Integer; Browser: TEdgeBrowser;
begin
  Ini := TIniFile.Create(FIniName);
  try
    Ini.EraseSection('StartupTabs');
    Ini.WriteInteger('StartupTabs', 'Count', Tabs.PageCount);
    for I := 0 to Tabs.PageCount - 1 do
      if (Tabs.Pages[I].ControlCount > 0) and (Tabs.Pages[I].Controls[0] is TEdgeBrowser) then begin
        Browser := TEdgeBrowser(Tabs.Pages[I].Controls[0]);
        Ini.WriteString('StartupTabs', 'Url' + I.ToString, Browser.LocationURL);
      end;
  finally Ini.Free; end;
end;

procedure TMainForm.GoButtonClick(Sender: TObject);
begin if ActiveBrowser <> nil then ActiveBrowser.Navigate(NormalizeUrl(AddressEdit.Text)); end;
procedure TMainForm.NewTabButtonClick(Sender: TObject);
begin AddTab('https://www.google.com/'); end;
procedure TMainForm.QuickHideButtonClick(Sender: TObject);
begin LockBrowser; WindowState := wsMinimized; end;
procedure TMainForm.BackButtonClick(Sender: TObject);
begin if ActiveBrowser <> nil then ActiveBrowser.GoBack; end;
procedure TMainForm.ForwardButtonClick(Sender: TObject);
begin if ActiveBrowser <> nil then ActiveBrowser.GoForward; end;
procedure TMainForm.RefreshButtonClick(Sender: TObject);
begin if ActiveBrowser <> nil then
    ActiveBrowser.Navigate(ActiveBrowser.LocationURL); end;
procedure TMainForm.AddressEditKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin if Key = VK_RETURN then GoButtonClick(Sender); end;
procedure TMainForm.TabsChange(Sender: TObject);
begin if ActiveBrowser <> nil then AddressEdit.Text := ActiveBrowser.LocationURL; end;

end.
