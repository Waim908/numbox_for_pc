#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import check_command.sh
import yad.sh
import goback.sh
import var_edit.sh
load_conf numbox.conf
load_conf default.conf
rm -rf $script_dir/data/ctr/_Temp
main () {
  local temp_path="$script_dir/data/ctr/_Temp"
  clean_temp() {
    rm -rf $script_dir/data/ctr/_Temp
    rm -rf /tmp/wine_boot.log
  }
  trap clean_temp EXIT
  wine_boot() {
    mkdir -p "$temp_path/wine/"
    mkdir -p "$temp_path/disk/"

    if [[ ! -f $script_dir/data/config/default.conf ]]; then
      cp $script_dir/default/config/default.conf $script_dir/data/config/default.conf
    fi

    cp -r -p $script_dir/data/config/default.conf $temp_path/
    ylog_path="/tmp/wine_boot.log"
    rm -rf /tmp/wine_boot.log
    touch $ylog_path
    export WINEPREFIX="$temp_path/disk"
    Ylog "$ctr_name" "临时容器创建阶段\n日志=> /tmp/wine_boot.log\n临时容器=> $WINEPREFIX" &
    if [[ $1 == system ]]; then
      touch "$temp_path/wine/is_system_wine"
      (
        font_ls=$(ls -A $script_dir/data/Fonts)
        if [[ -z $font_ls ]]; then
          echo "没有发现字体文件位于 $script_dir/data/Fonts"
          echo "容器创建的编码环境将临时设置为en_US.UTF-8"
          export LC_ALL=en_US.UTF-8
        else
          echo "字体目录非空"
          echo "容器创建的编码环境设置为$wine_lang"
          export LC_ALL=$wine_lang
        fi

        echo "wineboot阶段"
        if ! wineboot; then
          Yerror "容器创建失败！返回值=> $?"
          exit 1
        else
          echo "注册字体DPI:$font_dpi"
          font_dpi_hex=$(printf '%08X\n' $font_dpi)
          edit_var sed3 "\"LogPixiel\"" "dword:$font_dpi_hex"

          echo "注册显示驱动:$windows_system"
          wine reg.exe add "HKCU\\Software\\Wine\\Drivers" /v Graphics /d $windows_system /f

          echo "写入桌面背景色:$desktop_color"
          r=$(printf "%d" 0x${desktop_color:0:2})
          g=$(printf "%d" 0x${desktop_color:2:2})
          b=$(printf "%d" 0x${desktop_color:4:2})
          echo "$r $g $b"
          wine reg.exe add "HKCU\\Control Panel\\Colors" /v "Background" /d "$r $g $b" /f

          echo "写入桌面背景:$desktop_img"
          wine reg.exe add "HKCU\\Control Panel\\Desktop" /v "Wallpaper" /d "$desktop_img" /f

          echo "链接字体目录: $script_dir/data/Fonts => C:\windows\Fonts "
          echo "不会提供字体文件，请自行解压字体放置在此路径"

          cd $WINEPREFIX/drive_c/windows/
          rm -rf Fonts
          ln -sf $script_dir/data/Fonts

          echo "重命名临时容器为$ctr_name"
          cd $WINEPREFIX/../..
          mv _Temp $ctr_name

          sleep 5
          echo "容器创建完成！你可以关闭日志窗口了。"
        fi
      ) >/tmp/wine_boot.log 2>&1
    elif [[ $1 == extra ]]; then
      ydir_gui_target_path="/"
      Ydir_gui "选择一个tar包" "包内至少包含bin,lib,share"
      if [[ -z $return_ydir_gui ]]; then
        exit 0
      else
        (
          echo "开始解压tar包"
          if ! tar --strip-components=1 -xvf $return_ydir_gui -C $temp_path/wine/; then
            Yerror "解压失败！"
            exit 1
          fi
          export PATH=$script_dir/data/ctr/_Temp/wine/bin:$PATH

          font_ls=$(ls -A $script_dir/data/Fonts)
          if [[ -z $font_ls ]]; then
            echo "没有发现字体文件位于 $script_dir/data/Fonts"
            echo "容器创建的编码环境将临时设置为en_US.UTF-8"
            export LC_ALL=en_US.UTF-8
          else
            echo "字体目录非空"
            echo "容器创建的编码环境设置为$wine_lang"
            export LC_ALL=$wine_lang
          fi

          echo "wineboot阶段"
          if ! wineboot; then
            Yerror "容器创建失败！返回值=> $?"
            exit 1
          else
            echo "注册字体DPI:$font_dpi"
            font_dpi_hex=$(printf '%08X\n' $font_dpi)
            edit_var sed3 "\"LogPixiel\"" "dword:$font_dpi_hex"

            echo "注册显示驱动:$windows_system"
            wine reg.exe add "HKCU\\Software\\Wine\\Drivers" /v Graphics /d $windows_system /f

            echo "写入桌面背景色:$desktop_color"
            r=$(printf "%d" 0x${desktop_color:0:2})
            g=$(printf "%d" 0x${desktop_color:2:2})
            b=$(printf "%d" 0x${desktop_color:4:2})
            echo "$r $g $b"
            wine reg.exe add "HKCU\\Control Panel\\Colors" /v "Background" /d "$r $g $b" /f

            echo "写入桌面背景:$desktop_img"
            wine reg.exe add "HKCU\\Control Panel\\Desktop" /v "Wallpaper" /d "$desktop_img" /f

            echo "链接字体目录: $script_dir/data/Fonts => C:\windows\Fonts "
            echo "不会提供字体文件，请自行解压字体放置在此路径"

            cd $WINEPREFIX/drive_c/windows/
            rm -rf Fonts
            ln -sf $script_dir/data/Fonts

            echo "重命名临时容器为$ctr_name"
            cd $WINEPREFIX/..
            mv _Temp $ctr_name

            sleep 5
            echo "容器创建完成！你可以关闭日志窗口了。"
          fi
        ) >/tmp/wine_boot.log 2>&1
      fi
    fi
  }
  local ctr_count="$(ls -1A $script_dir/data/ctr/ | wc -l)"
  local ctr_total=$((${ctr_count:-0} + 1))
  local ctr_prename="新建容器-${ctr_total}_$(date +"%Y%m%d%H%M")"
  local yadArgs=(
    --form --columns=1
    --field="容器名称：":TXT "$ctr_prename"
    --field="字体DPI：":NUM "120"
    --field="窗口系统":CB "x11,wayland!wayland,x11!x11!wayland"
    --field="WINE语言：":TXT "zh_CN.UTF-8"
    --field="虚拟桌面背景颜色":CLR "#000000"
    --field="虚拟桌面背景图片(bmp格式)":FL "$HOME"
    --button="使用系统wine"
    --button="使用外置wine"
    --button="取消"
  )
  baseYadArgs="" yad2 "创建一个容器" ""
  local ctr_name
  IFS='|' read -r ctr_name font_dpi windows_system wine_lang desktop_color desktop_img <<<$return_yad2
  echo "$ctr_name $font_dpi $windows_system $wine_lang $wine_tz $desktop_color $desktop_img"
  case $return_code in
  3 | "") go_back ;;
  0)
    unset yadArgs
    if ! command -v wine; then
      Yerror "当前系统没有安装wine或者不在环境变量！"
      exit 1
    else
      wine_boot system
    fi
    ;;
  esac
}
main
