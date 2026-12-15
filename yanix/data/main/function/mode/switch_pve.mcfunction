# 切换到 PVE：退出当前模式 → 全局启动尸潮游戏
# PVE 为团队合作模式，进入即启动整局游戏
function main:mode/exit
function pve:start_game
# 0 0 0为占位符
execute \
    in minecraft:pve \
    run tp 0 0 0
