#ifndef Payload
  #error Specify /DPayload with the game directory
#endif
#ifndef OutFolder
  #error Specify /DOutFolder with the release directory
#endif
#define Version "1.0.0"
[Setup]
AppId={{942F1A95-EC26-4CB0-A1F4-9E752B5793D9}
AppName=Diamond Rush
AppVersion={#Version}
AppVerName=Diamond Rush   {#Version}
AppPublisher=WiftKey
AppPublisherURL=https://github.com/WiftKey/Diamond-Rush-PC
AppSupportURL=https://github.com/WiftKey/Diamond-Rush-PC/issues
AppUpdatesURL=https://github.com/WiftKey/Diamond-Rush-PC/releases
DefaultDirName={localappdata}\Programs\Diamond Rush
DefaultGroupName=Diamond Rush
DisableProgramGroupPage=yes
DisableDirPage=no
DisableWelcomePage=no
DisableReadyPage=no
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
Compression=lzma2/max
SolidCompression=yes
OutputDir={#OutFolder}
OutputBaseFilename=DiamondRush-Setup-Win64
UninstallDisplayIcon={app}\DiamondRush.exe
SetupIconFile=DiamondRush.ico
WizardStyle=modern dark
WizardImageFile=wizard.png
WizardSmallImageFile=gem.png
WizardImageStretch=yes
WizardSizePercent=110
ShowLanguageDialog=yes
VersionInfoCompany=WiftKey
VersionInfoDescription=Diamond Rush - Windows x64
VersionInfoVersion={#Version}
CloseApplications=no
[Languages]
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
[Messages]
ru.WelcomeLabel1=Diamond Rush%nдля Windows
ru.WelcomeLabel2=Ангкор, Бавария и Тибет снова ждут вас.%n%nНеофициальный бесплатный порт мобильной игры для Windows x64. Все библиотеки уже в комплекте. Java и подключение к интернету не нужны.%n%nВерсия {#Version}   /   WiftKey%nНе для продажи.
en.WelcomeLabel1=Diamond Rush%nfor Windows
en.WelcomeLabel2=Return to Angkor Wat, Bavaria and Tibet.%n%nThis free, unofficial port of the mobile game includes everything you need to play on Windows x64. No Java or internet connection required.%n%nVersion {#Version}   /   WiftKey%nNot for sale.
ru.FinishedHeadingLabel=Diamond Rush установлена
ru.FinishedLabel=Нажмите «Завершить», чтобы отправиться в Ангкор.%n%nF11 переключает полный экран. Язык и клавиши можно изменить в настройках.
en.FinishedHeadingLabel=Diamond Rush is ready
en.FinishedLabel=Select Finish to begin your adventure.%n%nF11 toggles fullscreen. To change the language, open Настройки and select Язык.
[Tasks]
Name: desktopicon; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked
[Files]
Source: "{#Payload}\DiamondRush.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\*.dll"; DestDir: "{app}"; Flags: ignoreversion
Source: "{#Payload}\*.txt"; DestDir: "{app}"; Flags: ignoreversion
[Icons]
Name: "{group}\Diamond Rush"; Filename: "{app}\DiamondRush.exe"; WorkingDir: "{app}"
Name: "{autodesktop}\Diamond Rush"; Filename: "{app}\DiamondRush.exe"; WorkingDir: "{app}"; Tasks: desktopicon
[Run]
Filename: "{app}\DiamondRush.exe"; WorkingDir: "{app}"; Description: "{cm:LaunchProgram,Diamond Rush}"; Flags: nowait postinstall skipifsilent
