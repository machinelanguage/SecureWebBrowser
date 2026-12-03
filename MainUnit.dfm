object MainForm: TMainForm
  Left = 0
  Top = 0
  Caption = 'Secure Browser'
  ClientHeight = 600
  ClientWidth = 1000
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnResize = FormResize
  object ToolBarPanel: TPanel
    Align = alTop
    Height = 41
    TabOrder = 0
    object BackButton: TButton
      Left = 8
      Top = 8
      Width = 55
      Caption = 'Geri'
      OnClick = BackButtonClick
    end
    object ForwardButton: TButton
      Left = 69
      Top = 8
      Width = 55
      Caption = 'Ileri'
      OnClick = ForwardButtonClick
    end
    object RefreshButton: TButton
      Left = 130
      Top = 8
      Width = 55
      Caption = 'Yenile'
      OnClick = RefreshButtonClick
    end
    object NewTabButton: TButton
      Left = 191
      Top = 8
      Width = 70
      Caption = 'Yeni Sekme'
      OnClick = NewTabButtonClick
    end
    object QuickHideButton: TButton
      Left = 267
      Top = 8
      Width = 75
      Caption = 'Hizli Gizle'
      Hint = 'Icerigi kilitler ve taskbar''a kucultur'
      ParentShowHint = False
      ShowHint = True
      OnClick = QuickHideButtonClick
    end
    object AddressEdit: TEdit
      Left = 350
      Top = 9
      Width = 542
      Anchors = [akLeft, akTop, akRight]
      TabOrder = 0
      OnKeyDown = AddressEditKeyDown
    end
    object GoButton: TButton
      Left = 900
      Top = 8
      Width = 75
      Anchors = [akTop, akRight]
      Caption = 'Git'
      TabOrder = 1
      OnClick = GoButtonClick
    end
  end
  object Tabs: TPageControl
    Align = alClient
    TabOrder = 1
    OnChange = TabsChange
  end
end
