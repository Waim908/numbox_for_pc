#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import check_command.sh
import yad.sh
import conf.sh
load_conf numbox.conf
main () {
check_cmd=(
dialog
jq
wget
curl
pv
yad
)
check_command || return 1
yad_select=(
  启动默认容器
  容器管理界面
  资源下载中心
  设置配置文件
  退出NumBox
)
Ymenu_single "NumBox for PC" "$(cat $script_dir/.version)"
case $return_ymenu_single in
  启动默认容器)

  ;;
  容器管理界面)

  ;;
  退出NumBox)
    return 0
  "")
    return 0
  ;;
esac
}
main