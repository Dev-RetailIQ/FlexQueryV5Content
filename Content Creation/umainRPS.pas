unit umainRPS;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics,
  Controls, Forms, Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, ComCtrls, ShlObj,
  cxShellCommon, cxMaskEdit, cxDropDownEdit, cxShellComboBox, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxGroupBox, cxSplitter, cxTextEdit, cxMemo,
  cxDBEdit, Menus, StdCtrls, cxButtons, ABSMain, cxNavigator,
  dxSkinOffice2013White,
   uVIQUtils, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, ufrminfo,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, strutils, cxLabel, cxCalendar,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
   dxSkinsdxStatusBarPainter, dxStatusBar,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinTheBezier,
  dxSkinsForm, dxDateRanges, dxSkinOffice2019Colorful, dxScrollbarAnnotations,
  dxSkinBasic, dxSkinOffice2019White;


type
  TfrmMain = class(TForm)
    cxDBMemo1: TcxDBMemo;
    cxSplitter1: TcxSplitter;
    gbMain: TcxGroupBox;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGroupBox2: TcxGroupBox;
    cxSplitter3: TcxSplitter;
    cxButton1: TcxButton;
    cxShellComboBox1: TcxShellComboBox;
    ABSDatabase1: TABSDatabase;
    tAlias: TABSTable;
    tSourceQuery: TABSTable;
    dsAlias: TDataSource;
    dsSourceQueries: TDataSource;
    cxGrid2DBTableView1ID: TcxGridDBColumn;
    cxGrid2DBTableView1SID: TcxGridDBColumn;
    cxGrid2DBTableView1Class: TcxGridDBColumn;
    cxGrid2DBTableView1Subclass: TcxGridDBColumn;
    cxGrid2DBTableView1Type: TcxGridDBColumn;
    cxGrid2DBTableView1Description: TcxGridDBColumn;
    cxGrid2DBTableView1Security_Level: TcxGridDBColumn;
    cxGrid2DBTableView1Active: TcxGridDBColumn;
    cxGrid2DBTableView1Last_Run: TcxGridDBColumn;
    cxGrid2DBTableView1StartDate: TcxGridDBColumn;
    cxGrid2DBTableView1EndDate: TcxGridDBColumn;
    cxGrid2DBTableView1DateRange: TcxGridDBColumn;
    cxGrid2DBTableView1InvnSelection: TcxGridDBColumn;
    cxGrid2DBTableView1EndDate1: TcxGridDBColumn;
    cxGrid2DBTableView1Filter: TcxGridDBColumn;
    cxGrid2DBTableView1Tag: TcxGridDBColumn;
    cxGrid2DBTableView1App: TcxGridDBColumn;
    cxGrid2DBTableView1UseLayout: TcxGridDBColumn;
    cxGrid2DBTableView1Owner: TcxGridDBColumn;
    cxGrid2DBTableView1Version: TcxGridDBColumn;
    cxGrid2DBTableView1Fastload: TcxGridDBColumn;
    cxGrid2DBTableView1Time: TcxGridDBColumn;
    cxGrid2DBTableView1Prefilter_Prefix: TcxGridDBColumn;
    cxGrid2DBTableView1LastModified: TcxGridDBColumn;
    cxbUpdateAVersion: TcxButton;
    cxGrid2DBTableView1Source_UID: TcxGridDBColumn;
    cxGrid2DBTableView1HighCapacity: TcxGridDBColumn;
    cxGrid2DBTableView1KeyFields: TcxGridDBColumn;
    cxGrid2DBTableView1DynamicDate: TcxGridDBColumn;
    cxGrid2DBTableView1X: TcxGridDBColumn;
    cxGrid2DBTableView1Y: TcxGridDBColumn;
    cxGrid2DBTableView1DMAType: TcxGridDBColumn;
    cxGrid2DBTableView1Info: TcxGridDBColumn;
    cxGroupBox3: TcxGroupBox;
    cxlcbAreas: TcxLookupComboBox;
    cxbUpdateQVersion: TcxButton;
    cxbDelete: TcxButton;
    cxbAdd: TcxButton;
    tAreas: TABSTable;
    dsAreas: TDataSource;
    tAreaMembers: TABSTable;
    btnEditInfo: TcxButton;
    cxGrid2DBTableView1Column1: TcxGridDBColumn;
    cxGrid2DBTableView1Column2: TcxGridDBColumn;
    qAreaListbyUID: TABSQuery;
    cxGrid2DBTableView1UsesSubFilter: TcxGridDBColumn;
    cxGrid2DBTableView1SubFilterName: TcxGridDBColumn;
    cxGrid2DBTableView1UsesStoreFilter: TcxGridDBColumn;
    cxGrid2DBTableView1StoreFilterName: TcxGridDBColumn;
    cxGrid2DBTableView1ColumnNames: TcxGridDBColumn;
    popupMemoEdit: TcxMemo;
    cxteCurrentAreaNames: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxGrid2DBTableView1BaseUID: TcxGridDBColumn;
    tVersion: TABSTable;
    dsVersion: TDataSource;
    cxLabel3: TcxLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    Version: TcxLabel;
    cxButton2: TcxButton;
    cxButton3: TcxButton;
    cbSkinSelector: TcxComboBox;
    dxStatusBar1: TdxStatusBar;
    dxSkinController1: TdxSkinController;
    cxGrid1DBTableView1Alias_Group: TcxGridDBColumn;
    cxGrid1DBTableView1Aqs_Alias: TcxGridDBColumn;
    cxGrid1DBTableView1Alias_Type: TcxGridDBColumn;
    cxGrid1DBTableView1Aqs_Query: TcxGridDBColumn;
    cxGrid1DBTableView1App: TcxGridDBColumn;
    cxGrid1DBTableView1Owner: TcxGridDBColumn;
    cxGrid1DBTableView1Version: TcxGridDBColumn;
    cxGrid1DBTableView1Prefilter_Prefix: TcxGridDBColumn;
    cxGrid1DBTableView1LastModified: TcxGridDBColumn;
    cxGrid1DBTableView1Info: TcxGridDBColumn;
    cxGrid1DBTableView1SQLType: TcxGridDBColumn;
    gbSQL: TcxGroupBox;
    cxDBMemo2: TcxDBMemo;
    cxDBMemo3: TcxDBMemo;
    cxSplitter2: TcxSplitter;
    cxSplitter4: TcxSplitter;
    cxGroupBox1: TcxGroupBox;
    cxGrid1DBTableView1QueryType: TcxGridDBColumn;
    cxGrid1DBTableView1Detail: TcxGridDBColumn;
    procedure cxShellComboBox1PropertiesEditValueChanged(Sender: TObject);
    procedure tAliasBeforePost(DataSet: TDataSet);
    procedure tSourceQueryBeforePost(DataSet: TDataSet);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure cxbAddClick(Sender: TObject);
    procedure cxbDeleteClick(Sender: TObject);
    procedure btnEditInfoClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cxDBTextEdit1PropertiesEditValueChanged(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure cxGrid1DBTableView1InfoPropertiesInitPopup(Sender: TObject);
    procedure cxGrid1DBTableView1InfoPropertiesCloseUp(Sender: TObject);
    procedure cxGrid2DBTableView1CellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }

    Function GetAssignedAreaNames(Src_UID: String): String;
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

{$R *.dfm}

procedure TfrmMain.tAliasBeforePost(DataSet: TDataSet);
begin
  tAlias.FieldByName('LastModified').asDateTime := now;
  tAlias.FieldByName('Version').asString :=  tVersion.FieldByName('Version').AsString;
end;

procedure TfrmMain.tSourceQueryBeforePost(DataSet: TDataSet);
begin
  if not Tversion.Active then
    tVersion.Open;
  if not tSourceQuery.Active then
   tSourceQuery.Open;
   tSourceQuery.FieldByName('LastModified').asDateTime := now;
   tSourceQuery.FieldByName('Version').asString :=  tVersion.FieldByName('Version').AsString;
   if tSourceQuery.FieldByName('Source_UID').asString = '' then
     tSourceQuery.FieldByName('Source_UID').asString := GetGUID;

   //showmessage(absTable2.FieldByName('LastModified').asString);
end;

procedure TfrmMain.btnEditInfoClick(Sender: TObject);
var
  infoFilePath, infoFileName: String;

begin
  infoFilePath := IncludeTrailingPathDelimiter(ExtractFilePath(ABSDatabase1.DatabaseFileName));
  infoFileName := rightStr(ABSDatabase1.DatabaseFileName, length(ABSDatabase1.DatabaseFileName)-length(InfoFilePath));
  infoFileName := leftStr(infoFileName, length(infoFileName)-4) + 'info.abs';

  frminfo.DBInfo.DatabaseFileName  := InfoFilePath + InfoFileName;
  frmInfo.ShowModal;

end;

procedure TfrmMain.cxbAddClick(Sender: TObject);
var
  msgString: String;
begin
  if not tAreaMembers.Active then tAreamembers.Open;
  if (cxlcbAreas.ItemIndex <>-1) then
  begin
    msgString := 'Add ' + tSourceQuery.FieldByName('Description').AsString +   ' to '+ cxlcbAreas.Text +' area ('
       + tAreas.FieldByName('Area_ID').AsString +')?';
    if MessageDlg(msgString,mtConfirmation, mbOKCancel, 0) = mrok then
    begin

      if not tAreaMembers.Locate('Area_ID;Source_UID',
        varArrayof([tAreas.FieldByName('Area_ID').AsInteger, tSourceQuery.FieldByName('Source_UID').AsString]), [])  then
      begin
        tAreaMembers.Append;
        tAreaMembers.FieldbyName('Area_ID').asInteger := tAreas.FieldByName('Area_ID').AsInteger;
        tAreaMembers.FieldbyName('Source_UID').asString := tSourceQuery.FieldByName('Source_UID').AsString;
        tAreaMembers.Post;
      end;

    end;

  end;

end;

procedure TfrmMain.cxbDeleteClick(Sender: TObject);
var
  msgString: String;
begin
  if not tAreaMembers.Active then tAreamembers.Open;
  if (cxlcbAreas.ItemIndex <>-1) and
    tAreaMembers.Locate('Area_ID;Source_UID',
        varArrayof([tAreas.FieldByName('Area_ID').AsInteger, tSourceQuery.FieldByName('Source_UID').AsString]), []) then
  begin
    msgString := 'Delete ' + tSourceQuery.FieldByName('Description').AsString +   ' from '+ cxlcbAreas.Text +' area ('
       + tAreas.FieldByName('Area_ID').AsString +')?';
    if MessageDlg(msgString,mtConfirmation, mbOKCancel, 0) = mrok then
    begin

      if  tAreaMembers.Locate('Area_ID;Source_UID',
        varArrayof([tAreas.FieldByName('Area_ID').AsInteger, tSourceQuery.FieldByName('Source_UID').AsString]), [])  then
      begin
        tAreaMembers.Delete;

      end;

    end;

  end
  else
  begin
    showmessage('Nothing to Delete');
  end;
end;

procedure TfrmMain.cxButton3Click(Sender: TObject);
begin

   cxdbtextEdit1.PostEditValue;

end;

procedure TfrmMain.cxDBTextEdit1PropertiesEditValueChanged(Sender: TObject);
begin
  //cxdbtextEdit1.PostEditValue;
  if tVersion.State = dsEdit then
    tversion.Post;
end;

procedure TfrmMain.cxGrid1DBTableView1InfoPropertiesCloseUp(Sender: TObject);
begin
  if tAlias.FieldByName('Info').AsString <> popupMemoEdit.Lines.Text then
  begin
    if messagedlg('Save?',mtConfirmation, mbOKCancel, 0) = mrOK then
    begin
      tAlias.Edit;
      tAlias.FieldByName('Info').AsString := popupMemoEdit.Lines.Text;
      tAlias.Post;
    end;
  end;
end;

procedure TfrmMain.cxGrid1DBTableView1InfoPropertiesInitPopup(Sender: TObject);
begin
  popupMemoEdit.Lines.Text := tAlias.FieldByName('Info').AsString;
end;

procedure TfrmMain.cxGrid2DBTableView1CellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
begin
  showmessage('Mouse Clicked');
end;

procedure TfrmMain.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
  if (tSourceQuery.FieldByName('Source_UID').asString = '') and (tSourceQuery.Active) and (tSourceQuery.State <> dsEdit) then
  begin
   tSourceQuery.Edit;
   tSourceQuery.FieldByName('Source_UID').asString := GetGUID;
   tSourceQuery.Post;
   tSourceQuery.Refresh;
  end;
  cxteCurrentAreaNames.Text :=  GetAssignedAreaNames(tSourceQuery.FieldByName('Source_UID').asString );
end;

procedure TfrmMain.cxShellComboBox1PropertiesEditValueChanged(Sender: TObject);
begin
  //showmessage(cxShellCombobox1.AbsolutePath);
  if not fileExists(cxShellComboBox1.AbsolutePath) then
    Exit;

   tAlias.Close;
   try
     tSourceQuery.Close;
   except on e: Exception do
    showmessage('Error Closing SourceQueryTable: ' + e.Message);
  end;
    tAreas.Close;
    tVersion.Close;
    qAreaListbyUID.Close;
  try

    absDatabase1.Close;
  except on e: Exception do
    showmessage('Error Closing database: ' + e.Message);
  end;
  absDatabase1.DatabaseFileName := cxShellCombobox1.AbsolutePath;
  absDatabase1.Open;

  tAlias.Open;
  tSourceQuery.Open;
  tAreas.Open;
  tVersion.Open;
  qAreaListbyUID.Open;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
begin
  cxShellComboBox1.AbsolutePath := includeTrailingPathDelimiter(extractFilePath(paramstr(0)))+ 'Source\RPPRISM\RPPRISM.abs';
  cxdbTextEdit1.Properties.ImmediatePost := True;

end;

procedure TfrmMain.FormShow(Sender: TObject);
begin
  //cbSkinSelector.Properties.Items.Text := SkinProvider1.
  absDatabase1.Open;
 tAlias.Open;
 tSourceQuery.Open;
 tareas.Open;
 tVersion.Open;
 try
   //cxShellCombobox1.AbsolutePath := includeTrailingPathDelimiter(extractFilePath(paramstr(0))) + AbsDatabase1.DatabaseFileName;
 except on e: Exception do
   //ShowMessage('Error setting initial Path: ' + e.Message);
 end;
 tversion.Open;
  tVersion.Edit;
  tVersion.FieldByName('Version').AsString := FormatDatetime('yyyymm', now);
  tVersion.Post;

end;

function TfrmMain.GetAssignedAreaNames(Src_UID: String): String;
var
  AreaStringList: TStringList;
begin
  Result := '';
  if (tSourceQuery.Active) and (Src_UID>'') then
  begin

    AreaStringList := tStringList.Create;
    //qAreaListbyUID.ParamByName('S_UID').AsString := tSourceQuery.FieldByName('Source_UID').AsString;
    qAreaListbyUID.Close;
    qAreaListbyUID.SQL[8] := 'WHERE AreaMembers.Source_UID=' + #39 + tSourceQuery.FieldByName('Source_UID').AsString + #39;
    qAreaListbyUID.Open;
    qAreaListbyUID.First;
    while not qAreaListbyUID.Eof do
    begin
      if Result >'' then Result := Result + ',';

      Result := Result + qAreaListbyUID.FieldByName('Area_Name').AsString;
      qAreaListbyUID.Next;
    end;
  end;

    FreeAndNil(AreaStringList);
    qAreaListbyUID.Close;
end;

end.
