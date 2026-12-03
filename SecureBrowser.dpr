program SecureBrowser;

uses
  Vcl.Forms,
  MainUnit in 'MainUnit.pas' {MainForm},
  PasswordUnit in 'PasswordUnit.pas' {PasswordForm};

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TPasswordForm, PasswordForm);
  Application.CreateForm(TMainForm, MainForm);
  Application.Run;
end.
