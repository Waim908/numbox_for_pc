import () {
  if [[ -z $utilsPath ]]; then
    export utilsPath="$script_dir/utils"
  fi
  if [[ $utilsDoNotReimport == 1 ]]; then
    echo "import ${1}"
    if [[ -v ${utilsScriptPath} ]]; then
      export utilsScriptPath=()
    fi
    # 变量值不要有空格
    if [[ ${utilsScriptPath[@]} =~ "${utils_path}/${1}" ]]; then
      echo "\"${utilsPath}/${1}\"已经调用过了"
    else
      if ! . "${utilsPath}/${1}"; then
        echo "\"${utils_path}/${1}\"调用失败"
        return 1
      else
        utilsScriptPath+=("${utils_path}/${1}")
      fi
    fi
  else
    if ! . "${utilsPath}/${1}"; then
      echo "\"${utilsPath}/${1}\"调用失败"
      return 1
    fi
  fi
}

load_conf () {
  if [[ -z $loadConfPath ]]; then
    local utilsPath="$script_dir/data/config"
  else
    local utilsPath="$loadConfPath"
  fi
  if [[ -f $utilsPath/$1 ]]; then
    [[ $loadConfNoImport == 1 ]] || import $1
  else
    echo "配置文件 $1 不存在，恢复默认配置"
    cp -r "$script_dir/default/$1" "$utilsPath/"
    [[ $loadConfNoImport == 1 ]] || import $1
  fi
}

unset_utils_var () {
  # 类型可以是env var 或者函数
  for var in "${utilsVar[@]}"
  do
    unset $var
  done
}