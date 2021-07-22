unit ufrmInfoRPS;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGroupBox, Vcl.Menus, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, Data.DB, cxDBData, cxDBEdit, cxImage, ABSMain, cxTextEdit,
  cxMemo, cxRichEdit, cxDBRichEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  Vcl.StdCtrls, cxButtons, cxSplitter, strutils, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, cxLabel,
  dxSkinTheBezier, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxSkinBasic,
  dxSkinOffice2019White, dxScrollbarAnnotations;

type
  TfrmInfo = class(TForm)
    cxGroupBox1: TcxGroupBox;
    cxGroupBox2: TcxGroupBox;
    cxSplitter1: TcxSplitter;
    cxGroupBox3: TcxGroupBox;
    cxButton1: TcxButton;
    cxGrid2: TcxGrid;
    cxGrid2DBTableView1: TcxGridDBTableView;
    cxGrid2DBTableView1ID: TcxGridDBColumn;
    cxGrid2DBTableView1SID: TcxGridDBColumn;
    cxGrid2DBTableView1LastModified: TcxGridDBColumn;
    cxGrid2DBTableView1App: TcxGridDBColumn;
    cxGrid2DBTableView1Version: TcxGridDBColumn;
    cxGrid2DBTableView1Class: TcxGridDBColumn;
    cxGrid2DBTableView1Subclass: TcxGridDBColumn;
    cxGrid2DBTableView1Type: TcxGridDBColumn;
    cxGrid2DBTableView1Description: TcxGridDBColumn;
    cxGrid2DBTableView1HighCapacity: TcxGridDBColumn;
    cxGrid2DBTableView1KeyFields: TcxGridDBColumn;
    cxGrid2DBTableView1DateRange: TcxGridDBColumn;
    cxGrid2DBTableView1EndDate1: TcxGridDBColumn;
    cxGrid2DBTableView1Active: TcxGridDBColumn;
    cxGrid2DBTableView1Security_Level: TcxGridDBColumn;
    cxGrid2DBTableView1Owner: TcxGridDBColumn;
    cxGrid2DBTableView1Last_Run: TcxGridDBColumn;
    cxGrid2DBTableView1StartDate: TcxGridDBColumn;
    cxGrid2DBTableView1EndDate: TcxGridDBColumn;
    cxGrid2DBTableView1InvnSelection: TcxGridDBColumn;
    cxGrid2DBTableView1Filter: TcxGridDBColumn;
    cxGrid2DBTableView1Tag: TcxGridDBColumn;
    cxGrid2DBTableView1UseLayout: TcxGridDBColumn;
    cxGrid2DBTableView1Fastload: TcxGridDBColumn;
    cxGrid2DBTableView1Time: TcxGridDBColumn;
    cxGrid2DBTableView1Prefilter_Prefix: TcxGridDBColumn;
    cxGrid2DBTableView1DynamicDate: TcxGridDBColumn;
    cxGrid2DBTableView1X: TcxGridDBColumn;
    cxGrid2DBTableView1Y: TcxGridDBColumn;
    cxGrid2DBTableView1DMAType: TcxGridDBColumn;
    cxGrid2DBTableView1Info: TcxGridDBColumn;
    cxGrid2DBTableView1Source_UID: TcxGridDBColumn;
    cxGrid2Level1: TcxGridLevel;
    dbricheditInfo: TcxDBRichEdit;
    DBInfo: TABSDatabase;
    tInfo: TABSTable;
    dsInfo: TDataSource;
    dsfieldnames: TDataSource;
    procedure cxButton1Click(Sender: TObject);
    procedure cxGrid2DBTableView1FocusedRecordChanged(
      Sender: TcxCustomGridTableView; APrevFocusedRecord,
      AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInfo: TfrmInfo;

implementation

{$R *.dfm}

uses umain;

procedure TfrmInfo.cxButton1Click(Sender: TObject);
begin
  close;

end;

procedure TfrmInfo.cxGrid2DBTableView1FocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
begin
 if not tInfo.Active then
   tInfo.Open;

 if not tInfo.Locate('Source_UID', frmMain.tSourceQuery.FieldbyName('Source_UID').asString, []) then
 begin
   tInfo.Append;
   tInfo.FieldbyName('Source_UID').asString := frmMain.tSourceQuery.FieldbyName('Source_UID').asString
 end;
end;

procedure TfrmInfo.FormShow(Sender: TObject);
var
  dbfileName: String;
begin
 //  dbFileName := leftStr(frmMain.ABSDatabase1.DatabaseFileName, length(frmMain.ABSDatabase1.DatabaseFileName)-4)+ 'Info.ABS';
 //  DBInfo.DatabaseFileName := dbFileName;

//  if not DBInfo.Connected then DBInfo.Open;
//  if not tInfo.Active  then  tInfo.Open;
  dbInfo.Open;
  tinfo.Open;
  if not tInfo.Locate('Source_UID', frmMain.tSourceQuery.FieldbyName('Source_UID').asString, []) then
 begin
   tInfo.Append;
   tInfo.FieldbyName('Source_UID').asString := frmMain.tSourceQuery.FieldbyName('Source_UID').asString;
   tInfo.Post;
 end;
end;

end.
