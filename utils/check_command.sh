check_command () {
for i in ${check_cmd[@]}; do
	if ! command -v "$i"; then
    # import yad.sh
		Yerror "$i 未安装！"
		return 1
	fi
done
}