#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import yad.sh
main () {
  ybutton_item=(恢复/更新numbox全局配置-numbox.conf 恢复/更新到最新版容器预设-default.conf 恢复/更新到全部 取消)
  Ybutton "恢复配置" "更新会覆盖你的配置，需要先完成备份\n默认预设存储=> $script_dir/default/ \n用户配置=> $script_dir/data/config/"
  case $return_ybutton in
    3|"") exit 0 ;;
    0) rm -rf $script_dir/data/config/numbox.conf
      cp $script_dir/default/numbox.conf $script_dir/data/config/numbox.conf ;;
    1) rm -rf "$script_dir/data/config/default.conf"
      cp $script_dir/default/default.conf $script_dir/data/config/default.conf ;;
    2) rm -rf "$script_dir/data/config/*.conf"
      cp $script_dir/default/numbox.conf $script_dir/data/config/numbox.conf
      cp $script_dir/default/default.conf $script_dir/data/config/default.conf ;;
  esac
}
main