unit umain;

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
  cxDBEdit, Menus, StdCtrls, cxButtons, ABSMain, cxNavigator;

type
  TForm2 = class(TForm)
    cxDBMemo1: TcxDBMemo;
    cxDBMemo2: TcxDBMemo;
    cxSplitter1: TcxSplitter;
    cxSplitter2: TcxSplitter;
    cxGroupBox1: TcxGroupBox;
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
    ABSTable1: TABSTable;
    ABSTable2: TABSTable;
    DataSource1: TDataSource;
    DataSource2: TDataSource;
    cxGrid1DBTableView1Aqs_Alias: TcxGridDBColumn;
    cxGrid1DBTableView1Alias_Type: TcxGridDBColumn;
    cxGrid1DBTableView1Aqs_Query: TcxGridDBColumn;
    cxGrid1DBTableView1App: TcxGridDBColumn;
    cxGrid1DBTableView1Owner: TcxGridDBColumn;
    cxGrid1DBTableView1Version: TcxGridDBColumn;
    cxGrid1DBTableView1Prefilter_Prefix: TcxGridDBColumn;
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
    cxbUpdateQVersion: TcxButton;
    cxbUpdateAVersion: TcxButton;
    procedure cxShellComboBox1PropertiesEditValueChanged(Sender: TObject);
    procedure ABSTable1BeforePost(DataSet: TDataSet);
    procedure ABSTable2BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.ABSTable1BeforePost(DataSet: TDataSet);
begin
  absTable1.FieldByName('LastModified').asDateTime := now;
end;

procedure TForm2.ABSTable2BeforePost(DataSet: TDataSet);
begin
   absTable2.FieldByName('LastModified').asDateTime := Date;

   //showmessage(absTable2.FieldByName('LastModified').asString);
end;

procedure TForm2.cxShellComboBox1PropertiesEditValueChanged(Sender: TObject);
begin
  //showmessage(cxShellCombobox1.AbsolutePath);
  absDatabase1.DatabaseFileName := cxShellCombobox1.AbsolutePath;
  absDatabase1.Open;
  abstable1.Open;
  absTable2.Open;
end;

end.
