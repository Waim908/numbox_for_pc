go_to () {
  if [[ -z $gotoScriptPath ]]; then
    local gotoScriptPath="$script_dir"
  fi
  export go_back_script="$gotoScriptPath/$(basename $0)"
  if ! exec "$gotoScriptPath/$1" "${@:2}"; then
    echo "脚本跳转失败：$gotoScriptPath/$1 "
    return 1
  fi
}
go_back () {
  if [[ ! -z $go_back_script ]]; then
    echo "返回：$go_back_script"
    exec "$go_back_script"
  fi
}