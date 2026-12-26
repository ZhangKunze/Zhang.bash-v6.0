#!/data/data/com.termux/files/usr/bin/bash
unset -f sub1 sub2 sub3 sub4 sub5
runing_directory="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sub_bash='sub.bash'
sub_path="$runing_directory/$sub_bash"
if [ -f "$sub_path" ]; then
if diff <(echo "d5d0e286682a253480a54efbf18641844df136ea62d61282309b77aa73676780  -") <(cat "$sub_path" | sha256sum) > /dev/null; then
chmod +x "$sub_path"
. "$sub_path"
else
echo 'sub.bash已经被恶意修改，脚本退出'
if [ "$0" == "$BASH_SOURCE" ]; then
exit 1
else
return 1
fi
fi
fi
you_are_excited=(
'输错？Aw man!'
'让我们输正确吧！'
"Scripts, you are mine, haha."
"今天是不是有点太兴奋了"
"啊！气死我了！你为什么没输对！"
"这都怪我……是因为我没把程序写好……"
"给你一棒子就老实了！"
"你和我一样，还输不对……"
"是不是触控发疯了？我的触控就是老发疯……"
"哎哟喂，你输的这啥玩意儿？找不着啊"
"😂😂😂command not found😂😂😂"
"哎哟喂，都怪 Microsoft，他让你输错了！"
"这都怪 NVIDIA，所以你才输错了"
"本程序没有使用 LLM 哦！所以说不会预测你的行为"
"今天早上是没睡醒吗，看不清吗？😂😂😂"
"怎么了？怎么输错了？"
"你个淘气鬼，明明可以输对却非要输错，真拿你没办法～"
"淘气包！别闹了！输对吧！"
"不要再反抗了，你无法通过乱输数字来修改我的行为的！"
)
export Zhang_bash_run=true
case $1 in
-v) echo "本脚本是 Zhang.bash 的6.0版本"
if [ "$0" == "$BASH_SOURCE" ]; then
exit 0
else
return 0
fi
;;
--version) echo "本脚本是 Zhang.bash 的6.0版本"
if [[ "$0" == "$BASH_SOURCE" ]]; then
exit 0
else
return 0
fi
;;
--help) echo "本脚本可以直接调用，这是最主要的用法。-v/--version 显示版本号。"
if [[ "$0" == "$BASH_SOURCE" ]]; then
exit 0
else
return 0
fi
;;
esac
echo -e "\e[91m⚠️ 警告：本脚本默认执行权限全开，支持直接 eval 执行。如果你手滑输入了 rm -rf /，请自行背诵『千错万错都不是我手残，是整个 IT 行业在针对我』并重装系统。\e[0m"
while true; do
echo -e "\e[32m这是 Zhang.bash，Version：6.0"
echo -e "\e[96m[1] 文件管理\e[0m"
echo -e "\e[92m[2] Proot 专项\e[0m"
echo -e "\e[93m[3] 软件管理\e[0m"
echo -e "\e[95m[4] 猜数字游戏\e[0m"
echo -e "\e[34m[5] 系统信息\e[0m"
echo -e "\e[32m[6] 关于 Zhang.bash"
echo -e "\e[91m[0] 退出\e[0m"
echo -e "未来还会添加更多选项\e[94m"
read -e -r -p "选择哪一个? " YYN || break
if ! [[ "$YYN" =~ ^[0-9]+$ ]]; then
eval "$YYN"
continue
fi
case $YYN in
0) break ;;
1) echo -e "\e[96m" && sub1 ;;
2) echo -e "\e[92m" && sub2 ;;
3) echo -e "\e[93m" && sub3 ;;
4) echo -e "\e[95m" && sub4 ;;
5) echo -e "\e[98m" && sub5 ;;
6) echo -e "\e[94m" && sub6 && echo "" ;;
*) echo -e "\033[95m${you_are_excited[$RANDOM % ${#you_are_excited[@]}]}\033[0m" ;;
esac
done
