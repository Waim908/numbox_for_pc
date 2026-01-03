#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import check_command.sh
import yad.sh
import goback.sh
main () {
local all_ctr=$(ls -1A $script_dir/data/ctr)
if [[ -z $all_ctr ]]; then
  Yerror "当前没有创建任何容器"
  exit 1
fi
local yadArgs=(--no-headers --button="打开容器:2" --button="设置容器:3" --button="删除容器:4" --button="取消:1")
local ymenu_single_item="${all_ctr[@]}"
Ymenu_single "选择一个容器" "容器路径=> $script_dir/data/ctr/"
unset yadArgs
case $return_code in
  1) go_back ;;
  2) exec "$script_dir/bin/startup_wine.sh" "$return_ymenu_single" ;;
  3)  ;;
  4) unset yadArgs
  Yyesno "是否删除容器 $return_ymenu_single?" "$script_dir/data/ctr/$return_ymenu_single"
  if [[ $? == 0 ]]; then
    if ! rm -rf $script_dir/data/ctr/$return_ymenu_single; then
      Yerror "删除失败！"
    else
      Ymsg "Info" "删除成功"
    fi
  else
    main
  fi ;;
esac
}
main