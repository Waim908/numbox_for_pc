#!/bin/bash

# 单选任务菜单（Zenity + Radiolist）
# 用户只能选择一个操作

options=(
    1 "启动开发环境" FALSE
    2 "启动测试环境" TRUE   # 默认选中此项
    3 "启动生产模拟环境" FALSE
    4 "仅启动数据库服务" FALSE
    5 "仅启动 Web 服务" FALSE
)

WIDTH=700
HEIGHT=400

selected=$(zenity --list \
    --title="🚀 请选择运行模式" \
    --text="<b>您希望以哪种模式启动应用？</b>\n（只能选择一项）" \
    --column=" " \
    --column="ID" \
    --column="模式说明" \
    --radiolist \
    --width="$WIDTH" \
    --height="$HEIGHT" \
    --ok-label="确定" \
    --cancel-label="取消" \
    "${options[@]}")

# 处理取消
if [ $? -ne 0 ]; then
    zenity --warning --text="操作已取消。" --width=300
    exit 0
fi

# 解析结果（Zenity 返回带引号的字符串，如 "2"）
choice="${selected//\"/}"

# 显示选择结果
case "$choice" in
    1) msg="正在启动 <b>开发环境</b>（含调试工具）…" ;;
    2) msg="正在启动 <b>测试环境</b>（标准配置）…" ;;
    3) msg="正在启动 <b>生产模拟环境</b>（性能优化）…" ;;
    4) msg="仅启动 <b>数据库服务</b>…" ;;
    5) msg="仅启动 <b>Web 服务</b>…" ;;
    *) msg="未知选项：$choice" ;;
esac

zenity --info \
    --title="✅ 已确认" \
    --text="$msg" \
    --width=500