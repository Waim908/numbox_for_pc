edit_var() {
  if [[ $1 == sed ]]; then
    # varName,varValue
    sed -i "s%^${2}=.*%${2}=\"${3}\"%g" $4
  elif [[ $1 == sed2 ]]; then
    sed -i "s%^${2}=.*%${3}=\"${4}\"%g" $5
  elif [[ $1 == sed3 ]]; then
    sed -i "s%${2}=.*%${2}=\"${3}\"%g" $4
  elif [[ $1 == sed4 ]]; then
    sed -i "s%^${2}=.*%${3}=\"${4}\"%g" $5
  # annotation
  elif [[ $1 == ann ]]; then
    sed -i "s%^${2}=%#${2}=%g" $3
  # un annotation
  elif [[ $1 == unAnn ]]; then
    sed -i "s%^#${2}=%${2}=%g" $3
  elif [[ $1 == del ]]; then
    sed -i "/^${2}[=]/d" $3
  elif [[ $1 == del2 ]]; then
    sed -i "/^${2}/d" $3
  else
    return 1
  fi
}
# varBoolIfs
# varBoolArry
var_bool() {
  local input="$*"
  local -a items
  local IFS="$varBoolIfs"
  read -r -a items <<<"$input"

  local elem found
  for elem in "${varBoolTrueArry[@]}"; do
    found="FALSE"
    for item in "${items[@]}"; do
      if [[ "$item" == "$elem" ]]; then
        found="TRUE"
        break
      fi
    done
    if [[ -z $customVarBoolOutput ]]; then
      echo "$elem $found"
    else
      if ! sed -e "s|__elem__|$elem|g" -e "s|__found__|$found|g" <<<"$customVarBoolOutput"; then
        return 1
      fi
    fi
  done
}
