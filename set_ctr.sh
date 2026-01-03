#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import yad.sh
import goback.sh
import var_edit.sh
main() {
  [[ ! -z $1 ]] || exit 1
  ctr_name=$1
  [[ -d $script_dir/data/ctr/$1 ]] || exit 1
  if [[ $createCtr == 1 ]]; then
    load_conf reg.conf.sh
    loadConfNoImport=1 load_conf default.conf
    loadConfNoImport=1 load_conf dxvk.conf
  else
    loadConfPath="$script_dir/data/ctr/$1" load_conf reg.conf.sh
  fi
  local yadArgs=(
    --form --columns=2
    --field "容器名:TXT" "$1"
    --field "字体DPI:NUM" "${fonr_dpi:-120}"
    --field "虚拟桌面背景颜色:CLR" "${color_hex:-#000000}"
    --field "虚拟桌面背景图片:FL" "$HOME"
    --field "csmt(多线程命令流/0x3):CB" "${csmt:-0x3}!0x0!0x1!0x2!0x3"
    --field "OffscreenRenderingMode(离屏渲染/fbo):CB" "${offscreen:-fbo}!backbuffer!fbo"
    --field "renderer(渲染后端/gl):CB" "${renderer:-gl}!gdi!gl!vulkan"
    --field "shader_backend(着色器后端/glsl):CB" "${shader_backend:-glsl}!glsl!ard!none"
    --field "strict_shader_math(严格着色器计算/0x0):CB" "${strict_shader_math:-0x0}!0x1!0x0"
    --field "UseGLSL(使用GLSL/enabled):CB" "${useGLSL:-enabled}!disabled!enabled"
    --field "VideoMemorySize(视频内存(例子:2048M)/auto):TXT" "${videoMem:-auto}"
    --field "VideoPciDeviceID(视频pci设备id,伪装显卡/auto):TXT" "${videoPciDid:-auto}"
    --field "VideoPciVendorID(视频pci标识符id,伪装显卡/auto):TXT" "${videoPciVid:-auto}"
    --field "MouseWarpOverride(覆盖鼠标指针(定位?)/enable):CB" "${mouseWarp:-enable}!enable!disable!force"
    --field "Graphics(显示)/auto:CB" "${graphics:-auto}!x11,wayland!wayland,x11!x11!wayland"
    --field "Version(伪装windows版本/win10):CB" "${win_version:-win10}!win10!win81!win8!win7!win2008!vista!win2003!winxp!win2k!nt40!winme!win98!win95!win31"
    --button "编辑dxvk配置文件:1"
    --button "编辑环境变量:2"
    --button "应用设置到容器:98"
    --button "取消:99"
  )
  # 不能使用$version作为变量
  baseYadArgs='' yad2 "$1" "编辑容器设置\n注册表资料=> https://gitlab.winehq.org/wine/wine/-/wikis/Useful-Registry-Keys"
  return_code=$?
  # temp_ctr_name
  IFS='|' read -r temp_ctr_name font_dpi color_hex wallpaper_path csmt offscreen renderer shader_backend strict_shader_math useGLSL videoMem videoPciDid videoPciVid mouseWarp graphics win_version <<<$return_yad2
  # reg
  # font_dpi color_hex wallpaper_path csmt offscreen renderer shader_backend strict_shader_math useGLSL videoMem videoPciDid videoPciVid mouseWarp graphics win_version
  unset yadArgs
  case $return_code in
  99 | "") go_back ;;
  1) xdg-open "$script_dir/data/ctr/$ctr_name/dxvk.conf" ;;
  2) xdg-open "$script_dir/data/ctr/$ctr_name/default.conf" ;;
  98)
    echo $ctr_name
    echo $temp_ctr_name
    if [[ "$ctr_name" != "$temp_ctr_name" ]]; then
      if [[ -d "$script_dir/data/ctr/$temp_ctr_name" ]]; then
        Yerror "不能重命名容器为 $temp_ctr_name!\n容器名已经存在!"
        exit 1
      fi
    fi
    local default_cfg="$script_dir/data/ctr/$ctr_name/reg.conf.sh"
    edit_var sed font_dpi $font_dpi $default_cfg
    edit_var sed color_hex $color_hex $default_cfg
    edit_var sed wallpaper_path $wallpaper_path $default_cfg
    edit_var sed csmt $csmt $default_cfg
    edit_var sed offscreen $offscreen $default_cfg
    edit_var sed renderer $renderer $default_cfg
    edit_var sed shader_backend $shader_backend $default_cfg
    edit_var sed strict_shader_math $strict_shader_math $default_cfg
    edit_var sed useGLSL $useGLSL $default_cfg
    edit_var sed videoMem $videoMem $default_cfg
    edit_var sed videoPciDid $videoPciDid $default_cfg
    edit_var sed videoPciVid $videoPciVid $default_cfg
    edit_var sed mouseWarp $mouseWarp $default_cfg
    edit_var sed graphics $graphics $default_cfg
    edit_var sed win_version $win_version $default_cfg
    generate_bat
    baseYadArgs='' Ymsg "提示" "下次启动时生效！"
    ;;

  esac
}
main $1
