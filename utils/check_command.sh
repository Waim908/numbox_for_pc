check_command () {
for i in ${check_cmd[@]}; do
	if ! command -v "$i"; then
		echo "$i 未安装！" 
		return 1
		break
	fi
done
}