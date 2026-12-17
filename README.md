<p align="center">
  <img src="assets/FLUI-logo.png" alt="FLUI InputOTP 4D Logo" width="280">
</p>

<h1 align="center">FluiInputOTP4D</h1>

<p align="center">
  <strong>Componente moderno de entrada de códigos OTP / 2FA / PIN para Delphi VCL inspirado no Shadcnblocks Input OTP, com renderização GDI+ anti-aliased, 4 estilos de slots, agrupamento com separadores, colagem inteligente, máscara de PIN e animação de erro (Shake).</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Delphi-VCL-red.svg" alt="Delphi VCL">
  <img src="https://img.shields.io/badge/Render-GDI%2B%20Anti--Aliasing-blue.svg" alt="GDI+">
  <img src="https://img.shields.io/badge/Palette-FLUI-2563EB.svg" alt="Palette FLUI">
  <img src="https://img.shields.io/badge/License-MIT-green.svg" alt="License">
  <img src="https://img.shields.io/badge/Platform-Windows-lightgrey.svg" alt="Windows">
</p>

---

## 📸 Demonstração

Veja o **FluiInputOTP4D** em ação no projeto de demonstração interativo com verificação 2FA ao vivo, variantes visuais (`osGrouped`, `osSeparated`, `osUnderline`, `osPill`) e estados de validação:

<p align="center">
  <img src="assets/demo-preview.png" alt="Demonstração interativa do FluiInputOTP4D" width="840">
</p>

---

## 🌟 Destaques e Recursos

- 🎨 **4 Estilos de Slots (`TFluiOTPStyle`):** `osGrouped` (slots unidos no estilo clássico Shadcn `InputOTPGroup` com divisores internos de 1 px e cantos externos arredondados), `osSeparated` (slots individuais arredondados), `osUnderline` (linha inferior minimalista) e `osPill` (slots circulares / pílula).
- ✂️ **Agrupamento e Separadores Flexíveis:** Defina `Length` (`2..12`) e `GroupSize` (`0`, `2`, `3`, `4`...) com 4 estilos de separador (`ossDash`, `ossDot`, `ossSlash`, `ossSpace`).
- 🔐 **Modos de Entrada e Máscara PIN:** Suporte a `oimNumeric`, `oimAlphaNumeric`, `oimAlpha`, `oimHex` e `oimAny`, conversão automática para maiúsculas (`UpperCase`), caractere placeholder (`PlaceholderChar`) e modo mascarado (`Masked`) com pontos sólidos nítidos em GDI+.
- ⌨️ **UX Completa de Teclado, Mouse e Área de Transferência:**
  - Cursor vertical piscante (`TTimer` protegido em design-time) no slot ativo com anel de foco (`ShowFocusRing`).
  - Avanço automático ao digitar, disparo do evento `OnComplete(Sender, ACode)` ao preencher o último slot, navegação por `Setas` / `Home` / `End` / clique direto no slot, `Backspace` inteligente e `Delete`.
  - **Colagem Inteligente (`Ctrl+V` / `PasteFromClipboard`):** Filtra automaticamente separadores externos (ex.: colar `'482-915'` preenche `'482915'` imediatamente) e suporta `Ctrl+C` (`CopyToClipboard`).
- ⚠️ **Estados de Validação e Animação Shake:** Suporte a `ovsNone`, `ovsError`, `ovsSuccess` e `ovsWarning`, além do método `TriggerErrorShake` com oscilação horizontal amortecida em 60fps para feedback imediato de código inválido.

---

## 📦 Instalação

1. Abra o Delphi IDE (Delphi XE até Delphi 12 Athens).
2. Abra o pacote `FluiInputOTP4D.dpk` localizado na raiz do projeto.
3. No painel **Project Manager**, clique com o botão direito em `FluiInputOTP4D.bpl`:
   - Selecione **Build** (ou `Shift + F9`).
   - Selecione **Install**.
4. O componente **`TFluiInputOTP`** será registrado na paleta de componentes sob a categoria **FLUI**.
5. Adicione o caminho da pasta `src` ao **Library Path** do Delphi:
   - Acesse **Tools > Options > Language > Delphi > Library**.
   - Em **Selected Platform** (Win32 / Win64), adicione `...\FluiInputOTP4D\src` ao campo **Library Path**.

---

## 📋 Propriedades do Componente

### 📐 Estilo, Dimensões e Separadores

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `Style` | `TFluiOTPStyle` | `osGrouped` | Estilo visual dos slots (`osGrouped`, `osSeparated`, `osUnderline`, `osPill`). |
| `Length` (`SlotCount`) | `Integer` | `6` | Quantidade de slots do código (`2` a `12`). |
| `SlotWidth` | `Integer` | `44` | Largura de cada slot em pixels (`24` a `96`). |
| `SlotHeight` | `Integer` | `50` | Altura de cada slot em pixels (`28` a `96`). |
| `SlotGap` | `Integer` | `8` | Espaçamento horizontal entre slots nos modos não agrupados (`0` a `32`). |
| `Rounding` | `Integer` | `8` | Raio de arredondamento dos cantos (`0` a `32`). |
| `BorderWidth` | `Single` | `1.5` | Espessura da borda desenhada em GDI+ (`0,5` a `4,0 px`). |
| `GroupSize` | `Integer` | `3` | Quantidade de slots por grupo (`0` = grupo único sem separador). |
| `ShowSeparator` | `Boolean` | `True` | Exibe ou oculta o separador entre os grupos. |
| `SeparatorStyle` | `TFluiOTPSeparatorStyle` | `ossDash` | Estilo visual do separador (`ossDash`, `ossDot`, `ossSlash`, `ossSpace`). |

---

### 🔐 Entrada, Validação e Cores

| Propriedade | Tipo | Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `InputMode` | `TFluiOTPInputMode` | `oimNumeric` | Filtro de caracteres aceitos (`oimNumeric`, `oimAlphaNumeric`, `oimAlpha`, `oimHex`, `oimAny`). |
| `UpperCase` | `Boolean` | `True` | Converte automaticamente letras digitadas ou coladas para maiúsculas. |
| `Masked` | `Boolean` | `False` | Oculta os caracteres exibindo pontos sólidos GDI+ (ideal para PIN). |
| `PlaceholderChar` | `string` | `''` | Caractere de dica exibido em slots vazios (ex.: `'0'` ou `'_'`). |
| `ReadOnly` | `Boolean` | `False` | Permite seleção/cópia sem alterar o código atual. |
| `ValidationState` | `TFluiOTPValidationState` | `ovsNone` | Estado visual (`ovsNone`, `ovsError`, `ovsSuccess`, `ovsWarning`). |
| `Code` (`Value`) | `string` | `''` | Código OTP atual preenchido nos slots. |
| `BackgroundColor` | `TColor` | `clWhite` | Cor de preenchimento interno dos slots. |
| `BorderColor` | `TColor` | `$00E7E4E4` | Cor padrão da borda (Zinc-200 `#E4E4E7`). |
| `FocusedColor` | `TColor` | `$00EB6325` | Cor da borda do slot focado (Blue-600 `#2563EB`). |
| `FocusRingColor` | `TColor` | `$00EB6325` | Cor do anel externo de foco. |
| `ShowFocusRing` | `Boolean` | `True` | Exibe o halo externo de foco ao redor do slot ativo. |
| `ErrorColor` | `TColor` | `$002626DC` | Cor de destaque para `ovsError` (Red-600 `#DC2626`). |
| `SuccessColor` | `TColor` | `$00699605` | Cor de destaque para `ovsSuccess` (Emerald `#059669`). |
| `WarningColor` | `TColor` | `$000677D9` | Cor de destaque para `ovsWarning` (Amber `#D97706`). |
| `TextColor` | `TColor` | `$001B1818` | Cor dos caracteres e pontos mascarados (Zinc-900 `#18181B`). |

---

### ⚡ Métodos Públicos e Eventos

| Membro | Assinatura | Descrição |
| :--- | :--- | :--- |
| `Clear` | `procedure Clear;` | Limpa todos os slots, reseta `ValidationState` e posiciona no primeiro slot. |
| `PasteFromClipboard` | `procedure PasteFromClipboard;` | Cola e filtra automaticamente o conteúdo da área de transferência conforme `InputMode`. |
| `CopyToClipboard` | `procedure CopyToClipboard;` | Copia o `Code` atual para a área de transferência. |
| `TriggerErrorShake` | `procedure TriggerErrorShake;` | Define `ValidationState := ovsError` e executa a animação horizontal amortecida de erro. |
| `IsComplete` | `function IsComplete: Boolean;` | Retorna `True` quando todos os slots estão preenchidos. |
| `OnChange` | `TNotifyEvent` | Disparado sempre que o conteúdo dos slots é alterado. |
| `OnComplete` | `procedure(Sender: TObject; const ACode: string)` | Disparado automaticamente ao preencher o último slot do código. |

---

## 💻 Exemplo de Uso via Código

```pascal
uses
  FluiInputOTP4D;

procedure TFormLogin2FA.ConfigurarOTP;
var
  Otp: TFluiInputOTP;
begin
  Otp := TFluiInputOTP.Create(Self);
  Otp.Parent := Self;
  Otp.SetBounds(24, 24, 340, 66);

  // Estilo clássico 2FA (3-3)
  Otp.Style := osGrouped;
  Otp.Length := 6;
  Otp.GroupSize := 3;
  Otp.SeparatorStyle := ossDash;
  Otp.InputMode := oimNumeric;
  Otp.OnComplete := HandleOTPComplete;
end;

procedure TFormLogin2FA.HandleOTPComplete(Sender: TObject; const ACode: string);
begin
  if ACode = '123456' then
    TFluiInputOTP(Sender).ValidationState := ovsSuccess
  else
    TFluiInputOTP(Sender).TriggerErrorShake;
end;
```

---

## 🖥️ Projeto Demo

O repositório inclui um projeto de demonstração interativo no padrão visual oficial **FLUI** dentro da pasta [`demo/`](demo/):

- **Barra lateral (`Configurações | Props`):** Controles ao vivo para Estilo, Comprimento (`4`/`6`/`8`), Agrupamento, Separador, Largura/Altura/Arredondamento, Modo de Entrada, Estado de Validação, Máscara PIN, Maiúsculas, Focus Ring, Cores personalizadas e Ações Rápidas (`Preencher '482915'`, `Simular Erro + Shake`, `Limpar`, `Copiar Código`).
- **Painel de Pré-visualização (`#F8F8F8`):**
  1. **Verificação 2FA ao Vivo:** `TFluiInputOTP` interativo com botão `Verificar Código (123456)` que valida em verde (`ovsSuccess`) ou dispara `TriggerErrorShake`.
  2. **Variantes Visuais:** PIN mascarado de 4 dígitos (`osSeparated`), Alfanumérico 6 slots com barra (`osGrouped` + `ossSlash`) e Linha Inferior com ponto (`osUnderline` + `ossDot`).
  3. **Estados:** Sucesso em formato pílula (`osPill`), Erro (`ovsError`), Somente Leitura (`ReadOnly`) e Desabilitado (`Enabled = False`).

### Compilação via Linha de Comando (Delphi 10.3 Rio)

```bat
call "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\rsvars.bat"
brcc32 FluiInputOTP4D.rc
dcc32 -B -Q -H+ -W+ -N0build -LEbuild -LNbuild FluiInputOTP4D.dpk
brcc32 demo\DemoInputOTP.rc
dcc32 -B -Q -H+ -W+ -Usrc -Edemo\Win32\Debug -N0demo\Win32\Debug demo\DemoInputOTP.dpr
```

---

## 🛠️ Tecnologias e Requisitos

- **Embarcadero Delphi:** Compatível com Delphi XE até Delphi 12 Athens (validado em Delphi 10.3 Rio `dcc32 -H+ -W+` com 0 erros, 0 warnings e 0 hints).
- **Framework:** VCL (Visual Component Library).
- **Bibliotecas Requeridas:** `rtl`, `vcl`, `vclimg`, `Winapi.GDIPAPI`, `Winapi.GDIPOBJ` (GDI+ nativo do Windows, zero dependências externas).

---

## 📄 Licença

Este projeto é disponibilizado sob a licença **MIT**. Sinta-se livre para usar, estudar, modificar e distribuir em projetos pessoais e comerciais.
