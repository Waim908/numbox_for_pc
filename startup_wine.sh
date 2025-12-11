#!/bin/bash
export script_dir="$(dirname $(readlink -f "$0"))"
. "$script_dir/utils/utils.sh"
utilsDoNotReimport=1
import check_command.sh
import yad.sh
import conf.sh
load_conf numbox.conf
load_conf default.conf
main () {
local PATH=$ctrPath/wine/bin
local LD_LIBRARY_PATH=$ctrPath/wine/lib/wine
if [[ $displayLog == 1 ]] && [[ $writeLog == 1 ]];m then

fi
}