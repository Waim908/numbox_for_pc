reg add "HKCU\Software\Wine\Fonts" /v LogPixels /t REG_DWORD /d 120 /f
reg add "HKCU\Control Panel\Desktop" /v LogPixels /t REG_DWORD /d 120 /f
reg add "HKCU\Control Panel\Colors" /v "Background" /d "0 0 0" /f
reg add "HKCU\Software\Direct3D" /v csmt /t REG_DWORD /d 0x3 /f
reg add "HKCU\Software\Direct3D" /v OffscreenRenderingMode /d fbo /f
reg add "HKCU\Software\Direct3D" /v renderer /d gl /f
reg add "HKCU\Software\Direct3D" /v shader_backend /d ard /f
reg add "HKCU\Software\Direct3D" /v strict_shader_math /t REG_DWORD /d 0x0 /f
reg add "HKCU\Software\Direct3D" /v useGLSL /d enabled /f
set video_mem=auto
if %videoMem%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoMemorySize /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoMemorySize /d auto /f
)
set video_pci_did=auto
if %video_pci_did%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoPciDeviceID /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoPciDeviceID /t REG_DWORD /d auto /f
)
set video_pci_vid=auto
if %video_pci_vid%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoPciVendorID /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoPciVendorID /t REG_DOWRD /d auto /f
)
reg add "HKCU\Software\DrectInput" /v MouseWarpOverride /d enable /f
set graphics=auto
if %graphics%==auto (
  reg delete "HKCU\Software\Drivers" /v Graphics /f
) else (
  reg add "HKCU\Software\Drivers" /v Graphics /d auto /f
)
wincfg -v win10
