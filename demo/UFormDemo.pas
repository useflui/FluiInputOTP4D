unit UFormDemo;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.UITypes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Vcl.ComCtrls,
  Vcl.Imaging.pngimage,
  FluiInputOTP4D;

type
  TFormDemo = class(TForm)
    imgFlui: TImage;
    lbTitleSettings: TLabel;
    pnlPreviewContainer: TPanel;
    pnlHeroCard: TPanel;
    lbHeroTitle: TLabel;
    lbHeroHint: TLabel;
    pnlHeroStage: TPanel;
    btnVerifyCode: TButton;
    lbEventStatus: TLabel;
    lbHeroCompleteInfo: TLabel;
    pnlVariantsCard: TPanel;
    lbVariantsTitle: TLabel;
    lbVar1: TLabel;
    lbVar1Sub: TLabel;
    lbVar2: TLabel;
    lbVar2Sub: TLabel;
    lbVar3: TLabel;
    lbVar3Sub: TLabel;
    pnlStatesCard: TPanel;
    lbStatesTitle: TLabel;
    lbStateSuccess: TLabel;
    lbStateError: TLabel;
    lbStateReadOnly: TLabel;
    lbStateDisabled: TLabel;
    ScrollBox1: TScrollBox;
    gbLayout: TGroupBox;
    lbStyle: TLabel;
    lbLength: TLabel;
    lbGroupSize: TLabel;
    lbSeparator: TLabel;
    lbSlotWidth: TLabel;
    lbSlotHeight: TLabel;
    lbRounding: TLabel;
    cbbStyle: TComboBox;
    cbbLength: TComboBox;
    cbbGroupSize: TComboBox;
    cbbSeparator: TComboBox;
    tbarSlotWidth: TTrackBar;
    tbarSlotHeight: TTrackBar;
    tbarRounding: TTrackBar;
    gbInput: TGroupBox;
    lbInputMode: TLabel;
    lbValidation: TLabel;
    cbbInputMode: TComboBox;
    cbbValidation: TComboBox;
    chkMasked: TCheckBox;
    chkUpperCase: TCheckBox;
    chkFocusRing: TCheckBox;
    chkShowSeparator: TCheckBox;
    gbColors: TGroupBox;
    lbBgColor: TLabel;
    lbBorderColor: TLabel;
    lbFocusedColor: TLabel;
    lbTextColor: TLabel;
    cbBackgroundColor: TColorBox;
    cbBorderColor: TColorBox;
    cbFocusedColor: TColorBox;
    cbTextColor: TColorBox;
    gbActions: TGroupBox;
    btnFillDemo: TButton;
    btnErrorShake: TButton;
    btnClear: TButton;
    btnCopyCode: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure LiveConfigChange(Sender: TObject);
    procedure ColorConfigChange(Sender: TObject);
    procedure btnVerifyCodeClick(Sender: TObject);
    procedure btnFillDemoClick(Sender: TObject);
    procedure btnErrorShakeClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnCopyCodeClick(Sender: TObject);
  private
    FLoadedFontPath: string;
    FUpdatingUI: Boolean;
    FHeroOTP: TFluiInputOTP;
    procedure RegisterGoogleSansFont;
    procedure UnregisterGoogleSansFont;
    procedure LoadFluiLogo;
    procedure AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
    procedure BuildHeroPreview;
    procedure BuildVariantsShowcase;
    procedure BuildStatesShowcase;
    procedure SyncControlsFromHero;
    procedure HandleHeroChange(Sender: TObject);
    procedure HandleHeroComplete(Sender: TObject; const ACode: string);
  end;

var
  FormDemo: TFormDemo;

implementation

{$R *.dfm}

const
  FLUI_FR_PRIVATE = $10;

procedure TFormDemo.RegisterGoogleSansFont;
var
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  FLoadedFontPath := '';
  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[1] := LBaseDir + '..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[2] := LBaseDir + '..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';
  LCandidates[3] := LBaseDir + '..\..\..\fonts-style\GoogleSans-VariableFont_GRAD,opsz,wght.ttf';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      if AddFontResourceEx(PChar(LCandidates[I]), FLUI_FR_PRIVATE, nil) > 0 then
      begin
        FLoadedFontPath := LCandidates[I];
        Font.Name := 'Google Sans';
        lbTitleSettings.Font.Name := 'Google Sans';
      end;
      Break;
    end;
  end;
end;

procedure TFormDemo.UnregisterGoogleSansFont;
begin
  if FLoadedFontPath <> '' then
  begin
    RemoveFontResourceEx(PChar(FLoadedFontPath), FLUI_FR_PRIVATE, nil);
    FLoadedFontPath := '';
  end;
end;

procedure TFormDemo.LoadFluiLogo;
var
  LStream: TResourceStream;
  LPng: TPngImage;
  LBaseDir: string;
  LCandidates: array[0..3] of string;
  I: Integer;
begin
  if FindResource(HInstance, 'FLUI_LOGO', RT_RCDATA) <> 0 then
  begin
    LStream := TResourceStream.Create(HInstance, 'FLUI_LOGO', RT_RCDATA);
    try
      LPng := TPngImage.Create;
      try
        LPng.LoadFromStream(LStream);
        imgFlui.Picture.Assign(LPng);
        Exit;
      finally
        LPng.Free;
      end;
    finally
      LStream.Free;
    end;
  end;

  LBaseDir := ExtractFilePath(ParamStr(0));
  LCandidates[0] := LBaseDir + 'assets\FLUI-logo.png';
  LCandidates[1] := LBaseDir + '..\assets\FLUI-logo.png';
  LCandidates[2] := LBaseDir + '..\..\assets\FLUI-logo.png';
  LCandidates[3] := LBaseDir + '..\..\..\assets\FLUI-logo.png';

  for I := Low(LCandidates) to High(LCandidates) do
  begin
    if FileExists(LCandidates[I]) then
    begin
      imgFlui.Picture.LoadFromFile(LCandidates[I]);
      Exit;
    end;
  end;
end;

procedure TFormDemo.FormCreate(Sender: TObject);
begin
  RegisterGoogleSansFont;
  LoadFluiLogo;

  FUpdatingUI := True;
  try
    BuildHeroPreview;
    BuildVariantsShowcase;
    BuildStatesShowcase;
    SyncControlsFromHero;
    ActiveControl := FHeroOTP;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.FormDestroy(Sender: TObject);
begin
  UnregisterGoogleSansFont;
end;

procedure TFormDemo.AddDivider(AParent: TWinControl; ATop, AWidth: Integer);
var
  LShape: TShape;
begin
  LShape := TShape.Create(Self);
  LShape.Parent := AParent;
  LShape.Left := 18;
  LShape.Top := ATop;
  LShape.Width := AWidth;
  LShape.Height := 1;
  LShape.Brush.Color := FLUI_ZINC_100;
  LShape.Pen.Color := FLUI_ZINC_100;
end;

procedure TFormDemo.BuildHeroPreview;
begin
  FHeroOTP := TFluiInputOTP.Create(Self);
  FHeroOTP.Parent := pnlHeroStage;
  FHeroOTP.SetBounds(12, 12, pnlHeroStage.ClientWidth - 24, 72);
  FHeroOTP.Font.Name := 'Google Sans';
  FHeroOTP.Font.Size := 15;
  FHeroOTP.Font.Style := [fsBold];
  FHeroOTP.Style := osGrouped;
  FHeroOTP.Length := 6;
  FHeroOTP.GroupSize := 3;
  FHeroOTP.ShowSeparator := True;
  FHeroOTP.SeparatorStyle := ossDash;
  FHeroOTP.SlotWidth := 44;
  FHeroOTP.SlotHeight := 50;
  FHeroOTP.Rounding := 8;
  FHeroOTP.InputMode := oimNumeric;
  FHeroOTP.Code := '482';
  FHeroOTP.OnChange := HandleHeroChange;
  FHeroOTP.OnComplete := HandleHeroComplete;
end;

procedure TFormDemo.BuildVariantsShowcase;
var
  LOtp: TFluiInputOTP;
begin
  // 1. PIN 4 dígitos Mascarado (osSeparated)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlVariantsCard;
  LOtp.SetBounds(212, 46, 330, 56);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osSeparated;
  LOtp.Length := 4;
  LOtp.GroupSize := 0;
  LOtp.ShowSeparator := False;
  LOtp.SlotWidth := 42;
  LOtp.SlotHeight := 44;
  LOtp.SlotGap := 10;
  LOtp.Rounding := 10;
  LOtp.Masked := True;
  LOtp.Code := '2947';

  AddDivider(pnlVariantsCard, 110, 524);

  // 2. Alfanumérico 6 dígitos (osGrouped + Slash)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlVariantsCard;
  LOtp.SetBounds(212, 114, 330, 56);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osGrouped;
  LOtp.Length := 6;
  LOtp.GroupSize := 3;
  LOtp.ShowSeparator := True;
  LOtp.SeparatorStyle := ossSlash;
  LOtp.InputMode := oimAlphaNumeric;
  LOtp.UpperCase := True;
  LOtp.SlotWidth := 38;
  LOtp.SlotHeight := 44;
  LOtp.Rounding := 8;
  LOtp.Code := 'FL7A2X';

  AddDivider(pnlVariantsCard, 176, 524);

  // 3. Linha Inferior 6 dígitos (osUnderline + Dot)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlVariantsCard;
  LOtp.SetBounds(212, 180, 330, 56);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 14;
  LOtp.Style := osUnderline;
  LOtp.Length := 6;
  LOtp.GroupSize := 3;
  LOtp.ShowSeparator := True;
  LOtp.SeparatorStyle := ossDot;
  LOtp.SlotWidth := 38;
  LOtp.SlotHeight := 44;
  LOtp.SlotGap := 6;
  LOtp.Code := '904182';
end;

procedure TFormDemo.BuildStatesShowcase;
var
  LOtp: TFluiInputOTP;
begin
  // Sucesso (osPill + ovsSuccess)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlStatesCard;
  LOtp.SetBounds(24, 62, 236, 54);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osPill;
  LOtp.Length := 4;
  LOtp.GroupSize := 0;
  LOtp.ShowSeparator := False;
  LOtp.SlotWidth := 42;
  LOtp.SlotHeight := 42;
  LOtp.SlotGap := 8;
  LOtp.ValidationState := ovsSuccess;
  LOtp.Code := '8420';

  // Erro (osSeparated + ovsError)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlStatesCard;
  LOtp.SetBounds(296, 62, 236, 54);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osSeparated;
  LOtp.Length := 4;
  LOtp.GroupSize := 0;
  LOtp.ShowSeparator := False;
  LOtp.SlotWidth := 42;
  LOtp.SlotHeight := 42;
  LOtp.SlotGap := 8;
  LOtp.ValidationState := ovsError;
  LOtp.Code := '9914';

  AddDivider(pnlStatesCard, 120, 524);

  // Somente Leitura (ReadOnly)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlStatesCard;
  LOtp.SetBounds(24, 148, 236, 52);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osGrouped;
  LOtp.Length := 4;
  LOtp.GroupSize := 2;
  LOtp.ShowSeparator := True;
  LOtp.SlotWidth := 40;
  LOtp.SlotHeight := 42;
  LOtp.ReadOnly := True;
  LOtp.Code := '5102';

  // Desabilitado (Disabled)
  LOtp := TFluiInputOTP.Create(Self);
  LOtp.Parent := pnlStatesCard;
  LOtp.SetBounds(296, 148, 236, 52);
  LOtp.Font.Name := 'Google Sans';
  LOtp.Font.Size := 13;
  LOtp.Style := osGrouped;
  LOtp.Length := 4;
  LOtp.GroupSize := 2;
  LOtp.ShowSeparator := True;
  LOtp.SlotWidth := 40;
  LOtp.SlotHeight := 42;
  LOtp.Code := '3078';
  LOtp.Enabled := False;
end;

procedure TFormDemo.SyncControlsFromHero;
begin
  if FHeroOTP = nil then
    Exit;

  cbbStyle.ItemIndex := Ord(FHeroOTP.Style);
  case FHeroOTP.Length of
    4: cbbLength.ItemIndex := 0;
    8: cbbLength.ItemIndex := 2;
  else
    cbbLength.ItemIndex := 1;
  end;

  case FHeroOTP.GroupSize of
    0: cbbGroupSize.ItemIndex := 0;
    2: cbbGroupSize.ItemIndex := 1;
    4: cbbGroupSize.ItemIndex := 3;
  else
    cbbGroupSize.ItemIndex := 2;
  end;

  cbbSeparator.ItemIndex := Ord(FHeroOTP.SeparatorStyle);
  tbarSlotWidth.Position := FHeroOTP.SlotWidth;
  lbSlotWidth.Caption := Format('Largura Slot: %d px', [FHeroOTP.SlotWidth]);
  tbarSlotHeight.Position := FHeroOTP.SlotHeight;
  lbSlotHeight.Caption := Format('Altura Slot: %d px', [FHeroOTP.SlotHeight]);
  tbarRounding.Position := FHeroOTP.Rounding;
  lbRounding.Caption := Format('Arredondamento: %d px', [FHeroOTP.Rounding]);

  cbbInputMode.ItemIndex := Ord(FHeroOTP.InputMode);
  cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  chkMasked.Checked := FHeroOTP.Masked;
  chkUpperCase.Checked := FHeroOTP.UpperCase;
  chkFocusRing.Checked := FHeroOTP.ShowFocusRing;
  chkShowSeparator.Checked := FHeroOTP.ShowSeparator;

  cbBackgroundColor.Selected := FHeroOTP.BackgroundColor;
  cbBorderColor.Selected := FHeroOTP.BorderColor;
  cbFocusedColor.Selected := FHeroOTP.FocusedColor;
  cbTextColor.Selected := FHeroOTP.TextColor;
end;

procedure TFormDemo.LiveConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FHeroOTP = nil) then
    Exit;

  FUpdatingUI := True;
  try
    if cbbStyle.ItemIndex >= 0 then
      FHeroOTP.Style := TFluiOTPStyle(cbbStyle.ItemIndex);

    case cbbLength.ItemIndex of
      0: FHeroOTP.Length := 4;
      1: FHeroOTP.Length := 6;
      2: FHeroOTP.Length := 8;
    end;

    case cbbGroupSize.ItemIndex of
      0: FHeroOTP.GroupSize := 0;
      1: FHeroOTP.GroupSize := 2;
      2: FHeroOTP.GroupSize := 3;
      3: FHeroOTP.GroupSize := 4;
    end;

    if cbbSeparator.ItemIndex >= 0 then
      FHeroOTP.SeparatorStyle := TFluiOTPSeparatorStyle(cbbSeparator.ItemIndex);

    FHeroOTP.SlotWidth := tbarSlotWidth.Position;
    lbSlotWidth.Caption := Format('Largura Slot: %d px', [tbarSlotWidth.Position]);

    FHeroOTP.SlotHeight := tbarSlotHeight.Position;
    lbSlotHeight.Caption := Format('Altura Slot: %d px', [tbarSlotHeight.Position]);

    FHeroOTP.Rounding := tbarRounding.Position;
    lbRounding.Caption := Format('Arredondamento: %d px', [tbarRounding.Position]);

    if cbbInputMode.ItemIndex >= 0 then
      FHeroOTP.InputMode := TFluiOTPInputMode(cbbInputMode.ItemIndex);
    if cbbValidation.ItemIndex >= 0 then
      FHeroOTP.ValidationState := TFluiOTPValidationState(cbbValidation.ItemIndex);

    FHeroOTP.Masked := chkMasked.Checked;
    FHeroOTP.UpperCase := chkUpperCase.Checked;
    FHeroOTP.ShowFocusRing := chkFocusRing.Checked;
    FHeroOTP.ShowSeparator := chkShowSeparator.Checked;
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.ColorConfigChange(Sender: TObject);
begin
  if FUpdatingUI or (FHeroOTP = nil) then
    Exit;

  FHeroOTP.BackgroundColor := cbBackgroundColor.Selected;
  FHeroOTP.BorderColor := cbBorderColor.Selected;
  FHeroOTP.FocusedColor := cbFocusedColor.Selected;
  FHeroOTP.FocusRingColor := cbFocusedColor.Selected;
  FHeroOTP.TextColor := cbTextColor.Selected;
end;

procedure TFormDemo.btnVerifyCodeClick(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  if FHeroOTP.Code = '123456' then
  begin
    FHeroOTP.ValidationState := ovsSuccess;
    lbEventStatus.Font.Color := FLUI_EMERALD;
    lbEventStatus.Caption := 'Código 123456 verificado com sucesso!';
  end
  else
  begin
    FHeroOTP.TriggerErrorShake;
    lbEventStatus.Font.Color := FLUI_RED_600;
    lbEventStatus.Caption := Format('Código "%s" inválido — tente 123456!', [FHeroOTP.Code]);
  end;

  FUpdatingUI := True;
  try
    cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.btnFillDemoClick(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  FHeroOTP.ValidationState := ovsNone;
  FHeroOTP.Code := '482915';
  FUpdatingUI := True;
  try
    cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.btnErrorShakeClick(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  FHeroOTP.TriggerErrorShake;
  lbEventStatus.Font.Color := FLUI_RED_600;
  lbEventStatus.Caption := 'Erro simulado com animação TriggerErrorShake!';
  FUpdatingUI := True;
  try
    cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  finally
    FUpdatingUI := False;
  end;
end;

procedure TFormDemo.btnClearClick(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  FHeroOTP.Clear;
  lbEventStatus.Font.Color := FLUI_BLUE_600;
  lbEventStatus.Caption := 'Slots limpos — aguardando digitação...';
  FUpdatingUI := True;
  try
    cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  finally
    FUpdatingUI := False;
  end;
  if FHeroOTP.CanFocus then
    FHeroOTP.SetFocus;
end;

procedure TFormDemo.btnCopyCodeClick(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  FHeroOTP.CopyToClipboard;
  lbEventStatus.Font.Color := FLUI_BLUE_600;
  if FHeroOTP.Code <> '' then
    lbEventStatus.Caption := Format('Código "%s" copiado para a área de transferência!', [FHeroOTP.Code])
  else
    lbEventStatus.Caption := 'Nenhum dígito preenchido para copiar.';
end;

procedure TFormDemo.HandleHeroChange(Sender: TObject);
begin
  if FHeroOTP = nil then
    Exit;

  if FHeroOTP.ValidationState <> ovsNone then
  begin
    FHeroOTP.ValidationState := ovsNone;
    FUpdatingUI := True;
    try
      cbbValidation.ItemIndex := Ord(ovsNone);
    finally
      FUpdatingUI := False;
    end;
  end;

  lbEventStatus.Font.Color := FLUI_BLUE_600;
  lbEventStatus.Caption := Format(
    'OnChange: "%s" (%d/%d dígitos)',
    [FHeroOTP.Code, System.Length(FHeroOTP.Code), FHeroOTP.Length]
  );
end;

procedure TFormDemo.HandleHeroComplete(Sender: TObject; const ACode: string);
begin
  if ACode = '123456' then
  begin
    FHeroOTP.ValidationState := ovsSuccess;
    lbEventStatus.Font.Color := FLUI_EMERALD;
    lbEventStatus.Caption := Format('OnComplete: "%s" — Autenticado!', [ACode]);
  end
  else
  begin
    lbEventStatus.Font.Color := FLUI_BLUE_600;
    lbEventStatus.Caption := Format('OnComplete disparado: "%s" (pronto para verificar)', [ACode]);
  end;

  FUpdatingUI := True;
  try
    cbbValidation.ItemIndex := Ord(FHeroOTP.ValidationState);
  finally
    FUpdatingUI := False;
  end;
end;

end.
