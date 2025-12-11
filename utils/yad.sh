Yyesno () {
  yad ${yadArgs[@]} --title "$1" --text="$2" --button="否:1" --button="是:0"
}
Ymenu_single () {
  local yad_title=$1
  local yad_text=$2
  local yad_column=$3
  local -a menu_item

  for i in ${yad_select[@]}; do
    local menu_item+=(FALSE \"$i\")
  done

  echo ${menu_item[@]}
  local yad_return=$(yad ${baseYadArgs[@]} ${yadArgs[@]} --title "${yad_title:-标题}" --text="${yad_text:-文本}" --list --radiolist --column="${yad_column:-选中状态}:CHK" --column="项目" ${menu_item[@]})
  #${menu_item[@]})
  [[ ! -z $yad_return ]] || return 1
  return_ymenu_single=$(echo $yad_return | awk -F'"' '{print $2}')
}