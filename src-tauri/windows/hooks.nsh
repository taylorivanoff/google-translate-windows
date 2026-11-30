; Startup + google-translate-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Translate" '"$INSTDIR\Google Translate.exe"'
  WriteRegStr HKCU "Software\Classes\google-translate-windows" "" "URL:Google Translate"
  WriteRegStr HKCU "Software\Classes\google-translate-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\google-translate-windows\shell\open\command" "" '"$INSTDIR\Google Translate.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Google Translate"
  DeleteRegKey HKCU "Software\Classes\google-translate-windows"
!macroend
