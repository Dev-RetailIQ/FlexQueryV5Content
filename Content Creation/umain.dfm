object Form2: TForm2
  Left = 0
  Top = 0
  Caption = 'FlexQuery Content Creation Assistant'
  ClientHeight = 627
  ClientWidth = 1133
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object cxDBMemo1: TcxDBMemo
    Left = 0
    Top = 0
    Align = alLeft
    DataBinding.DataField = 'Aqs_Query'
    DataBinding.DataSource = DataSource1
    Properties.ScrollBars = ssBoth
    TabOrder = 0
    Height = 627
    Width = 300
  end
  object cxDBMemo2: TcxDBMemo
    Left = 833
    Top = 0
    Align = alRight
    DataBinding.DataField = 'SQL'
    DataBinding.DataSource = DataSource2
    Properties.ScrollBars = ssBoth
    TabOrder = 1
    Height = 627
    Width = 300
  end
  object cxSplitter1: TcxSplitter
    Left = 300
    Top = 0
    Width = 8
    Height = 627
    Control = cxDBMemo1
  end
  object cxSplitter2: TcxSplitter
    Left = 825
    Top = 0
    Width = 8
    Height = 627
    AlignSplitter = salRight
    Control = cxDBMemo2
  end
  object cxGroupBox1: TcxGroupBox
    Left = 308
    Top = 0
    Align = alClient
    PanelStyle.Active = True
    TabOrder = 4
    DesignSize = (
      517
      627)
    Height = 627
    Width = 517
    object cxGrid1: TcxGrid
      Left = 2
      Top = 41
      Width = 513
      Height = 304
      Align = alTop
      TabOrder = 0
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Visible = True
        DataController.DataSource = DataSource1
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = cxGrid1DBTableView1Aqs_Alias
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxGrid1DBTableView1Aqs_Alias
          end>
        DataController.Summary.SummaryGroups = <>
        FilterRow.Visible = True
        OptionsView.Footer = True
        object cxGrid1DBTableView1Aqs_Alias: TcxGridDBColumn
          DataBinding.FieldName = 'Aqs_Alias'
          SortIndex = 0
          SortOrder = soAscending
          Width = 247
        end
        object cxGrid1DBTableView1Alias_Type: TcxGridDBColumn
          DataBinding.FieldName = 'Alias_Type'
          Width = 36
        end
        object cxGrid1DBTableView1Aqs_Query: TcxGridDBColumn
          DataBinding.FieldName = 'Aqs_Query'
        end
        object cxGrid1DBTableView1Version: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          Width = 63
        end
        object cxGrid1DBTableView1Owner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          Width = 63
        end
        object cxGrid1DBTableView1App: TcxGridDBColumn
          DataBinding.FieldName = 'App'
        end
        object cxGrid1DBTableView1Prefilter_Prefix: TcxGridDBColumn
          DataBinding.FieldName = 'Prefilter_Prefix'
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxGrid2: TcxGrid
      Left = 2
      Top = 353
      Width = 513
      Height = 272
      Align = alClient
      TabOrder = 1
      object cxGrid2DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Visible = True
        DataController.DataSource = DataSource2
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
            Column = cxGrid2DBTableView1ID
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
            Column = cxGrid2DBTableView1ID
          end>
        DataController.Summary.SummaryGroups = <>
        FilterRow.Visible = True
        OptionsView.Footer = True
        object cxGrid2DBTableView1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          Width = 32
        end
        object cxGrid2DBTableView1SID: TcxGridDBColumn
          DataBinding.FieldName = 'SID'
          Width = 79
        end
        object cxGrid2DBTableView1LastModified: TcxGridDBColumn
          DataBinding.FieldName = 'LastModified'
          Width = 84
        end
        object cxGrid2DBTableView1App: TcxGridDBColumn
          DataBinding.FieldName = 'App'
          Width = 35
        end
        object cxGrid2DBTableView1Version: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          Width = 42
        end
        object cxGrid2DBTableView1Class: TcxGridDBColumn
          DataBinding.FieldName = 'Class'
          Visible = False
          GroupIndex = 0
        end
        object cxGrid2DBTableView1Subclass: TcxGridDBColumn
          DataBinding.FieldName = 'Subclass'
          Visible = False
          GroupIndex = 1
        end
        object cxGrid2DBTableView1Type: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
        end
        object cxGrid2DBTableView1Description: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          SortIndex = 0
          SortOrder = soAscending
        end
        object cxGrid2DBTableView1DateRange: TcxGridDBColumn
          DataBinding.FieldName = 'DateRange?'
        end
        object cxGrid2DBTableView1EndDate1: TcxGridDBColumn
          DataBinding.FieldName = 'EndDate?'
        end
        object cxGrid2DBTableView1Active: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
        end
        object cxGrid2DBTableView1Security_Level: TcxGridDBColumn
          DataBinding.FieldName = 'Security_Level'
        end
        object cxGrid2DBTableView1Owner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
        end
        object cxGrid2DBTableView1Last_Run: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Run'
        end
        object cxGrid2DBTableView1StartDate: TcxGridDBColumn
          DataBinding.FieldName = 'StartDate'
        end
        object cxGrid2DBTableView1EndDate: TcxGridDBColumn
          DataBinding.FieldName = 'EndDate'
        end
        object cxGrid2DBTableView1InvnSelection: TcxGridDBColumn
          DataBinding.FieldName = 'InvnSelection'
        end
        object cxGrid2DBTableView1Filter: TcxGridDBColumn
          DataBinding.FieldName = 'Filter'
        end
        object cxGrid2DBTableView1Tag: TcxGridDBColumn
          DataBinding.FieldName = 'Tag'
        end
        object cxGrid2DBTableView1UseLayout: TcxGridDBColumn
          DataBinding.FieldName = 'UseLayout'
        end
        object cxGrid2DBTableView1Fastload: TcxGridDBColumn
          DataBinding.FieldName = 'Fastload'
        end
        object cxGrid2DBTableView1Time: TcxGridDBColumn
          DataBinding.FieldName = 'Time?'
        end
        object cxGrid2DBTableView1Prefilter_Prefix: TcxGridDBColumn
          DataBinding.FieldName = 'Prefilter_Prefix'
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = cxGrid2DBTableView1
      end
    end
    object cxGroupBox2: TcxGroupBox
      Left = 2
      Top = 2
      Align = alTop
      Style.Edges = [bBottom]
      TabOrder = 2
      DesignSize = (
        513
        39)
      Height = 39
      Width = 513
      object cxButton1: TcxButton
        Left = 7
        Top = 4
        Width = 90
        Height = 25
        Caption = 'Show full SQL'
        TabOrder = 0
      end
      object cxShellComboBox1: TcxShellComboBox
        Left = 172
        Top = 7
        Anchors = [akTop, akRight]
        Properties.FileMask = '*.abs'
        Properties.Root.BrowseFolder = bfDrives
        Properties.ShowFullPath = sfpAlways
        Properties.ViewOptions = [scvoShowFiles]
        Properties.OnEditValueChanged = cxShellComboBox1PropertiesEditValueChanged
        TabOrder = 1
        Width = 329
      end
    end
    object cxSplitter3: TcxSplitter
      Left = 2
      Top = 345
      Width = 513
      Height = 8
      AlignSplitter = salTop
      Control = cxGrid1
    end
    object cxbUpdateQVersion: TcxButton
      Left = 368
      Top = 359
      Width = 121
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Update Query Version'
      TabOrder = 4
    end
    object cxbUpdateAVersion: TcxButton
      Left = 368
      Top = 47
      Width = 123
      Height = 25
      Anchors = [akTop, akRight]
      Caption = 'Update Alias Version'
      TabOrder = 5
    end
  end
  object ABSDatabase1: TABSDatabase
    Connected = True
    CurrentVersion = '7.05 '
    DatabaseFileName = 'D:\GIT Workspace\FlexQuery Content\Content Creation\RP9\RP9.abs'
    DatabaseName = 'FQContent'
    Exclusive = False
    Password = 'Ja*He!54Af'
    HandleShared = True
    MaxConnections = 500
    MultiUser = True
    SessionName = 'Default'
    Left = 336
    Top = 120
  end
  object ABSTable1: TABSTable
    CurrentVersion = '7.05 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    Active = True
    BeforePost = ABSTable1BeforePost
    TableName = 'AliasQueries'
    Exclusive = False
    Left = 400
    Top = 128
  end
  object ABSTable2: TABSTable
    CurrentVersion = '7.05 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    Active = True
    BeforePost = ABSTable2BeforePost
    TableName = 'QueryRegister'
    Exclusive = False
    Left = 664
    Top = 456
  end
  object DataSource1: TDataSource
    DataSet = ABSTable1
    Left = 456
    Top = 128
  end
  object DataSource2: TDataSource
    DataSet = ABSTable2
    Left = 720
    Top = 448
  end
end
