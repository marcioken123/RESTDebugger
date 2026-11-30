{*******************************************************}
{                                                       }
{             Delphi REST Client Framework              }
{                                                       }
{ Copyright(c) 2013-2020 Embarcadero Technologies, Inc. }
{              All rights reserved                      }
{                                                       }
{*******************************************************}
unit ufrmRequestParams;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Rtti, System.Classes,
  System.Variants, FMX.Types, FMX.Controls, FMX.Forms, FMX.Dialogs,
  FMX.StdCtrls, FMX.Objects, FMX.Edit, FMX.ListBox, FMX.ComboEdit,
  REST.Client, REST.Consts, REST.Types, FMX.Controls.Presentation;

type
  TfrmRequestParams = class(TForm)
    btn_Cancel: TButton;
    btn_Apply: TButton;
    Rectangle1: TRectangle;
    Line1: TLine;
    lbl_SubTitle: TLabel;
    lbl_MainTitle: TLabel;
    cmb_ParameterKind: TComboBox;
    Label3: TLabel;
    cmb_ParameterName: TComboEdit;
    edt_ParameterValue: TEdit;
    Label2: TLabel;
    Label1: TLabel;
    cbx_DoNotEncode: TCheckBox;
    procedure btn_CancelClick(Sender: TObject);
    procedure btn_ApplyClick(Sender: TObject);
    procedure cmb_ParameterKindChange(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    FStandardHeaderNames: TStrings;
    procedure SetStandardHeaderNames(const Value: TStrings);
    { Private declarations }
    property StandardHeaderNames: TStrings read FStandardHeaderNames write SetStandardHeaderNames;
    procedure InitParamKind;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent; AParameter: TRESTRequestParameter); reintroduce;
    destructor Destroy; override;
  end;

var
  frmRequestParams: TfrmRequestParams;

implementation

{$R *.fmx}

uses
  provider.Consts;

{ TfrmRequestParams }


procedure TfrmRequestParams.btn_ApplyClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmRequestParams.btn_CancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;

constructor TfrmRequestParams.Create(AOwner: TComponent; AParameter: TRESTRequestParameter);
begin
  inherited Create(AOwner);

  FStandardHeaderNames := TStringList.Create;
  // Store standard headers, that have been put in using the IDE
  FStandardHeaderNames.Assign(cmb_ParameterName.Items);

  InitParamKind;

  if Assigned(AParameter) then
  begin
    Caption := RSEditParameter;
    lbl_MainTitle.Text := RSEditCustomParameter;
    lbl_SubTitle.Text := '';

    cmb_ParameterName.Text := AParameter.Name;
    edt_ParameterValue.Text := AParameter.Value;

    if (cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(AParameter.Kind)) > -1) then
      cmb_ParameterKind.ItemIndex := cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(AParameter.Kind))
    else
      cmb_ParameterKind.ItemIndex := cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(DefaultRESTRequestParameterKind));

    cbx_DoNotEncode.IsChecked := poDoNotEncode in AParameter.Options;
  end
  else
  begin
    Caption := RSAddParameter;
    lbl_MainTitle.Text := RSAddCustomParameter;
    lbl_SubTitle.Text := '';

    cmb_ParameterName.Text := '';
    edt_ParameterValue.Text := '';

    cmb_ParameterKind.ItemIndex := cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(DefaultRESTRequestParameterKind));

    cbx_DoNotEncode.IsChecked := False;
  end;
end;

destructor TfrmRequestParams.Destroy;
begin
  FreeAndNil(FStandardHeaderNames);
  inherited Destroy;
end;

procedure TfrmRequestParams.cmb_ParameterKindChange(Sender: TObject);
begin
  // If Kind is "Header" then present available standard header parameters
  if cmb_ParameterKind.ItemIndex = ord(TRESTRequestParameterKind.pkHTTPHEADER) then
  begin
    cmb_ParameterName.BeginUpdate;
    try
      cmb_ParameterName.Items.Assign(StandardHeaderNames);
    finally
      cmb_ParameterName.EndUpdate;
      cmb_ParameterName.DropDown;
    end;
  end
  else
  begin
    cmb_ParameterName.Items.Clear;
  end;

end;

procedure TfrmRequestParams.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (IsPositiveResult(ModalResult)) then
  begin

    if (Trim(cmb_ParameterName.Text) = '') then
    begin
      MessageDlg(sRESTErrorEmptyParamName, TMsgDlgType.mtError, [TMsgDlgBtn.mbOK], 0);
      CanClose := FALSE;
    end;
  end;
end;

procedure TfrmRequestParams.InitParamKind;
var
  LKind: TRESTRequestParameterKind;
begin
  cmb_ParameterKind.BeginUpdate;
  TRY
    cmb_ParameterKind.Clear;
    for LKind IN [Low(TRESTRequestParameterKind) .. High(TRESTRequestParameterKind)] do
      cmb_ParameterKind.Items.Add(RESTRequestParameterKindToString(LKind));
  FINALLY
    cmb_ParameterKind.EndUpdate;
  END;

  /// try to set the itemindex to the default-value
  if (cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(DefaultRESTRequestParameterKind)) > -1) then
    cmb_ParameterKind.ItemIndex := cmb_ParameterKind.Items.IndexOf(RESTRequestParameterKindToString(DefaultRESTRequestParameterKind));
end;

procedure TfrmRequestParams.SetStandardHeaderNames(const Value: TStrings);
begin
  FStandardHeaderNames := Value;
end;

end.
