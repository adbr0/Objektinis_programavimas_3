[Setup]
AppName=Studentu pazymiu skaiciuokle v3.0
AppVersion=3.0
DefaultDirName={autopf}\VU\Adelina-Brukaite
DefaultGroupName=VU\Adelina-Brukaite
OutputBaseFilename=setup
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin

[Files]
Source: "programa.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "studentas.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Studentu skaiciuokle"; Filename: "{app}\programa.exe"
Name: "{commondesktop}\Studentu skaiciuokle"; Filename: "{app}\programa.exe"

[Registry]
Root: HKLM; Subkey: "SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers"; \
    ValueType: string; ValueName: "{app}\programa.exe"; ValueData: "~ RUNASADMIN"; Flags: uninsdeletevalue