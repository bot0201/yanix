# 记录 @s 当前位置（返回点），以 uid 为键写入 storage
execute \
    store result storage misc:tpa_temp uid int 1 \
    run scoreboard players get @s uid
execute \
    store result storage misc:tpa_temp x int 1 \
    run data get entity @s Pos[0]
execute \
    store result storage misc:tpa_temp y int 1 \
    run data get entity @s Pos[1]
execute \
    store result storage misc:tpa_temp z int 1 \
    run data get entity @s Pos[2]
data modify storage misc:tpa_temp dim set from entity @s Dimension

function tpa_english:back/set_macro with storage misc:tpa_temp