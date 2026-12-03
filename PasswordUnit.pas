unit PasswordUnit;

interface

uses Vcl.Forms, Vcl.StdCtrls, Vcl.Controls, System.Classes;

type
  TPasswordForm = class(TForm)
    PromptLabel: TLabel;
    PasswordEdit: TEdit;
    OkButton: TButton;
    CancelButton: TButton;
    procedure FormShow(Sender: TObject);
  public
    procedure ConfigureForNewPassword;
    procedure ConfigureForUnlock;
  end;

var PasswordForm: TPasswordForm;

implementation

{$R *.dfm}

procedure TPasswordForm.ConfigureForNewPassword;
begin
  Caption := 'Parola oluştur';
  PromptLabel.Caption := 'Bu tarayıcı için parola belirleyin:';
  PasswordEdit.Text := '';
end;

procedure TPasswordForm.ConfigureForUnlock;
begin
  Caption := 'Tarayıcı kilitli';
  PromptLabel.Caption := 'Tarayıcıyı açmak için parolayı girin:';
  PasswordEdit.Text := '';
end;

procedure TPasswordForm.FormShow(Sender: TObject);
begin
  PasswordEdit.SetFocus;
end;

end.
