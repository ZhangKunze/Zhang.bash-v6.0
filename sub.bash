#!/data/data/com.termux/files/usr/bin/bash
sub1(){
while true; do
echo -e "\e[96m[1] 复制文件或目录\e[0m"
echo -e "\e[92m[2] 删除文件或目录\e[0m"
echo -e "\e[93m[3] 给 xxx 加执行权限\e[0m"
echo -e "\e[95m[4] 切换目录\e[0m"
echo -e "\e[94m[5] 打印当前工作目录\e[0m"
echo -e "\e[91m[0] 退出\e[0m"
read -e -r -p "选择哪个? " XXX
if ! [[ "$XXX" =~ ^[0-9]+$ ]]; then
    eval "$XXX"
    continue
fi
case $XXX in
0) echo "" && break ;;
1) read -r -p "请提供原路径" cp_a
read -r -p "请提供目标路径" cp_b
cp -a -- "$cp_a" "$cp_b"
;;
2) read -r -p "🆘警告🆘:文件删除请深思熟虑。 " rm_a
rm -rf -- "$rm_a"
;;
3) read -r -p "请提供要给执行权限文件的位置。 " chmod_a
chmod +x -- "$chmod_a"
;;
4) read -r -p "想切换到哪个目录？" cd_directory
cd -- "$cd_directory" &> /dev/null || echo "失败"
;;
5) pwd ;;
esac
done
}
sub2(){
while true; do
echo -e "\e[96m[1] 安装 Proot\e[0m"
echo -e "\e[92m[2] 安装 Proot Debian\e[0m"
echo -e "\e[93m[3] 启动 Proot Debian\e[0m"
echo -e "\e[91m[0] 退出\e[0m"
read -e -r -p "选择哪一个? " Proot
if ! [[ "$Proot" =~ ^[0-9]+$ ]]; then
    eval "$Proot"
    continue
fi
case "$Proot" in
0) echo "" && break ;;
1) pkg install proot-distro ;;
2) proot-distro install debian ;;
3) proot-distro login debian ;;
esac
done
}
sub3(){
while true; do
echo -e "\e[95m注意:本功能的深度依赖 Termux，非 Termux 用户不能用！\e[0m"
echo -e "\e[96m[1] 安装『新』软件\e[0m"
echo -e "\e[92m[2] 卸载软件\e[0m"
echo -e "\e[93m[3] 列出所有软件\e[0m"
echo -e "\e[91m[0] 退出\e[0m"
read -e -r -p "选择哪一个? " PKG
if ! [[ "$PKG" =~ ^[0-9]+$ ]]; then
    eval "$PKG"
    continue
fi
case "$PKG" in
0) echo "" && break ;;
1) read -r -p "请输入该软件包的准确包名 " install
pkg install -- "$install"
;;
2) read -r -p "请谨慎卸载软件 " remove
pkg remove -- "$remove"
;;
3) pkg list-installed ;;
esac
done
}
sub4(){
    local max attempts diff_name
    while true; do
        echo -e "\e[95m请选择难度："
        echo -e "  \e[92m[1] 简单（1-5，5 次机会）"
        echo -e "  \e[93m[2] 普通（1-10，5 次机会）"
        echo -e "  \e[96m[3] 困难（1-100，7 次机会）"
        read -e -r -p "→ " diff_choice
        case "$diff_choice" in
            1) max=5;   attempts=5; diff_name="简单"; break ;;
            2) max=10;  attempts=5; diff_name="普通"; break ;;
            3) max=100; attempts=7; diff_name="困难"; break ;;
            *) echo -e "\e[91m❌ 只能选 1 / 2 / 3，请重新选择。\e[0m" ;;
        esac
    done

    local target=$((RANDOM % max + 1))
    local guess used=0

    echo -e "\n\033[96m🔮 我生成了一个 1 到 $max 之间的数字（难度：$diff_name）。\033[0m"
    echo -e "\033[93m你只有 $attempts 次机会，祝你好运。\033[0m"

    while [ $attempts -gt 0 ]; do
        echo -e "\n\033[95m━━━ 剩余次数: $attempts ━━━\033[0m"
        read -e -p "输入你的猜测: " guess
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo -e "\033[91m❌ 请输入有效的数字！\033[0m"
            continue
        fi
        used=$((used + 1))
        if [ "$guess" -eq "$target" ]; then
            echo -e "\033[92m🎉 牛逼！就是 $target！你用了 $used 次。\n\033[0m"
            return 0
        elif [ "$guess" -lt "$target" ]; then
            echo "太小了，往大点猜。"
        else
            echo "太大了，往小点猜。"
        fi
        attempts=$((attempts - 1))
        if [ $attempts -eq 2 ]; then
            echo -e "\033[93m⚠️ 只剩 2 次了，你可想好了。\033[0m"
        elif [ $attempts -eq 1 ]; then
            echo -e "\033[91m⚠️ 最后一次机会了！别手抖！\033[0m"
        fi
    done
    echo -e "\n\033[91m💀 机会用完。答案是: $target 。\e[0m"
    echo -e "\033[93m要不... 承认自己运气不好吧。\n\e[0m"
}
sub5(){
echo -e "\e[96m─── 系统信息 ───\e[0m"
echo -e "主机名   : \e[92m$(uname -n)\e[0m"
echo -e "内核     : \e[92m$(uname -sr)\e[0m"
echo -e "架构     : \e[92m$(uname -m)\e[0m"
echo -e "日期时间 : \e[92m$(date '+%Y-%m-%d %H:%M:%S')\e[0m"
echo -e "当前目录 : \e[92m$(pwd)\e[0m"
echo -e "主目录   : \e[92m$HOME\e[0m"
echo -e "Bash     : \e[92m$BASH_VERSION\e[0m"
echo -e "磁盘     : \e[92m$(df -h "$HOME" 2>/dev/null | tail -1 | awk '{print $4" 可用 / "$2" 总量（"$5" 已用）"}')\e[0m"
if [ -f /proc/meminfo ]; then
local mem_total mem_free
mem_total=$(awk '/MemTotal/ {printf "%.1f MB", $2/1024}' /proc/meminfo)
mem_free=$(awk '/MemAvailable/ {printf "%.1f MB", $2/1024}' /proc/meminfo)
echo -e "内存     : \e[92m可用 $mem_free / 总量 $mem_total\e[0m"
fi
}
sub6(){
echo -e "\e[98m关于\n\n关于Zhang.bash\n\nZhang.bash v6.0 是在 v5.1 的基础上修改而来的，菜单样式、功能等大致不变，v6.0 现在只是加新内容，但是可能会重写一部分，但尽量不让用户感知！Zhang.bash 从诞生就是为了方便用户使用 Shell，如有不满，可以给 zhang-kunze@zohomail.com 发邮件\e[0m"
}
