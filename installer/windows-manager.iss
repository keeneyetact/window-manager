#ifndef AppVersion
  #error AppVersion must be supplied with /DAppVersion=...
#endif

[Setup]
AppId={{E1C5ED30-4D07-4B48-8C7E-6409662BC4A1}
AppName=Window Manager
AppVersion={#AppVersion}
AppPublisher=Window Manager
DefaultDirName={localappdata}\Programs\WindowManager
DefaultGroupName=Window Manager
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0.19041
OutputDir=..\target\installer
OutputBaseFilename=WindowManager-Setup
SetupIconFile=..\assets\icon.ico
UninstallDisplayIcon={app}\windows-manager.exe
Compression=lzma2
SolidCompression=yes
CloseApplications=yes

[Tasks]
Name: "startup"; Description: "Start Window Manager when I sign in"; Flags: unchecked
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked

[Files]
Source: "..\target\release\windows-manager.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Window Manager"; Filename: "{app}\windows-manager.exe"
Name: "{autodesktop}\Window Manager"; Filename: "{app}\windows-manager.exe"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "WindowManager"; ValueData: """{app}\windows-manager.exe"" --background"; Tasks: startup; Flags: uninsdeletevalue
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "WindowManager"; Tasks: not startup; Flags: deletevalue uninsdeletevalue

[Run]
Filename: "{app}\windows-manager.exe"; Description: "Launch Window Manager"; Flags: nowait postinstall skipifsilent
