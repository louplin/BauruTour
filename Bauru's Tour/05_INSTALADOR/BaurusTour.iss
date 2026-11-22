; Instalador do Bauru's Tour (Inno Setup 6)
; Não é preciso abrir este arquivo: o GERAR-INSTALADOR.bat compila ele sozinho.

#define NomeApp "Bauru's Tour"
#define VersaoApp "1.0.0"
#define Equipe "Equipe Bauru's Tour"
#define ExeApp "BaurusTour.exe"
; pasta com o programa publicado (o GERAR-INSTALADOR.bat preenche a 04_EXECUTAVEL)
#ifndef PastaApp
  #define PastaApp "..\04_EXECUTAVEL\Bauru's Tour"
#endif

[Setup]
AppId={{6F1C2B7E-4A3D-4E8B-9C21-B4A7D5E0F913}
AppName={#NomeApp}
AppVersion={#VersaoApp}
AppVerName={#NomeApp} {#VersaoApp}
AppPublisher={#Equipe}
VersionInfoVersion={#VersaoApp}.0
VersionInfoProductName={#NomeApp}
VersionInfoDescription=Instalador do {#NomeApp}

; pasta de instalação (o usuário pode trocar)
DefaultDirName={autopf}\Bauru's Tour
DisableDirPage=no
DefaultGroupName={#NomeApp}
DisableProgramGroupPage=yes

; ícone do instalador e do item em "Aplicativos instalados"
SetupIconFile=icone.ico
UninstallDisplayIcon={app}\{#ExeApp}
UninstallDisplayName={#NomeApp} {#VersaoApp}

; requisitos: Windows 10 ou 11 de 64 bits
MinVersion=10.0
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=dialog

OutputDir=.
OutputBaseFilename=BaurusTour-Setup-{#VersaoApp}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "ptbr"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"

[Tasks]
Name: "atalhodesktop"; Description: "Criar atalho na Área de Trabalho"; GroupDescription: "Atalhos:"

[Files]
; programa publicado (já inclui o .NET, não precisa instalar nada além disso)
Source: "{#PastaApp}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; WebView2 (usado no mini mapa). Só é executado se o computador ainda não tiver.
Source: "Dependencias\MicrosoftEdgeWebview2Setup.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall; Check: PrecisaWebView2

[Icons]
Name: "{group}\{#NomeApp}"; Filename: "{app}\{#ExeApp}"; IconFilename: "{app}\{#ExeApp}"
Name: "{group}\Desinstalar {#NomeApp}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#NomeApp}"; Filename: "{app}\{#ExeApp}"; IconFilename: "{app}\{#ExeApp}"; Tasks: atalhodesktop

[Run]
Filename: "{tmp}\MicrosoftEdgeWebview2Setup.exe"; Parameters: "/silent /install"; StatusMsg: "Instalando o Microsoft Edge WebView2 (mini mapa)..."; Check: PrecisaWebView2; Flags: waituntilterminated
Filename: "{app}\{#ExeApp}"; Description: "Abrir o {#NomeApp} agora"; Flags: nowait postinstall skipifsilent

; Desinstalação: o Windows remove só a pasta do programa.
; Favoritos e avaliações do usuário ficam em %AppData%\BaurusTour e NÃO são apagados.

[Code]
function WebView2Instalado(): Boolean;
var
  versao: String;
begin
  Result :=
    (RegQueryStringValue(HKLM, 'SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', versao) and (versao <> '') and (versao <> '0.0.0.0')) or
    (RegQueryStringValue(HKCU, 'Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}', 'pv', versao) and (versao <> '') and (versao <> '0.0.0.0'));
end;

function PrecisaWebView2(): Boolean;
begin
  Result := not WebView2Instalado();
end;
