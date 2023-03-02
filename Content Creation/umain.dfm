object frmMain: TfrmMain
  Left = 0
  Top = 0
  Caption = 'FlexQuery Content Creation Assistant'
  ClientHeight = 754
  ClientWidth = 1484
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  Position = poScreenCenter
  ShowHint = True
  WindowState = wsMaximized
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 13
  object cxDBMemo1: TcxDBMemo
    Left = 0
    Top = 0
    Align = alLeft
    DataBinding.DataField = 'Aqs_Query'
    DataBinding.DataSource = DataSource1
    ParentFont = False
    Properties.ScrollBars = ssBoth
    Style.Font.Charset = ANSI_CHARSET
    Style.Font.Color = clWindowText
    Style.Font.Height = -11
    Style.Font.Name = 'Consolas'
    Style.Font.Style = []
    Style.LookAndFeel.NativeStyle = False
    Style.IsFontAssigned = True
    StyleDisabled.LookAndFeel.NativeStyle = False
    StyleFocused.LookAndFeel.NativeStyle = False
    StyleHot.LookAndFeel.NativeStyle = False
    TabOrder = 0
    Height = 689
    Width = 265
  end
  object cxSplitter1: TcxSplitter
    Left = 265
    Top = 0
    Width = 10
    Height = 689
    Control = cxDBMemo1
  end
  object gbMain: TcxGroupBox
    Left = 275
    Top = 0
    Align = alClient
    PanelStyle.Active = True
    TabOrder = 2
    Height = 689
    Width = 683
    object cxGrid1: TcxGrid
      Left = 2
      Top = 89
      Width = 679
      Height = 348
      Align = alTop
      TabOrder = 0
      LookAndFeel.NativeStyle = False
      object cxGrid1DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.InfoPanel.Visible = True
        Navigator.Visible = True
        FindPanel.Behavior = fcbFilter
        FindPanel.DisplayMode = fpdmAlways
        FindPanel.Location = fplGroupByBox
        ScrollbarAnnotations.Active = True
        ScrollbarAnnotations.CustomAnnotations = <>
        DataController.DataSource = DataSource1
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Filter.PercentWildcard = '*'
        DataController.Filter.UnderscoreWildcard = '?'
        DataController.Summary.DefaultGroupSummaryItems = <
          item
            Kind = skCount
            Position = spFooter
          end>
        DataController.Summary.FooterSummaryItems = <
          item
            Kind = skCount
          end>
        DataController.Summary.SummaryGroups = <>
        DateTimeHandling.Filters = [dtfRelativeDays, dtfRelativeDayPeriods, dtfRelativeWeeks, dtfRelativeMonths, dtfRelativeYears, dtfPastFuture, dtfMonths, dtfYears]
        DateTimeHandling.IgnoreTimeForFiltering = True
        DateTimeHandling.Grouping = dtgByDate
        Filtering.ExpressionEditing = True
        Filtering.ColumnFilteredItemsList = True
        Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
        FilterRow.Visible = True
        FilterRow.OperatorCustomization = True
        OptionsBehavior.NavigatorHints = True
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.Indicator = True
        OptionsView.ShowColumnFilterButtons = sfbAlways
        Styles.Content = cxStyle1
        object cxGrid1DBTableView1Alias_Group: TcxGridDBColumn
          DataBinding.FieldName = 'Alias_Group'
          DataBinding.IsNullValueType = True
        end
        object cxGrid1DBTableView1Aqs_Alias: TcxGridDBColumn
          DataBinding.FieldName = 'Aqs_Alias'
          DataBinding.IsNullValueType = True
          Options.FilterRowOperator = foContains
          SortIndex = 0
          SortOrder = soAscending
          Width = 275
        end
        object cxGrid1DBTableView1Alias_Type: TcxGridDBColumn
          DataBinding.FieldName = 'Alias_Type'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'FIELDS'
            'DATES'
            'DATE_RANGE'
            'PARAMETER')
        end
        object cxGrid1DBTableView1Aqs_Query: TcxGridDBColumn
          DataBinding.FieldName = 'Aqs_Query'
          DataBinding.IsNullValueType = True
          Width = 74
        end
        object cxGrid1DBTableView1SQLType: TcxGridDBColumn
          DataBinding.FieldName = 'SQLType'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxComboBoxProperties'
          Properties.Items.Strings = (
            'Oracle'
            'MySql'
            'MariaDB'
            'PostgreSQL'
            'SQLite'
            'Firebird'
            'InterBase'
            'IBM DB2'
            'IBM Informix'
            'SAP Advantage'
            'SAP SQL Anywhere'
            'Microsoft Access'
            'Microsoft SQL Server'
            'MongoDB'
            'TeraData')
          Width = 71
        end
        object cxGrid1DBTableView1QueryType: TcxGridDBColumn
          DataBinding.FieldName = 'QueryType'
          DataBinding.IsNullValueType = True
        end
        object cxGrid1DBTableView1Detail: TcxGridDBColumn
          DataBinding.FieldName = 'Detail'
          DataBinding.IsNullValueType = True
        end
        object cxGrid1DBTableView1App: TcxGridDBColumn
          DataBinding.FieldName = 'App'
          DataBinding.IsNullValueType = True
        end
        object cxGrid1DBTableView1Owner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
          Width = 87
        end
        object cxGrid1DBTableView1Version: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          DataBinding.IsNullValueType = True
        end
        object cxGrid1DBTableView1Info: TcxGridDBColumn
          DataBinding.FieldName = 'Info'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxPopupEditProperties'
          Properties.HideSelection = False
          Properties.PopupControl = popupMemoEdit
          Properties.ValidationOptions = []
          Properties.OnCloseUp = cxGrid1DBTableView1InfoPropertiesCloseUp
          Properties.OnInitPopup = cxGrid1DBTableView1InfoPropertiesInitPopup
          Width = 168
        end
        object cxGrid1DBTableView1Prefilter_Prefix: TcxGridDBColumn
          DataBinding.FieldName = 'Prefilter_Prefix'
          DataBinding.IsNullValueType = True
          Visible = False
        end
        object cxGrid1DBTableView1LastModified: TcxGridDBColumn
          DataBinding.FieldName = 'LastModified'
          DataBinding.IsNullValueType = True
        end
      end
      object cxGrid1Level1: TcxGridLevel
        GridView = cxGrid1DBTableView1
      end
    end
    object cxGrid2: TcxGrid
      Left = 2
      Top = 507
      Width = 679
      Height = 180
      Align = alClient
      TabOrder = 1
      LookAndFeel.NativeStyle = False
      object cxGrid2DBTableView1: TcxGridDBTableView
        Navigator.Buttons.CustomButtons = <>
        Navigator.InfoPanel.Visible = True
        Navigator.Visible = True
        FindPanel.Behavior = fcbFilter
        FindPanel.DisplayMode = fpdmAlways
        FindPanel.Location = fplGroupByBox
        ScrollbarAnnotations.Active = True
        ScrollbarAnnotations.CustomAnnotations = <>
        OnFocusedRecordChanged = cxGrid2DBTableView1FocusedRecordChanged
        DataController.DataSource = dsSourceQueries
        DataController.Filter.Options = [fcoCaseInsensitive]
        DataController.Filter.PercentWildcard = '*'
        DataController.Filter.UnderscoreWildcard = '?'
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
        Filtering.ExpressionEditing = True
        Filtering.ColumnFilteredItemsList = True
        Filtering.ColumnFilteredItemsListShowFilteredItemsOnly = False
        FilterRow.Visible = True
        FilterRow.OperatorCustomization = True
        OptionsBehavior.NavigatorHints = True
        OptionsSelection.MultiSelect = True
        OptionsView.Footer = True
        OptionsView.Indicator = True
        OptionsView.ShowColumnFilterButtons = sfbAlways
        Styles.Content = cxStyle1
        object cxGrid2DBTableView1ID: TcxGridDBColumn
          DataBinding.FieldName = 'ID'
          DataBinding.IsNullValueType = True
          Width = 32
        end
        object cxGrid2DBTableView1SID: TcxGridDBColumn
          DataBinding.FieldName = 'SID'
          DataBinding.IsNullValueType = True
          Width = 39
        end
        object cxGrid2DBTableView1Source_UID: TcxGridDBColumn
          DataBinding.FieldName = 'Source_UID'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1BaseUID: TcxGridDBColumn
          DataBinding.FieldName = 'Base_UID'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1LastModified: TcxGridDBColumn
          DataBinding.FieldName = 'LastModified'
          DataBinding.IsNullValueType = True
          Width = 84
        end
        object cxGrid2DBTableView1App: TcxGridDBColumn
          DataBinding.FieldName = 'App'
          DataBinding.IsNullValueType = True
          Width = 35
        end
        object cxGrid2DBTableView1Version: TcxGridDBColumn
          DataBinding.FieldName = 'Version'
          DataBinding.IsNullValueType = True
          Width = 42
        end
        object cxGrid2DBTableView1Subclass: TcxGridDBColumn
          DataBinding.FieldName = 'Subclass'
          DataBinding.IsNullValueType = True
          Visible = False
          GroupIndex = 1
        end
        object cxGrid2DBTableView1Type: TcxGridDBColumn
          DataBinding.FieldName = 'Type'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Description: TcxGridDBColumn
          DataBinding.FieldName = 'Description'
          DataBinding.IsNullValueType = True
          Options.FilterRowOperator = foContains
          SortIndex = 0
          SortOrder = soAscending
          Width = 275
        end
        object cxGrid2DBTableView1HighCapacity: TcxGridDBColumn
          DataBinding.FieldName = 'HighCapacity'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1KeyFields: TcxGridDBColumn
          DataBinding.FieldName = 'KeyFields'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1DateRange: TcxGridDBColumn
          DataBinding.FieldName = 'UsesDateRange'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1EndDate1: TcxGridDBColumn
          DataBinding.FieldName = 'UsesEndDate'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Active: TcxGridDBColumn
          DataBinding.FieldName = 'Active'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Security_Level: TcxGridDBColumn
          DataBinding.FieldName = 'Security_Level'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Owner: TcxGridDBColumn
          DataBinding.FieldName = 'Owner'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Last_Run: TcxGridDBColumn
          DataBinding.FieldName = 'Last_Run'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Class: TcxGridDBColumn
          DataBinding.FieldName = 'Class'
          DataBinding.IsNullValueType = True
          Visible = False
          GroupIndex = 0
        end
        object cxGrid2DBTableView1StartDate: TcxGridDBColumn
          DataBinding.FieldName = 'StartDate'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1EndDate: TcxGridDBColumn
          DataBinding.FieldName = 'EndDate'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1InvnSelection: TcxGridDBColumn
          DataBinding.FieldName = 'InvnSelection'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Filter: TcxGridDBColumn
          DataBinding.FieldName = 'Filter'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Tag: TcxGridDBColumn
          DataBinding.FieldName = 'Tag'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1UseLayout: TcxGridDBColumn
          DataBinding.FieldName = 'UseLayout'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Fastload: TcxGridDBColumn
          DataBinding.FieldName = 'Fastload'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Time: TcxGridDBColumn
          DataBinding.FieldName = 'Time?'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Prefilter_Prefix: TcxGridDBColumn
          DataBinding.FieldName = 'Prefilter_Prefix'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1DynamicDate: TcxGridDBColumn
          DataBinding.FieldName = 'DynamicDate'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1X: TcxGridDBColumn
          DataBinding.FieldName = 'X'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Y: TcxGridDBColumn
          DataBinding.FieldName = 'Y'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1DMAType: TcxGridDBColumn
          DataBinding.FieldName = 'DMAType'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Info: TcxGridDBColumn
          DataBinding.FieldName = 'Info'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Column1: TcxGridDBColumn
          Caption = 'oldDateRange'
          DataBinding.FieldName = 'Daterange?'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Column2: TcxGridDBColumn
          Caption = 'OldEndDate'
          DataBinding.FieldName = 'EndDate?'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1ColumnNames: TcxGridDBColumn
          Caption = 'Column Names'
          DataBinding.FieldName = 'ColumnNames'
          DataBinding.IsNullValueType = True
          PropertiesClassName = 'TcxPopupEditProperties'
          Properties.LookupItemsSorted = True
          Properties.PopupControl = popupMemoEdit
          Properties.PopupSysPanelStyle = True
        end
        object cxGrid2DBTableView1UsesSubFilter: TcxGridDBColumn
          Caption = 'Sub Filter'
          DataBinding.FieldName = 'UsesSubFilter'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1SubFilterName: TcxGridDBColumn
          Caption = 'Sub Filter Name'
          DataBinding.FieldName = 'SubFilterName'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1UsesStoreFilter: TcxGridDBColumn
          DataBinding.FieldName = 'UsesStoreFilter'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1StoreFilterName: TcxGridDBColumn
          Caption = 'Store Filter Name'
          DataBinding.FieldName = 'StoreFilterName'
          DataBinding.IsNullValueType = True
        end
        object cxGrid2DBTableView1Column3: TcxGridDBColumn
          DataBinding.FieldName = 'EXECSQL'
          DataBinding.IsNullValueType = True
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
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      TabOrder = 2
      DesignSize = (
        679
        87)
      Height = 87
      Width = 679
      object cxButton1: TcxButton
        Left = 7
        Top = 4
        Width = 90
        Height = 25
        Caption = 'Show full SQL'
        LookAndFeel.NativeStyle = False
        TabOrder = 0
      end
      object cxShellComboBox1: TcxShellComboBox
        Left = 239
        Top = 3
        Anchors = [akTop, akRight]
        Properties.DropDownWidth = 350
        Properties.FileMask = '*.abs'
        Properties.Root.BrowseFolder = bfDrives
        Properties.ShowFullPath = sfpAlways
        Properties.StoreRelativePath = False
        Properties.ViewOptions = [scvoShowFiles]
        Properties.OnEditValueChanged = cxShellComboBox1PropertiesEditValueChanged
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 1
        Width = 436
      end
      object cxLabel3: TcxLabel
        Left = 196
        Top = 40
        Caption = 'Release Date'
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        Transparent = True
      end
      object cxDBTextEdit1: TcxDBTextEdit
        Left = 69
        Top = 35
        BeepOnEnter = False
        DataBinding.DataField = 'Version'
        DataBinding.DataSource = dsVersion
        Properties.ValidateOnEnter = True
        Properties.OnEditValueChanged = cxDBTextEdit1PropertiesEditValueChanged
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 3
        Width = 121
      end
      object Version: TcxLabel
        Left = 4
        Top = 40
        Caption = 'Version'
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        Transparent = True
      end
      object cxButton2: TcxButton
        Left = 534
        Top = 30
        Width = 123
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Update Alias Version'
        LookAndFeel.NativeStyle = False
        TabOrder = 5
      end
      object cxButton3: TcxButton
        Left = 69
        Top = 56
        Width = 121
        Height = 25
        Caption = 'Save Version'
        LookAndFeel.NativeStyle = False
        TabOrder = 6
        OnClick = cxButton3Click
      end
    end
    object cxSplitter3: TcxSplitter
      Left = 2
      Top = 437
      Width = 679
      Height = 10
      AlignSplitter = salTop
      Control = cxGrid1
    end
    object cxbUpdateAVersion: TcxButton
      Left = 272
      Top = 58
      Width = 121
      Height = 25
      Caption = 'Save Release Date'
      LookAndFeel.NativeStyle = False
      TabOrder = 5
    end
    object cxGroupBox3: TcxGroupBox
      Left = 2
      Top = 447
      Align = alTop
      PanelStyle.Active = True
      Style.BorderStyle = ebsNone
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      TabOrder = 6
      DesignSize = (
        679
        60)
      Height = 60
      Width = 679
      object cxlcbAreas: TcxLookupComboBox
        Left = 308
        Top = 6
        Anchors = [akTop, akRight]
        ParentFont = False
        Properties.DropDownAutoSize = True
        Properties.DropDownListStyle = lsFixedList
        Properties.KeyFieldNames = 'Area_Name'
        Properties.ListColumns = <
          item
            FieldName = 'Area_Name'
          end>
        Properties.ListOptions.SyncMode = True
        Properties.ListSource = dsAreas
        Style.Font.Charset = DEFAULT_CHARSET
        Style.Font.Color = clWindowText
        Style.Font.Height = -11
        Style.Font.Name = 'MS Sans Serif'
        Style.Font.Style = []
        Style.LookAndFeel.NativeStyle = False
        Style.IsFontAssigned = True
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 0
        Width = 158
      end
      object cxbUpdateQVersion: TcxButton
        Left = 521
        Top = 6
        Width = 137
        Height = 25
        Anchors = [akTop, akRight]
        Caption = 'Update Query Version'
        LookAndFeel.NativeStyle = False
        TabOrder = 1
      end
      object cxbDelete: TcxButton
        Left = 494
        Top = 5
        Width = 21
        Height = 21
        Anchors = [akTop, akRight]
        LookAndFeel.NativeStyle = False
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D360400000000000036000000280000001000000010000000010020000000
          000000000000C40E0000C40E0000000000000000000000000000000000000000
          00000000000100000007000000110000001A00000021000000220000001C0000
          0013000000090000000200000000000000000000000000000000000000000000
          000300000010210F0157522603A57B3803D9994605F5984505F67C3903DB5226
          03AB220F015F0000001500000004000000000000000000000000000000020000
          0012421F038A975117E9C98446FFDEA56BFFEBBA85FFECBC87FFE0A973FFCD8A
          4EFF995419ED421E02940000001A0000000400000000000000010000000D4421
          0486B2692CF8DEA46FFFF3C491FFF1BC83FFEDB377FFEBAF72FFEBB076FFEBB6
          7DFFDDA46BFFB16829FA421E02940000001500000001000000052312034D9A58
          1EE5E1AC78FFF7CEA2FFF7C999FFF4C592FFF2BE86FFEFB77BFFEDB173FFEBAE
          6FFFEBB173FFDC9F64FF985015ED220F015D000000080000000A5B310D98D296
          5CFFFCDCB4FFFBD6ADFFF9D1A5FFF8CD9EFFF5C997FFF3C28CFFF0BA80FFEFB5
          78FFECB072FFEDB478FFC77F3FFF522603A8000000120000000E90511BCFEAC3
          98FFE5B98DFFCA874DFFBA6D2CFFC07333FFC07333FFC47A3BFFC47A3BFFC77E
          3FFFD38D4FFFE2A468FFDB9B5DFF7B3903D90000001A0000000FBA702CF1F9E3
          C8FFC8874DFFF9F5F0FFF9F5F0FFFCF9F6FFFCF9F6FFFCFBF9FFFEFBFAFFF9F5
          F0FFF9F5F0FFD28E51FFEBB378FF984706F50000001E0000000EC57C3AF1FBEB
          D2FFC5854AFFF9F5F0FFF9F5F0FFF9F5EFFFF9F5F0FFFBF8F3FFFBF8F5FFF9F5
          F0FFF9F5F0FFD28E52FFEDB980FF984807F40000001D0000000AA76F3ACBF6E0
          C4FFE4C09AFFC5844AFFB56422FFB96B2AFFB96B2AFFBF7333FFBF7333FFC379
          39FFD19055FFE8B37DFFE0A970FF7C3C06D5000000160000000674502F8FF2CE
          A8FFFFF6E5FFFDEED1FFFDECCFFFFDEBCCFFFDE8C9FFFDE6C4FFFCE2BFFFFBE0
          BAFFFBDDB5FFFBD8ADFFCD8C4EFF542A059F0000000E0000000231231641CF9E
          6DE3FBEDDDFFFEF4E0FFFEEFD3FFFDEDD0FFFDEBCEFFFDEACBFFFDE8C7FFFCE7
          C3FFFBE4C2FFE5B887FF9D5B1FE5231103510000000600000000000000066147
          2D74EBC295F8FDF3E5FFFFF9EDFFFEF4DFFFFDF0D6FFFDEED2FFFDEED6FFFEEE
          D5FFEBC79EFFC07C3DF7482607820000000D0000000100000000000000010000
          000761482E74D3A576E3F8DFC2FFFDF4E8FFFFFCF8FFFEF9F0FFF7E3CBFFE6B8
          88FFB17136E34E2B0C7F0000000E000000020000000000000000000000000000
          0001000000053125183F7857378CB37D4AC9D89352F0D38B48F0A66A33CB6C43
          1E922B1A0A470000000A00000002000000000000000000000000000000000000
          0000000000000000000200000005000000080000000A0000000B0000000A0000
          00070000000300000001000000000000000000000000}
        TabOrder = 2
        OnClick = cxbDeleteClick
      end
      object cxbAdd: TcxButton
        Left = 472
        Top = 5
        Width = 21
        Height = 21
        Anchors = [akTop, akRight]
        LookAndFeel.NativeStyle = False
        OptionsImage.Glyph.SourceDPI = 96
        OptionsImage.Glyph.Data = {
          424D360400000000000036000000280000001000000010000000010020000000
          000000000000C40E0000C40E0000000000000000000000000000000000000000
          00000000000100000007000000110000001A00000021000000220000001C0000
          0013000000090000000200000000000000000000000000000000000000000000
          000300000010210F0157522603A57B3803D9994605F5984505F67C3903DB5226
          03AB220F015F0000001500000004000000000000000000000000000000020000
          0012421F038A975117E9C98446FFDEA56BFFEBBA85FFECBC87FFE0A973FFCD8A
          4EFF995419ED421E02940000001A0000000400000000000000010000000D4421
          0486B2692CF8DEA46FFFF3C491FFE2A66BFFD08A4BFFD18B4CFFE0A064FFEBB6
          7DFFDDA46BFFB16829FA421E02940000001500000001000000052312034D9A58
          1EE5E1AC78FFF7CEA2FFF7C999FFD18D50FFF9F5F0FFF9F5F0FFD28C4DFFEBAE
          6FFFEBB173FFDC9F64FF985015ED220F015D000000080000000A5B310D98D296
          5CFFFCDCB4FFFBD6ADFFF9D1A5FFC47939FFF9F5F0FFF9F5F0FFC87F40FFEFB5
          78FFECB072FFEDB478FFC77F3FFF522603A8000000120000000E90511BCFEAC3
          98FFE5B98DFFCA874DFFBA6D2CFFC07333FFF9F5F0FFF9F5F0FFC47A3BFFC77E
          3FFFD38D4FFFE2A468FFDB9B5DFF7B3903D90000001A0000000FBA702CF1F9E3
          C8FFC8874DFFF9F5F0FFF9F5F0FFFCF9F6FFFCF9F6FFFCFBF9FFFEFBFAFFF9F5
          F0FFF9F5F0FFD28E51FFEBB378FF984706F50000001E0000000EC57C3AF1FBEB
          D2FFC5854AFFF9F5F0FFF9F5F0FFF9F5EFFFF9F5F0FFFBF8F3FFFBF8F5FFF9F5
          F0FFF9F5F0FFD28E52FFEDB980FF984807F40000001D0000000AA76F3ACBF6E0
          C4FFE4C09AFFC5844AFFB56422FFB96B2AFFF9F4EFFFF9F6F2FFBF7333FFC379
          39FFD19055FFE8B37DFFE0A970FF7C3C06D5000000160000000674502F8FF2CE
          A8FFFFF6E5FFFDEED1FFFDECCFFFB46421FFF9F5F0FFF9F5F0FFBA6C2BFFFBE0
          BAFFFBDDB5FFFBD8ADFFCD8C4EFF542A059F0000000E0000000231231641CF9E
          6DE3FBEDDDFFFEF4E0FFFEEFD3FFC5844BFFF9F5F0FFF9F5F0FFCA894FFFFCE7
          C3FFFBE4C2FFE5B887FF9D5B1FE5231103510000000600000000000000066147
          2D74EBC295F8FDF3E5FFFFF9EDFFE5C39FFFC5854CFFC8884FFFE6C19BFFFEEE
          D5FFEBC79EFFC07C3DF7482607820000000D0000000100000000000000010000
          000761482E74D3A576E3F8DFC2FFFDF4E8FFFFFCF8FFFEF9F0FFF7E3CBFFE6B8
          88FFB17136E34E2B0C7F0000000E000000020000000000000000000000000000
          0001000000053125183F7857378CB37D4AC9D89352F0D38B48F0A66A33CB6C43
          1E922B1A0A470000000A00000002000000000000000000000000000000000000
          0000000000000000000200000005000000080000000A0000000B0000000A0000
          00070000000300000001000000000000000000000000}
        TabOrder = 3
        OnClick = cxbAddClick
      end
      object btnEditInfo: TcxButton
        Left = 4
        Top = 2
        Width = 86
        Height = 25
        Caption = 'Edit Info'
        LookAndFeel.NativeStyle = False
        TabOrder = 4
        OnClick = btnEditInfoClick
      end
      object cxteCurrentAreaNames: TcxTextEdit
        Left = 295
        Top = 37
        Anchors = [akTop, akRight]
        Style.LookAndFeel.NativeStyle = False
        StyleDisabled.LookAndFeel.NativeStyle = False
        StyleFocused.LookAndFeel.NativeStyle = False
        StyleHot.LookAndFeel.NativeStyle = False
        TabOrder = 5
        Text = 'cxteCurrentAreaNames'
        Width = 321
      end
      object cxLabel1: TcxLabel
        Left = 229
        Top = 6
        Anchors = [akTop, akRight]
        Caption = 'Area Selection'
        Transparent = True
      end
      object cxLabel2: TcxLabel
        Left = 180
        Top = 40
        Anchors = [akTop, akRight]
        Caption = 'Current Record Areas'
        Transparent = True
      end
    end
    object cxDBDateEdit1: TcxDBDateEdit
      Left = 272
      Top = 38
      DataBinding.DataField = 'Released'
      DataBinding.DataSource = dsVersion
      Properties.ImmediatePost = True
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 4
      Width = 121
    end
    object cbSkinSelector: TcxComboBox
      Left = 418
      Top = 63
      Style.LookAndFeel.NativeStyle = False
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 7
      Width = 121
    end
  end
  object popupMemoEdit: TcxMemo
    Left = 430
    Top = 162
    Properties.ScrollBars = ssBoth
    TabOrder = 3
    Visible = False
    Height = 181
    Width = 288
  end
  object dxStatusBar1: TdxStatusBar
    Left = 0
    Top = 689
    Width = 1484
    Height = 20
    Panels = <>
    PaintStyle = stpsUseLookAndFeel
    LookAndFeel.NativeStyle = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
  end
  object gbSQL: TcxGroupBox
    Left = 968
    Top = 0
    Align = alRight
    PanelStyle.Active = True
    TabOrder = 5
    Height = 689
    Width = 516
    object cxDBMemo2: TcxDBMemo
      Left = 257
      Top = 2
      Hint = 'Select SQL'
      Align = alClient
      DataBinding.DataField = 'SQL'
      DataBinding.DataSource = dsSourceQueries
      ParentFont = False
      Properties.ScrollBars = ssBoth
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Consolas'
      Style.Font.Style = []
      Style.LookAndFeel.NativeStyle = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 0
      Height = 685
      Width = 257
    end
    object cxDBMemo3: TcxDBMemo
      Left = 2
      Top = 2
      Hint = 'SQL for Execution'
      Align = alLeft
      DataBinding.DataField = 'EXECSQL'
      DataBinding.DataSource = dsSourceQueries
      ParentFont = False
      Properties.ScrollBars = ssBoth
      Style.Font.Charset = ANSI_CHARSET
      Style.Font.Color = clWindowText
      Style.Font.Height = -11
      Style.Font.Name = 'Consolas'
      Style.Font.Style = []
      Style.LookAndFeel.NativeStyle = False
      Style.IsFontAssigned = True
      StyleDisabled.LookAndFeel.NativeStyle = False
      StyleFocused.LookAndFeel.NativeStyle = False
      StyleHot.LookAndFeel.NativeStyle = False
      TabOrder = 1
      Height = 685
      Width = 245
    end
    object cxSplitter4: TcxSplitter
      Left = 247
      Top = 2
      Width = 10
      Height = 685
    end
  end
  object cxSplitter2: TcxSplitter
    Left = 958
    Top = 0
    Width = 10
    Height = 689
    AlignSplitter = salRight
  end
  object cxGroupBox1: TcxGroupBox
    Left = 0
    Top = 709
    Align = alBottom
    PanelStyle.Active = True
    TabOrder = 7
    Height = 45
    Width = 1484
  end
  object ABSDatabase1: TABSDatabase
    CurrentVersion = '7.93 '
    DatabaseFileName = 'Source\RP9\RP9.abs'
    DatabaseName = 'FQContent'
    Exclusive = False
    Password = 'Ja*He!54Af'
    HandleShared = True
    MaxConnections = 500
    MultiUser = True
    SessionName = 'Default'
    Left = 336
    Top = 88
  end
  object ABSTable1: TABSTable
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    BeforePost = ABSTable1BeforePost
    TableName = 'AliasQueries'
    Exclusive = False
    Left = 400
    Top = 88
  end
  object tSourceQuery: TABSTable
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    BeforePost = tSourceQueryBeforePost
    StoreDefs = True
    IndexDefs = <
      item
        Name = 'RECID'
        DescFields = 'ID'
        Fields = 'ID'
        Options = [ixPrimary, ixDescending]
      end
      item
        Name = 'Description'
        DescFields = 'ID'
        Fields = 'Description;Class;Subclass;ID'
        Options = [ixUnique]
      end
      item
        Name = 'Class'
        Fields = 'Class;Subclass;Description;ID'
        Options = [ixUnique]
      end
      item
        Name = 'SID'
        Fields = 'SID'
      end
      item
        Name = 'UID'
        Fields = 'Source_UID'
      end>
    FieldDefs = <
      item
        Name = 'ID'
        DataType = ftAutoInc
      end
      item
        Name = 'SID'
        DataType = ftString
        Size = 15
      end
      item
        Name = 'Source_UID'
        DataType = ftGuid
        Size = 38
      end
      item
        Name = 'Class'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Subclass'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'Type'
        DataType = ftWideString
        Size = 5
      end
      item
        Name = 'Description'
        DataType = ftWideString
        Size = 100
      end
      item
        Name = 'Active'
        DataType = ftBoolean
      end
      item
        Name = 'SQL'
        DataType = ftMemo
      end
      item
        Name = 'HighCapacity'
        DataType = ftBoolean
      end
      item
        Name = 'Security_Level'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'KeyFields'
        DataType = ftString
        Size = 100
      end
      item
        Name = 'Last_Run'
        DataType = ftDateTime
      end
      item
        Name = 'DynamicDate'
        DataType = ftWideString
        Size = 50
      end
      item
        Name = 'X'
        DataType = ftInteger
      end
      item
        Name = 'Y'
        DataType = ftInteger
      end
      item
        Name = 'StartDate'
        DataType = ftDateTime
      end
      item
        Name = 'EndDate'
        DataType = ftDateTime
      end
      item
        Name = 'UsesDateRange'
        DataType = ftBoolean
      end
      item
        Name = 'InvnSelection'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'UsesEndDate'
        DataType = ftBoolean
      end
      item
        Name = 'Filter'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'Tag'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'App'
        Attributes = [faRequired]
        DataType = ftString
        Size = 10
      end
      item
        Name = 'UseLayout'
        DataType = ftBoolean
      end
      item
        Name = 'Owner'
        DataType = ftWideString
        Size = 20
      end
      item
        Name = 'Version'
        DataType = ftString
        Size = 10
      end
      item
        Name = 'Fastload'
        DataType = ftBoolean
      end
      item
        Name = 'Time'
        DataType = ftBoolean
      end
      item
        Name = 'Prefilter_Prefix'
        DataType = ftString
        Size = 20
      end
      item
        Name = 'LastModified'
        DataType = ftDateTime
      end
      item
        Name = 'QuerySettings'
        DataType = ftMemo
      end
      item
        Name = 'DMAType'
        DataType = ftString
        Size = 30
      end
      item
        Name = 'Info'
        DataType = ftWideMemo
      end
      item
        Name = 'DateRange?'
        DataType = ftBoolean
      end
      item
        Name = 'EndDate?'
        DataType = ftBoolean
      end
      item
        Name = 'ColumnNames'
        DataType = ftMemo
      end>
    TableName = 'QueryRegister'
    Exclusive = False
    Left = 624
    Top = 440
  end
  object DataSource1: TDataSource
    DataSet = ABSTable1
    Left = 456
    Top = 80
  end
  object dsSourceQueries: TDataSource
    DataSet = tSourceQuery
    Left = 720
    Top = 448
  end
  object tAreas: TABSTable
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    TableName = 'Areas'
    Exclusive = False
    Left = 440
    Top = 248
  end
  object dsAreas: TDataSource
    DataSet = tAreas
    Left = 352
    Top = 288
  end
  object tAreaMembers: TABSTable
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    TableName = 'AreaMembers'
    Exclusive = False
    Left = 400
    Top = 448
  end
  object qAreaListbyUID: TABSQuery
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    SQL.Strings = (
      'SELECT '
      '  Area_Name'
      'FROM '
      '  AreaMembers'
      'LEFT JOIN'
      '  Areas'
      'ON '
      '  AreaMembers.Area_ID = Areas.Area_ID'
      'WHERE AreaMembers.Source_UID=:S_UID'
      '  '
      'ORDER BY '
      '  Area_Name')
    Left = 328
    Top = 528
    ParamData = <
      item
        DataType = ftUnknown
        Name = 'S_UID'
        ParamType = ptUnknown
      end>
  end
  object tVersion: TABSTable
    CurrentVersion = '7.93 '
    DatabaseName = 'FQContent'
    InMemory = False
    ReadOnly = False
    TableName = 'Version'
    Exclusive = False
    Left = 552
    Top = 152
  end
  object dsVersion: TDataSource
    DataSet = tVersion
    Left = 616
    Top = 160
  end
  object dxSkinController1: TdxSkinController
    NativeStyle = True
    ScrollbarMode = sbmHybrid
    SkinName = 'UserSkin'
    Left = 184
    Top = 192
  end
  object cxStyleRepository1: TcxStyleRepository
    PixelsPerInch = 96
    object cxStyle1: TcxStyle
      AssignedValues = [svFont]
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Consolas'
      Font.Style = []
    end
  end
end
