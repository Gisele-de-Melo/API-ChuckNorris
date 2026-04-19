object Form1: TForm1
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Consumir API'
  ClientHeight = 289
  ClientWidth = 597
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object imgAvatar: TImage
    Left = 8
    Top = 80
    Width = 185
    Height = 193
    Proportional = True
    Stretch = True
  end
  object btnConsumirApi: TButton
    Left = 8
    Top = 8
    Width = 185
    Height = 57
    Caption = 'Consumir API'
    TabOrder = 0
    OnClick = btnConsumirApiClick
  end
  object mmValue: TMemo
    Left = 199
    Top = 167
    Width = 386
    Height = 106
    Lines.Strings = (
      'Memo1')
    TabOrder = 1
  end
  object mmContent: TMemo
    Left = 199
    Top = 8
    Width = 386
    Height = 153
    Lines.Strings = (
      'Memo1')
    TabOrder = 2
  end
end
