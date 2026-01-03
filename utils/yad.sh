# yad全局界面大小，也可以加入其他yad基础参数
export baseYadArgs=(--width=800 --height=600)
yad2 () {
  return_yad2=$(yad ${baseYadArgs[@]} --title="$1" --text="$2" ${yadArgs[@]})
}
Ymsg () {
  yad ${baseYadArgs[@]} ${yadArgs[@]} --title "$1" --text="$2" --button="确定:0"
}
Yyesno () {
  yad ${baseYadArgs[@]} ${yadArgs[@]} --title "$1" --text="$2" --button="否:1" --button="是:0"
}
Yerror () {
  yad ${baseYadArgs[@]} ${yadArgs[@]} --error --title="错误！" \
    --text="<span foreground='red' size='larger' weight='bold'>$1</span>" \
    --markup
}
Yentry () {
  local yad_title=$1
  local yad_text=$2
  yad_return=$(yad ${baseYadArgs[@]} ${yadArgs[@]} --entry --title "${yad_title:-标题}" --text="${yad_text:-文本}")
  return_code=$?
  [[ ! -z $yad_return ]] || return 1
  return_yentry=$yad_return
}
# --separator='' 无分隔符
# --fixed限制大小调整
Ymenu_single () {
  local yad_title=$1
  local yad_text=$2
  local yad_column=$3

  yad_return=$(yad ${baseYadArgs[@]} ${yadArgs[@]} --separator='' --title="${yad_title:-标题}" --text="${yad_text:-文本}" --list --column="${yad_column:-项目}" \
    ${ymenu_single_item[@]})
  return_code=$?
  [[ ! -z $yad_return ]] || return 1
  return_ymenu_single=$yad_return
}
Ymenu_single_radiolist () {
  local yad_title=$1
  local yad_text=$2
  local yad_column=$3
  #local -a menu_item

  for i in ${ymenu_single_readiolist_item[@]}; do
    local menu_item+=(FALSE \"$i\")
  done

  #echo ${menu_item[@]}
  local yad_return=$(yad ${baseYadArgs[@]} ${yadArgs[@]} --title="${yad_title:-标题}" --text="${yad_text:-文本}" --list --radiolist --column="${yad_column:-选中状态}:CHK" --column="项目" ${menu_item[@]})
  #${menu_item[@]})
  [[ ! -z $yad_return ]] || return 1
  return_ymenu_single_radiolist=$(echo $yad_return | awk -F'"' '{print $2}')
}
Ydir_gui () {
  # ydir_gui_target_path
  local yad_title=$1
  local yad_text=$2
  yad_return=$(yad ${baseYadArgs[@]} ${yadArgs[@]} --title="${yad_title:-选择文件夹}" --text="${yad_text}" --file --directory --filename="$ydir_gui_target_path")
  return_code=$?
  [[ ! -z $yad_return ]] || return 1
  return_ydir_gui=$yad_return
}
Ybutton () {
  # ybutton_item
  for i in ${ybutton_item[@]}; do
    local btn_item+=(--button "${i}")
  done
  local yad_title=$1
  local yad_text=$2
  yad ${baseYadArgs[@]} ${yadArgs[@]} --title="${yad_title:-标题}" --text="${yad_text:-文本}" ${btn_item[@]}
  local yad_return=$?
  [[ ! -z $yad_return ]] || return 1
  return_ybutton=$yad_return
}
Ylog () {
  local yad_title=$1
  local yad_text=$2
  tail -f $ylog_path | yad ${baseYadArgs[@]} ${yadArgs[@]} --title="${yad_title:-标题}" --text="${yad_text:-文本}" --text-info
}