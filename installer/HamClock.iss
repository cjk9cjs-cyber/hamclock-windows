; Per-user HamClock installer. Settings stay in %USERPROFILE%\.hamclock.

#define MyAppName "HamClock"
#define MyAppVersion "4.35b99"
#define MyAppExeName "hamclock.exe"
#define Src "..\hamclock-src\ESPHamClock"

[Setup]
AppId={{8F3C1A2E-6B47-4D91-A5E0-2C9B7F14D6A3}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
DefaultDirName={localappdata}\HamClock
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=output
OutputBaseFilename=HamClock-Setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=..\hamclock-src\ESPHamClock\win32\hamclock.ico
UninstallDisplayIcon={app}\{#MyAppExeName}
CloseApplications=yes
RestartApplications=no
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible

[Files]
Source: "{#Src}\hamclock.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Src}\libgcc_s_seh-1.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Src}\libstdc++-6.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Src}\libwinpthread-1.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#MyAppName}}"; Flags: nowait postinstall skipifsilent
