; distribution/lumeclaw_setup.iss -- Single-file commercial Windows GUI installer
; for LUMECLAW (100% Pure Lume 1.2.0, 10 native PE64 binaries, zero Electron).
; Compiles via Inno Setup 6 (ISCC.exe) to ..\release\LUMECLAW-Setup-1.0.0.exe.

#define MyAppName "LUMECLAW"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "Omega Deeptech Systems Inc."
#define MyAppURL "https://github.com/OmegaSoftDLL/LumeClaw"
#define MyAppExeName "lumeclaw-desktop.exe"

[Setup]
AppId={{8D4F6A2E-7C91-4B83-A1E5-6F3C9B20D178}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
AppUpdatesURL={#MyAppURL}/releases
LicenseFile=..\LICENSE
DefaultDirName={localappdata}\{#MyAppName}
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
OutputDir=..\release
OutputBaseFilename=LUMECLAW-Setup-{#MyAppVersion}
SetupIconFile=..\assets\lumeclaw.ico
UninstallDisplayIcon={app}\lumeclaw.ico
UninstallDisplayName={#MyAppName} {#MyAppVersion}
WizardStyle=modern
WizardImageFile=..\assets\wizard-sidebar.bmp
WizardSmallImageFile=..\assets\wizard-small.bmp
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.17763
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "brazilianportuguese"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\build\lumeclaw-desktop.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-cli.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-companion.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-daemon.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-mcp.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-rag.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-orchestrator.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-archmap.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-release.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\lumeclaw-installer.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\SHA256SUMS"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\*.lcert"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\LICENSE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\NOTICE"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\lumeclaw.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\lumeclaw-256.png"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\README.md"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\skills\*"; DestDir: "{app}\skills"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\lumeclaw.ico"; Comment: "LUMECLAW Sovereign AI Mission Control"
Name: "{autoprograms}\{#MyAppName} (Desinstalar)"; Filename: "{uninstallexe}"; IconFilename: "{app}\lumeclaw.ico"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; WorkingDir: "{app}"; IconFilename: "{app}\lumeclaw.ico"; Comment: "LUMECLAW Sovereign AI Mission Control"; Tasks: desktopicon

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
