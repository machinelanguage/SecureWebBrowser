object PasswordForm: TPasswordForm
  BorderStyle = bsDialog
  Caption = 'Tarayıcı kilitli'
  ClientHeight = 130
  ClientWidth = 350
  Position = poScreenCenter
  OnShow = FormShow
  object PromptLabel: TLabel
    Left = 16
    Top = 18
    Caption = 'Tarayıcıyı açmak için parolayı girin:'
  end
  object PasswordEdit: TEdit
    Left = 16
    Top = 48
    Width = 318
    Height = 23
    PasswordChar = '*'
    TabOrder = 0
  end
  object OkButton: TButton
    Left = 178
    Top = 92
    Width = 75
    Caption = 'Aç'
    Default = True
    ModalResult = 1
    TabOrder = 1
  end
  object CancelButton: TButton
    Left = 259
    Top = 92
    Width = 75
    Caption = 'İptal'
    Cancel = True
    ModalResult = 2
    TabOrder = 2
  end
end
