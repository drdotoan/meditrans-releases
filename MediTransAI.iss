[Setup]
AppId={{8F3C2A5E-6B1D-4C7A-9E2F-5D4A1B7C3E90}}
AppName=MediTrans AI
AppVersion=2.0.7
AppPublisher=MediTrans AI
DefaultDirName={localappdata}\Programs\MediTrans AI
DefaultGroupName=MediTrans AI
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
OutputDir=Output
OutputBaseFilename=MediTransAI-Test-Setup-2.0.7
SetupIconFile=app.ico
UninstallDisplayIcon={app}\MediTransAI-Windows.exe
CloseApplications=yes
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
DisableProgramGroupPage=yes

[Files]
Source: "MediTransAI-Windows.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "MediTransPopup.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "app.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "backend_config.json"; DestDir: "{app}"; Flags: ignoreversion
Source: "qr_donate.png"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\MediTrans AI"; Filename: "{app}\MediTransAI-Windows.exe"; IconFilename: "{app}\app.ico"
Name: "{autodesktop}\MediTrans AI"; Filename: "{app}\MediTransAI-Windows.exe"; IconFilename: "{app}\app.ico"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Tao bieu tuong ngoai Desktop"; Flags: unchecked

[Run]
Filename: "{app}\MediTransAI-Windows.exe"; Description: "Chay MediTrans AI"; Flags: nowait postinstall skipifsilent
Filename: "{app}\MediTransAI-Windows.exe"; Flags: nowait; Check: RelaunchRequested

[Code]
const WM_CLOSE_MSG = $0010;

// The app's own updater passes /RELAUNCH=1 with a silent install.
function RelaunchRequested: Boolean;
begin
  Result := ExpandConstant('{param:relaunch|0}') = '1';
end;

// Ask the running app to quit by itself so it can remove its tray icon.
function PrepareToInstall(var NeedsRestart: Boolean): String;
var W: HWND; I: Integer;
begin
  Result := '';
  W := FindWindowByClassName('MediTransAITrayWindow');
  if W <> 0 then
  begin
    PostMessage(W, WM_CLOSE_MSG, 0, 0);
    for I := 1 to 50 do
    begin
      if FindWindowByClassName('MediTransAITrayWindow') = 0 then break;
      Sleep(100);
    end;
    Sleep(1000);
  end
  else
    Sleep(1500); // the app may have just quit and still be releasing its files
end;
