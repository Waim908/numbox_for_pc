#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import yad.sh
main () {
[[ -f $script_dir/data/ctr/$1 ]] || exit 1
load_conf numbox.conf
. $script_dir/data/ctr/default.conf
if [[ -f $script_dir/ctr/${1}/wine/is_system_wine ]]; then
  echo "使用系统wine"
else
  echo "使用第三方wine"
  export PATH=$script_dir/wine/bin:$PATH
fi
#local LD_LIBRARY_PATH=$ctrPath/wine/lib/wine
startup_date=$(date +"%Y%m%d%H%M")
if [[ $enableWineLog == 1 ]]; then
  touch "$script_dir/logs/wine_$startup_date.log"
  ylog_path="$script_dir/logs/wine_$startup_date.log"
  Ylog "Wine日志" "Wine Version: $(wine --version)\nLog Path: $script_dir/logs/wine_$startup_date.log" &
  local end_args="> $script_dir/logs/wine_$startup_date.log 2>&1"
fi
[[ -z $startupWineArgs ]] && local startupWineArgs="explorer.exe"
[[ -z $screenRes ]] && local screenRes="1280x720"
export WINEPREFIX="$script_dir/data/ctr/${1}/disk"
if [[ $enableDesktop == 1 ]]; then
  eval "wine explorer /desktop=shell,$screenRes $startupWineArgs ${end_args}" &
else
  eval "wine $startupWineArgs ${end_args[@]}" &
fi
}
main $1