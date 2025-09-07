object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Calculadora de M'#233'dia Escolar'
  ClientHeight = 371
  ClientWidth = 479
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OnKeyPress = FormKeyPress
  TextHeight = 15
  object lblNota1: TLabel
    Left = 72
    Top = 88
    Width = 35
    Height = 15
    Caption = 'Nota 1'
  end
  object lblNota2: TLabel
    Left = 72
    Top = 123
    Width = 35
    Height = 15
    Caption = 'Nota 2'
  end
  object lblNota3: TLabel
    Left = 72
    Top = 158
    Width = 35
    Height = 15
    Caption = 'Nota 3'
  end
  object lblMedia: TLabel
    Left = 252
    Top = 76
    Width = 63
    Height = 30
    Caption = 'M'#233'dia:'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblResultado: TLabel
    Left = 252
    Top = 112
    Width = 6
    Height = 30
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblMediaResultado: TLabel
    Left = 321
    Top = 76
    Width = 6
    Height = 30
    Color = clSkyBlue
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -21
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
  end
  object edtNota1: TEdit
    Left = 113
    Top = 80
    Width = 119
    Height = 29
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnKeyPress = FormKeyPress
  end
  object edtNota2: TEdit
    Left = 113
    Top = 115
    Width = 119
    Height = 29
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnKeyPress = FormKeyPress
  end
  object edtNota3: TEdit
    Left = 113
    Top = 150
    Width = 119
    Height = 29
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    OnKeyPress = FormKeyPress
  end
  object btnCalcular: TButton
    Left = 113
    Top = 190
    Width = 119
    Height = 25
    Caption = 'Calcular'
    TabOrder = 3
    OnClick = btnCalcularClick
  end
  object btnLimpar: TButton
    Left = 113
    Top = 221
    Width = 119
    Height = 25
    Caption = 'Limpar'
    TabOrder = 4
    OnClick = btnLimparClick
  end
end
