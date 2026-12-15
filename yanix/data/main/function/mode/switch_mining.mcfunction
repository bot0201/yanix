# 切换到模拟经营（挖矿冒险）：退出当前模式 → 传送到个人矿洞维度 chunk_<uid>
function main:mode/exit
tag @s add gaming_mining
execute \
    store result storage mining_adventure:chunk_data uid int 1 \
    run scoreboard players get @s uid
function mining_adventure:chunk/tp/tp_chunk with storage mining_adventure:chunk_data