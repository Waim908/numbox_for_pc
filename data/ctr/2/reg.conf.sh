##########
# Config #
##########
font_dpi="120"
color_hex="#000000"
wallpaper_path="/home/waim"
csmt="0x3"
offscreen="fbo"
renderer="gl"
shader_backend="ard"
strict_shader_math="0x0"
useGLSL="enabled"
videoMem="auto"
videoPciDid="auto"
videoPciVid="auto"
mouseWarp="enable"
graphics="auto"
win_version="win10"
################
# generate bat #
################
generate_bat () {
r=$(printf "%d" 0x${color_hex:0:2})
g=$(printf "%d" 0x${color_hex:2:2})
b=$(printf "%d" 0x${color_hex:4:2})
cat > "$script_dir/data/ctr/$ctr_name/temp_wine_reg.bat" << EOF
reg add "HKCU\Software\Wine\Fonts" /v LogPixels /t REG_DWORD /d $font_dpi /f
reg add "HKCU\Control Panel\Desktop" /v LogPixels /t REG_DWORD /d $font_dpi /f
reg add "HKCU\Control Panel\Colors" /v "Background" /d "$r $g $b" /f
reg add "HKCU\Software\Direct3D" /v csmt /t REG_DWORD /d $csmt /f
reg add "HKCU\Software\Direct3D" /v OffscreenRenderingMode /d $offscreen /f
reg add "HKCU\Software\Direct3D" /v renderer /d $renderer /f
reg add "HKCU\Software\Direct3D" /v shader_backend /d $shader_backend /f
reg add "HKCU\Software\Direct3D" /v strict_shader_math /t REG_DWORD /d $strict_shader_math /f
reg add "HKCU\Software\Direct3D" /v useGLSL /d $useGLSL /f
set video_mem=$videoMem
if %videoMem%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoMemorySize /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoMemorySize /d $videoMem /f
)
set video_pci_did=$videoPciDid
if %video_pci_did%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoPciDeviceID /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoPciDeviceID /t REG_DWORD /d $videoPciDid /f
)
set video_pci_vid=$videoPciVid
if %video_pci_vid%==auto (
  reg delete "HKCU\Software\Direct3D" /v VideoPciVendorID /f
) else (
  reg add "HKCU\Software\Direct3D" /v VideoPciVendorID /t REG_DOWRD /d $videoPciVid /f
)
reg add "HKCU\Software\DrectInput" /v MouseWarpOverride /d $mouseWarp /f
set graphics=$graphics
if %graphics%==auto (
  reg delete "HKCU\Software\Drivers" /v Graphics /f
) else (
  reg add "HKCU\Software\Drivers" /v Graphics /d $graphics /f
)
wincfg -v $win_version
EOF
}