object frmInfo: TfrmInfo
  Left = 0
  Top = 0
  Caption = 'frmInfo'
  ClientHeight = 658
  ClientWidth = 1122
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 615
    Align = alBottom
    TabOrder = 0
    Height = 43
    Width = 1122
    object cxButton1: TcxButton
      Left = 976
      Top = 16
      Width = 75
      Height = 25
      Caption = '&Exit'
      TabOrder = 0
      OnClick = cxButton1Click
    end
  end
  object cxGroupBox2: TcxGroupBox
    Left = 0
    Top = 0
    Align = alLeft
    Caption = 'Source Queries'
    TabOrder = 1
    Height = 615
    Width = 529
    object cxGrid2: TcxGrid
      Left = 2
      Top = 18
      Width = 525
      Height = 595
      Align = alClient
      TabOrder = 0
      object cxGrid2DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.Visible = True
        OnFocusedRecordChanged = cxGrid2DBTableView1FocusedRecordChanged
        DataController.DataSource = frmMain.dsSourceQueries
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
          Width = 39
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
        object cxGrid2DBTableView1HighCapacity: TcxGridDBColumn
          DataBinding.FieldName = 'HighCapacity'
        end
        object cxGrid2DBTableView1KeyFields: TcxGridDBColumn
          DataBinding.FieldName = 'KeyFields'
        end
        object cxGrid2DBTableView1DateRange: TcxGridDBColumn
          DataBinding.FieldName = 'UsesDateRange'
        end
        object cxGrid2DBTableView1EndDate1: TcxGridDBColumn
          DataBinding.FieldName = 'UsesEndDate'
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
        object cxGrid2DBTableView1DynamicDate: TcxGridDBColumn
          DataBinding.FieldName = 'DynamicDate'
        end
        object cxGrid2DBTableView1X: TcxGridDBColumn
          DataBinding.FieldName = 'X'
        end
        object cxGrid2DBTableView1Y: TcxGridDBColumn
          DataBinding.FieldName = 'Y'
        end
        object cxGrid2DBTableView1DMAType: TcxGridDBColumn
          DataBinding.FieldName = 'DMAType'
        end
        object cxGrid2DBTableView1Info: TcxGridDBColumn
          DataBinding.FieldName = 'Info'
        end
        object cxGrid2DBTableView1Source_UID: TcxGridDBColumn
          DataBinding.FieldName = 'Source_UID'
        end
      end
      object cxGrid2Level1: TcxGridLevel
        GridView = cxGrid2DBTableView1
      end
    end
  end
  object cxSplitter1: TcxSplitter
    Left = 529
    Top = 0
    Width = 8
    Height = 615
    Control = cxGroupBox2
  end
  object cxGroupBox3: TcxGroupBox
    Left = 537
    Top = 0
    Align = alClient
    Caption = 'Query Information'
    TabOrder = 3
    ExplicitLeft = 535
    ExplicitTop = -6
    Height = 615
    Width = 585
    object dbricheditInfo: TcxDBRichEdit
      Left = 2
      Top = 18
      Align = alTop
      DataBinding.DataField = 'QueryInfo'
      DataBinding.DataSource = dsInfo
      Properties.HideScrollBars = False
      Properties.HideSelection = False
      Properties.ScrollBars = ssBoth
      TabOrder = 0
      Height = 353
      Width = 581
    end
    object dbimageScreenshot: TcxDBImage
      Left = 6
      Top = 384
      DataBinding.DataField = 'Screenshot'
      DataBinding.DataSource = dsInfo
      TabOrder = 1
      Height = 225
      Width = 355
    end
    object DBMemoFieldNames: TcxDBMemo
      Left = 367
      Top = 377
      DataBinding.DataField = 'ColumnNames'
      DataBinding.DataSource = dsfieldnames
      Properties.ScrollBars = ssBoth
      TabOrder = 2
      Height = 232
      Width = 215
    end
    object labScreenshot: TcxLabel
      Left = 7
      Top = 368
      Caption = 'Screenshot'
      Transparent = True
    end
  end
  object DBInfo: TABSDatabase
    Connected = True
    CurrentVersion = '7.50 '
    DatabaseFileName = 
      'D:\GIT Workspace\FlexQuery Content\Content Creation\Source\RP9\R' +
      'P9Info.ABS'
    DatabaseName = 'DBSourceInfo'
    Exclusive = False
    Password = 'Ja*He!54Af'
    HandleShared = True
    MaxConnections = 500
    MultiUser = True
    SessionName = 'Default'
    Left = 609
    Top = 72
  end
  object tInfo: TABSTable
    CurrentVersion = '7.50 '
    DatabaseName = 'DBSourceInfo'
    InMemory = False
    ReadOnly = False
    Active = True
    StoreDefs = True
    FieldDefs = <
      item
        Name = 'Source_UID'
        DataType = ftGuid
        Size = 38
      end
      item
        Name = 'QueryInfo'
        DataType = ftWideMemo
      end
      item
        Name = 'Screenshot'
        DataType = ftGraphic
      end>
    TableName = 'QueryInfo'
    Exclusive = False
    Left = 673
    Top = 72
  end
  object dsInfo: TDataSource
    DataSet = tInfo
    Left = 721
    Top = 72
  end
  object dsfieldnames: TDataSource
    DataSet = frmMain.tSourceQuery
    Left = 697
    Top = 144
  end
end
