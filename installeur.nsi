!ifdef NSIS_WIN32_MAKENSIS
!define / "\"
!else
!define / "/"
!endif
Unicode true
!include "MUI2.nsh"
Name "Jojo Strike"
OutFile "Jojo-Strike-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\Jojo Strike"
InstallDirRegKey HKCU "Software\Jojo Strike" "Dossier"
RequestExecutionLevel user
SetCompressor /SOLID lzma
SetCompressorDictSize 64
BrandingText "Jojo Strike, Opération Gamelle"
!define UN "Software\Microsoft\Windows\CurrentVersion\Uninstall\Jojo Strike"
!define MUI_ICON "icone.ico"
!define MUI_UNICON "icone.ico"
!define MUI_WELCOMEPAGE_TITLE "Bienvenue dans Jojo Strike"
!define MUI_WELCOMEPAGE_TEXT "Slurpax a volé les gamelles. Jojo a un hélico, un aimant, et il n'a pas mangé.$\r$\n$\r$\nCet assistant installe le jeu pour ton compte Windows. Aucun droit administrateur n'est nécessaire, et le jeu fonctionne sans connexion."
!define MUI_FINISHPAGE_TITLE "Paré au décollage !"
!define MUI_FINISHPAGE_TEXT "Jojo Strike est installé. Belette t'enverra la facture."
!define MUI_FINISHPAGE_RUN "$INSTDIR\Jojo Strike.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Lancer Jojo Strike"
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "French"
VIProductVersion "1.1.0.0"
VIAddVersionKey /LANG=1036 "ProductName" "Jojo Strike"
VIAddVersionKey /LANG=1036 "FileDescription" "Installation de Jojo Strike"
VIAddVersionKey /LANG=1036 "FileVersion" "1.1.0"
VIAddVersionKey /LANG=1036 "LegalCopyright" "David et Claude, 2026"
Section
  SetOutPath "$INSTDIR"
  ClearErrors
  File /r "resultat${/}Jojo Strike-win32-x64${/}*.*"
  IfErrors 0 +3
    MessageBox MB_ICONEXCLAMATION "Certains fichiers n'ont pas pu être copiés. Ferme Jojo Strike s'il est ouvert, puis relance l'installation."
    Abort
  WriteUninstaller "$INSTDIR\Desinstaller.exe"
  CreateShortcut "$DESKTOP\Jojo Strike.lnk" "$INSTDIR\Jojo Strike.exe"
  CreateShortcut "$SMPROGRAMS\Jojo Strike.lnk" "$INSTDIR\Jojo Strike.exe"
  WriteRegStr HKCU "Software\Jojo Strike" "Dossier" "$INSTDIR"
  WriteRegStr HKCU "${UN}" "DisplayName" "Jojo Strike"
  WriteRegStr HKCU "${UN}" "DisplayVersion" "1.1.0"
  WriteRegStr HKCU "${UN}" "Publisher" "David"
  WriteRegStr HKCU "${UN}" "DisplayIcon" "$INSTDIR\Jojo Strike.exe"
  WriteRegStr HKCU "${UN}" "UninstallString" '"$INSTDIR\Desinstaller.exe"'
  WriteRegDWORD HKCU "${UN}" "NoModify" 1
  WriteRegDWORD HKCU "${UN}" "NoRepair" 1
  WriteRegDWORD HKCU "${UN}" "EstimatedSize" 320000
SectionEnd
Section "Uninstall"
  ; on n'efface que les fichiers du jeu, jamais tout le dossier choisi
  Delete "$DESKTOP\Jojo Strike.lnk"
  Delete "$SMPROGRAMS\Jojo Strike.lnk"
  !include "liste.nsh"
  Delete "$INSTDIR\Desinstaller.exe"
  RMDir "$INSTDIR"
  DeleteRegKey HKCU "${UN}"
  DeleteRegKey HKCU "Software\Jojo Strike"
SectionEnd
