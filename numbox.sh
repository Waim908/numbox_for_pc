#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import check_command.sh
import yad.sh
import goback.sh
import var_edit.sh
load_conf numbox.conf
###################
# init config dir #
###################
init_cfg_dir=(
  data/ctr
  data/res
  data/config
  data/Fonts
)
for i in ${init_cfg_dir[@]}; do
  if ! mkdir -p "$script_dir/$i"; then
    Yerror "目录创建失败: $script_dir/$i"
    exit 1
  fi
done
check_cmd=(
jq
wget
curl
pv
yad
zstd
xz
gzip
)
check_command || exit 1
if ! command -v 7z; then
  # RHEL发行版都是7za
  if command -v 7za; then
    Yerror "没有安装7zip"
  fi
fi
main () {
local yadArgs=(--no-headers)
local ymenu_single_item=(
  启动默认容器
  创建一个容器
  容器管理界面
  资源下载中心
  全局配置管理
  退出NumBox
)
Ymenu_single "NumBox for PC" "Version: $(cat $script_dir/.version)"
case $return_ymenu_single in
  启动默认容器)
    echo 1
  ;;
  创建一个容器)
    go_to create_ctr.sh
  ;;
  容器管理界面)
    go_to ctr_mgr.sh
  ;;
  退出NumBox)
    return 0
  ;;
  "")
    return 0
  ;;
esac
}
main