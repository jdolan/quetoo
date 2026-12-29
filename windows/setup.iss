; Builds the Windows installer of a product, from the files that stage.ps1 staged for its archive (#1226).
;
;   iscc /DProduct=aces /DName=Aces /DVersion=0.1.1 /DDataSpace=4000000000 windows\setup.iss
;
; The installed game updates itself from the archive, not from this installer, and downloads its content beside
; its executables. It does so as whoever plays it, so every user may write to its directory. DataSpace is the room
; that content takes, in bytes, which release.yml's product table gives: the installer asks the disk for it too.

#define Files "target\" + Product
#define Executable "{app}\bin\" + Product + ".exe"
#define Server "{app}\bin\" + Product + "-dedicated.exe"
#define Firewall "advfirewall firewall"

[Setup]
AppId=WickedOldGames.{#Name}
AppName={#Name}
AppVersion={#Version}
AppPublisher=Wicked Old Games
AppPublisherURL=https://wickedoldgames.com
UninstallDisplayName={#Name}
UninstallDisplayIcon={#Executable}
SetupIconFile=..\src\main\{#Product}.ico
WizardStyle=modern
DefaultDirName={autopf}\{#Name}
DisableProgramGroupPage=yes
PrivilegesRequired=admin
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
Compression=lzma2/max
SolidCompression=yes
ExtraDiskSpaceRequired={#DataSpace}
OutputDir=target
OutputBaseFilename={#Product}-x86_64-pc-windows-setup

[Tasks]
Name: "desktop"; Description: "{cm:CreateDesktopIcon}"

[Dirs]
Name: "{app}"; Permissions: users-modify

; An update that an older copy staged, and would apply over this one
[InstallDelete]
Type: filesandordirs; Name: "{app}\.{#Product}-pending"

[Files]
Source: "{#Files}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs

[Icons]
Name: "{autoprograms}\{#Name}"; Filename: "{#Executable}"
Name: "{autodesktop}\{#Name}"; Filename: "{#Executable}"; Tasks: desktop

; Players may host a match from the game, or with the dedicated server. A second installation replaces the rules.
[Run]
Filename: "{sys}\netsh.exe"; Parameters: "{#Firewall} delete rule name=""{#Name}"""; Flags: runhidden
Filename: "{sys}\netsh.exe"; Parameters: "{#Firewall} add rule name=""{#Name}"" dir=in action=allow program=""{#Executable}"""; Flags: runhidden
Filename: "{sys}\netsh.exe"; Parameters: "{#Firewall} add rule name=""{#Name}"" dir=in action=allow program=""{#Server}"""; Flags: runhidden
Filename: "{#Executable}"; Description: "{cm:LaunchProgram,{#Name}}"; Flags: postinstall nowait skipifsilent

[UninstallRun]
Filename: "{sys}\netsh.exe"; Parameters: "{#Firewall} delete rule name=""{#Name}"""; Flags: runhidden; RunOnceId: "Firewall"

; What the game wrote beside its executables. Settings, demos and screenshots are in each player's AppData, and stay.
[UninstallDelete]
Type: filesandordirs; Name: "{app}\bin"
Type: filesandordirs; Name: "{app}\lib"
Type: filesandordirs; Name: "{app}\share"
Type: filesandordirs; Name: "{app}\.{#Product}-pending"
Type: files; Name: "{app}\.cleanup"
Type: dirifempty; Name: "{app}"
