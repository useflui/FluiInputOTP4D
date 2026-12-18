unit FluiInputOTP4D;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Classes,
  System.Types,
  System.UITypes,
  System.Math,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.ExtCtrls,
  Vcl.Clipbrd,
  Winapi.GDIPAPI,
  Winapi.GDIPOBJ;

const
  WM_FLUI_MOTION_CONFIG = WM_USER + 751;

  FLUI_ZINC_900 = $001B1818; // #18181B
  FLUI_ZINC_500 = $007A7171; // #71717A
  FLUI_ZINC_400 = $00A1A1AA; // Zinc-400
  FLUI_ZINC_200 = $00E7E4E4; // #E4E4E7
  FLUI_ZINC_100 = $00F5F4F4; // #F4F4F5
  FLUI_ZINC_50  = $00FAFAFA; // #FAFAFA
  FLUI_BLUE_600 = $00EB6325; // #2563EB
  FLUI_BLUE_50  = $00FFF6EF; // #EFF6FF
  FLUI_EMERALD  = $00699605; // #059669
  FLUI_RED_600  = $002626DC; // #DC2626
  FLUI_AMBER    = $000677D9; // #D97706

type
  TFluiOTPStyle = (
    osGrouped,
    osSeparated,
    osUnderline,
    osPill
  );

  TFluiOTPSeparatorStyle = (
    ossDash,
    ossDot,
    ossSlash,
    ossSpace
  );

  TFluiOTPInputMode = (
    oimNumeric,
    oimAlphaNumeric,
    oimAlpha,
    oimHex,
    oimAny
  );

  TFluiOTPValidationState = (
    ovsNone,
    ovsError,
    ovsSuccess,
    ovsWarning
  );

  TFluiOTPCompleteEvent = procedure(Sender: TObject; const ACode: string) of object;

  TFluiOTPMotion = class(TPersistent)
  private
    FEnabled: Boolean;
    FBorderBeamOnFocus: Boolean;
    FBorderBeamColorStart: TColor;
    FBorderBeamColorEnd: TColor;
    FDigitPopAnimation: Boolean;
    FShakeOnError: Boolean;
    FSuccessPulse: Boolean;
    FOnChange: TNotifyEvent;
    procedure DoChanged;
    procedure SetEnabled(const Value: Boolean);
    procedure SetBorderBeamOnFocus(const Value: Boolean);
    procedure SetBorderBeamColorStart(const Value: TColor);
    procedure SetBorderBeamColorEnd(const Value: TColor);
    procedure SetDigitPopAnimation(const Value: Boolean);
    procedure SetShakeOnError(const Value: Boolean);
    procedure SetSuccessPulse(const Value: Boolean);
  public
    constructor Create;
    procedure Assign(Source: TPersistent); override;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  published
    property Enabled: Boolean read FEnabled write SetEnabled default True;
    property BorderBeamOnFocus: Boolean read FBorderBeamOnFocus write SetBorderBeamOnFocus default False;
    property BorderBeamColorStart: TColor read FBorderBeamColorStart write SetBorderBeamColorStart default FLUI_BLUE_600;
    property BorderBeamColorEnd: TColor read FBorderBeamColorEnd write SetBorderBeamColorEnd default $00ED3A7C;
    property DigitPopAnimation: Boolean read FDigitPopAnimation write SetDigitPopAnimation default True;
    property ShakeOnError: Boolean read FShakeOnError write SetShakeOnError default True;
    property SuccessPulse: Boolean read FSuccessPulse write SetSuccessPulse default True;
  end;

  TFluiInputOTP = class(TCustomControl)
  private
    FStyle: TFluiOTPStyle;
    FLength: Integer;
    FSlotWidth: Integer;
    FSlotHeight: Integer;
    FSlotGap: Integer;
    FRounding: Integer;
    FBorderWidth: Single;

    FGroupSize: Integer;
    FShowSeparator: Boolean;
    FSeparatorStyle: TFluiOTPSeparatorStyle;

    FInputMode: TFluiOTPInputMode;
    FUpperCase: Boolean;
    FMasked: Boolean;
    FPlaceholderChar: string;
    FReadOnly: Boolean;

    FValidationState: TFluiOTPValidationState;
    FBackgroundColor: TColor;
    FBorderColor: TColor;
    FFocusedColor: TColor;
    FFocusRingColor: TColor;
    FShowFocusRing: Boolean;
    FErrorColor: TColor;
    FSuccessColor: TColor;
    FWarningColor: TColor;
    FTextColor: TColor;
    FSeparatorColor: TColor;

    FSlots: array of Char;
    FSlotRects: array of TGPRectF;
    FSepRects: array of TGPRectF;
    FActiveIndex: Integer;

    FCaretTimer: TTimer;
    FCaretVisible: Boolean;

    FShakeTimer: TTimer;
    FShakeStartTick: Cardinal;
    FShakeOffsetX: Single;

    FMotion: TFluiOTPMotion;
    FMotionTimer: TTimer;
    FBeamPhase: Single;
    FPopStartTicks: array of Cardinal;
    FPopScales: array of Single;
    FSuccessPulseActive: Boolean;
    FSuccessPulseStartTick: Cardinal;
    FSuccessPulseAlpha: Single;

    FOnChange: TNotifyEvent;
    FOnComplete: TFluiOTPCompleteEvent;

    procedure SetStyle(const Value: TFluiOTPStyle);
    procedure SetLengthProp(const Value: Integer);
    procedure SetSlotWidth(const Value: Integer);
    procedure SetSlotHeight(const Value: Integer);
    procedure SetSlotGap(const Value: Integer);
    procedure SetRounding(const Value: Integer);
    procedure SetBorderWidth(const Value: Single);
    function IsBorderWidthStored: Boolean;

    procedure SetGroupSize(const Value: Integer);
    procedure SetShowSeparator(const Value: Boolean);
    procedure SetSeparatorStyle(const Value: TFluiOTPSeparatorStyle);

    procedure SetInputMode(const Value: TFluiOTPInputMode);
    procedure SetUpperCase(const Value: Boolean);
    procedure SetMasked(const Value: Boolean);
    procedure SetPlaceholderChar(const Value: string);
    procedure SetReadOnly(const Value: Boolean);

    procedure SetValidationState(const Value: TFluiOTPValidationState);
    procedure SetBackgroundColor(const Value: TColor);
    procedure SetBorderColor(const Value: TColor);
    procedure SetFocusedColor(const Value: TColor);
    procedure SetFocusRingColor(const Value: TColor);
    procedure SetShowFocusRing(const Value: Boolean);
    procedure SetErrorColor(const Value: TColor);
    procedure SetSuccessColor(const Value: TColor);
    procedure SetWarningColor(const Value: TColor);
    procedure SetTextColor(const Value: TColor);
    procedure SetSeparatorColor(const Value: TColor);
    procedure SetMotion(const Value: TFluiOTPMotion);

    function GetCode: string;
    procedure SetCode(const Value: string);
    procedure SetActiveIndex(const Value: Integer);

    function GetParentSurfaceColor: TColor;
    function ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
    function CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
    function GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
    function CreateSelectiveRoundPath(const ARect: TGPRectF;
      ARadiusTL, ARadiusTR, ARadiusBR, ARadiusBL: Single): TGPGraphicsPath;
    function BlendColor(AColor1, AColor2: TColor; AWeight: Single): TColor;
    function SampleRoundRectPoint(const ARect: TGPRectF; ARadius, AFraction: Single): TGPPointF;
    procedure PaintBorderBeam(AGraphics: TGPGraphics; const ARect: TGPRectF;
      ARadius, APhase: Single; AColorStart, AColorEnd: TColor; AWidth: Single);
    procedure MotionChanged(Sender: TObject);
    procedure TriggerSlotPop(ASlotIndex: Integer);
    procedure TriggerSuccessPulse;
    procedure UpdateMotionTimer;
    procedure MotionTimerTick(Sender: TObject);

    function AcceptChar(AChar: Char; out ANormalized: Char): Boolean;
    function GetSeparatorWidth: Single;
    function HasSeparatorAfter(ASlotIndex: Integer): Boolean;
    procedure ComputeLayout;
    function GetEffectiveStateColor(AIsFocusedSlot: Boolean; out AIsHighlighted: Boolean): TColor;
    function GetEffectiveFocusRingColor: TColor;
    function GetEffectiveSlotFill(AIsFocusedSlot: Boolean): TColor;

    procedure UpdateCaretTimer;
    procedure ResetCaretBlink;
    procedure CaretTimerTick(Sender: TObject);
    procedure ShakeTimerTick(Sender: TObject);
    procedure DoChanged(ACheckComplete: Boolean);
    procedure DrawSeparator(AGraphics: TGPGraphics; const ARect: TGPRectF; AOpacity: Single);
    procedure DrawSlotContent(AGraphics: TGPGraphics; AIndex: Integer;
      const ARect: TGPRectF; AFont: TGPFont; AIsFocusedSlot: Boolean; AOpacity: Single);
  protected
    procedure Loaded; override;
    procedure Paint; override;
    procedure Resize; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure DoEnter; override;
    procedure DoExit; override;

    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure WMSetCursor(var Message: TWMSetCursor); message WM_SETCURSOR;
    procedure WMEraseBkgnd(var Message: TWMEraseBkgnd); message WM_ERASEBKGND;
    procedure WMFluiMotionConfig(var Message: TMessage); message WM_FLUI_MOTION_CONFIG;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure Clear;
    procedure PasteFromClipboard;
    procedure CopyToClipboard;
    procedure TriggerErrorShake;
    function IsComplete: Boolean;
    function GetPreferredWidth: Integer;

    property ActiveIndex: Integer read FActiveIndex write SetActiveIndex;
    property SlotCount: Integer read FLength write SetLengthProp stored False;
    property Value: string read GetCode write SetCode stored False;
  published
    property Style: TFluiOTPStyle read FStyle write SetStyle default osGrouped;
    property Length: Integer read FLength write SetLengthProp default 6;
    property SlotWidth: Integer read FSlotWidth write SetSlotWidth default 44;
    property SlotHeight: Integer read FSlotHeight write SetSlotHeight default 50;
    property SlotGap: Integer read FSlotGap write SetSlotGap default 8;
    property Rounding: Integer read FRounding write SetRounding default 8;
    property BorderWidth: Single read FBorderWidth write SetBorderWidth stored IsBorderWidthStored;

    property GroupSize: Integer read FGroupSize write SetGroupSize default 3;
    property ShowSeparator: Boolean read FShowSeparator write SetShowSeparator default True;
    property SeparatorStyle: TFluiOTPSeparatorStyle read FSeparatorStyle write SetSeparatorStyle default ossDash;

    property InputMode: TFluiOTPInputMode read FInputMode write SetInputMode default oimNumeric;
    property UpperCase: Boolean read FUpperCase write SetUpperCase default True;
    property Masked: Boolean read FMasked write SetMasked default False;
    property PlaceholderChar: string read FPlaceholderChar write SetPlaceholderChar;
    property ReadOnly: Boolean read FReadOnly write SetReadOnly default False;

    property ValidationState: TFluiOTPValidationState read FValidationState write SetValidationState default ovsNone;
    property BackgroundColor: TColor read FBackgroundColor write SetBackgroundColor default clWhite;
    property BorderColor: TColor read FBorderColor write SetBorderColor default FLUI_ZINC_200;
    property FocusedColor: TColor read FFocusedColor write SetFocusedColor default FLUI_BLUE_600;
    property FocusRingColor: TColor read FFocusRingColor write SetFocusRingColor default FLUI_BLUE_600;
    property ShowFocusRing: Boolean read FShowFocusRing write SetShowFocusRing default True;
    property ErrorColor: TColor read FErrorColor write SetErrorColor default FLUI_RED_600;
    property SuccessColor: TColor read FSuccessColor write SetSuccessColor default FLUI_EMERALD;
    property WarningColor: TColor read FWarningColor write SetWarningColor default FLUI_AMBER;
    property TextColor: TColor read FTextColor write SetTextColor default FLUI_ZINC_900;
    property SeparatorColor: TColor read FSeparatorColor write SetSeparatorColor default FLUI_ZINC_400;

    property Code: string read GetCode write SetCode;
    property Motion: TFluiOTPMotion read FMotion write SetMotion;

    property Align;
    property Anchors;
    property Color;
    property Constraints;
    property Cursor default crIBeam;
    property Enabled;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property TabOrder;
    property TabStop default True;
    property Visible;

    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnComplete: TFluiOTPCompleteEvent read FOnComplete write FOnComplete;
    property OnClick;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
  end;

procedure Register;

implementation

type
  TControlAccess = class(TControl);

function ClampByte(AValue: Integer): Byte;
begin
  if AValue < 0 then
    Result := 0
  else if AValue > 255 then
    Result := 255
  else
    Result := Byte(AValue);
end;

function ClampInt(AValue, AMin, AMax: Integer): Integer;
begin
  if AValue < AMin then
    Result := AMin
  else if AValue > AMax then
    Result := AMax
  else
    Result := AValue;
end;

{ TFluiOTPMotion }

constructor TFluiOTPMotion.Create;
begin
  inherited Create;
  FEnabled := True;
  FBorderBeamOnFocus := False;
  FBorderBeamColorStart := FLUI_BLUE_600;
  FBorderBeamColorEnd := $00ED3A7C;
  FDigitPopAnimation := True;
  FShakeOnError := True;
  FSuccessPulse := True;
end;

procedure TFluiOTPMotion.Assign(Source: TPersistent);
var
  LSrc: TFluiOTPMotion;
begin
  if Source is TFluiOTPMotion then
  begin
    LSrc := TFluiOTPMotion(Source);
    FEnabled := LSrc.FEnabled;
    FBorderBeamOnFocus := LSrc.FBorderBeamOnFocus;
    FBorderBeamColorStart := LSrc.FBorderBeamColorStart;
    FBorderBeamColorEnd := LSrc.FBorderBeamColorEnd;
    FDigitPopAnimation := LSrc.FDigitPopAnimation;
    FShakeOnError := LSrc.FShakeOnError;
    FSuccessPulse := LSrc.FSuccessPulse;
    DoChanged;
  end
  else
    inherited Assign(Source);
end;

procedure TFluiOTPMotion.DoChanged;
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
end;

procedure TFluiOTPMotion.SetEnabled(const Value: Boolean);
begin
  if FEnabled <> Value then
  begin
    FEnabled := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetBorderBeamOnFocus(const Value: Boolean);
begin
  if FBorderBeamOnFocus <> Value then
  begin
    FBorderBeamOnFocus := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetBorderBeamColorStart(const Value: TColor);
begin
  if FBorderBeamColorStart <> Value then
  begin
    FBorderBeamColorStart := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetBorderBeamColorEnd(const Value: TColor);
begin
  if FBorderBeamColorEnd <> Value then
  begin
    FBorderBeamColorEnd := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetDigitPopAnimation(const Value: Boolean);
begin
  if FDigitPopAnimation <> Value then
  begin
    FDigitPopAnimation := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetShakeOnError(const Value: Boolean);
begin
  if FShakeOnError <> Value then
  begin
    FShakeOnError := Value;
    DoChanged;
  end;
end;

procedure TFluiOTPMotion.SetSuccessPulse(const Value: Boolean);
begin
  if FSuccessPulse <> Value then
  begin
    FSuccessPulse := Value;
    DoChanged;
  end;
end;

{ TFluiInputOTP }

constructor TFluiInputOTP.Create(AOwner: TComponent);
var
  I: Integer;
begin
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csClickEvents, csDoubleClicks, csReplicatable];
  DoubleBuffered := True;
  ParentColor := True;
  TabStop := True;
  Cursor := crIBeam;

  Font.Name := 'Google Sans';
  Font.Size := 15;
  Font.Style := [fsBold];
  Font.Color := FLUI_ZINC_900;

  FStyle := osGrouped;
  FLength := 6;
  FSlotWidth := 44;
  FSlotHeight := 50;
  FSlotGap := 8;
  FRounding := 8;
  FBorderWidth := 1.5;

  FGroupSize := 3;
  FShowSeparator := True;
  FSeparatorStyle := ossDash;

  FInputMode := oimNumeric;
  FUpperCase := True;
  FMasked := False;
  FPlaceholderChar := '';
  FReadOnly := False;

  FValidationState := ovsNone;
  FBackgroundColor := clWhite;
  FBorderColor := FLUI_ZINC_200;
  FFocusedColor := FLUI_BLUE_600;
  FFocusRingColor := FLUI_BLUE_600;
  FShowFocusRing := True;
  FErrorColor := FLUI_RED_600;
  FSuccessColor := FLUI_EMERALD;
  FWarningColor := FLUI_AMBER;
  FTextColor := FLUI_ZINC_900;
  FSeparatorColor := FLUI_ZINC_400;

  SetLength(FSlots, FLength);
  SetLength(FPopStartTicks, FLength);
  SetLength(FPopScales, FLength);
  for I := 0 to FLength - 1 do
  begin
    FSlots[I] := #0;
    FPopStartTicks[I] := 0;
    FPopScales[I] := 1.0;
  end;
  FActiveIndex := 0;

  FCaretTimer := nil;
  FCaretVisible := True;
  FShakeTimer := nil;
  FShakeStartTick := 0;
  FShakeOffsetX := 0.0;

  FMotion := TFluiOTPMotion.Create;
  FMotion.OnChange := MotionChanged;
  FMotionTimer := nil;
  FBeamPhase := 0.0;
  FSuccessPulseActive := False;
  FSuccessPulseStartTick := 0;
  FSuccessPulseAlpha := 0.0;

  Width := 340;
  Height := 66;
  ComputeLayout;
end;

destructor TFluiInputOTP.Destroy;
begin
  FreeAndNil(FCaretTimer);
  FreeAndNil(FShakeTimer);
  FreeAndNil(FMotionTimer);
  FreeAndNil(FMotion);
  inherited Destroy;
end;

procedure TFluiInputOTP.Loaded;
begin
  inherited Loaded;
  ComputeLayout;
  Invalidate;
end;

function TFluiInputOTP.GetParentSurfaceColor: TColor;
begin
  if Parent <> nil then
    Result := TControlAccess(Parent).Color
  else
    Result := Color;
end;

function TFluiInputOTP.ColorToGDIP(AColor: TColor; AAlpha: Byte): TGPColor;
var
  LRGB: COLORREF;
begin
  LRGB := ColorToRGB(AColor);
  Result := MakeColor(AAlpha, GetRValue(LRGB), GetGValue(LRGB), GetBValue(LRGB));
end;

function TFluiInputOTP.CreateFontFamilySafe(const AFontName: string): TGPFontFamily;
begin
  Result := TGPFontFamily.Create(AFontName);
  if Result.GetLastStatus <> Ok then
  begin
    Result.Free;
    Result := TGPFontFamily.Create('Segoe UI');
    if Result.GetLastStatus <> Ok then
    begin
      Result.Free;
      Result := TGPFontFamily.GenericSansSerif.Clone;
    end;
  end;
end;

function TFluiInputOTP.GetGDIPlusFontStyle(AStyle: TFontStyles): Integer;
begin
  Result := FontStyleRegular;
  if fsBold in AStyle then
    Result := Result or FontStyleBold;
  if fsItalic in AStyle then
    Result := Result or FontStyleItalic;
  if fsUnderline in AStyle then
    Result := Result or FontStyleUnderline;
  if fsStrikeOut in AStyle then
    Result := Result or FontStyleStrikeout;
end;

function TFluiInputOTP.CreateSelectiveRoundPath(const ARect: TGPRectF;
  ARadiusTL, ARadiusTR, ARadiusBR, ARadiusBL: Single): TGPGraphicsPath;
var
  LMaxR: Single;
  RTL, RTR, RBR, RBL: Single;
  LRight, LBottom: Single;
begin
  Result := TGPGraphicsPath.Create;
  if (ARect.Width <= 0.0) or (ARect.Height <= 0.0) then
    Exit;

  LMaxR := Min(ARect.Width, ARect.Height) * 0.5;
  RTL := Max(0.0, Min(LMaxR, ARadiusTL));
  RTR := Max(0.0, Min(LMaxR, ARadiusTR));
  RBR := Max(0.0, Min(LMaxR, ARadiusBR));
  RBL := Max(0.0, Min(LMaxR, ARadiusBL));

  if (RTL <= 0.5) and (RTR <= 0.5) and (RBR <= 0.5) and (RBL <= 0.5) then
  begin
    Result.AddRectangle(ARect);
    Exit;
  end;

  LRight := ARect.X + ARect.Width;
  LBottom := ARect.Y + ARect.Height;

  // Top-left corner
  if RTL > 0.5 then
    Result.AddArc(ARect.X, ARect.Y, RTL * 2.0, RTL * 2.0, 180.0, 90.0)
  else
    Result.AddLine(ARect.X, ARect.Y, ARect.X, ARect.Y);

  // Top-right corner
  if RTR > 0.5 then
    Result.AddArc(LRight - RTR * 2.0, ARect.Y, RTR * 2.0, RTR * 2.0, 270.0, 90.0)
  else
    Result.AddLine(LRight, ARect.Y, LRight, ARect.Y);

  // Bottom-right corner
  if RBR > 0.5 then
    Result.AddArc(LRight - RBR * 2.0, LBottom - RBR * 2.0, RBR * 2.0, RBR * 2.0, 0.0, 90.0)
  else
    Result.AddLine(LRight, LBottom, LRight, LBottom);

  // Bottom-left corner
  if RBL > 0.5 then
    Result.AddArc(ARect.X, LBottom - RBL * 2.0, RBL * 2.0, RBL * 2.0, 90.0, 90.0)
  else
    Result.AddLine(ARect.X, LBottom, ARect.X, LBottom);

  Result.CloseFigure;
end;

function TFluiInputOTP.AcceptChar(AChar: Char; out ANormalized: Char): Boolean;
begin
  Result := False;
  ANormalized := AChar;

  case FInputMode of
    oimNumeric:
      Result := (AChar >= '0') and (AChar <= '9');

    oimAlphaNumeric:
      begin
        Result := ((AChar >= '0') and (AChar <= '9')) or
                  ((AChar >= 'A') and (AChar <= 'Z')) or
                  ((AChar >= 'a') and (AChar <= 'z'));
        if Result and FUpperCase and (AChar >= 'a') and (AChar <= 'z') then
          ANormalized := UpCase(AChar);
      end;

    oimAlpha:
      begin
        Result := ((AChar >= 'A') and (AChar <= 'Z')) or
                  ((AChar >= 'a') and (AChar <= 'z'));
        if Result and FUpperCase and (AChar >= 'a') and (AChar <= 'z') then
          ANormalized := UpCase(AChar);
      end;

    oimHex:
      begin
        Result := ((AChar >= '0') and (AChar <= '9')) or
                  ((AChar >= 'A') and (AChar <= 'F')) or
                  ((AChar >= 'a') and (AChar <= 'f'));
        if Result and FUpperCase and (AChar >= 'a') and (AChar <= 'f') then
          ANormalized := UpCase(AChar);
      end;

    oimAny:
      begin
        Result := (Ord(AChar) >= 32) and (AChar <> #127);
        if Result and FUpperCase and (AChar >= 'a') and (AChar <= 'z') then
          ANormalized := UpCase(AChar);
      end;
  end;
end;

function TFluiInputOTP.HasSeparatorAfter(ASlotIndex: Integer): Boolean;
begin
  Result := FShowSeparator and (FGroupSize > 0) and (FGroupSize < FLength) and
    (ASlotIndex >= 0) and (ASlotIndex < FLength - 1) and
    (((ASlotIndex + 1) mod FGroupSize) = 0);
end;

function TFluiInputOTP.GetSeparatorWidth: Single;
begin
  case FSeparatorStyle of
    ossDash:  Result := 20.0;
    ossDot:   Result := 16.0;
    ossSlash: Result := 18.0;
    ossSpace: Result := 14.0;
  else
    Result := 18.0;
  end;
end;

function TFluiInputOTP.GetPreferredWidth: Integer;
var
  I: Integer;
  LTotal: Single;
  LSepW: Single;
begin
  LTotal := 0.0;
  LSepW := GetSeparatorWidth;
  for I := 0 to FLength - 1 do
  begin
    LTotal := LTotal + FSlotWidth;
    if I < FLength - 1 then
    begin
      if HasSeparatorAfter(I) then
        LTotal := LTotal + LSepW
      else if FStyle <> osGrouped then
        LTotal := LTotal + FSlotGap;
    end;
  end;
  Result := Ceil(LTotal) + 24;
end;

procedure TFluiInputOTP.ComputeLayout;
var
  I: Integer;
  LSepCount: Integer;
  LSepIdx: Integer;
  LTotalW: Single;
  LSepW: Single;
  LStartX, LStartY: Single;
  LCurX: Single;
begin
  SetLength(FSlotRects, FLength);

  LSepCount := 0;
  for I := 0 to FLength - 2 do
    if HasSeparatorAfter(I) then
      Inc(LSepCount);
  SetLength(FSepRects, LSepCount);

  LSepW := GetSeparatorWidth;
  LTotalW := 0.0;
  for I := 0 to FLength - 1 do
  begin
    LTotalW := LTotalW + FSlotWidth;
    if I < FLength - 1 then
    begin
      if HasSeparatorAfter(I) then
        LTotalW := LTotalW + LSepW
      else if FStyle <> osGrouped then
        LTotalW := LTotalW + FSlotGap;
    end;
  end;

  LStartX := (Width - LTotalW) * 0.5 + FShakeOffsetX;
  LStartY := (Height - FSlotHeight) * 0.5;
  LCurX := LStartX;
  LSepIdx := 0;

  for I := 0 to FLength - 1 do
  begin
    FSlotRects[I] := MakeRect(LCurX, LStartY, FSlotWidth, FSlotHeight);
    LCurX := LCurX + FSlotWidth;
    if I < FLength - 1 then
    begin
      if HasSeparatorAfter(I) then
      begin
        FSepRects[LSepIdx] := MakeRect(LCurX, LStartY, LSepW, FSlotHeight);
        Inc(LSepIdx);
        LCurX := LCurX + LSepW;
      end
      else if FStyle <> osGrouped then
        LCurX := LCurX + FSlotGap;
    end;
  end;
end;

procedure TFluiInputOTP.SetStyle(const Value: TFluiOTPStyle);
begin
  if FStyle <> Value then
  begin
    FStyle := Value;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetLengthProp(const Value: Integer);
var
  LClamped: Integer;
  LOldLen: Integer;
  I: Integer;
begin
  LClamped := ClampInt(Value, 2, 12);
  if FLength <> LClamped then
  begin
    LOldLen := System.Length(FSlots);
    FLength := LClamped;
    SetLength(FSlots, FLength);
    SetLength(FPopStartTicks, FLength);
    SetLength(FPopScales, FLength);
    for I := LOldLen to FLength - 1 do
    begin
      FSlots[I] := #0;
      FPopStartTicks[I] := 0;
      FPopScales[I] := 1.0;
    end;
    FActiveIndex := ClampInt(FActiveIndex, 0, FLength - 1);
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSlotWidth(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 24, 96);
  if FSlotWidth <> LClamped then
  begin
    FSlotWidth := LClamped;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSlotHeight(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 28, 96);
  if FSlotHeight <> LClamped then
  begin
    FSlotHeight := LClamped;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSlotGap(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, 32);
  if FSlotGap <> LClamped then
  begin
    FSlotGap := LClamped;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetRounding(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, 32);
  if FRounding <> LClamped then
  begin
    FRounding := LClamped;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetBorderWidth(const Value: Single);
var
  LClamped: Single;
begin
  LClamped := Max(0.5, Min(4.0, Value));
  if Abs(FBorderWidth - LClamped) > 0.001 then
  begin
    FBorderWidth := LClamped;
    Invalidate;
  end;
end;

function TFluiInputOTP.IsBorderWidthStored: Boolean;
begin
  Result := Abs(FBorderWidth - 1.5) > 0.001;
end;

procedure TFluiInputOTP.SetGroupSize(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, 12);
  if FGroupSize <> LClamped then
  begin
    FGroupSize := LClamped;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetShowSeparator(const Value: Boolean);
begin
  if FShowSeparator <> Value then
  begin
    FShowSeparator := Value;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSeparatorStyle(const Value: TFluiOTPSeparatorStyle);
begin
  if FSeparatorStyle <> Value then
  begin
    FSeparatorStyle := Value;
    ComputeLayout;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetInputMode(const Value: TFluiOTPInputMode);
begin
  if FInputMode <> Value then
    FInputMode := Value;
end;

procedure TFluiInputOTP.SetUpperCase(const Value: Boolean);
var
  I: Integer;
begin
  if FUpperCase <> Value then
  begin
    FUpperCase := Value;
    if FUpperCase then
    begin
      for I := 0 to FLength - 1 do
        if (FSlots[I] >= 'a') and (FSlots[I] <= 'z') then
          FSlots[I] := UpCase(FSlots[I]);
      Invalidate;
    end;
  end;
end;

procedure TFluiInputOTP.SetMasked(const Value: Boolean);
begin
  if FMasked <> Value then
  begin
    FMasked := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetPlaceholderChar(const Value: string);
begin
  if FPlaceholderChar <> Value then
  begin
    FPlaceholderChar := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetReadOnly(const Value: Boolean);
begin
  if FReadOnly <> Value then
  begin
    FReadOnly := Value;
    UpdateCaretTimer;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetValidationState(const Value: TFluiOTPValidationState);
begin
  if FValidationState <> Value then
  begin
    FValidationState := Value;
    if (not (csLoading in ComponentState)) and (not (csDesigning in ComponentState)) and
       Assigned(FMotion) and FMotion.Enabled then
    begin
      if (Value = ovsError) and FMotion.ShakeOnError then
      begin
        TriggerErrorShake;
        Exit;
      end
      else if (Value = ovsSuccess) and FMotion.SuccessPulse then
        TriggerSuccessPulse;
    end;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetBackgroundColor(const Value: TColor);
begin
  if FBackgroundColor <> Value then
  begin
    FBackgroundColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetBorderColor(const Value: TColor);
begin
  if FBorderColor <> Value then
  begin
    FBorderColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetFocusedColor(const Value: TColor);
begin
  if FFocusedColor <> Value then
  begin
    FFocusedColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetFocusRingColor(const Value: TColor);
begin
  if FFocusRingColor <> Value then
  begin
    FFocusRingColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetShowFocusRing(const Value: Boolean);
begin
  if FShowFocusRing <> Value then
  begin
    FShowFocusRing := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetErrorColor(const Value: TColor);
begin
  if FErrorColor <> Value then
  begin
    FErrorColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSuccessColor(const Value: TColor);
begin
  if FSuccessColor <> Value then
  begin
    FSuccessColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetWarningColor(const Value: TColor);
begin
  if FWarningColor <> Value then
  begin
    FWarningColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetTextColor(const Value: TColor);
begin
  if FTextColor <> Value then
  begin
    FTextColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetSeparatorColor(const Value: TColor);
begin
  if FSeparatorColor <> Value then
  begin
    FSeparatorColor := Value;
    Invalidate;
  end;
end;

procedure TFluiInputOTP.SetMotion(const Value: TFluiOTPMotion);
begin
  FMotion.Assign(Value);
end;

procedure TFluiInputOTP.MotionChanged(Sender: TObject);
begin
  if not FMotion.Enabled then
  begin
    FSuccessPulseActive := False;
    FSuccessPulseAlpha := 0.0;
  end;
  UpdateMotionTimer;
  Invalidate;
end;

function TFluiInputOTP.BlendColor(AColor1, AColor2: TColor; AWeight: Single): TColor;
var
  C1, C2: COLORREF;
  LW: Single;
  R, G, B: Byte;
begin
  LW := Max(0.0, Min(1.0, AWeight));
  C1 := ColorToRGB(AColor1);
  C2 := ColorToRGB(AColor2);
  R := ClampByte(Round(GetRValue(C1) * (1.0 - LW) + GetRValue(C2) * LW));
  G := ClampByte(Round(GetGValue(C1) * (1.0 - LW) + GetGValue(C2) * LW));
  B := ClampByte(Round(GetBValue(C1) * (1.0 - LW) + GetBValue(C2) * LW));
  Result := RGB(R, G, B);
end;

function TFluiInputOTP.SampleRoundRectPoint(const ARect: TGPRectF;
  ARadius, AFraction: Single): TGPPointF;
var
  LR, LTopW, LSideH, LArcLen, LPerim, LDist, LAng: Single;
begin
  LR := Min(ARadius, Min(ARect.Width, ARect.Height) * 0.5);
  if LR < 0.0 then
    LR := 0.0;
  LTopW := Max(0.0, ARect.Width - 2.0 * LR);
  LSideH := Max(0.0, ARect.Height - 2.0 * LR);
  LArcLen := 0.5 * Pi * LR;
  LPerim := 2.0 * (LTopW + LSideH) + 4.0 * LArcLen;
  if LPerim <= 0.001 then
  begin
    Result := MakePoint(ARect.X, ARect.Y);
    Exit;
  end;

  LDist := Frac(AFraction);
  if LDist < 0.0 then
    LDist := LDist + 1.0;
  LDist := LDist * LPerim;

  if LDist <= LTopW then
    Exit(MakePoint(ARect.X + LR + LDist, ARect.Y));
  LDist := LDist - LTopW;

  if LDist <= LArcLen then
  begin
    LAng := -0.5 * Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + ARect.Width - LR + Cos(LAng) * LR, ARect.Y + LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LSideH then
    Exit(MakePoint(ARect.X + ARect.Width, ARect.Y + LR + LDist));
  LDist := LDist - LSideH;

  if LDist <= LArcLen then
  begin
    LAng := (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + ARect.Width - LR + Cos(LAng) * LR, ARect.Y + ARect.Height - LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LTopW then
    Exit(MakePoint(ARect.X + ARect.Width - LR - LDist, ARect.Y + ARect.Height));
  LDist := LDist - LTopW;

  if LDist <= LArcLen then
  begin
    LAng := 0.5 * Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
    Exit(MakePoint(ARect.X + LR + Cos(LAng) * LR, ARect.Y + ARect.Height - LR + Sin(LAng) * LR));
  end;
  LDist := LDist - LArcLen;

  if LDist <= LSideH then
    Exit(MakePoint(ARect.X, ARect.Y + ARect.Height - LR - LDist));
  LDist := LDist - LSideH;

  LAng := Pi + (LDist / Max(0.001, LArcLen)) * (0.5 * Pi);
  Result := MakePoint(ARect.X + LR + Cos(LAng) * LR, ARect.Y + LR + Sin(LAng) * LR);
end;

procedure TFluiInputOTP.PaintBorderBeam(AGraphics: TGPGraphics;
  const ARect: TGPRectF; ARadius, APhase: Single;
  AColorStart, AColorEnd: TColor; AWidth: Single);
const
  STEPS = 22;
  ARC_FRAC = 0.30;
var
  I: Integer;
  LT1, LT2, LMix, LAlphaF: Single;
  LP1, LP2: TGPPointF;
  LCol: TColor;
  LPen: TGPPen;
  LAlpha: Byte;
begin
  if (ARect.Width <= 4.0) or (ARect.Height <= 4.0) then
    Exit;

  for I := 0 to STEPS - 1 do
  begin
    LT1 := APhase - ARC_FRAC + (I / STEPS) * ARC_FRAC;
    LT2 := APhase - ARC_FRAC + ((I + 1) / STEPS) * ARC_FRAC;
    LMix := (I + 0.5) / STEPS;
    LAlphaF := Sin(LMix * Pi);
    LAlpha := ClampByte(Round(LAlphaF * 240.0));
    if LAlpha < 8 then
      Continue;

    LCol := BlendColor(AColorStart, AColorEnd, LMix);
    LP1 := SampleRoundRectPoint(ARect, ARadius, LT1);
    LP2 := SampleRoundRectPoint(ARect, ARadius, LT2);

    LPen := TGPPen.Create(ColorToGDIP(LCol, LAlpha), AWidth);
    try
      LPen.SetStartCap(LineCapRound);
      LPen.SetEndCap(LineCapRound);
      AGraphics.DrawLine(LPen, LP1, LP2);
    finally
      LPen.Free;
    end;
  end;
end;

procedure TFluiInputOTP.TriggerSlotPop(ASlotIndex: Integer);
begin
  if (csDesigning in ComponentState) or (not Assigned(FMotion)) or
     (not FMotion.Enabled) or (not FMotion.DigitPopAnimation) then
    Exit;
  if (ASlotIndex >= 0) and (ASlotIndex < System.Length(FPopStartTicks)) then
  begin
    FPopStartTicks[ASlotIndex] := GetTickCount;
    FPopScales[ASlotIndex] := 1.0;
    UpdateMotionTimer;
  end;
end;

procedure TFluiInputOTP.TriggerSuccessPulse;
begin
  if (csDesigning in ComponentState) or (not Assigned(FMotion)) or
     (not FMotion.Enabled) or (not FMotion.SuccessPulse) then
    Exit;
  FSuccessPulseActive := True;
  FSuccessPulseStartTick := GetTickCount;
  FSuccessPulseAlpha := 0.0;
  UpdateMotionTimer;
end;

procedure TFluiInputOTP.UpdateMotionTimer;
var
  I: Integer;
  LHasPop, LNeedsBeam, LNeedsTimer: Boolean;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FMotionTimer) then
      FMotionTimer.Enabled := False;
    Exit;
  end;

  LHasPop := False;
  for I := 0 to System.Length(FPopStartTicks) - 1 do
    if FPopStartTicks[I] <> 0 then
    begin
      LHasPop := True;
      Break;
    end;

  LNeedsBeam := Assigned(FMotion) and FMotion.Enabled and FMotion.BorderBeamOnFocus and
    Focused and Enabled and Visible and HandleAllocated;
  LNeedsTimer := Assigned(FMotion) and FMotion.Enabled and
    (LNeedsBeam or LHasPop or FSuccessPulseActive);

  if LNeedsTimer then
  begin
    if FMotionTimer = nil then
    begin
      FMotionTimer := TTimer.Create(nil);
      FMotionTimer.Interval := 16;
      FMotionTimer.OnTimer := MotionTimerTick;
    end;
    if not FMotionTimer.Enabled then
      FMotionTimer.Enabled := True;
  end
  else if Assigned(FMotionTimer) and FMotionTimer.Enabled then
    FMotionTimer.Enabled := False;
end;

procedure TFluiInputOTP.MotionTimerTick(Sender: TObject);
const
  POP_DURATION_MS = 200.0;
  PULSE_DURATION_MS = 560.0;
var
  LNow: Cardinal;
  I: Integer;
  LElapsed, LT: Single;
  LNeedsPaint: Boolean;
begin
  if (csDesigning in ComponentState) or (not Assigned(FMotion)) or (not FMotion.Enabled) then
  begin
    if Assigned(FMotionTimer) then
      FMotionTimer.Enabled := False;
    Exit;
  end;

  LNow := GetTickCount;
  LNeedsPaint := False;

  // Digit spring pop animation
  for I := 0 to System.Length(FPopStartTicks) - 1 do
  begin
    if FPopStartTicks[I] <> 0 then
    begin
      LElapsed := LNow - FPopStartTicks[I];
      if LElapsed >= POP_DURATION_MS then
      begin
        FPopStartTicks[I] := 0;
        FPopScales[I] := 1.0;
      end
      else
      begin
        LT := LElapsed / POP_DURATION_MS;
        FPopScales[I] := 1.0 + 0.32 * Sin(LT * Pi) * Exp(-1.8 * LT);
      end;
      LNeedsPaint := True;
    end;
  end;

  // Success glow pulse animation
  if FSuccessPulseActive then
  begin
    LElapsed := LNow - FSuccessPulseStartTick;
    if LElapsed >= PULSE_DURATION_MS then
    begin
      FSuccessPulseActive := False;
      FSuccessPulseAlpha := 0.0;
    end
    else
    begin
      LT := LElapsed / PULSE_DURATION_MS;
      FSuccessPulseAlpha := Sin(LT * Pi);
    end;
    LNeedsPaint := True;
  end;

  // BorderBeam phase
  if FMotion.BorderBeamOnFocus and Focused and Enabled then
  begin
    FBeamPhase := FBeamPhase + 0.011;
    if FBeamPhase >= 1.0 then
      FBeamPhase := FBeamPhase - 1.0;
    LNeedsPaint := True;
  end;

  if LNeedsPaint then
    Invalidate;

  UpdateMotionTimer;
end;

function TFluiInputOTP.GetCode: string;
var
  I: Integer;
begin
  Result := '';
  for I := 0 to FLength - 1 do
    if FSlots[I] <> #0 then
      Result := Result + FSlots[I];
end;

procedure TFluiInputOTP.SetCode(const Value: string);
var
  I, LWriteIdx: Integer;
  LNorm: Char;
  LOldCode: string;
begin
  LOldCode := GetCode;
  for I := 0 to FLength - 1 do
    FSlots[I] := #0;

  LWriteIdx := 0;
  for I := 1 to System.Length(Value) do
  begin
    if LWriteIdx >= FLength then
      Break;
    if AcceptChar(Value[I], LNorm) then
    begin
      FSlots[LWriteIdx] := LNorm;
      Inc(LWriteIdx);
    end;
  end;

  if LWriteIdx >= FLength then
    FActiveIndex := FLength - 1
  else
    FActiveIndex := LWriteIdx;

  Invalidate;
  if (not (csLoading in ComponentState)) and (GetCode <> LOldCode) then
    DoChanged(True);
end;

procedure TFluiInputOTP.SetActiveIndex(const Value: Integer);
var
  LClamped: Integer;
begin
  LClamped := ClampInt(Value, 0, FLength - 1);
  if FActiveIndex <> LClamped then
  begin
    FActiveIndex := LClamped;
    ResetCaretBlink;
    Invalidate;
  end;
end;

function TFluiInputOTP.IsComplete: Boolean;
var
  I: Integer;
begin
  Result := FLength > 0;
  for I := 0 to FLength - 1 do
  begin
    if FSlots[I] = #0 then
    begin
      Result := False;
      Exit;
    end;
  end;
end;

procedure TFluiInputOTP.Clear;
var
  I: Integer;
  LHadAny: Boolean;
begin
  LHadAny := False;
  for I := 0 to FLength - 1 do
  begin
    if FSlots[I] <> #0 then
    begin
      FSlots[I] := #0;
      LHadAny := True;
    end;
  end;
  FActiveIndex := 0;
  FValidationState := ovsNone;
  ResetCaretBlink;
  Invalidate;
  if LHadAny then
    DoChanged(False);
end;

procedure TFluiInputOTP.CopyToClipboard;
var
  LCode: string;
begin
  LCode := GetCode;
  if LCode <> '' then
    Clipboard.AsText := LCode;
end;

procedure TFluiInputOTP.PasteFromClipboard;
var
  LRaw: string;
  LFiltered: string;
  I: Integer;
  LNorm: Char;
  LStartIdx: Integer;
  LWriteIdx: Integer;
  LChanged: Boolean;
begin
  if (not Enabled) or FReadOnly then
    Exit;
  if not Clipboard.HasFormat(CF_TEXT) then
    Exit;

  LRaw := Clipboard.AsText;
  LFiltered := '';
  for I := 1 to System.Length(LRaw) do
  begin
    if AcceptChar(LRaw[I], LNorm) then
      LFiltered := LFiltered + LNorm;
  end;

  if LFiltered = '' then
    Exit;

  LChanged := False;
  if (System.Length(LFiltered) >= FLength) or (GetCode = '') then
  begin
    for I := 0 to FLength - 1 do
      FSlots[I] := #0;
    LStartIdx := 0;
  end
  else
    LStartIdx := FActiveIndex;

  LWriteIdx := LStartIdx;
  for I := 1 to System.Length(LFiltered) do
  begin
    if LWriteIdx >= FLength then
      Break;
    if FSlots[LWriteIdx] <> LFiltered[I] then
    begin
      FSlots[LWriteIdx] := LFiltered[I];
      TriggerSlotPop(LWriteIdx);
      LChanged := True;
    end;
    Inc(LWriteIdx);
  end;

  if LWriteIdx >= FLength then
    FActiveIndex := FLength - 1
  else
    FActiveIndex := LWriteIdx;

  ResetCaretBlink;
  Invalidate;

  if LChanged or IsComplete then
    DoChanged(True);
end;

procedure TFluiInputOTP.TriggerErrorShake;
begin
  FValidationState := ovsError;
  if (csDesigning in ComponentState) or (Assigned(FMotion) and (not FMotion.Enabled)) then
  begin
    Invalidate;
    Exit;
  end;

  FShakeStartTick := GetTickCount;
  FShakeOffsetX := 0.0;
  if FShakeTimer = nil then
  begin
    FShakeTimer := TTimer.Create(nil);
    FShakeTimer.Interval := 16;
    FShakeTimer.OnTimer := ShakeTimerTick;
  end;
  FShakeTimer.Enabled := True;
  Invalidate;
end;

procedure TFluiInputOTP.ShakeTimerTick(Sender: TObject);
const
  SHAKE_DURATION_MS = 420.0;
var
  LElapsed: Single;
  LProgress: Single;
begin
  LElapsed := GetTickCount - FShakeStartTick;
  if LElapsed >= SHAKE_DURATION_MS then
  begin
    FShakeOffsetX := 0.0;
    if Assigned(FShakeTimer) then
      FShakeTimer.Enabled := False;
    ComputeLayout;
    Invalidate;
    Exit;
  end;

  LProgress := LElapsed / SHAKE_DURATION_MS;
  FShakeOffsetX := Sin(LProgress * Pi * 6.0) * (1.0 - LProgress) * 8.0;
  ComputeLayout;
  Invalidate;
end;

procedure TFluiInputOTP.UpdateCaretTimer;
begin
  if csDesigning in ComponentState then
  begin
    if Assigned(FCaretTimer) then
      FCaretTimer.Enabled := False;
    FCaretVisible := False;
    Exit;
  end;

  if Focused and Enabled and (not FReadOnly) then
  begin
    if FCaretTimer = nil then
    begin
      FCaretTimer := TTimer.Create(nil);
      FCaretTimer.Interval := 530;
      FCaretTimer.OnTimer := CaretTimerTick;
    end;
    FCaretVisible := True;
    FCaretTimer.Enabled := True;
  end
  else
  begin
    FCaretVisible := False;
    if Assigned(FCaretTimer) then
      FCaretTimer.Enabled := False;
  end;
end;

procedure TFluiInputOTP.ResetCaretBlink;
begin
  if Focused and Enabled and (not FReadOnly) and (not (csDesigning in ComponentState)) then
  begin
    FCaretVisible := True;
    if Assigned(FCaretTimer) then
    begin
      FCaretTimer.Enabled := False;
      FCaretTimer.Enabled := True;
    end;
  end;
end;

procedure TFluiInputOTP.CaretTimerTick(Sender: TObject);
begin
  if (not Focused) or (not Enabled) or FReadOnly then
  begin
    FCaretVisible := False;
    if Assigned(FCaretTimer) then
      FCaretTimer.Enabled := False;
    Invalidate;
    Exit;
  end;

  FCaretVisible := not FCaretVisible;
  Invalidate;
end;

procedure TFluiInputOTP.DoChanged(ACheckComplete: Boolean);
begin
  if Assigned(FOnChange) then
    FOnChange(Self);
  if ACheckComplete and IsComplete and Assigned(FOnComplete) then
    FOnComplete(Self, GetCode);
end;

function TFluiInputOTP.GetEffectiveStateColor(AIsFocusedSlot: Boolean;
  out AIsHighlighted: Boolean): TColor;
begin
  AIsHighlighted := False;
  case FValidationState of
    ovsError:
      begin
        Result := FErrorColor;
        AIsHighlighted := True;
      end;
    ovsSuccess:
      begin
        Result := FSuccessColor;
        AIsHighlighted := True;
      end;
    ovsWarning:
      begin
        Result := FWarningColor;
        AIsHighlighted := True;
      end;
  else
    if AIsFocusedSlot and Enabled then
    begin
      Result := FFocusedColor;
      AIsHighlighted := True;
    end
    else
      Result := FBorderColor;
  end;
end;

function TFluiInputOTP.GetEffectiveFocusRingColor: TColor;
begin
  case FValidationState of
    ovsError:   Result := FErrorColor;
    ovsSuccess: Result := FSuccessColor;
    ovsWarning: Result := FWarningColor;
  else
    Result := FFocusRingColor;
  end;
end;

function TFluiInputOTP.GetEffectiveSlotFill(AIsFocusedSlot: Boolean): TColor;
begin
  if not Enabled then
    Result := FLUI_ZINC_100
  else if FReadOnly then
    Result := FLUI_ZINC_50
  else if AIsFocusedSlot and (FStyle = osUnderline) then
    Result := FLUI_ZINC_50
  else
    Result := FBackgroundColor;
end;

procedure TFluiInputOTP.DrawSeparator(AGraphics: TGPGraphics;
  const ARect: TGPRectF; AOpacity: Single);
var
  LCx, LCy: Single;
  LPen: TGPPen;
  LBrush: TGPSolidBrush;
  LAlpha: Byte;
begin
  if FSeparatorStyle = ossSpace then
    Exit;

  LCx := ARect.X + ARect.Width * 0.5;
  LCy := ARect.Y + ARect.Height * 0.5;
  LAlpha := ClampByte(Round(235.0 * AOpacity));

  case FSeparatorStyle of
    ossDash:
      begin
        LPen := TGPPen.Create(ColorToGDIP(FSeparatorColor, LAlpha), 2.0);
        try
          LPen.SetStartCap(LineCapRound);
          LPen.SetEndCap(LineCapRound);
          AGraphics.DrawLine(LPen, LCx - 4.5, LCy, LCx + 4.5, LCy);
        finally
          LPen.Free;
        end;
      end;

    ossDot:
      begin
        LBrush := TGPSolidBrush.Create(ColorToGDIP(FSeparatorColor, LAlpha));
        try
          AGraphics.FillEllipse(LBrush, LCx - 2.5, LCy - 2.5, 5.0, 5.0);
        finally
          LBrush.Free;
        end;
      end;

    ossSlash:
      begin
        LPen := TGPPen.Create(ColorToGDIP(FSeparatorColor, LAlpha), 1.8);
        try
          LPen.SetStartCap(LineCapRound);
          LPen.SetEndCap(LineCapRound);
          AGraphics.DrawLine(LPen, LCx - 3.5, LCy + 7.5, LCx + 3.5, LCy - 7.5);
        finally
          LPen.Free;
        end;
      end;
  end;
end;

procedure TFluiInputOTP.DrawSlotContent(AGraphics: TGPGraphics; AIndex: Integer;
  const ARect: TGPRectF; AFont: TGPFont; AIsFocusedSlot: Boolean; AOpacity: Single);
var
  LCh: Char;
  LTextStr: string;
  LDotDiam: Single;
  LDotBrush: TGPSolidBrush;
  LTextBrush: TGPSolidBrush;
  LFormat: TGPStringFormat;
  LCaretPen: TGPPen;
  LCx, LCaretH, LCaretTop: Single;
  LAlpha: Byte;
begin
  LAlpha := ClampByte(Round(255.0 * AOpacity));
  LCh := FSlots[AIndex];

  if LCh <> #0 then
  begin
    if Assigned(FMotion) and FMotion.Enabled and FMotion.DigitPopAnimation and
       (AIndex >= 0) and (AIndex < System.Length(FPopScales)) and (FPopScales[AIndex] > 1.005) then
    begin
      AGraphics.TranslateTransform(ARect.X + ARect.Width * 0.5, ARect.Y + ARect.Height * 0.5);
      AGraphics.ScaleTransform(FPopScales[AIndex], FPopScales[AIndex]);
      AGraphics.TranslateTransform(-(ARect.X + ARect.Width * 0.5), -(ARect.Y + ARect.Height * 0.5));
    end;
    try
      if FMasked then
      begin
        LDotDiam := Max(8.0, Min(ARect.Width, ARect.Height) * 0.24);
        LDotBrush := TGPSolidBrush.Create(ColorToGDIP(FTextColor, LAlpha));
        try
          AGraphics.FillEllipse(
            LDotBrush,
            ARect.X + (ARect.Width - LDotDiam) * 0.5,
            ARect.Y + (ARect.Height - LDotDiam) * 0.5,
            LDotDiam,
            LDotDiam
          );
        finally
          LDotBrush.Free;
        end;
      end
      else
      begin
        LTextStr := LCh;
        LTextBrush := TGPSolidBrush.Create(ColorToGDIP(FTextColor, LAlpha));
        try
          LFormat := TGPStringFormat.Create;
          try
            LFormat.SetAlignment(StringAlignmentCenter);
            LFormat.SetLineAlignment(StringAlignmentCenter);
            LFormat.SetFormatFlags(StringFormatFlagsNoWrap);
            AGraphics.DrawString(LTextStr, -1, AFont, ARect, LFormat, LTextBrush);
          finally
            LFormat.Free;
          end;
        finally
          LTextBrush.Free;
        end;
      end;
    finally
      AGraphics.ResetTransform;
    end;
  end
  else if AIsFocusedSlot and FCaretVisible and Enabled and (not FReadOnly) then
  begin
    LCx := ARect.X + ARect.Width * 0.5;
    LCaretH := Max(14.0, ARect.Height * 0.44);
    LCaretTop := ARect.Y + (ARect.Height - LCaretH) * 0.5;
    LCaretPen := TGPPen.Create(ColorToGDIP(GetEffectiveFocusRingColor, LAlpha), 1.8);
    try
      LCaretPen.SetStartCap(LineCapRound);
      LCaretPen.SetEndCap(LineCapRound);
      AGraphics.DrawLine(LCaretPen, LCx, LCaretTop, LCx, LCaretTop + LCaretH);
    finally
      LCaretPen.Free;
    end;
  end
  else if FPlaceholderChar <> '' then
  begin
    LTextStr := FPlaceholderChar[1];
    LTextBrush := TGPSolidBrush.Create(ColorToGDIP(FLUI_ZINC_400, ClampByte(Round(175.0 * AOpacity))));
    try
      LFormat := TGPStringFormat.Create;
      try
        LFormat.SetAlignment(StringAlignmentCenter);
        LFormat.SetLineAlignment(StringAlignmentCenter);
        LFormat.SetFormatFlags(StringFormatFlagsNoWrap);
        AGraphics.DrawString(LTextStr, -1, AFont, ARect, LFormat, LTextBrush);
      finally
        LFormat.Free;
      end;
    finally
      LTextBrush.Free;
    end;
  end;
end;

procedure TFluiInputOTP.Paint;
var
  LGraphics: TGPGraphics;
  LFontFamily: TGPFontFamily;
  LFont: TGPFont;
  LOpacity: Single;
  I: Integer;
  LRect, LRingRect: TGPRectF;
  LPath, LRingPath: TGPGraphicsPath;
  LFillBrush: TGPSolidBrush;
  LBorderPen, LDivPen, LRingPen: TGPPen;
  LIsFocusedSlot: Boolean;
  LIsHighlighted: Boolean;
  LBorderCol: TColor;
  LFocusIdx: Integer;
  RTL, RTR, RBR, RBL: Single;
  LIsGroupStart, LIsGroupEnd: Boolean;
  LAlpha: Byte;
  LPillR: Single;
  LLineW: Single;

  procedure GetSlotRadii(AIdx: Integer; out ARTL, ARTR, ARBR, ARBL: Single);
  begin
    if FStyle = osPill then
    begin
      LPillR := Min(FSlotWidth, FSlotHeight) * 0.5;
      ARTL := LPillR;
      ARTR := LPillR;
      ARBR := LPillR;
      ARBL := LPillR;
    end
    else if FStyle = osGrouped then
    begin
      LIsGroupStart := (AIdx = 0) or HasSeparatorAfter(AIdx - 1);
      LIsGroupEnd := (AIdx = FLength - 1) or HasSeparatorAfter(AIdx);
      if LIsGroupStart then
      begin
        ARTL := FRounding;
        ARBL := FRounding;
      end
      else
      begin
        ARTL := 0.0;
        ARBL := 0.0;
      end;
      if LIsGroupEnd then
      begin
        ARTR := FRounding;
        ARBR := FRounding;
      end
      else
      begin
        ARTR := 0.0;
        ARBR := 0.0;
      end;
    end
    else if FStyle = osUnderline then
    begin
      ARTL := 4.0;
      ARTR := 4.0;
      ARBR := 0.0;
      ARBL := 0.0;
    end
    else
    begin
      ARTL := FRounding;
      ARTR := FRounding;
      ARBR := FRounding;
      ARBL := FRounding;
    end;
  end;

begin
  // Seamless parent surface fill (ZERO gray corners)
  Canvas.Brush.Color := GetParentSurfaceColor;
  Canvas.FillRect(ClientRect);

  if (Width < 16) or (Height < 16) or (FLength < 1) then
    Exit;

  ComputeLayout;

  if Enabled then
    LOpacity := 1.0
  else
    LOpacity := 0.52;
  LAlpha := ClampByte(Round(255.0 * LOpacity));

  if Focused and Enabled then
    LFocusIdx := FActiveIndex
  else
    LFocusIdx := -1;

  LGraphics := TGPGraphics.Create(Canvas.Handle);
  try
    LGraphics.SetSmoothingMode(SmoothingModeAntiAlias);
    LGraphics.SetPixelOffsetMode(PixelOffsetModeHighQuality);
    LGraphics.SetTextRenderingHint(TextRenderingHintClearTypeGridFit);

    LFontFamily := CreateFontFamilySafe(Font.Name);
    try
      LFont := TGPFont.Create(LFontFamily, Max(9.0, Font.Size), GetGDIPlusFontStyle(Font.Style), UnitPoint);
      try
        // 1. Draw Separators
        for I := 0 to System.Length(FSepRects) - 1 do
          DrawSeparator(LGraphics, FSepRects[I], LOpacity);

        // 2. Draw Slot Backgrounds and Base Borders
        for I := 0 to FLength - 1 do
        begin
          LRect := FSlotRects[I];
          LIsFocusedSlot := (I = LFocusIdx);
          GetSlotRadii(I, RTL, RTR, RBR, RBL);

          LPath := CreateSelectiveRoundPath(LRect, RTL, RTR, RBR, RBL);
          try
            LFillBrush := TGPSolidBrush.Create(ColorToGDIP(GetEffectiveSlotFill(LIsFocusedSlot), LAlpha));
            try
              LGraphics.FillPath(LFillBrush, LPath);
            finally
              LFillBrush.Free;
            end;

            if FStyle = osUnderline then
            begin
              LBorderCol := GetEffectiveStateColor(LIsFocusedSlot, LIsHighlighted);
              if LIsHighlighted then
                LLineW := Max(2.2, FBorderWidth + 0.7)
              else
                LLineW := Max(1.5, FBorderWidth);

              LBorderPen := TGPPen.Create(ColorToGDIP(LBorderCol, LAlpha), LLineW);
              try
                LGraphics.DrawLine(
                  LBorderPen,
                  LRect.X + 1.0,
                  LRect.Y + LRect.Height - LLineW * 0.5,
                  LRect.X + LRect.Width - 1.0,
                  LRect.Y + LRect.Height - LLineW * 0.5
                );
              finally
                LBorderPen.Free;
              end;
            end
            else if FStyle <> osGrouped then
            begin
              LBorderCol := GetEffectiveStateColor(LIsFocusedSlot, LIsHighlighted);
              if LIsFocusedSlot and FShowFocusRing then
              begin
                LRingRect := MakeRect(LRect.X - 2.0, LRect.Y - 2.0, LRect.Width + 4.0, LRect.Height + 4.0);
                LRingPath := CreateSelectiveRoundPath(LRingRect, RTL + 2.0, RTR + 2.0, RBR + 2.0, RBL + 2.0);
                try
                  LRingPen := TGPPen.Create(ColorToGDIP(GetEffectiveFocusRingColor, ClampByte(Round(85.0 * LOpacity))), 3.0);
                  try
                    LGraphics.DrawPath(LRingPen, LRingPath);
                  finally
                    LRingPen.Free;
                  end;
                finally
                  LRingPath.Free;
                end;
              end;

              LBorderPen := TGPPen.Create(ColorToGDIP(LBorderCol, LAlpha), FBorderWidth);
              try
                LGraphics.DrawPath(LBorderPen, LPath);
              finally
                LBorderPen.Free;
              end;
            end;
          finally
            LPath.Free;
          end;
        end;

        // 3. For osGrouped: draw unified group outer borders + crisp 1px internal dividers
        if FStyle = osGrouped then
        begin
          I := 0;
          while I < FLength do
          begin
            // Find group end
            LFocusIdx := I;
            while (LFocusIdx < FLength - 1) and (not HasSeparatorAfter(LFocusIdx)) do
              Inc(LFocusIdx);

            // Group outer rect from slot I to slot LFocusIdx
            LRect := MakeRect(
              FSlotRects[I].X,
              FSlotRects[I].Y,
              (FSlotRects[LFocusIdx].X + FSlotRects[LFocusIdx].Width) - FSlotRects[I].X,
              FSlotHeight
            );

            LBorderCol := GetEffectiveStateColor(False, LIsHighlighted);
            LPath := CreateSelectiveRoundPath(LRect, FRounding, FRounding, FRounding, FRounding);
            try
              LBorderPen := TGPPen.Create(ColorToGDIP(LBorderCol, LAlpha), FBorderWidth);
              try
                LGraphics.DrawPath(LBorderPen, LPath);
              finally
                LBorderPen.Free;
              end;
            finally
              LPath.Free;
            end;

            // Internal 1px vertical dividers inside this group
            LDivPen := TGPPen.Create(ColorToGDIP(LBorderCol, ClampByte(Round(215.0 * LOpacity))), 1.0);
            try
              while I < LFocusIdx do
              begin
                LGraphics.DrawLine(
                  LDivPen,
                  FSlotRects[I].X + FSlotRects[I].Width,
                  LRect.Y + 0.5,
                  FSlotRects[I].X + FSlotRects[I].Width,
                  LRect.Y + LRect.Height - 0.5
                );
                Inc(I);
              end;
            finally
              LDivPen.Free;
            end;

            I := LFocusIdx + 1;
          end;

          // Highlight active focused slot cleanly on top (Shadcn z-10 ring)
          if Focused and Enabled then
          begin
            LRect := FSlotRects[FActiveIndex];
            GetSlotRadii(FActiveIndex, RTL, RTR, RBR, RBL);

            if FShowFocusRing then
            begin
              LRingRect := MakeRect(LRect.X - 1.5, LRect.Y - 1.5, LRect.Width + 3.0, LRect.Height + 3.0);
              LRingPath := CreateSelectiveRoundPath(
                LRingRect,
                IfThen(RTL > 0, RTL + 1.5, 1.5),
                IfThen(RTR > 0, RTR + 1.5, 1.5),
                IfThen(RBR > 0, RBR + 1.5, 1.5),
                IfThen(RBL > 0, RBL + 1.5, 1.5)
              );
              try
                LRingPen := TGPPen.Create(ColorToGDIP(GetEffectiveFocusRingColor, ClampByte(Round(85.0 * LOpacity))), 3.0);
                try
                  LGraphics.DrawPath(LRingPen, LRingPath);
                finally
                  LRingPen.Free;
                end;
              finally
                LRingPath.Free;
              end;
            end;

            LPath := CreateSelectiveRoundPath(LRect, RTL, RTR, RBR, RBL);
            try
              LBorderPen := TGPPen.Create(ColorToGDIP(GetEffectiveFocusRingColor, LAlpha), Max(1.6, FBorderWidth));
              try
                LGraphics.DrawPath(LBorderPen, LPath);
              finally
                LBorderPen.Free;
              end;
            finally
              LPath.Free;
            end;
          end;
        end;

        // 3b. Success pulse green glow halo when ValidationState transitions to ovsSuccess
        if FSuccessPulseActive and Assigned(FMotion) and FMotion.Enabled and FMotion.SuccessPulse and
           (FSuccessPulseAlpha > 0.02) then
        begin
          for I := 0 to FLength - 1 do
          begin
            LRect := FSlotRects[I];
            GetSlotRadii(I, RTL, RTR, RBR, RBL);
            LRingRect := MakeRect(LRect.X - 2.5, LRect.Y - 2.5, LRect.Width + 5.0, LRect.Height + 5.0);
            LRingPath := CreateSelectiveRoundPath(LRingRect, RTL + 2.5, RTR + 2.5, RBR + 2.5, RBL + 2.5);
            try
              LRingPen := TGPPen.Create(
                ColorToGDIP(FSuccessColor, ClampByte(Round(135.0 * FSuccessPulseAlpha * LOpacity))),
                3.5
              );
              try
                LGraphics.DrawPath(LRingPen, LRingPath);
              finally
                LRingPen.Free;
              end;
            finally
              LRingPath.Free;
            end;
          end;
        end;

        // 3c. Animated BorderBeam around the focused OTP slot
        if Assigned(FMotion) and FMotion.Enabled and FMotion.BorderBeamOnFocus and
           Focused and Enabled and (FActiveIndex >= 0) and (FActiveIndex < FLength) then
        begin
          LRect := FSlotRects[FActiveIndex];
          if FStyle = osPill then
            LPillR := Min(LRect.Width, LRect.Height) * 0.5
          else if FStyle = osUnderline then
            LPillR := 3.0
          else
            LPillR := FRounding;
          PaintBorderBeam(
            LGraphics,
            LRect,
            LPillR,
            FBeamPhase,
            FMotion.BorderBeamColorStart,
            FMotion.BorderBeamColorEnd,
            2.2
          );
        end;

        // 4. Draw Characters, Masked Dots, Placeholders, or Active Blinking Caret
        for I := 0 to FLength - 1 do
          DrawSlotContent(LGraphics, I, FSlotRects[I], LFont, Focused and Enabled and (I = FActiveIndex), LOpacity);
      finally
        LFont.Free;
      end;
    finally
      LFontFamily.Free;
    end;
  finally
    LGraphics.Free;
  end;
end;

procedure TFluiInputOTP.Resize;
begin
  inherited Resize;
  ComputeLayout;
  Invalidate;
end;

procedure TFluiInputOTP.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
var
  I: Integer;
  LBestIdx: Integer;
  LBestDist, LDist, LCx: Single;
begin
  inherited MouseDown(Button, Shift, X, Y);
  if (Button <> mbLeft) or (not Enabled) then
    Exit;

  if CanFocus then
    SetFocus;

  ComputeLayout;
  LBestIdx := FActiveIndex;
  LBestDist := 1E9;

  for I := 0 to FLength - 1 do
  begin
    if (X >= FSlotRects[I].X) and (X <= FSlotRects[I].X + FSlotRects[I].Width) and
       (Y >= FSlotRects[I].Y) and (Y <= FSlotRects[I].Y + FSlotRects[I].Height) then
    begin
      LBestIdx := I;
      Break;
    end;
    LCx := FSlotRects[I].X + FSlotRects[I].Width * 0.5;
    LDist := Abs(X - LCx);
    if LDist < LBestDist then
    begin
      LBestDist := LDist;
      LBestIdx := I;
    end;
  end;

  FActiveIndex := ClampInt(LBestIdx, 0, FLength - 1);
  ResetCaretBlink;
  Invalidate;
end;

procedure TFluiInputOTP.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if not Enabled then
    Exit;

  if (ssCtrl in Shift) and (Key = Ord('V')) then
  begin
    PasteFromClipboard;
    Key := 0;
    Exit;
  end;

  if (ssCtrl in Shift) and (Key = Ord('C')) then
  begin
    CopyToClipboard;
    Key := 0;
    Exit;
  end;

  case Key of
    VK_LEFT:
      begin
        if FActiveIndex > 0 then
        begin
          Dec(FActiveIndex);
          ResetCaretBlink;
          Invalidate;
        end;
        Key := 0;
      end;

    VK_RIGHT:
      begin
        if FActiveIndex < FLength - 1 then
        begin
          Inc(FActiveIndex);
          ResetCaretBlink;
          Invalidate;
        end;
        Key := 0;
      end;

    VK_HOME:
      begin
        FActiveIndex := 0;
        ResetCaretBlink;
        Invalidate;
        Key := 0;
      end;

    VK_END:
      begin
        FActiveIndex := FLength - 1;
        ResetCaretBlink;
        Invalidate;
        Key := 0;
      end;

    VK_BACK:
      begin
        if not FReadOnly then
        begin
          if FSlots[FActiveIndex] <> #0 then
          begin
            FSlots[FActiveIndex] := #0;
            ResetCaretBlink;
            Invalidate;
            DoChanged(False);
          end
          else if FActiveIndex > 0 then
          begin
            Dec(FActiveIndex);
            FSlots[FActiveIndex] := #0;
            ResetCaretBlink;
            Invalidate;
            DoChanged(False);
          end;
        end;
        Key := 0;
      end;

    VK_DELETE:
      begin
        if (not FReadOnly) and (FSlots[FActiveIndex] <> #0) then
        begin
          FSlots[FActiveIndex] := #0;
          ResetCaretBlink;
          Invalidate;
          DoChanged(False);
        end;
        Key := 0;
      end;
  end;
end;

procedure TFluiInputOTP.KeyPress(var Key: Char);
var
  LNorm: Char;
begin
  inherited KeyPress(Key);
  if not Enabled then
    Exit;

  // Ctrl+C / Ctrl+V / Backspace handled without beep
  if Key = #3 then
  begin
    CopyToClipboard;
    Key := #0;
    Exit;
  end;
  if Key = #22 then
  begin
    PasteFromClipboard;
    Key := #0;
    Exit;
  end;
  if Key = #8 then
  begin
    Key := #0;
    Exit;
  end;

  if FReadOnly then
  begin
    Key := #0;
    Exit;
  end;

  if AcceptChar(Key, LNorm) then
  begin
    FSlots[FActiveIndex] := LNorm;
    TriggerSlotPop(FActiveIndex);
    if FActiveIndex < FLength - 1 then
      Inc(FActiveIndex);
    ResetCaretBlink;
    Invalidate;
    DoChanged(True);
  end;
  Key := #0;
end;

procedure TFluiInputOTP.DoEnter;
begin
  inherited DoEnter;
  UpdateCaretTimer;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiInputOTP.DoExit;
begin
  inherited DoExit;
  UpdateCaretTimer;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiInputOTP.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  UpdateCaretTimer;
  UpdateMotionTimer;
  Invalidate;
end;

procedure TFluiInputOTP.CMFontChanged(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

procedure TFluiInputOTP.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  inherited;
  Message.Result := Message.Result or DLGC_WANTARROWS or DLGC_WANTCHARS;
end;

procedure TFluiInputOTP.WMSetCursor(var Message: TWMSetCursor);
begin
  if (not (csDesigning in ComponentState)) and (Message.HitTest = HTCLIENT) and
     ((not Enabled) or FReadOnly) then
  begin
    Winapi.Windows.SetCursor(Winapi.Windows.LoadCursor(0, IDC_ARROW));
    Message.Result := 1;
    Exit;
  end;
  inherited;
end;

procedure TFluiInputOTP.WMEraseBkgnd(var Message: TWMEraseBkgnd);
begin
  Message.Result := 1;
end;

procedure TFluiInputOTP.WMFluiMotionConfig(var Message: TMessage);
begin
  if Assigned(FMotion) then
  begin
    FMotion.FEnabled := (Message.WParam <> 0);
    if (Message.LParam and $400) <> 0 then
      FMotion.FBorderBeamOnFocus := (Message.LParam and $100) <> 0;
    if not FMotion.FEnabled then
    begin
      FSuccessPulseActive := False;
      FSuccessPulseAlpha := 0.0;
    end;
    UpdateMotionTimer;
    Invalidate;
  end;
end;

procedure Register;
begin
  RegisterComponents('FLUI', [TFluiInputOTP]);
end;

end.
